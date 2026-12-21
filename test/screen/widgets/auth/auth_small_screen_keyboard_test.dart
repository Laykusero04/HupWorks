import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/core/constants/colors.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/app_config/app_config.dart';
import 'package:freelancer/screen/widgets/auth/sign_up_screen.dart';
import 'package:freelancer/screen/widgets/auth/unified_log_in.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// T-0228 (QA finding 2): about 320x569dp, text scale 2.0, keyboard open. The
/// header scrolls with the form, nothing overflows and the focused field is
/// above the keyboard. Normal sizes keep the pinned header.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    SharedPreferences.setMockInitialValues({});
  });

  const keyboard = 260.0;

  Future<void> pump(
    WidgetTester t,
    Widget home, {
    required Locale locale,
    required Size size,
    required double scale,
    required double keyboardHeight,
  }) async {
    t.view.devicePixelRatio = 1.0;
    t.view.physicalSize = size;
    t.view.viewInsets = FakeViewPadding(bottom: keyboardHeight);
    addTearDown(() {
      t.view.resetPhysicalSize();
      t.view.resetDevicePixelRatio();
      t.view.resetViewInsets();
    });
    final previous = FlutterError.onError;
    FlutterError.onError = (d) {
      if (d.toString().contains('google_fonts')) return;
      previous?.call(d);
    };
    addTearDown(() => FlutterError.onError = previous);
    await t.pumpWidget(MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (c, w) => MediaQuery(
        data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale)),
        child: w!,
      ),
      home: home,
    ));
    await t.pump();
  }

  Widget signUp() => SignUpScreen(
        role: 'client',
        accentColor: kPrimaryColor,
        heroImage: AppInfo.onBoard2,
        subtitle: (l) => l.authCreateAccount,
        roleLabel: (l) => 'x',
        onSignedUp: (_, __) async {},
      );

  Future<void> expectFocusedVisible(
      WidgetTester t, Finder field, Size size) async {
    // The header scrolls with the form: scroll to the field, then focus it.
    await t.ensureVisible(field);
    await t.pump();
    await t.tap(field);
    for (var i = 0; i < 6; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    expect(t.takeException(), isNull);
    final rect = t.getRect(field);
    expect(rect.top, greaterThanOrEqualTo(0));
    expect(rect.bottom, lessThanOrEqualTo(size.height - keyboard + 0.5),
        reason: 'the focused field must be above the keyboard: $rect');
  }

  for (final code in ['en', 'nl']) {
    const small = Size(320, 569);
    testWidgets('sign-up $code: 320x569, x2.0, keyboard open', (t) async {
      await pump(t, signUp(),
          locale: Locale(code),
          size: small,
          scale: 2.0,
          keyboardHeight: keyboard);
      expect(t.takeException(), isNull);
      await expectFocusedVisible(t, find.byType(TextField).at(0), small);
      await expectFocusedVisible(t, find.byType(TextField).at(2), small);
    });

    testWidgets('login $code: 320x569, x2.0, keyboard open', (t) async {
      await pump(t, const UnifiedLogIn(),
          locale: Locale(code),
          size: small,
          scale: 2.0,
          keyboardHeight: keyboard);
      expect(t.takeException(), isNull);
      await expectFocusedVisible(t, find.byType(TextField).at(0), small);
      await expectFocusedVisible(t, find.byType(TextField).at(1), small);
    });
  }

  testWidgets('normal size keeps the pinned header (illustration visible)',
      (t) async {
    await pump(t, signUp(),
        locale: const Locale('en'),
        size: const Size(390, 844),
        scale: 1.0,
        keyboardHeight: 0);
    expect(find.byType(Image), findsWidgets);
    expect(find.byType(CustomScrollView), findsNothing);
    // The header is not part of the form scroll: scrolling the form leaves the
    // back button where it is.
    final back = find.byIcon(Icons.arrow_back_rounded);
    final before = t.getTopLeft(back);
    await t.drag(
        find.byType(SingleChildScrollView).first, const Offset(0, -300));
    await t.pump();
    expect(t.getTopLeft(back), before);
    expect(t.takeException(), isNull);
  });

  testWidgets('compact size: the back button scrolls away with the form',
      (t) async {
    await pump(t, signUp(),
        locale: const Locale('en'),
        size: const Size(320, 569),
        scale: 2.0,
        keyboardHeight: 0);
    final back = find.byIcon(Icons.arrow_back_rounded);
    final before = t.getTopLeft(back);
    await t.drag(
        find.byType(SingleChildScrollView).first, const Offset(0, -300));
    await t.pump();
    expect(t.getTopLeft(back).dy, lessThan(before.dy));
    expect(t.takeException(), isNull);
  });
}
