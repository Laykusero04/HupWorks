import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:freelancer/core/notifications/notification_payload.dart';
import 'package:freelancer/core/notifications/notification_text.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/services/invoice_service.dart';
import 'package:intl/intl.dart';
import 'package:freelancer/core/notifications/push_notification_prefs.dart';
import 'package:freelancer/core/utils/app_logger.dart';
import 'package:freelancer/data/models/notification_model.dart';

typedef NotificationTapHandler = void Function(NotificationPayload payload);

class LocalNotificationService {
  LocalNotificationService._();

  static final LocalNotificationService instance = LocalNotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;
  bool _attempted = false;
  NotificationTapHandler? _onTap;

  bool get isAvailable => _initialized;

  static const _androidChannel = AndroidNotificationChannel(
    'hupworks_notifications',
    'HupWorks notifications',
    description: 'Orders, messages, and activity updates',
    importance: Importance.high,
  );

  static bool get _targetsMobile {
    if (kIsWeb) return false;
    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;
  }

  Future<void> initialize({NotificationTapHandler? onTap}) async {
    if (_initialized || _attempted) return;
    _attempted = true;
    _onTap = onTap;

    if (!_targetsMobile) {
      AppLogger.warn(
        'LocalNotificationService',
        'Skipped on this platform. Tray notifications need Android/iOS. '
            'In-app banners still work.',
      );
      return;
    }

    try {
      const androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      const darwinSettings = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );

      final ok = await _plugin.initialize(
        settings: const InitializationSettings(
          android: androidSettings,
          iOS: darwinSettings,
          macOS: darwinSettings,
        ),
        onDidReceiveNotificationResponse: _onNotificationResponse,
        onDidReceiveBackgroundNotificationResponse:
            _onBackgroundNotificationResponse,
      );

      if (ok != true) {
        AppLogger.error('LocalNotificationService.initialize',
            'Plugin returned false', null);
        return;
      }

      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      await android?.createNotificationChannel(_androidChannel);

      _initialized = true;

      if (await PushNotificationPrefs.isEnabled()) {
        await requestPermissions();
      }
    } on MissingPluginException catch (e, st) {
      AppLogger.error(
        'LocalNotificationService.initialize',
        '$e — Stop the app completely, then run: flutter run -d <android|ios device>',
        st,
      );
    } catch (e, st) {
      AppLogger.error('LocalNotificationService.initialize', e, st);
    }
  }

  Future<bool> requestPermissions() async {
    if (!_targetsMobile) return false;
    if (!_initialized) await initialize(onTap: _onTap);

    try {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      if (defaultTargetPlatform == TargetPlatform.android) {
        final granted = await android?.requestNotificationsPermission();
        return granted ?? false;
      }

      final ios = _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      final result =
          await ios?.requestPermissions(alert: true, badge: true, sound: true);
      return result ?? false;
    } catch (e, st) {
      AppLogger.error('LocalNotificationService.requestPermissions', e, st);
      return false;
    }
  }

  Future<void> cancelAll() async {
    if (!_initialized) return;
    try {
      await _plugin.cancelAll();
    } catch (e, st) {
      AppLogger.error('LocalNotificationService.cancelAll', e, st);
    }
  }

  void _onNotificationResponse(NotificationResponse response) {
    final payload = NotificationPayload.decode(response.payload);
    if (payload != null) {
      _onTap?.call(payload);
    }
  }

  @pragma('vm:entry-point')
  static void _onBackgroundNotificationResponse(NotificationResponse response) {
    // Tap is handled when the app resumes via onDidReceiveNotificationResponse.
  }

  Future<void> show(AppNotification notification) async {
    if (!_initialized) return;
    if (!await PushNotificationPrefs.isEnabled()) return;

    // Invoice notifications: generic localised text only (no name, number or
    // amount on the lock screen). The tap payload carries the same text.
    if (InvoiceService.isInvoiceNotificationType(notification.type)) {
      final lang =
          (Intl.defaultLocale ?? '').startsWith('nl') ? 'nl' : 'en';
      final g = genericInvoiceNotificationText(
          lookupAppLocalizations(Locale(lang)), notification.type);
      if (g != null) {
        notification = AppNotification(
          id: notification.id,
          userId: notification.userId,
          title: g.title,
          body: g.body,
          type: notification.type,
          referenceId: notification.referenceId,
          read: notification.read,
          createdAt: notification.createdAt,
        );
      }
    }

    final payload = NotificationPayload.fromNotification(notification);
    final id = notification.id.hashCode & 0x7fffffff;

    const androidDetails = AndroidNotificationDetails(
      'hupworks_notifications',
      'HupWorks notifications',
      channelDescription: 'Orders, messages, and activity updates',
      importance: Importance.high,
      priority: Priority.high,
    );
    const darwinDetails = DarwinNotificationDetails();
    const details = NotificationDetails(
      android: androidDetails,
      iOS: darwinDetails,
      macOS: darwinDetails,
    );

    try {
      await _plugin.show(
        id: id,
        title: notification.title,
        body: notification.body ?? '',
        notificationDetails: details,
        payload: payload.encode(),
      );
    } on MissingPluginException catch (e, st) {
      _initialized = false;
      AppLogger.error('LocalNotificationService.show', e, st);
    } catch (e, st) {
      AppLogger.error('LocalNotificationService.show', e, st);
    }
  }
}
