import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/core/constants/colors.dart';
import 'package:freelancer/data/models/seller_invoice_details.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_details_screen.dart';
import 'package:freelancer/screen/widgets/invoice/payment_notice_banner.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../support/pd_harness.dart';

const _full = SellerInvoiceDetails(
  legalName: 'Jan Jansen',
  addressLine1: 'Dorpsstraat 1',
  postalCode: '1234 AB',
  city: 'Utrecht',
  kvkNumber: '12345678',
  vatId: 'NL123456789B01',
  iban: 'NL91ABNA0417164300',
);

Future<void> _pump(
  WidgetTester t, {
  Locale locale = const Locale('en'),
  double scale = 1.0,
  Size size = const Size(375, 667),
  InvoiceDetailsLoader? loader,
  InvoiceDetailsSaver? saver,
  VoidCallback? onSaved,
}) async {
  pdIgnoreFontErrors();
  t.view.physicalSize = size;
  t.view.devicePixelRatio = 1.0;
  addTearDown(t.view.reset);
  await t.pumpWidget(MaterialApp(
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    builder: (c, w) => MediaQuery(
      data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale)),
      child: w!,
    ),
    home: InvoiceDetailsScreen(
      loader: loader ?? () async => null,
      saver: saver ?? (_) async {},
      onSaved: onSaved ?? () {},
    ),
  ));
  await t.pumpAndSettle();
}

Finder _field(String label) => find.widgetWithText(TextField, label);

Future<void> _scrollThrough(WidgetTester t) async {
  final scroll = find.byType(SingleChildScrollView).first;
  for (var i = 0; i < 12; i++) {
    await t.drag(scroll, const Offset(0, -300));
    await t.pump();
  }
}

