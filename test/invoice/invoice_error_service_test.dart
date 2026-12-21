import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/core/invoice/invoice_error.dart';
import 'package:freelancer/core/invoice/invoice_validators.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/data/models/seller_invoice_details.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_errors.dart';
import 'package:freelancer/services/invoice_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

PostgrestException _p0001(String code, {String? details}) =>
    PostgrestException(message: code, code: 'P0001', details: details);

void main() {
  group('InvoiceError.from', () {
    test('maps every stable P0001 code from the T-0205 contract', () {
      const expected = {
        'not_authenticated': InvoiceErrorCode.notAuthenticated,
        'order_not_found': InvoiceErrorCode.orderNotFound,
        'order_not_invoiceable': InvoiceErrorCode.orderNotInvoiceable,
        'invoice_too_many_drafts': InvoiceErrorCode.tooManyDrafts,
        'hour_report_not_invoiceable':
            InvoiceErrorCode.hourReportNotInvoiceable,
        'hour_report_already_invoiced':
            InvoiceErrorCode.hourReportAlreadyInvoiced,
        'hour_report_duplicate': InvoiceErrorCode.hourReportDuplicate,
        'invoice_not_found': InvoiceErrorCode.invoiceNotFound,
        'invoice_forbidden': InvoiceErrorCode.invoiceForbidden,
        'invoice_wrong_status': InvoiceErrorCode.wrongStatus,
        'invoice_wrong_kind': InvoiceErrorCode.wrongKind,
        'invoice_invalid_header': InvoiceErrorCode.invalidHeader,
        'invoice_invalid_lines': InvoiceErrorCode.invalidLines,
        'invoice_too_many_lines': InvoiceErrorCode.tooManyLines,
        'invoice_invalid_line': InvoiceErrorCode.invalidLine,
        'invoice_invalid_vat': InvoiceErrorCode.invalidVat,
        'invoice_contact_blocked': InvoiceErrorCode.contactBlocked,
        'invoice_details_missing': InvoiceErrorCode.detailsMissing,
        'invoice_incomplete': InvoiceErrorCode.incomplete,
        'invoice_total_not_positive': InvoiceErrorCode.totalNotPositive,
        'invoice_total_too_large': InvoiceErrorCode.totalTooLarge,
        'invoice_paid_on_future': InvoiceErrorCode.paidOnFuture,
        'invoice_paid_on_before_issue': InvoiceErrorCode.paidOnBeforeIssue,
        'invoice_notice_already_sent': InvoiceErrorCode.noticeAlreadySent,
        'invoice_reason_required': InvoiceErrorCode.reasonRequired,
        'order_has_invoices': InvoiceErrorCode.orderHasInvoices,
      };
      expected.forEach((msg, code) {
        expect(InvoiceError.from(_p0001(msg)).code, code, reason: msg);
      });
    });

    test('keeps the server detail, e.g. invoice_incomplete fields', () {
      final e = InvoiceError.from(
          _p0001('invoice_incomplete', details: 'iban, kvk_number,city'));
      expect(e.code, InvoiceErrorCode.incomplete);
      expect(e.incompleteFields, ['iban', 'kvk_number', 'city']);
    });

    test('23514 sid_* constraints map to a form field', () {
      PostgrestException c(String name) => PostgrestException(
            message:
                'new row for relation "seller_invoice_details" violates check constraint "$name"',
            code: '23514',
            details: 'Failing row contains (NL91ABNA0417164300)',
          );
      final cases = {
        'sid_iban_valid': InvoiceDetailsField.iban,
        'sid_kvk_check': InvoiceDetailsField.kvkNumber,
        'sid_vat_id_check': InvoiceDetailsField.vatId,
        'sid_bic_format': InvoiceDetailsField.bic,
        'sid_term_range': InvoiceDetailsField.paymentTerm,
        'sid_other_tax_rate_range': InvoiceDetailsField.otherTaxRate,
      };
      cases.forEach((name, field) {
        final e = InvoiceError.from(c(name));
        expect(e.code, InvoiceErrorCode.detailsFieldInvalid);
        expect(e.field, field, reason: name);
      });
      final r = InvoiceError.from(c('sid_nl_regime_country'));
      expect(r.code, InvoiceErrorCode.detailsRegimeCountry);
      expect(r.field, InvoiceDetailsField.country);
      expect(InvoiceError.from(c('sid_something_else')).field, isNull);
    });

    test('42501, network and unknown errors', () {
      expect(
          InvoiceError.from(const PostgrestException(
                  message: 'permission denied', code: '42501'))
              .code,
          InvoiceErrorCode.permissionDenied);
      expect(
          InvoiceError.from(const PostgrestException(
                  message: 'ClientException: Failed host lookup: x'))
              .code,
          InvoiceErrorCode.network);
      expect(InvoiceError.from(_p0001('brand_new_code')).code,
          InvoiceErrorCode.unknown);
      expect(InvoiceError.from(StateError('x')).code, InvoiceErrorCode.unknown);
      final already = const InvoiceError(InvoiceErrorCode.network);
      expect(identical(InvoiceError.from(already), already), isTrue);
    });
  });

  group('logDebug', () {
    Future<String> capture(Object e) async {
      final logs = <String>[];
      final old = debugPrint;
      debugPrint = (String? m, {int? wrapWidth}) => logs.add(m ?? '');
      try {
        InvoiceError.from(e).logDebug('test');
      } finally {
        debugPrint = old;
      }
      return logs.join('\n');
    }

    const iban = 'NL91ABNA0417164300';

    test('never logs details for non-P0001 SQLSTATEs', () async {
      for (final code in [
        '23514',
        '23502',
        '22001',
        '23505',
        '42501',
        '22P02'
      ]) {
        final out = await capture(PostgrestException(
            message: 'some failure',
            code: code,
            details: 'Failing row contains ($iban)'));
        expect(out, isNotEmpty, reason: code);
        expect(out, isNot(contains(iban)), reason: code);
        expect(out, contains('code=$code'));
      }
    });

    test('unknown P0001 message does not log details either', () async {
      final out = await capture(PostgrestException(
          message: 'brand_new_code', code: 'P0001', details: iban));
      expect(out, isNot(contains(iban)));
    });

    test('stable P0001 code logs its detail', () async {
      final out = await capture(PostgrestException(
          message: 'invoice_incomplete', code: 'P0001', details: 'iban,city'));
      expect(out, contains('details=iban,city'));
    });
  });

  group('localised messages', () {
    for (final lang in ['en', 'nl']) {
      test('every code has a non-empty $lang message, never the raw code',
          () async {
        final l10n = await AppLocalizations.delegate.load(Locale(lang));
        for (final code in InvoiceErrorCode.values) {
          final m = invoiceErrorMessage(l10n, InvoiceError(code));
          expect(m.trim(), isNotEmpty, reason: code.name);
          expect(m, isNot(contains('invoice_')), reason: code.name);
        }
      });
    }

    test('NL differs from EN for a known code', () async {
      final en = await AppLocalizations.delegate.load(const Locale('en'));
      final nl = await AppLocalizations.delegate.load(const Locale('nl'));
      final e = InvoiceError.from(_p0001('invoice_incomplete'));
      expect(invoiceErrorMessage(nl, e), isNot(invoiceErrorMessage(en, e)));
    });

    test('field issue texts exist in both languages', () async {
      for (final lang in ['en', 'nl']) {
        final l10n = await AppLocalizations.delegate.load(Locale(lang));
        for (final f in InvoiceDetailsField.values) {
          for (final i in InvoiceFieldIssue.values) {
            expect(invoiceFieldIssueText(l10n, f, i), isNotEmpty);
          }
        }
      }
    });
  });

  group('InvoiceService (stubbed transport)', () {
    late List<(String, Map<String, dynamic>)> calls;
    tearDown(() => InvoiceService.testTransport = null);

    void stub(dynamic Function(String op, Map<String, dynamic> a) f) {
      calls = [];
      InvoiceService.testTransport = (op, a) async {
        calls.add((op, a));
        return f(op, a);
      };
    }

    test('getMyDetails returns null without a row and parses a row', () async {
      stub((_, __) => null);
      expect(await InvoiceService.getMyDetails(), isNull);
      stub((_, __) => {'legal_name': 'Jan', 'tax_regime': 'nl_kor'});
      final d = await InvoiceService.getMyDetails();
      expect(d!.taxRegime, TaxRegime.nlKor);
    });

    test('saveMyDetails sends the normalised payload', () async {
      stub((_, __) => null);
      await InvoiceService.saveMyDetails(const SellerInvoiceDetails(
          legalName: 'Jan', iban: 'NL91ABNA0417164300'));
      final payload = calls.single.$2['payload'] as Map<String, dynamic>;
      expect(payload['iban'], 'NL91ABNA0417164300');
      expect(payload['country'], 'NL');
    });

    test('a failed call is thrown as InvoiceError with a stable code',
        () async {
      stub((_, __) => throw _p0001('invoice_wrong_status', details: 'paid'));
      await expectLater(
        InvoiceService.sendInvoice('i1'),
        throwsA(isA<InvoiceError>()
            .having((e) => e.code, 'code', InvoiceErrorCode.wrongStatus)
            .having((e) => e.detail, 'detail', 'paid')),
      );
    });

    test('RPCs use the contract names and parameters', () async {
      stub((op, _) {
        switch (op) {
          case 'create_invoice_draft':
            return 'd1';
          case 'cancel_invoice':
            return 'cn1';
          case 'send_invoice':
            return {'invoice_number': '2026-0001', 'chat_posted': true};
          case 'list_invoiceable_hour_reports':
            return [
              {
                'hour_report_id': 'h1',
                'work_date': '2026-11-03',
                'minutes': 480,
                'suggested_quantity': 8,
                'suggested_unit_price_cents': 1500,
              }
            ];
          default:
            return null;
        }
      });
      expect(
          await InvoiceService.createDraft('o1', hourReportIds: ['h1']), 'd1');
      expect(await InvoiceService.cancelInvoice('i1', 'typo'), 'cn1');
      expect((await InvoiceService.sendInvoice('i1'))['invoice_number'],
          '2026-0001');
      final hrs = await InvoiceService.listInvoiceableHourReports('o1');
      expect(hrs.single.suggestedUnitPriceCents, 1500);
      await InvoiceService.saveDraft('i1',
          header: {'reference': 'x'}, lines: []);
      await InvoiceService.deleteDraft('i1');
      await InvoiceService.markPaid('i1', paidOn: DateTime(2026, 12, 7));
      await InvoiceService.markPaid('i1');
      await InvoiceService.markUnpaid('i1');
      await InvoiceService.notifyPaid('i1');

      final byOp = {for (final c in calls) c.$1: c.$2};
      expect(byOp['create_invoice_draft'], {
        'p_order_id': 'o1',
        'p_hour_report_ids': ['h1']
      });
      expect(
          byOp['cancel_invoice'], {'p_invoice_id': 'i1', 'p_reason': 'typo'});
      expect(byOp['save_invoice_draft']!.keys,
          {'p_invoice_id', 'p_header', 'p_lines'});
      expect(byOp['delete_invoice_draft'], {'p_invoice_id': 'i1'});
      expect(byOp['notify_invoice_paid'], {'p_invoice_id': 'i1'});
      final paid = calls.where((c) => c.$1 == 'mark_invoice_paid').toList();
      expect(paid[0].$2['p_paid_on'], '2026-12-07');
      expect(paid[1].$2.containsKey('p_paid_on'), isFalse);
    });

    test('views are parsed into models', () async {
      stub((op, _) => op == 'listLines'
          ? [
              {
                'id': 'l',
                'invoice_id': 'i',
                'position': 1,
                'description': 'x',
                'quantity': 1,
                'unit': 'fixed',
                'unit_price_cents': 100,
                'vat_code': 'nl_21',
                'vat_rate_bp': 2100,
                'line_net_cents': 100,
              }
            ]
          : [
              {'id': 'i', 'status': 'paid', 'my_role': 'seller'}
            ]);
      expect((await InvoiceService.listMyInvoices(orderId: 'o')).single.status,
          InvoiceStatus.paid);
      expect(
          (await InvoiceService.listLines('i')).single.unit, InvoiceUnit.fixed);
    });
  });
}
