import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/core/locale/locale_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// T-0233: fresh installs follow the phone language; a saved choice always
/// wins; existing users who never chose stay English.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<String?> saved() async =>
      (await SharedPreferences.getInstance()).getString('app_locale_code');

  Future<LocaleController> create(
    List<Locale> device, [
    Map<String, Object> prefs = const {},
  ]) async {
    SharedPreferences.setMockInitialValues(Map.of(prefs));
    return LocaleController.create(deviceLocales: device);
  }

  test('fresh install on a Dutch phone: Dutch, and it is saved', () async {
    final c = await create([const Locale('nl', 'NL')]);
    expect(c.locale, const Locale('nl'));
    expect(await saved(), 'nl');
  });

  test('Belgian Dutch counts as Dutch', () async {
    final c = await create([const Locale('nl', 'BE')]);
    expect(c.locale, const Locale('nl'));
  });

  test('first supported language in the phone list wins', () async {
    final c = await create([const Locale('de'), const Locale('nl')]);
    expect(c.locale, const Locale('nl'));
    final c2 = await create([const Locale('fr'), const Locale('en', 'GB'), const Locale('nl')]);
    expect(c2.locale, const Locale('en'));
  });

  test('fresh install on an unsupported language: English, saved', () async {
    final c = await create([const Locale('fr')]);
    expect(c.locale, const Locale('en'));
    expect(await saved(), 'en');
  });

  test('no phone languages at all: English', () async {
    final c = await create(const []);
    expect(c.locale, const Locale('en'));
  });

  test('a saved choice wins over the phone language', () async {
    final c = await create([const Locale('nl')], {'app_locale_code': 'en'});
    expect(c.locale, const Locale('en'));
    final d = await create([const Locale('en')], {'app_locale_code': 'nl'});
    expect(d.locale, const Locale('nl'));
  });

  test('existing user who never chose stays English and nothing is written',
      () async {
    final c = await create([const Locale('nl')], {'has_seen_onboarding': true});
    expect(c.locale, const Locale('en'));
    expect(await saved(), isNull);
  });

  test('signed-in user with no onboarding flag and no saved language stays English',
      () async {
    SharedPreferences.setMockInitialValues({});
    final c = await LocaleController.create(
        deviceLocales: [const Locale('nl')], hasExistingSession: true);
    expect(c.locale, const Locale('en'));
    expect(await saved(), isNull);
    // Same phone, signed out and fresh: Dutch.
    SharedPreferences.setMockInitialValues({});
    final fresh = await LocaleController.create(
        deviceLocales: [const Locale('nl')], hasExistingSession: false);
    expect(fresh.locale, const Locale('nl'));
  });

  test('choosing English on a Dutch phone survives a restart', () async {
    final c = await create([const Locale('nl')]);
    expect(c.locale, const Locale('nl'));
    await c.setLocale(const Locale('en'));
    expect(await saved(), 'en');
    final again = await LocaleController.create(deviceLocales: [const Locale('nl')]);
    expect(again.locale, const Locale('en'));
  });

  test('tapping the language that is already shown records it as a choice',
      () async {
    // Existing user on English (nothing saved), taps English in Settings.
    final c = await create([const Locale('nl')], {'has_seen_onboarding': true});
    expect(await saved(), isNull);
    await c.setLocale(const Locale('en'));
    expect(await saved(), 'en');
  });

  test('tapping the detected language saves it', () async {
    final c = await create([const Locale('nl')]);
    await c.setLocale(const Locale('nl'));
    expect(await saved(), 'nl');
    expect(c.isSelected(const Locale('nl')), isTrue);
  });

  test('an unsupported language is ignored by setLocale', () async {
    final c = await create([const Locale('en')]);
    await c.setLocale(const Locale('fr'));
    expect(c.locale, const Locale('en'));
  });
}
