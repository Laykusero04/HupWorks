import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/core/notification_navigation.dart';
import 'package:freelancer/core/notifications/notification_payload.dart';
import 'package:freelancer/data/models/notification_model.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/router/route_names.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// T-0230: an "hours submitted" notification must open the contract page for
/// both roles (that is where Accept/Decline live). Attendance notifications
/// keep their old target (client: job post, seller: contract).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    final mock = MockClient((request) async {
      if (request.url.path.endsWith('/orders')) {
        return http.Response(
          '[{"id":"ord-1","job_offers":{"job_post_id":"post-9"}}]',
          200,
          request: request,
          headers: {
            'content-type': 'application/json',
            'content-range': '0-0/1',
          },
        );
      }
      return http.Response('{}', 404,
          headers: {'content-type': 'application/json'});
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

  AppNotification n(String type, String ref) => AppNotification(
        id: 'n1',
        userId: 'u',
        title: 't',
        body: 'b',
        type: type,
        referenceId: ref,
        read: false,
        createdAt: DateTime(2026, 12, 17),
      );

  Future<List<String>> run(
    WidgetTester t,
    NotificationUserRole role,
    AppNotification notification,
  ) async {
    final visited = <String>[];
    BuildContext? ctx;
    Widget page(String name) => Scaffold(body: Text(name));
    final router = GoRouter(routes: [
      GoRoute(
          path: '/',
          builder: (c, s) => Builder(builder: (c2) {
                ctx = c2;
                return page('home');
              })),
      GoRoute(
          path: AppRoutes.clientOrderDetails,
          builder: (c, s) {
            visited.add('client-order:${s.pathParameters['id']}');
            return page('co');
          }),
      GoRoute(
          path: AppRoutes.sellerOrderDetails,
          builder: (c, s) {
            visited.add('seller-order:${s.pathParameters['id']}');
            return page('so');
          }),
      GoRoute(
          path: AppRoutes.clientJobDetails,
          builder: (c, s) {
            visited.add('client-job:${s.pathParameters['id']}');
            return page('cj');
          }),
    ]);
    await t.pumpWidget(MaterialApp.router(
      routerConfig: router,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
    ));
    await t.pumpAndSettle();
    await t.runAsync(() => NotificationNavigation.open(ctx!,
        role: role, notification: notification));
    await t.pumpAndSettle();
    return visited;
  }

  testWidgets('client + hour_report opens the contract, not the job post',
      (t) async {
    expect(await run(t, NotificationUserRole.client, n('hour_report', 'ord-1')),
        ['client-order:ord-1']);
  });

  testWidgets('seller + hour_report opens the contract', (t) async {
    expect(await run(t, NotificationUserRole.seller, n('hour_report', 'ord-1')),
        ['seller-order:ord-1']);
  });

  testWidgets('client + attendance still opens the job post', (t) async {
    expect(await run(t, NotificationUserRole.client, n('attendance', 'ord-1')),
        ['client-job:post-9']);
  });

  testWidgets('seller + attendance still opens the contract', (t) async {
    expect(await run(t, NotificationUserRole.seller, n('attendance', 'ord-1')),
        ['seller-order:ord-1']);
  });

  testWidgets('push payload path reaches the same contract route', (t) async {
    final payload = NotificationPayload.decode(
        const NotificationPayload(
                id: 'n1',
                title: 't',
                type: 'hour_report',
                referenceId: 'ord-1')
            .encode())!;
    final notification = payload.toAppNotification(userId: 'u');
    expect(await run(t, NotificationUserRole.client, notification),
        ['client-order:ord-1']);
  });
}
