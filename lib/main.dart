import 'package:freelancer/core/invoice/invoice_font_license.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:freelancer/core/auth/secure_session_storage.dart';
import 'package:freelancer/core/locale/locale_controller.dart';
import 'package:freelancer/core/notifications/push_notification_prefs.dart';
import 'package:freelancer/core/onboarding/onboarding_prefs.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:freelancer/app.dart';
import 'package:freelancer/core/notifications/notification_tap_handler.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  registerInvoiceFontLicense();
  await dotenv.load(fileName: ".env");

  final supabaseUrl = dotenv.env['SUPABASE_URL']!;
  await Supabase.initialize(
    url: supabaseUrl,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
    authOptions: FlutterAuthClientOptions(
      localStorage: SecureSessionStorage(
        persistSessionKey: supabaseSessionStorageKey(supabaseUrl),
      ),
      pkceAsyncStorage: SecurePkceStorage(),
    ),
  );

  await PushNotificationPrefs.load();
  await initLocalNotifications();
  await OnboardingPrefs.load();

  final localeController = await LocaleController.create();
  runApp(HupWorksApp(localeController: localeController));
}
