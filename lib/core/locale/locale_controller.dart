import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/material.dart';
import 'package:freelancer/core/onboarding/onboarding_prefs.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Persists and notifies app UI locale changes.
class LocaleController extends ChangeNotifier {
  LocaleController._();

  static const _prefsKey = 'app_locale_code';

  /// Locales with ARB translations. Default is English (`en`).
  static const supportedLocales = <Locale>[
    Locale('en'),
    Locale('nl'),
    // Locale('bn'), // temporarily disabled
  ];

  static const Locale defaultLocale = Locale('en');

  /// Native labels for first-run language pickers (always shown in each language).
  static const languageOptionEntries = <({Locale locale, String nativeLabel})>[
    (locale: Locale('en'), nativeLabel: 'English'),
    (locale: Locale('nl'), nativeLabel: 'Nederlands'),
    // (locale: Locale('bn'), nativeLabel: 'বাংলা'), // temporarily disabled
  ];

  Locale _locale = defaultLocale;

  Locale get locale => _locale;

  /// [deviceLocales] defaults to the phone's language list (tests pass their
  /// own). Startup must never fail because of the language lookup.
  ///
  /// [hasExistingSession] says whether someone is already signed in (a user
  /// from before the onboarding flag existed has no flag and no saved
  /// language, but is not a fresh install). Defaults to the live Supabase
  /// session; tests inject it.
  static Future<LocaleController> create({
    List<Locale>? deviceLocales,
    bool? hasExistingSession,
  }) async {
    final controller = LocaleController._();
    try {
      await controller._load(
        deviceLocales ?? PlatformDispatcher.instance.locales,
        hasExistingSession: hasExistingSession ?? _liveSession(),
      );
    } catch (_) {
      // Keep the English default.
    }
    controller._syncIntlLocale();
    return controller;
  }

  /// 1. A saved choice always wins. 2. No choice but onboarding already seen
  /// (existing user who never picked), or already signed in: stay English, write nothing. 3. Fresh
  /// install: follow the phone (first of its languages that we support, else
  /// English) and save it, so a skipped onboarding stays that language.
  static bool _liveSession() {
    try {
      return Supabase.instance.client.auth.currentSession != null;
    } catch (_) {
      return false; // Supabase not initialised (tests)
    }
  }

  Future<void> _load(List<Locale> deviceLocales,
      {required bool hasExistingSession}) async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_prefsKey);
    if (code != null && code.isNotEmpty) {
      for (final locale in supportedLocales) {
        if (locale.languageCode == code) {
          _locale = locale;
          return;
        }
      }
      return;
    }
    if ((prefs.getBool(OnboardingPrefs.prefsKey) ?? false) ||
        hasExistingSession) {
      return;
    }

    var detected = defaultLocale;
    for (final device in deviceLocales) {
      final match = supportedLocales
          .where((l) => l.languageCode == device.languageCode)
          .toList();
      if (match.isNotEmpty) {
        detected = match.first;
        break;
      }
    }
    _locale = detected;
    await prefs.setString(_prefsKey, _locale.languageCode);
  }

  void _syncIntlLocale() {
    Intl.defaultLocale = _locale.toString();
  }

  Future<void> setLocale(Locale locale) async {
    final supported =
        supportedLocales.any((l) => l.languageCode == locale.languageCode);
    if (!supported) return;
    final changed = _locale.languageCode != locale.languageCode;
    if (changed) {
      _locale = Locale(locale.languageCode);
      _syncIntlLocale();
      notifyListeners();
    }
    // Always record the choice, even when it is the language already shown
    // (it may only have been detected from the phone).
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, _locale.languageCode);
  }

  bool isSelected(Locale locale) => _locale.languageCode == locale.languageCode;

  /// Localized label for the active (or given) locale code.
  static String displayName(AppLocalizations l10n, String languageCode) {
    switch (languageCode) {
      case 'nl':
        return l10n.languageDutch;
      case 'bn':
        return l10n.languageBengali;
      case 'en':
      default:
        return l10n.languageEnglish;
    }
  }
}
