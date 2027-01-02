import 'package:meta/meta.dart';

import 'package:muon/domain/entities/mode.dart';

/// One of the user's circles, with how many people are in it.
typedef CircleWithPeople = ({Circle circle, int people});

/// Someone in a circle. The name and username are null until their face is
/// saved on the phone.
typedef CirclePerson = ({String accountId, String? name, String? username});

/// A group filed under a circle, with how many are in it.
typedef CircleGroup = ({String chatId, String name, int members});

/// A user-defined group of people. Never called a category or a bucket.
@immutable
class Circle {
  const Circle({
    required this.id,
    required this.name,
    required this.colour,
    required this.icon,
    required this.sortOrder,
    required this.isMain,
    required this.photoPublic,
    required this.showPhone,
    required this.showLastSeen,
    required this.showTyping,
    required this.showReadReceipts,
    required this.showHoldUntil,
    required this.allowVoice,
    required this.allowImage,
    required this.allowFile,
    required this.autoDownloadImages,
    required this.autoDownloadFiles,
    required this.mode,
    this.bio,
    this.photoPath,
    this.photoLocalPath,
    this.overrideMode,
    this.overrideEndsAt,
    this.nextChangeAt,
  });

  final String id;
  final String name;
  final String colour;
  final String icon;
  final int sortOrder;
  final bool isMain;
  final String? bio;
  final String? photoPath;
  final String? photoLocalPath;
  final bool photoPublic;
  final bool showPhone;
  final bool showLastSeen;
  final bool showTyping;
  final bool showReadReceipts;
  final bool showHoldUntil;
  final bool allowVoice;
  final bool allowImage;
  final bool allowFile;
  final bool autoDownloadImages;
  final bool autoDownloadFiles;
  final Mode mode;
  final Mode? overrideMode;
  final DateTime? overrideEndsAt;
  final DateTime? nextChangeAt;

  /// The same circle with what its owner can name, switch, write or show
  /// changed. A value left out stays, and an empty [bio] removes it.
  Circle copyWith({
    String? name,
    String? colour,
    String? bio,
    String? photoPath,
    String? photoLocalPath,
    bool? photoPublic,
    bool? showPhone,
    bool? showLastSeen,
    bool? showTyping,
    bool? showReadReceipts,
    bool? showHoldUntil,
    bool? allowVoice,
    bool? allowImage,
    bool? allowFile,
  }) {
    return Circle(
      id: id,
      name: name ?? this.name,
      colour: colour ?? this.colour,
      icon: icon,
      sortOrder: sortOrder,
      isMain: isMain,
      bio: bio == null ? this.bio : (bio.isEmpty ? null : bio),
      photoPath: photoPath ?? this.photoPath,
      photoLocalPath: photoLocalPath ?? this.photoLocalPath,
      photoPublic: photoPublic ?? this.photoPublic,
      showPhone: showPhone ?? this.showPhone,
      showLastSeen: showLastSeen ?? this.showLastSeen,
      showTyping: showTyping ?? this.showTyping,
      showReadReceipts: showReadReceipts ?? this.showReadReceipts,
      showHoldUntil: showHoldUntil ?? this.showHoldUntil,
      allowVoice: allowVoice ?? this.allowVoice,
      allowImage: allowImage ?? this.allowImage,
      allowFile: allowFile ?? this.allowFile,
      autoDownloadImages: autoDownloadImages,
      autoDownloadFiles: autoDownloadFiles,
      mode: mode,
      overrideMode: overrideMode,
      overrideEndsAt: overrideEndsAt,
      nextChangeAt: nextChangeAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is Circle &&
        other.id == id &&
        other.name == name &&
        other.colour == colour &&
        other.icon == icon &&
        other.sortOrder == sortOrder &&
        other.isMain == isMain &&
        other.bio == bio &&
        other.photoPath == photoPath &&
        other.photoLocalPath == photoLocalPath &&
        other.photoPublic == photoPublic &&
        other.showPhone == showPhone &&
        other.showLastSeen == showLastSeen &&
        other.showTyping == showTyping &&
        other.showReadReceipts == showReadReceipts &&
        other.showHoldUntil == showHoldUntil &&
        other.allowVoice == allowVoice &&
        other.allowImage == allowImage &&
        other.allowFile == allowFile &&
        other.autoDownloadImages == autoDownloadImages &&
        other.autoDownloadFiles == autoDownloadFiles &&
        other.mode == mode &&
        other.overrideMode == overrideMode &&
        other.overrideEndsAt == overrideEndsAt &&
        other.nextChangeAt == nextChangeAt;
  }

  @override
  int get hashCode => Object.hash(
        id,
        name,
        colour,
        icon,
        sortOrder,
        isMain,
        bio,
        photoPath,
        photoLocalPath,
        photoPublic,
        showPhone,
        showLastSeen,
        showTyping,
        showReadReceipts,
        showHoldUntil,
        allowVoice,
        allowImage,
        allowFile,
        Object.hash(
          autoDownloadImages,
          autoDownloadFiles,
          mode,
          overrideMode,
          overrideEndsAt,
          nextChangeAt,
        ),
      );
}
