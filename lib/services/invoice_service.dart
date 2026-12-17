import 'package:flutter/foundation.dart';
import 'package:freelancer/core/invoice/invoice_error.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/data/models/seller_invoice_details.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Invoice backend calls (T-0205 contract, `T-0205-rpc-contract.md`).
///
/// Reads go only through the views `my_invoices` / `my_invoice_lines` (explicit
/// column lists) and the owner-only table `seller_invoice_details`. Writes go
/// through the RPCs. Every failure is thrown as an [InvoiceError] (stable code,
/// logged in debug builds); callers map it to a localised message with
/// `invoiceErrorMessage`. Totals and rates are never computed or sent here.
class InvoiceService {
  InvoiceService._();

  static SupabaseClient get _client => Supabase.instance.client;
  static const detailsTable = 'seller_invoice_details';

  /// Test hook: replaces the Supabase calls. Receives the operation name and
  /// its arguments, returns the raw response.
  static Future<dynamic> Function(String op, Map<String, dynamic> args)?
      testTransport;

  /// Bumped whenever invoice data may have changed: after any successful
  /// write RPC here, and when an invoice notification arrives (the views
  /// `my_invoices` / `my_invoice_lines` are not realtime). Open invoice
  /// screens and the contract blocks listen and refetch.
  static final ValueNotifier<int> changes = ValueNotifier<int>(0);

  /// Tell listeners to refetch (see [changes]).
  static void notifyChanged() => changes.value++;

  /// Notification types that carry an invoice or credit note id.
  static const notificationTypes = {
    'invoice',
    'invoice_paid',
    'invoice_paid_notice',
    'credit_note',
  };

  static bool isInvoiceNotificationType(String? type) =>
      notificationTypes.contains((type ?? '').toLowerCase());

  static Future<T> _guard<T>(String op, Future<T> Function() body,
      {bool writes = false}) async {
    try {
      final r = await body();
      if (writes) notifyChanged();
      return r;
    } catch (e) {
      final err = InvoiceError.from(e);
      err.logDebug(op);
      throw err;
    }
  }

  static String _uid() {
    final user = _client.auth.currentUser;
    if (user == null) {
      throw const InvoiceError(InvoiceErrorCode.notAuthenticated);
    }
    return user.id;
  }


  // ---- Availability probe ----------------------------------------------

  static bool? _available;
  static DateTime? _probedAt;
  static const _probeTtl = Duration(minutes: 10);

  /// Clears the cached probe (tests, or after a known backend change).
  static void resetAvailability() {
    _available = null;
    _probedAt = null;
  }

  /// Is the invoice backend installed? One cheap `my_invoices` read, cached
  /// for about 10 minutes (so a later migration is picked up). Only a missing
  /// function/relation counts as "no"; network or other errors answer "yes"
  /// and are not cached, so a flaky connection never hides the feature.
  static Future<bool> isAvailable({bool force = false}) async {
    final at = _probedAt;
    if (!force &&
        _available != null &&
        at != null &&
        DateTime.now().difference(at) < _probeTtl) {
      return _available!;
    }
    try {
      if (testTransport != null) {
        await testTransport!('probe', {});
      } else {
        await _client.from('my_invoices').select('id').limit(1);
      }
      _available = true;
      _probedAt = DateTime.now();
      return true;
    } catch (e) {
      final err = InvoiceError.from(e);
      if (err.code == InvoiceErrorCode.unavailable) {
        err.logDebug('isAvailable');
        _available = false;
        _probedAt = DateTime.now();
        return false;
      }
      return true;
    }
  }

  // ---- Seller invoice details (table, own row) ------------------------

  /// Own details or null when none are saved yet.
  static Future<SellerInvoiceDetails?> getMyDetails() =>
      _guard('getMyDetails', () async {
        final row = testTransport != null
            ? await testTransport!('getMyDetails', {})
            : await _client
                .from(detailsTable)
                .select(SellerInvoiceDetails.selectColumns)
                .eq('user_id', _uid())
                .maybeSingle();
        if (row == null) return null;
        return SellerInvoiceDetails.fromJson(Map<String, dynamic>.from(row));
      });

  /// Creates or updates the own row (all columns, see
  /// [SellerInvoiceDetails.toUpsertJson]).
  static Future<void> saveMyDetails(SellerInvoiceDetails d) =>
      _guard('saveMyDetails', () async {
        if (testTransport != null) {
          await testTransport!('saveMyDetails', {'payload': d.toUpsertJson()});
          return;
        }
        await _client.from(detailsTable).upsert(
            {'user_id': _uid(), ...d.toUpsertJson()},
            onConflict: 'user_id');
      });

  // ---- Reads via views -------------------------------------------------

