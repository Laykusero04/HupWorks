import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/client%20screen/client%20review/client_review.dart';
import 'package:freelancer/screen/seller%20screen/orders/seller_order_review.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// T-0230: the review screens are skippable and a successful review ends in a
/// snackbar (not a dialog) that is still visible after the screen closes.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final requests = <String>[];

  setUpAll(() async {
    GoogleFonts.config.allowRuntimeFetching = false;
    SharedPreferences.setMockInitialValues({});
    final mock = MockClient((request) async {
      requests.add('${request.method} ${request.url.path}');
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
      if (request.url.path.endsWith('/reviews') && request.method == 'POST') {
        return http.Response('{"id":"r-1"}', 201,
            request: request, headers: json);
      }
      return http.Response('[]', 200, request: request, headers: {
        ...json,
        'content-range': '*/0',
      });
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

  Future<void> signIn(WidgetTester t) async {
    if (Supabase.instance.client.auth.currentUser != null) return;
    await t.runAsync(() => Supabase.instance.client.auth
        .signInWithPassword(email: 'qa@example.invalid', password: 'x'));
  }

  /// Home page that opens [review] on a button tap, like the contract page.
  Widget app(Widget review,
      {Locale locale = const Locale('en'), double scale = 1.0}) {
    return MaterialApp(
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: TextButton(
              onPressed: () => Navigator.of(context)
                  .push(MaterialPageRoute<void>(builder: (_) => review)),
              child: const Text('open review'),
            ),
          ),
        ),
      ),
    );
  }

  final clientReview = ClientOrderReview(
      orderId: 'o-1', sellerId: 's-1', sellerName: 'Sam');
  final sellerReview = SellerOrderReview(
      orderId: 'o-1', clientId: 'c-1', clientName: 'Chris');

  for (final entry in {'client': clientReview, 'seller': sellerReview}.entries) {
    testWidgets('${entry.key}: Skip closes without saving', (t) async {
      await signIn(t);
      requests.clear();
      await t.pumpWidget(app(entry.value));
      await t.tap(find.text('open review'));
      await t.pumpAndSettle();
      expect(find.text('Skip'), findsOneWidget);
      await t.tap(find.text('Skip'));
      await t.pumpAndSettle();
      expect(find.text('open review'), findsOneWidget);
      expect(requests.where((r) => r.contains('/reviews')), isEmpty);
    });

    testWidgets('${entry.key}: publish shows a snackbar after closing, no dialog',
        (t) async {
      await signIn(t);
      await t.pumpWidget(app(entry.value));
      await t.tap(find.text('open review'));
      await t.pumpAndSettle();
      await t.tap(find.byIcon(Icons.star_outline_rounded).at(4));
      await t.pump();
      await t.tap(find.text('Publish review'));
      await t.runAsync(() => Future<void>.delayed(
          const Duration(milliseconds: 200)));
      await t.pump();
      await t.pump(const Duration(milliseconds: 600));
      expect(find.byType(Dialog), findsNothing);
      expect(find.byType(AlertDialog), findsNothing);
      // The review screen is gone and the snackbar is still on screen.
      expect(find.text('open review'), findsOneWidget);
      expect(find.text('Thanks! Your review is published.'), findsOneWidget);
    });
  }

  testWidgets('Skip is readable at NL 2.0x on 320dp width', (t) async {
    await signIn(t);
    t.view.physicalSize = const Size(320, 568);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(
        app(clientReview, locale: const Locale('nl'), scale: 2.0));
    await t.tap(find.text('open review'));
    await t.pumpAndSettle();
    expect(find.text('Overslaan'), findsOneWidget);
    expect(find.text('Overslaan').evaluate().single.size!.height,
        greaterThan(30)); // laid out at 2.0x, not clipped to nothing
    expect(t.takeException(), isNull);
  });

  testWidgets('thank-you snackbar does not cover Publish review (F7)', (t) async {
    await signIn(t);
    await t.pumpWidget(app(clientReview));
    ScaffoldMessenger.of(t.element(find.text('open review'))).showSnackBar(
        completionThanksSnackBar('Job marked complete. Thank you!'));
    await t.pump();
    await t.tap(find.text('open review'));
    await t.pumpAndSettle(const Duration(milliseconds: 100));
    final snack = find.text('Job marked complete. Thank you!');
    expect(snack, findsOneWidget, reason: 'still noticeable');
    expect(t.getRect(find.byType(SnackBar)).bottom,
        lessThanOrEqualTo(t.getRect(find.text('Publish review')).top));
  });

  test('completing a contract no longer asks "Leave a review?" first', () {
    final src = File(
            'lib/screen/client screen/client orders/client_order_details.dart')
        .readAsStringSync();
    expect(src.contains('leaveReviewTitle'), isFalse);
    expect(src.contains('leaveReviewBody'), isFalse);
  });
}
