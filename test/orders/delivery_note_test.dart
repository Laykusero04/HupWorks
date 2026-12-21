import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/core/utils/contract_text.dart';
import 'package:freelancer/data/models/order_delivery_model.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/seller%20screen/orders/seller_deliver_order.dart';
import 'package:freelancer/screen/widgets/order_delivery_panel.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// T-0230: the delivery note is optional. Empty sends "Work finished." (the
/// database refuses an empty message); the other side sees it in their
/// language; a typed note is sent and shown unchanged.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final rpcBodies = <Map<String, dynamic>>[];

  setUpAll(() async {
    GoogleFonts.config.allowRuntimeFetching = false;
    SharedPreferences.setMockInitialValues({
      'guide_seen_u-1_seller_seller_deliver_work_v1': true,
      'guide_hint_u-1_seller': true,
    });
    final mock = MockClient((request) async {
      const json = {'content-type': 'application/json'};
      if (request.url.path.endsWith('/token')) {
        return http.Response(
            jsonEncode({
              'access_token': 'a.b.c',
              'token_type': 'bearer',
              'expires_in': 3600,
              'refresh_token': 'r',
              'user': {
                'id': 'u-1',
                'aud': 'authenticated',
                'email': 'qa@example.invalid',
                'app_metadata': {},
                'user_metadata': {},
                'created_at': '2026-01-01T00:00:00Z',
              },
            }),
            200,
            request: request,
            headers: json);
      }
      if (request.url.path.endsWith('/rpc/deliver_order')) {
        rpcBodies.add(jsonDecode(request.body) as Map<String, dynamic>);
        return http.Response('null', 200, request: request, headers: json);
      }
      return http.Response('[]', 200, request: request, headers: json);
    });
    await Supabase.initialize(
      url: 'https://qa-test.invalid',
      anonKey: 'qa-test-anon-key',
      httpClient: mock,
      debug: false,
      authOptions: const FlutterAuthClientOptions(
        localStorage: EmptyLocalStorage(),
        detectSessionInUri: false,
      ),
    );
  });

  final en = lookupAppLocalizations(const Locale('en'));
  final nl = lookupAppLocalizations(const Locale('nl'));

  group('ContractText', () {
    test('default delivery text is localised for display', () {
      expect(ContractText.localizeLegacy(en, kDeliveryDefaultMessage),
          'Work finished.');
      expect(ContractText.localizeLegacy(nl, kDeliveryDefaultMessage),
          'Werk afgerond.');
      expect(ContractText.localizeLegacy(nl, ' work finished. '),
          'Werk afgerond.');
    });
    test('a typed note is shown unchanged', () {
      expect(ContractText.localizeLegacy(nl, 'Painted the fence'),
          'Painted the fence');
    });

    test('deadlineRemaining follows the visibility rule', () {
      final now = DateTime.utc(2026, 12, 17, 12);
      Duration? r(String status, Object? deadline) => ContractText
          .deadlineRemaining({'status': status, 'delivery_deadline': deadline},
              now: now);
      expect(r('active', '2026-12-31T19:00:00Z'),
          const Duration(days: 14, hours: 7));
      expect(r('pending', '2026-12-17T10:00:00Z'), Duration.zero);
      expect(r('active', null), isNull);
      expect(r('active', 'not a date'), isNull);
      for (final s in [
        'completed',
        'cancelled',
        'cancellation_requested',
        'delivered'
      ]) {
        expect(r(s, '2026-12-31T19:00:00Z'), isNull, reason: s);
      }
      expect(ContractText.deadlineRemaining(null), isNull);
    });

    test('shift contracts never show a deadline or Overdue', () {
      final now = DateTime.utc(2026, 12, 17, 12);
      // Past "hire time + delivery days" deadline, but it is a shift job.
      for (final shift in [
        {'work_date': '2026-12-20', 'shift_start': '09:00:00', 'shift_end': '17:00:00'},
        {'shift_start': '09:00:00', 'shift_end': '17:00:00'},
        {'work_date': '2026-12-20'},
      ]) {
        final order = {
          'status': 'active',
          'delivery_deadline': '2026-12-10T10:00:00Z',
          ...shift,
        };
        expect(ContractText.isShiftContract(order), isTrue);
        expect(ContractText.deadlineRemaining(order, now: now), isNull);
        expect(ContractText.deliveryDeadlineRaw(order), isNull);
      }
      // Shift snapshot only on the nested job post.
      final nested = {
        'status': 'active',
        'delivery_deadline': '2026-12-10T10:00:00Z',
        'job_offers': {
          'job_posts': {'work_date': '2026-12-20', 'shift_start': '09:00'},
        },
      };
      expect(ContractText.deadlineRemaining(nested, now: now), isNull);
    });

    test('null order snapshot + job post shift date counts as a shift contract',
        () {
      final order = {
        'status': 'active',
        'work_date': null,
        'shift_start': null,
        'shift_end': null,
        'delivery_deadline': '2026-12-10T10:00:00Z',
        'job_offers': {
          'job_posts': {
            'work_date': '2026-12-20',
            'shift_start': null,
            'shift_end': null
          },
        },
      };
      expect(ContractText.isShiftContract(order), isTrue);
      expect(ContractText.deliveryDeadlineRaw(order), isNull);
    });

    test('a real delivery-date job still shows its deadline and Overdue', () {
      final now = DateTime.utc(2026, 12, 17, 12);
      final open = {'status': 'active', 'delivery_deadline': '2026-12-31T19:00:00Z'};
      expect(ContractText.isShiftContract(open), isFalse);
      expect(ContractText.deliveryDeadlineRaw(open), '2026-12-31T19:00:00Z');
      expect(ContractText.deadlineRemaining(open, now: now),
          const Duration(days: 14, hours: 7));
      final late = {'status': 'active', 'delivery_deadline': '2026-12-10T10:00:00Z'};
      expect(ContractText.deadlineRemaining(late, now: now), Duration.zero);
      expect(
          ContractText.deadlineRemaining({'status': 'active'}, now: now), isNull);
    });
  });

  group('delivery panel', () {
    Widget panel(Locale l, String message) => MaterialApp(
          locale: l,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Scaffold(
            body: OrderDeliveryPanel(
              title: 'Delivery',
              deliveries: [
                OrderDelivery(
                  id: 'd1',
                  orderId: 'o1',
                  message: message,
                  deliveredAt: DateTime(2026, 12, 17),
                ),
              ],
            ),
          ),
        );

    testWidgets('employer sees the default note in Dutch', (t) async {
      await t.pumpWidget(panel(const Locale('nl'), 'Work finished.'));
      expect(find.text('Werk afgerond.'), findsOneWidget);
      expect(find.text('Work finished.'), findsNothing);
    });
    testWidgets('typed note is unchanged in Dutch', (t) async {
      await t.pumpWidget(panel(const Locale('nl'), 'Done, see photos'));
      expect(find.text('Done, see photos'), findsOneWidget);
    });
  });

  group('deliver screen', () {
    Future<void> open(WidgetTester t) async {
      await t.runAsync(() => Supabase.instance.client.auth
          .signInWithPassword(email: 'qa@example.invalid', password: 'x'));
      rpcBodies.clear();
      await t.pumpWidget(MaterialApp(
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Builder(
          builder: (c) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(c).push(MaterialPageRoute<void>(
                  builder: (_) => const SellerDeliverOrder(orderId: 'o-1'))),
              child: const Text('go'),
            ),
          ),
        ),
      ));
      await t.tap(find.text('go'));
      await t.pumpAndSettle();
    }

    testWidgets('warm-up (google_fonts cannot load Jost in tests)', (t) async {
      await open(t);
      t.takeException();
    });

    testWidgets('empty note sends the default text', (t) async {
      await open(t);
      expect(find.text('Delivery note (optional)'), findsOneWidget);
      await t.tap(find.text('Send'));
      await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 200)));
      await t.pump();
      expect(rpcBodies, hasLength(1));
      expect(rpcBodies.single['p_message'], 'Work finished.');
    });

    testWidgets('typed note is sent as typed', (t) async {
      await open(t);
      await t.enterText(find.byType(TextFormField).last, '  All done  ');
      await t.tap(find.text('Send'));
      await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 200)));
      await t.pump();
      expect(rpcBodies.single['p_message'], 'All done');
    });
  });
}
