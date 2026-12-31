import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

import 'package:muon/domain/entities/block.dart';
import 'package:muon/domain/entities/catch_up_time.dart';
import 'package:muon/domain/entities/chat.dart';
import 'package:muon/domain/entities/chat_member.dart';
import 'package:muon/domain/entities/circle.dart';
import 'package:muon/domain/entities/contact.dart';
import 'package:muon/domain/entities/local_time.dart';
import 'package:muon/domain/entities/media_file.dart';
import 'package:muon/domain/entities/message.dart';
import 'package:muon/domain/entities/mode.dart';
import 'package:muon/domain/entities/mode_schedule.dart';
import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/entities/outbox_item.dart';
import 'package:muon/domain/entities/peer_key.dart';
import 'package:muon/domain/entities/profile.dart';
import 'package:muon/domain/entities/profile_key.dart';
import 'package:muon/domain/entities/request.dart';
import 'package:muon/domain/entities/weekdays.dart';
import 'package:muon/domain/failures.dart';

void main() {
  test('Mode has the four product modes', () {
    expect(Mode.values, [
      Mode.available,
      Mode.quiet,
      Mode.catchUp,
      Mode.dontDisturb,
    ]);
  });

  test('entities compare by value and stay immutable', () {
    final addedAt = DateTime.utc(2026, 12, 28, 8);
    final first = Contact(
      accountId: 'a1',
      circleId: 'c1',
      addedAt: addedAt,
    );
    final second = Contact(
      accountId: 'a1',
      circleId: 'c1',
      addedAt: addedAt,
    );
    expect(first, second);
    expect(first.hashCode, second.hashCode);

    final keyBytes = Uint8List.fromList([1, 2, 3]);
    final peer = PeerKey(
      accountId: 'a1',
      identityPublicKey: keyBytes,
      changedAt: addedAt,
    );
    keyBytes[0] = 9;
    expect(peer.identityPublicKey, [1, 2, 3]);
    peer.identityPublicKey[0] = 9;
    expect(peer.identityPublicKey, [1, 2, 3]);

    final fileKey = Uint8List.fromList([4, 5]);
    final fileHash = Uint8List.fromList([6, 7]);
    final media = MediaFile(
      mediaId: 'media-1',
      fileKey: fileKey,
      fileHash: fileHash,
      mimeType: 'image/jpeg',
      sizeBytes: 12,
      state: MediaState.remote,
      expiresAt: addedAt,
    );
    fileKey[0] = 1;
    fileHash[0] = 1;
    expect(media.fileKey, [4, 5]);
    expect(media.fileHash, [6, 7]);
    media.fileKey[0] = 1;
    media.fileHash[0] = 1;
    expect(media.fileKey, [4, 5]);
    expect(media.fileHash, [6, 7]);
  });

  test('profile keys keep accounts and hidden members apart', () {
    final account = ProfileKey.account('user-1');
    final member = ProfileKey.member(chatId: 'chat-1', tag: 'tag-1');
    expect(account.value, 'account:user-1');
    expect(member.value, 'member:chat-1:tag-1');
    expect(account, isNot(member));
    expect(ProfileKey.parse(account.value), account);
    expect(ProfileKey.parse(member.value), member);
  });

  test('circle, schedule and catch-up times use Mode and local clock values', () {
    const circle = Circle(
      id: 'c1',
      name: 'Family',
      colour: 'ochre',
      icon: 'home',
      sortOrder: 0,
      isMain: true,
      photoPublic: false,
      showPhone: false,
      showLastSeen: false,
      showTyping: false,
      showReadReceipts: false,
      showHoldUntil: false,
      allowVoice: true,
      allowImage: true,
      allowFile: true,
      autoDownloadImages: false,
      autoDownloadFiles: false,
      mode: Mode.available,
    );
    expect(circle.mode, Mode.available);
    expect(circle.isMain, isTrue);

    final days = Weekdays(Weekdays.monday | Weekdays.friday);
    final schedule = ModeSchedule(
      id: 's1',
      circleId: 'c1',
      mode: ScheduleMode.dontDisturb,
      days: days,
      startsAt: LocalTime(hour: 22, minute: 0),
      endsAt: LocalTime(hour: 7, minute: 0),
      enabled: true,
    );
    expect(schedule.endsAt.hour, 7);
    expect(schedule.mode, ScheduleMode.dontDisturb);
    expect(days.includesMonday(), isTrue);
    expect(days.includesTuesday(), isFalse);

    final release = CatchUpTime(
      id: 't1',
      circleId: 'c1',
      days: days,
      releaseAt: LocalTime(hour: 18, minute: 0),
    );
    expect(release.releaseAt, LocalTime(hour: 18, minute: 0));
  });

  test('weekdays, local times and profile keys reject invalid values', () {
    expect(() => Weekdays(0), throwsArgumentError);
    expect(() => Weekdays(255), throwsArgumentError);
    expect(() => LocalTime(hour: 25, minute: 0), throwsArgumentError);
    expect(() => LocalTime(hour: 10, minute: 60), throwsArgumentError);
    expect(() => ProfileKey.account(''), throwsArgumentError);
    expect(
      () => ProfileKey.member(chatId: '', tag: 'tag-1'),
      throwsArgumentError,
    );
  });

  test('account, people, chats and messages construct from the phone model', () {
    final now = DateTime.utc(2026, 12, 28, 9);
    final account = MyAccount(
      accountId: 'me',
      deviceId: 'phone',
      username: 'ahmed',
      displayName: 'Ahmed',
      openMessaging: false,
      timeZone: 'Africa/Cairo',
      theme: AccountTheme.system,
      assistantEnabled: false,
      phoneState: PhoneState.active,
    );
    expect(account.phoneState, PhoneState.active);

    final profile = Profile(
      key: ProfileKey.account('them'),
      displayName: 'Sam',
      fetchedAt: now,
    );
    expect(profile.bio, isNull);

    final request = Request(
      id: 'r1',
      kind: RequestKind.addIn,
      profileKey: ProfileKey.account('them'),
      status: RequestStatus.pending,
      createdAt: now,
    );
    expect(request.kind, RequestKind.addIn);

    final block = Block(
      id: 'b1',
      shownName: 'Sam',
      createdAt: now,
    );
    expect(block.username, isNull);

    const chat = Chat(
      id: 'chat-1',
      kind: ChatKind.direct,
      place: ChatPlace.circle,
      allowVoice: false,
      allowImage: true,
      allowFile: true,
      hideMyUsername: false,
      isVisible: true,
      state: ChatState.active,
      unreadCount: 0,
    );
    expect(chat.place, ChatPlace.circle);

    final member = ChatMember(
      chatId: 'chat-1',
      memberTag: 'tag-1',
      profileKey: ProfileKey.account('them'),
      role: MemberRole.member,
      joinedAt: now,
    );
    expect(member.role, MemberRole.member);

    const message = Message(
      id: 'm1',
      chatId: 'chat-1',
      senderTag: 'me',
      isMine: true,
      label: MessageLabel.text,
      sortKey: 1,
      state: MessageState.queued,
      body: 'Hello',
    );
    expect(message.label, MessageLabel.text);

    final media = MediaFile(
      mediaId: 'media-1',
      fileKey: const [1],
      fileHash: const [2],
      mimeType: 'image/jpeg',
      sizeBytes: 12,
      state: MediaState.remote,
      expiresAt: now,
    );
    expect(media.state, MediaState.remote);

    const outbox = OutboxItem(
      messageId: 'm1',
      attempts: 0,
      uploadDone: false,
    );
    expect(outbox.messageId, 'm1');
  });

  test('failures cover architecture section 7', () {
    final retryAt = DateTime.utc(2026, 12, 28, 10);
    final failures = <Failure>[
      const Offline(),
      const NotAllowed(),
      RateLimited(retryAt),
      const StaleKeys(),
      const MembershipPending(),
      const ChatPaused(),
      const CouldNotSend(),
      const StorageFull(),
      const Unknown(),
    ];
    expect(failures, hasLength(9));
    expect(RateLimited(retryAt).retryAt, retryAt);
    expect(const KeyDatabaseRefused(), isA<KeyDatabaseRefused>());
    expect(const KeyServiceClosed(), isA<KeyServiceClosed>());
  });

  test('entity files import only Dart and the allowed packages', () {
    const allowedPackages = {'timezone', 'uuid', 'collection', 'meta'};
    final files = Directory('lib/domain/entities')
        .listSync()
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'));
    expect(files, isNotEmpty);

    final violations = <String>[];
    for (final file in files) {
      final source = file.readAsStringSync();
      expect(source.contains('package:flutter/'), isFalse, reason: file.path);
      for (final match in RegExp(
        r"""(?:import|export|part)\s+['"]([^'"]+)['"]""",
      ).allMatches(source)) {
        final uri = match.group(1)!;
        if (uri.startsWith('dart:')) {
          continue;
        }
        if (uri.startsWith('package:muon/domain/')) {
          continue;
        }
        if (uri.startsWith('package:')) {
          final package = uri.substring('package:'.length).split('/').first;
          if (allowedPackages.contains(package)) {
            continue;
          }
        }
        violations.add('${file.path} imports $uri');
      }
    }
    expect(violations, isEmpty, reason: violations.join('\n'));
  });
}
