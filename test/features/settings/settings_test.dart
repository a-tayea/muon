import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:muon/design/strings.dart';
import 'package:muon/design/switch.dart';
import 'package:muon/design/tab_bar.dart';
import 'package:muon/di/route_paths.dart';
import 'package:muon/domain/entities/my_account.dart';
import 'package:muon/domain/entities/my_profile.dart';
import 'package:muon/domain/failures.dart';
import 'package:muon/domain/rules/starter_circles.dart';
import 'package:muon/features/settings/edit_profile_screen.dart';
import 'package:muon/features/settings/profile_screen.dart';

import '../../helpers/fake_account.dart';
import '../../helpers/fake_phone.dart';
import '../../helpers/fake_sign_in_gateway.dart';
import '../../helpers/pump_muon_app.dart';

void main() {
  late FakePhone phone;

  setUp(() {
    phone = FakePhone();
    phone.store.account = testAccount();
    phone.circles.circles = [
      starterCircle(
        StarterCircle.friends,
        id: 'friends',
        name: 'Friends',
        isMain: true,
      ),
    ];
  });

  Future<void> open(
    WidgetTester tester,
    String path, {
    double textScale = 1,
  }) async {
    await pumpMuonApp(
      tester,
      phone: phone,
      gateway: FakeSignInGateway(signedIn: true),
      textScale: textScale,
    );
    final context = tester.element(find.byType(Navigator).first);
    GoRouter.of(context).go(path);
    await tester.pumpAndSettle();
  }

  Future<void> saveValue(WidgetTester tester, String value) async {
    await tester.enterText(find.byType(TextField), value);
    await tester.tap(find.text(Strings.save));
    await tester.pumpAndSettle();
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  Future<void> openTab(WidgetTester tester, String label) async {
    await tester.tap(
      find.descendant(of: find.byKey(tabBarKey), matching: find.text(label)),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('Profile shows the details and what people see', (tester) async {
    await open(tester, RoutePaths.settings);
    await tapText(tester, '@ahmed');

    expect(find.byKey(ProfileScreen.screenKey), findsOneWidget);
    expect(find.text('Ahmed'), findsOneWidget);
    expect(find.text('@ahmed'), findsOneWidget);
    expect(find.text(Strings.notAdded), findsOneWidget);
    expect(find.text('ahmed@example.com'), findsOneWidget);
    expect(find.text(Strings.usernameOnceEvery), findsOneWidget);
    expect(find.text('Friends'), findsOneWidget);
    expect(tester.widget<MuonSwitch>(find.byType(MuonSwitch)).value, isFalse);
  });

  testWidgets('the display name and the phone number are saved', (
    tester,
  ) async {
    await open(tester, RoutePaths.profile);

    await tapText(tester, Strings.name);
    await saveValue(tester, '  Ahmed T  ');
    expect(phone.server.profile.displayName, 'Ahmed T');
    expect(find.text('Ahmed T'), findsOneWidget);

    await tapText(tester, Strings.phoneNumber);
    await saveValue(tester, '+20 100 000');
    expect(phone.server.profile.phone, '+20 100 000');
    expect(find.text('+20 100 000'), findsOneWidget);

    await tapText(tester, Strings.phoneNumber);
    await saveValue(tester, '');
    expect(phone.server.profile.phone, isNull);
    expect(find.text(Strings.notAdded), findsOneWidget);
  });

  testWidgets('an empty name is refused, and offline nothing changes', (
    tester,
  ) async {
    await open(tester, RoutePaths.profileName);

    await saveValue(tester, '  ');
    expect(find.text(Strings.nameMissing), findsOneWidget);

    phone.server.profileFailure = const Offline();
    await saveValue(tester, 'Other');
    expect(find.text(Strings.noConnection), findsOneWidget);
    expect(phone.store.account!.displayName, 'Ahmed');
  });

  testWidgets('a second username change within 90 days is refused, with the '
      'date it becomes possible', (tester) async {
    await open(tester, RoutePaths.profile);

    await tapText(tester, Strings.usernameLabel);
    await saveValue(tester, 'Ahmed_T');
    expect(find.byKey(ProfileScreen.screenKey), findsOneWidget);
    expect(find.text('@ahmed_t'), findsOneWidget);
    // 90 days after 2 January 2027.
    expect(
      find.text('${Strings.usernameOnceEvery} Next from 3 April.'),
      findsOneWidget,
    );

    await tapText(tester, Strings.usernameLabel);
    await saveValue(tester, 'third_name');
    expect(
      find.text('You can change your username again from 3 April.'),
      findsOneWidget,
    );
    expect(find.byKey(EditProfileScreen.fieldKey), findsOneWidget);
    expect(phone.store.account!.username, 'ahmed_t');
  });

  testWidgets('a phone that missed a change learns the name and the date', (
    tester,
  ) async {
    await open(tester, RoutePaths.profileUsername);
    phone.server.profile = MyProfile(
      username: 'newer',
      usernameChangedAt: DateTime.utc(2027, 1, 1, 12),
      displayName: 'Ahmed',
      openMessaging: false,
    );

    await saveValue(tester, 'third_name');

    expect(
      find.text('You can change your username again from 2 April.'),
      findsWidgets,
    );
    expect(phone.store.account!.username, 'newer');
  });

  testWidgets('a taken and a badly formed username show their message', (
    tester,
  ) async {
    phone.server.takenNames.add('someone');
    await open(tester, RoutePaths.profileUsername);

    await saveValue(tester, 'no');
    expect(find.text(Strings.usernameInvalid), findsOneWidget);
    expect(phone.server.renames, isEmpty);

    await saveValue(tester, 'someone');
    expect(find.text(Strings.usernameTaken('someone')), findsOneWidget);
    expect(phone.store.account!.username, 'ahmed');
  });

  testWidgets('the main circle\'s photo can be shown to everyone', (
    tester,
  ) async {
    await open(tester, RoutePaths.profile);

    await tapText(tester, Strings.showPhotoToEveryone);

    expect(phone.circles.circles.single.photoPublic, isTrue);
    expect(tester.widget<MuonSwitch>(find.byType(MuonSwitch)).value, isTrue);
  });

  testWidgets('open messaging is switched on the server, then shown', (
    tester,
  ) async {
    await open(tester, RoutePaths.settings);

    phone.server.profileFailure = const Offline();
    await tapText(tester, Strings.openMessaging);
    expect(find.text(Strings.noConnection), findsOneWidget);
    expect(tester.widget<MuonSwitch>(find.byType(MuonSwitch)).value, isFalse);

    phone.server.profileFailure = null;
    await tapText(tester, Strings.openMessaging);
    expect(find.text(Strings.noConnection), findsNothing);
    expect(phone.server.profile.openMessaging, isTrue);
    expect(tester.widget<MuonSwitch>(find.byType(MuonSwitch)).value, isTrue);
  });

  testWidgets('opening Settings catches up with a lost answer', (tester) async {
    phone.server.profile = const MyProfile(
      username: 'ahmed',
      displayName: 'Ahmed',
      openMessaging: true,
    );

    await open(tester, RoutePaths.settings);

    expect(tester.widget<MuonSwitch>(find.byType(MuonSwitch)).value, isTrue);
  });

  testWidgets('a switch row has no unnamed stop for a screen reader', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await open(tester, RoutePaths.settings);

    final unnamed = <SemanticsNode>[];
    var switches = 0;
    void visit(SemanticsNode node) {
      final data = node.getSemanticsData();
      if (data.hasAction(SemanticsAction.tap) &&
          data.label.isEmpty &&
          data.tooltip.isEmpty) {
        unnamed.add(node);
      }
      if (data.label == Strings.openMessaging) {
        switches++;
      }
      node.visitChildren((child) {
        visit(child);
        return true;
      });
    }

    visit(
      tester.binding.renderViews.single.owner!.semanticsOwner!
          .rootSemanticsNode!,
    );

    expect(unnamed, isEmpty);
    expect(switches, 1);
    semantics.dispose();
  });

  testWidgets('a lost answer is read back at once', (tester) async {
    await open(tester, RoutePaths.settings);
    phone.server.loseProfileAnswer = true;

    await tapText(tester, Strings.openMessaging);

    expect(tester.widget<MuonSwitch>(find.byType(MuonSwitch)).value, isTrue);
    expect(find.text(Strings.noConnection), findsNothing);
  });

  testWidgets('coming back to the tab, or to the app, reads the server again', (
    tester,
  ) async {
    await open(tester, RoutePaths.settings);
    bool shown() =>
        tester.widget<MuonSwitch>(find.byType(MuonSwitch)).value;
    // The answer is lost, and reading it back fails too.
    phone.server.loseProfileAnswer = true;
    phone.server.failRead = true;
    await tapText(tester, Strings.openMessaging);
    expect(shown(), isFalse);
    expect(find.text(Strings.noConnection), findsOneWidget);

    phone.server.failRead = false;
    await openTab(tester, Strings.circles);
    await openTab(tester, Strings.settings);
    expect(shown(), isTrue);
    expect(find.text(Strings.noConnection), findsNothing);

    phone.server.profile = const MyProfile(
      username: 'ahmed',
      displayName: 'Ahmed',
      openMessaging: false,
    );
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pumpAndSettle();
    expect(shown(), isFalse);
  });

  testWidgets('the theme shows at once and survives a restart', (tester) async {
    await open(tester, RoutePaths.settings);
    await tapText(tester, Strings.appearance);
    Brightness brightness() =>
        Theme.of(tester.element(find.text(Strings.followsPhone))).brightness;
    expect(brightness(), Brightness.light);

    await tapText(tester, Strings.dark);
    expect(brightness(), Brightness.dark);
    expect(phone.store.account!.theme, AccountTheme.dark);

    await open(tester, RoutePaths.appearance);
    expect(brightness(), Brightness.dark);

    await tapText(tester, Strings.light);
    expect(brightness(), Brightness.light);
  });

  testWidgets('the screens fit 200% text on a narrow phone', (tester) async {
    tester.view.physicalSize = const Size(366, 760);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    for (final path in [
      RoutePaths.settings,
      RoutePaths.profile,
      RoutePaths.profileUsername,
      RoutePaths.appearance,
    ]) {
      await open(tester, path, textScale: 2);
      expect(tester.takeException(), isNull, reason: path);
    }
  });
}
