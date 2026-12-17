import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/core/notification_navigation.dart';
import 'package:freelancer/core/notifications/notification_text.dart';
import 'package:freelancer/data/models/notification_model.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/router/route_names.dart';
import 'package:freelancer/services/invoice_service.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';

AppNotification n(String type, String title, String body, [String ref = 'inv-1']) =>
    AppNotification(
      id: 'n1',
      userId: 'u',
      title: title,
      body: body,
      type: type,
      referenceId: ref,
      read: false,
      createdAt: DateTime(2026, 12, 5),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final nl = lookupAppLocalizations(const Locale('nl'));
  final en = lookupAppLocalizations(const Locale('en'));

  group('server text is localised from the type', () {
    final invoice = n('invoice', 'New invoice',
        'Jan Jansen sent you invoice 2026-0001 of EUR 1234.50.');
    final paid = n('invoice_paid', 'Invoice marked as paid',
        'Invoice 2026-0001 was marked as paid by the freelancer (payment happens outside the app).');
    final notice = n('invoice_paid_notice', 'Employer says they paid',
        'Acme BV says invoice 2026-0001 is paid. Check your bank and mark it as paid.');
    final credit = n('credit_note', 'Credit note',
        'Invoice 2026-0001 was cancelled. Credit note 2026-0002 of EUR 175.45.');

    test('NL titles', () {
      expect(localizedNotificationTitle(nl, invoice), 'Nieuwe factuur');
      expect(localizedNotificationTitle(nl, paid), 'Factuur als betaald gemarkeerd');
      expect(localizedNotificationTitle(nl, notice),
          'Werkgever zegt te hebben betaald');
      expect(localizedNotificationTitle(nl, credit), 'Creditnota');
    });

    test('NL bodies keep name, number and re-format the amount', () {
      expect(localizedNotificationBody(nl, invoice)!.replaceAll(' ', ' '),
          'Jan Jansen heeft je factuur 2026-0001 van € 1.234,50 gestuurd.');
      expect(localizedNotificationBody(nl, paid),
          contains('Factuur 2026-0001 is door de freelancer'));
      expect(localizedNotificationBody(nl, notice),
          'Acme BV zegt dat factuur 2026-0001 is betaald. Controleer je bank en markeer hem als betaald.');
      expect(
          localizedNotificationBody(nl, credit)!.replaceAll(' ', ' '),
          'Factuur 2026-0001 is geannuleerd. Creditnota 2026-0002 van € 175,45.');
    });

    test('generic 0065 body is localised for every invoice type', () {
      for (final t in ['invoice', 'invoice_paid', 'invoice_paid_notice', 'credit_note']) {
        final g = n(t, 'x', 'Open HupWorks to view it.');
        expect(localizedNotificationBody(nl, g), 'Open HupWorks om te bekijken.');
        expect(localizedNotificationBody(en, g), 'Open HupWorks to view it.');
      }
    });

    test('EN keeps readable text', () {
      expect(localizedNotificationTitle(en, invoice), 'New invoice');
      expect(localizedNotificationBody(en, invoice),
          'Jan Jansen sent you invoice 2026-0001 of €1,234.50.');
    });

    test('an unknown body or another type is returned unchanged', () {
      final odd = n('invoice', 'x', 'Something new from the server');
      expect(localizedNotificationBody(nl, odd), 'Something new from the server');
      final other = n('order', 'Order started', 'Body');
      expect(localizedNotificationTitle(nl, other), 'Order started');
      expect(localizedNotificationBody(nl, other), 'Body');
    });

    test('type set used for refetching and routing', () {
      for (final t in ['invoice', 'invoice_paid', 'invoice_paid_notice', 'credit_note']) {
        expect(InvoiceService.isInvoiceNotificationType(t), isTrue);
      }
      expect(InvoiceService.isInvoiceNotificationType('message'), isFalse);
      expect(InvoiceService.isInvoiceNotificationType(null), isFalse);
    });
  });

  group('notification routing', () {
    Future<List<String>> run(WidgetTester t, NotificationUserRole role,
        String type, {int bumps = 0}) async {
      final visited = <String>[];
      BuildContext? ctx;
      final router = GoRouter(routes: [
        GoRoute(
            path: '/',
            builder: (c, s) => Builder(builder: (c2) {
                  ctx = c2;
                  return const Scaffold(body: Text('home'));
                })),
        GoRoute(
            path: AppRoutes.sellerInvoice,
            builder: (c, s) {
              visited.add('seller:${s.pathParameters['id']}');
              return const Scaffold(body: Text('seller invoice'));
            }),
        GoRoute(
            path: AppRoutes.clientInvoice,
            builder: (c, s) {
              visited.add('client:${s.pathParameters['id']}');
              return const Scaffold(body: Text('client invoice'));
            }),
      ]);
      await t.pumpWidget(MaterialApp.router(
        routerConfig: router,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
      ));
      await t.pumpAndSettle();
      final before = InvoiceService.changes.value;
      await NotificationNavigation.open(ctx!,
          role: role, notification: n(type, 't', 'b', 'abc'));
      await t.pumpAndSettle();
      expect(InvoiceService.changes.value, before + 1,
          reason: 'opening refetches the invoice views');
      return visited;
    }

    for (final type in ['invoice', 'invoice_paid', 'invoice_paid_notice', 'credit_note']) {
      testWidgets('$type opens the seller invoice for a seller', (t) async {
        expect(await run(t, NotificationUserRole.seller, type), ['seller:abc']);
      });
      testWidgets('$type opens the employer invoice for a client', (t) async {
        expect(await run(t, NotificationUserRole.client, type), ['client:abc']);
      });
    }
  });

  setUpAll(() async {
    await initializeDateFormatting('nl');
    await initializeDateFormatting('en');
  });
}