void main() {
  setUpAll(pdSetUp);

  group('no overflow (NL, 2.0x, 320 wide)', () {
    testWidgets('NL form, empty', (t) async {
      await _pump(t,
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      expect(find.text('Factuurgegevens'), findsOneWidget);
      await _scrollThrough(t);
      expect(t.takeException(), isNull);
    });

    testWidgets('NL form with errors shown', (t) async {
      await _pump(t,
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      await t.tap(find.text('Opslaan'));
      await t.pumpAndSettle();
      await _scrollThrough(t);
      expect(t.takeException(), isNull);
    });

    testWidgets('NL KOR with prefilled data and long values', (t) async {
      await _pump(
        t,
        locale: const Locale('nl'),
        scale: 2.0,
        size: const Size(320, 568),
        loader: () async => _full.copyWith(
          taxRegime: TaxRegime.nlKor,
          legalName: 'Jan van der Berg-Oosterhuis Administratie en Advies B.V.',
          addressLine1: 'Burgemeester Reigerstraat 123 bis, achterhuis',
        ),
      );
      await _scrollThrough(t);
      expect(t.takeException(), isNull);
    });

    testWidgets('simple non-NL form', (t) async {
      await _pump(t,
          locale: const Locale('nl'),
          scale: 2.0,
          size: const Size(320, 568),
          loader: () async => const SellerInvoiceDetails(
                legalName: 'A. Peeters',
                country: 'BE',
                taxRegime: TaxRegime.other,
                otherTaxLabel: 'BTW',
                otherTaxRateBp: 2100,
                iban: 'DE89370400440532013000',
              ));
      expect(find.text('Naam van de belasting (bijvoorbeeld btw of GST)'),
          findsOneWidget);
      await _scrollThrough(t);
      expect(t.takeException(), isNull);
    });

    testWidgets('EN default scale, SE size', (t) async {
      await _pump(t);
      await _scrollThrough(t);
      expect(t.takeException(), isNull);
    });

    testWidgets('load error with retry at NL 2.0x', (t) async {
      await _pump(t,
          locale: const Locale('nl'),
          scale: 2.0,
          size: const Size(320, 568),
          loader: () async => throw const PostgrestException(message: 'x'));
      expect(find.text('Opnieuw proberen'), findsOneWidget);
      expect(t.takeException(), isNull);
    });
  });

  testWidgets('defaults to Netherlands and shows the NL fields', (t) async {
    await _pump(t);
    expect(find.text('Netherlands'), findsOneWidget);
    expect(_field('KvK number'), findsOneWidget);
    expect(_field('BTW id'), findsOneWidget);
    expect(find.text('No VAT, KOR small business scheme'), findsOneWidget);
    expect(find.textContaining('Check your tax details with your accountant'),
        findsOneWidget);
    expect(find.text('Payment term'), findsOneWidget);
    expect(find.text('14 days'), findsOneWidget);
  });

  testWidgets('prefills a saved row and shows "new invoices only"', (t) async {
    await _pump(t, loader: () async => _full);
    expect(find.text('Jan Jansen'), findsOneWidget);
    expect(find.text('NL91 ABNA 0417 1643 00'), findsOneWidget);
    expect(find.text('Changes apply to new invoices only.'), findsOneWidget);
  });

  testWidgets('empty save shows inline errors and does not call the saver',
      (t) async {
    var calls = 0;
    await _pump(t, saver: (_) async => calls++);
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();
    expect(calls, 0);
    expect(find.text('Required'), findsWidgets);
    expect(find.text('Check the fields marked in red.'), findsOneWidget);
  });

  testWidgets('bad KvK, BTW id and IBAN show specific messages', (t) async {
    var calls = 0;
    await _pump(
      t,
      loader: () async => _full.copyWith(
        kvkNumber: '123',
        vatId: 'NL12',
        iban: 'NL00ABNA0417164300',
      ),
      saver: (_) async => calls++,
    );
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();
    expect(calls, 0);
    expect(find.text('Enter 8 digits'), findsOneWidget);
    expect(find.text('Format: NL123456789B01'), findsOneWidget);
    expect(find.text('Check the IBAN'), findsOneWidget);
  });

  testWidgets('valid NL form saves a normalised payload, then onSaved',
      (t) async {
    SellerInvoiceDetails? saved;
    var done = 0;
    await _pump(t, saver: (d) async => saved = d, onSaved: () => done++);
    await t.enterText(_field('Full name or business name'), '  Jan Jansen ');
    await t.enterText(_field('Street and number'), 'Dorpsstraat 1');
    await t.enterText(_field('Postcode'), '1234 AB');
    await t.enterText(_field('City'), 'Utrecht');
    await t.enterText(_field('KvK number'), '12345678');
    await t.enterText(_field('BTW id'), 'nl 123456789 b01');
    await t.enterText(_field('IBAN'), 'nl91 abna 0417 1643 00');
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();
    expect(saved, isNotNull);
    expect(saved!.legalName, 'Jan Jansen');
    expect(saved!.vatId, 'NL123456789B01');
    expect(saved!.iban, 'NL91ABNA0417164300');
    expect(saved!.country, 'NL');
    expect(saved!.taxRegime, TaxRegime.nlStandard);
    expect(saved!.paymentTermDays, 14);
    expect(done, 1);
    expect(find.text('Invoice details saved'), findsOneWidget);
  });

  testWidgets('save preserves trade name, address line 2 and footer',
      (t) async {
    SellerInvoiceDetails? saved;
    await _pump(
      t,
      loader: () async => _full.copyWith(
          tradeName: 'Jansen Advies',
          addressLine2: 'Unit 4',
          invoiceFooter: 'Thanks!'),
      saver: (d) async => saved = d,
    );
    await t.enterText(_field('City'), 'Amsterdam');
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();
    final j = saved!.toUpsertJson();
    expect(j['trade_name'], 'Jansen Advies');
    expect(j['address_line2'], 'Unit 4');
    expect(j['invoice_footer'], 'Thanks!');
    expect(j['city'], 'Amsterdam');
  });

  testWidgets('IBAN field turns off autocorrect and suggestions', (t) async {
    await _pump(t);
    final f = t.widget<TextField>(_field('IBAN'));
    expect(f.autocorrect, isFalse);
    expect(f.enableSuggestions, isFalse);
  });

  testWidgets('KOR choice saves regime nl_kor', (t) async {
    SellerInvoiceDetails? saved;
    await _pump(t, loader: () async => _full, saver: (d) async => saved = d);
    await t.ensureVisible(find.text('No VAT, KOR small business scheme'));
    await t.tap(find.text('No VAT, KOR small business scheme'));
    await t.pump();
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();
    expect(saved!.taxRegime, TaxRegime.nlKor);
  });

  testWidgets('other country shows the simple form without KvK', (t) async {
    SellerInvoiceDetails? saved;
    await _pump(t, loader: () async => _full, saver: (d) async => saved = d);
    await t.tap(find.text('Netherlands'));
    await t.pumpAndSettle();
    await t.tap(find.text('Other country').last);
    await t.pumpAndSettle();
    expect(_field('KvK number'), findsNothing);
    expect(find.text('No VAT, KOR small business scheme'), findsNothing);
    expect(_field('Tax rate in %'), findsOneWidget);

    await t.enterText(_field('Country code (2 letters, for example BE)'), 'be');
    await t.enterText(_field('Tax name (for example VAT or GST)'), 'VAT');
    await t.enterText(_field('Tax rate in %'), '21');
    await t.enterText(_field('Tax ID or company number (optional)'), 'BE 0123');
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();
    expect(saved, isNotNull);
    expect(saved!.taxRegime, TaxRegime.other);
    expect(saved!.country, 'BE');
    expect(saved!.otherTaxRateBp, 2100);
    expect(saved!.vatId, 'BE 0123');
    expect(saved!.kvkNumber, isNull);
  });

  testWidgets('other country: rate and label are required', (t) async {
    var calls = 0;
    await _pump(t, loader: () async => _full, saver: (_) async => calls++);
    await t.tap(find.text('Netherlands'));
    await t.pumpAndSettle();
    await t.tap(find.text('Other country').last);
    await t.pumpAndSettle();
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();
    expect(calls, 0);
    expect(find.text('Required'), findsWidgets);
  });

  testWidgets('server constraint error is shown under the field', (t) async {
    await _pump(
      t,
      loader: () async => _full,
      saver: (_) async => throw const PostgrestException(
        message: 'violates check constraint "sid_iban_valid"',
        code: '23514',
        details: 'Failing row contains (NL91ABNA0417164300)',
      ),
    );
    await t.tap(find.text('Save'));
    await t.pumpAndSettle();
    expect(find.text('Check the IBAN'), findsOneWidget);
    // The IBAN value from the error detail is never put on screen as text.
    expect(find.textContaining('Failing row'), findsNothing);
  });

  testWidgets('offline save error uses a friendly NL message', (t) async {
    await _pump(
      t,
      locale: const Locale('nl'),
      loader: () async => _full,
      saver: (_) async => throw const PostgrestException(
          message: 'ClientException: Failed host lookup'),
    );
    await t.tap(find.text('Opslaan'));
    await t.pumpAndSettle();
    expect(
        find.text(
            'Geen verbinding. Controleer je internet en probeer opnieuw.'),
        findsOneWidget);
  });

  testWidgets('load failure shows retry which reloads', (t) async {
    var n = 0;
    await _pump(t, loader: () async {
      if (n++ == 0) throw const PostgrestException(message: 'x');
      return _full;
    });
    expect(find.text('Try again'), findsOneWidget);
    expect(_field('KvK number'), findsNothing);
    await t.tap(find.text('Try again'));
    await t.pumpAndSettle();
    expect(find.text('Jan Jansen'), findsOneWidget);
  });

  testWidgets('leaving with unsaved changes asks to discard', (t) async {
    await _pump(t, loader: () async => _full);
    await t.enterText(_field('City'), 'Amsterdam');
    await t.pump();
    final nav = t.state<NavigatorState>(find.byType(Navigator));
    nav.maybePop();
    await t.pumpAndSettle();
    expect(find.text('Discard changes?'), findsOneWidget);
    await t.tap(find.text('Keep editing'));
    await t.pumpAndSettle();
    expect(find.text('Discard changes?'), findsNothing);
  });

  group('UX fixes (QA + designer)', () {
    testWidgets('discard dialog is teal and its text scale is capped at 1.3',
        (t) async {
      await _pump(t,
          locale: const Locale('nl'),
          scale: 2.0,
          size: const Size(320, 568),
          loader: () async => _full);
      await t.enterText(_field('Plaats'), 'Amsterdam');
      await t.pump();
      t.state<NavigatorState>(find.byType(Navigator)).maybePop();
      await t.pumpAndSettle();
      expect(find.text('Wijzigingen weggooien?'), findsOneWidget);
      for (final label in ['Verder bewerken', 'Weggooien']) {
        final btn =
            t.widget<TextButton>(find.widgetWithText(TextButton, label));
        expect(btn.style!.foregroundColor!.resolve({}), kSecondaryFill);
      }
      final ctx = t.element(find.byType(AlertDialog));
      expect(MediaQuery.textScalerOf(ctx).scale(10), closeTo(13, 0.01));
      expect(Theme.of(ctx).colorScheme.primary, kSecondaryFill);
      expect(t.takeException(), isNull);
    });

    testWidgets('Try again button is teal with a 48dp target', (t) async {
      await _pump(t,
          loader: () async => throw const PostgrestException(message: 'x'));
      final b = t.widget<OutlinedButton>(find.byType(OutlinedButton));
      expect(b.style!.foregroundColor!.resolve({}), kSecondaryFill);
      expect(b.style!.side!.resolve({})!.color, kSecondaryFill);
      expect(t.getSize(find.byType(OutlinedButton)).height,
          greaterThanOrEqualTo(48));
    });

    testWidgets('IBAN field text scale is capped at 1.3 at 2.0x', (t) async {
      await _pump(t,
          locale: const Locale('nl'),
          scale: 2.0,
          size: const Size(375, 667),
          loader: () async => _full);
      final ctx = t.element(_field('IBAN'));
      expect(MediaQuery.textScalerOf(ctx).scale(10), closeTo(13, 0.01));
      expect(t.takeException(), isNull);
    });

    testWidgets('failed save scrolls to the first invalid field', (t) async {
      await _pump(t,
          size: const Size(320, 568),
          loader: () async => _full.copyWith(iban: 'NL00ABNA0417164300'));
      final iban = _field('IBAN');
      // Not on screen yet (below the fold).
      await t.tap(find.text('Save'));
      await t.pumpAndSettle();
      final rect = t.getRect(iban);
      expect(rect.top, greaterThanOrEqualTo(0));
      expect(rect.bottom, lessThanOrEqualTo(568));
      expect(find.text('Check the IBAN'), findsOneWidget);
    });

    testWidgets('at 2.0x the error hint is in the scroll content, not docked',
        (t) async {
      await _pump(t,
          locale: const Locale('nl'), scale: 2.0, size: const Size(320, 568));
      await t.tap(find.text('Opslaan'));
      await t.pumpAndSettle();
      final hint = find.text('Controleer de rood gemarkeerde velden.');
      expect(hint, findsOneWidget);
      expect(
          find.descendant(
              of: find.byType(SingleChildScrollView), matching: hint),
          findsOneWidget);
      expect(t.takeException(), isNull);
    });

    testWidgets('at default scale the hint stays docked above Save', (t) async {
      await _pump(t);
      await t.tap(find.text('Save'));
      await t.pumpAndSettle();
      final hint = find.text('Check the fields marked in red.');
      expect(hint, findsOneWidget);
      expect(
          find.descendant(
              of: find.byType(SingleChildScrollView), matching: hint),
          findsNothing);
    });
  });

  group('PaymentNoticeBanner', () {
    Future<void> pumpBanner(
        WidgetTester t, Locale l, double scale, PaymentNoticeVariant v) async {
      pdIgnoreFontErrors();
      t.view.physicalSize = const Size(320, 568);
      t.view.devicePixelRatio = 1.0;
      addTearDown(t.view.reset);
      await t.pumpWidget(MaterialApp(
        locale: l,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        builder: (c, w) => MediaQuery(
          data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale)),
          child: w!,
        ),
        home: Scaffold(
            body: SingleChildScrollView(
                child: Padding(
          padding: const EdgeInsets.all(16),
          child: PaymentNoticeBanner(variant: v),
        ))),
      ));
      await t.pumpAndSettle();
    }

    testWidgets('EN and NL wording, all variants', (t) async {
      await pumpBanner(t, const Locale('en'), 1.0, PaymentNoticeVariant.full);
      expect(find.textContaining('HupWorks does not process payments'),
          findsOneWidget);
      await pumpBanner(t, const Locale('nl'), 1.0, PaymentNoticeVariant.full);
      expect(find.textContaining('HupWorks verwerkt geen betalingen'),
          findsOneWidget);
      await pumpBanner(t, const Locale('nl'), 1.0, PaymentNoticeVariant.short);
      expect(
          find.text(
              'Betaal rechtstreeks aan de freelancer. Niet via HupWorks.'),
          findsOneWidget);
      await pumpBanner(
          t, const Locale('en'), 1.0, PaymentNoticeVariant.employer);
      expect(find.textContaining('HupWorks never takes or holds money'),
          findsOneWidget);
    });

    testWidgets('NL 2.0x at 320 wide does not overflow', (t) async {
      for (final v in PaymentNoticeVariant.values) {
        await pumpBanner(t, const Locale('nl'), 2.0, v);
        expect(t.takeException(), isNull);
      }
    });
  });
}