  /// Own invoices (seller: incl. drafts; employer: non-draft). Newest first.
  static Future<List<Invoice>> listMyInvoices({String? orderId}) =>
      _guard('listMyInvoices', () async {
        final rows = testTransport != null
            ? await testTransport!('listMyInvoices', {'orderId': orderId})
            : await _listQuery(orderId);
        return (rows as List)
            .map((r) => Invoice.fromJson(Map<String, dynamic>.from(r)))
            .toList();
      });

  static Future<List<Map<String, dynamic>>> _listQuery(String? orderId) {
    final base = _client.from('my_invoices').select(Invoice.selectColumns);
    final filtered = orderId == null ? base : base.eq('order_id', orderId);
    return filtered.order('created_at', ascending: false);
  }

  static Future<Invoice?> getInvoice(String invoiceId) =>
      _guard('getInvoice', () async {
        final row = testTransport != null
            ? await testTransport!('getInvoice', {'id': invoiceId})
            : await _client
                .from('my_invoices')
                .select(Invoice.selectColumns)
                .eq('id', invoiceId)
                .maybeSingle();
        return row == null
            ? null
            : Invoice.fromJson(Map<String, dynamic>.from(row));
      });

  static Future<List<InvoiceLine>> listLines(String invoiceId) =>
      _guard('listLines', () async {
        final rows = testTransport != null
            ? await testTransport!('listLines', {'id': invoiceId})
            : await _client
                .from('my_invoice_lines')
                .select(InvoiceLine.selectColumns)
                .eq('invoice_id', invoiceId)
                .order('position', ascending: true);
        return (rows as List)
            .map((r) => InvoiceLine.fromJson(Map<String, dynamic>.from(r)))
            .toList();
      });

  // ---- RPCs ------------------------------------------------------------

  static Future<dynamic> _rpc(String name, Map<String, dynamic> params) =>
      testTransport != null
          ? testTransport!(name, params)
          : _client.rpc(name, params: params);

  static Future<List<InvoiceableHourReport>> listInvoiceableHourReports(
          String orderId) =>
      _guard('list_invoiceable_hour_reports', () async {
        final rows = await _rpc(
            'list_invoiceable_hour_reports', {'p_order_id': orderId});
        return (rows as List)
            .map((r) =>
                InvoiceableHourReport.fromJson(Map<String, dynamic>.from(r)))
            .toList();
      });

  /// Returns the new draft's id.
  static Future<String> createDraft(String orderId,
          {List<String> hourReportIds = const []}) =>
      _guard('create_invoice_draft', () async {
        final id = await _rpc('create_invoice_draft',
            {'p_order_id': orderId, 'p_hour_report_ids': hourReportIds});
        return id as String;
      }, writes: true);

  static Future<void> saveDraft(String invoiceId,
          {required Map<String, dynamic> header,
          required List<Map<String, dynamic>> lines}) =>
      _guard('save_invoice_draft', () async {
        await _rpc('save_invoice_draft', {
          'p_invoice_id': invoiceId,
          'p_header': header,
          'p_lines': lines,
        });
      });

  static Future<void> deleteDraft(String invoiceId) =>
      _guard('delete_invoice_draft', () async {
        await _rpc('delete_invoice_draft', {'p_invoice_id': invoiceId});
      }, writes: true);

  /// `{invoice_id, invoice_number, issue_date, due_date, gross_total_cents,
  /// chat_posted}`.
  static Future<Map<String, dynamic>> sendInvoice(String invoiceId) =>
      _guard('send_invoice', () async {
        final r = await _rpc('send_invoice', {'p_invoice_id': invoiceId});
        return Map<String, dynamic>.from(r as Map);
      }, writes: true);

  static Future<void> markPaid(String invoiceId, {DateTime? paidOn}) =>
      _guard('mark_invoice_paid', () async {
        await _rpc('mark_invoice_paid', {
          'p_invoice_id': invoiceId,
          if (paidOn != null) 'p_paid_on': _dateOnly(paidOn),
        });
      }, writes: true);

  static Future<void> markUnpaid(String invoiceId) =>
      _guard('mark_invoice_unpaid', () async {
        await _rpc('mark_invoice_unpaid', {'p_invoice_id': invoiceId});
      }, writes: true);

  /// Employer "I've paid" notice. Does not change the status.
  static Future<void> notifyPaid(String invoiceId) =>
      _guard('notify_invoice_paid', () async {
        await _rpc('notify_invoice_paid', {'p_invoice_id': invoiceId});
      }, writes: true);

  /// Returns the credit note id.
  static Future<String> cancelInvoice(String invoiceId, String reason) =>
      _guard('cancel_invoice', () async {
        final id = await _rpc(
            'cancel_invoice', {'p_invoice_id': invoiceId, 'p_reason': reason});
        return id as String;
      }, writes: true);

  static String _dateOnly(DateTime d) => '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}
