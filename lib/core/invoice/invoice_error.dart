import 'package:flutter/foundation.dart';
import 'package:freelancer/core/invoice/invoice_validators.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Stable app-side meaning of a backend invoice error (T-0205 contract).
/// The UI maps these to localised text, never shows the raw code.
enum InvoiceErrorCode {
  notAuthenticated,
  orderNotFound,
  orderNotInvoiceable,
  tooManyDrafts,
  hourReportNotInvoiceable,
  hourReportAlreadyInvoiced,
  hourReportDuplicate,
  invoiceNotFound,
  invoiceForbidden,
  wrongStatus,
  wrongKind,
  invalidHeader,
  invalidLines,
  tooManyLines,
  invalidLine,
  invalidVat,
  contactBlocked,
  detailsMissing,
  incomplete,
  totalNotPositive,
  totalTooLarge,
  paidOnFuture,
  paidOnBeforeIssue,
  noticeAlreadySent,
  reasonRequired,
  orderHasInvoices,

  /// `seller_invoice_details` check violations, see [InvoiceError.field].
  detailsFieldInvalid,
  detailsRegimeCountry,

  /// RLS / grant refusal (42501).
  permissionDenied,

  /// Invoice backend not installed (missing function/relation): the feature
  /// is hidden instead of showing errors (T-0207 safe degrade).
  unavailable,

  /// No connection / timeout.
  network,
  unknown,
}

/// A failed invoice call. [detail] is extra info from the server (for example
/// the offending field names of `invoice_incomplete`), safe to log; [field] is
/// set for details-form constraint errors so the screen can mark the field.
class InvoiceError implements Exception {
  final InvoiceErrorCode code;
  final String? detail;
  final InvoiceDetailsField? field;
  final String? rawCode;
  final String? rawMessage;

  const InvoiceError(this.code,
      {this.detail, this.field, this.rawCode, this.rawMessage});

  /// For `invoice_incomplete`: the missing field names from the server.
  List<String> get incompleteFields => (detail ?? '')
      .split(',')
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList();

  @override
  String toString() => 'InvoiceError(${code.name}, $rawCode)';

  static const _byMessage = <String, InvoiceErrorCode>{
    'not_authenticated': InvoiceErrorCode.notAuthenticated,
    'order_not_found': InvoiceErrorCode.orderNotFound,
    'order_not_invoiceable': InvoiceErrorCode.orderNotInvoiceable,
    'invoice_too_many_drafts': InvoiceErrorCode.tooManyDrafts,
    'hour_report_not_invoiceable': InvoiceErrorCode.hourReportNotInvoiceable,
    'hour_report_already_invoiced': InvoiceErrorCode.hourReportAlreadyInvoiced,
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

  /// PostgREST/Postgres: function or relation missing (migrations not applied).
  static const _unavailableCodes = {'PGRST202', 'PGRST205', '42883', '42P01'};

  /// `sid_*` constraint name -> form field.
  static const _constraintField = <String, InvoiceDetailsField>{
    'sid_iban_valid': InvoiceDetailsField.iban,
    'sid_kvk_check': InvoiceDetailsField.kvkNumber,
    'sid_vat_id_check': InvoiceDetailsField.vatId,
    'sid_bic_format': InvoiceDetailsField.bic,
    'sid_term_range': InvoiceDetailsField.paymentTerm,
    'sid_other_tax_rate_range': InvoiceDetailsField.otherTaxRate,
    'sid_other_tax_label_len': InvoiceDetailsField.otherTaxLabel,
    'sid_country_check': InvoiceDetailsField.country,
    'sid_legal_name_len': InvoiceDetailsField.legalName,
    'sid_address1_len': InvoiceDetailsField.addressLine1,
    'sid_postal_len': InvoiceDetailsField.postalCode,
    'sid_city_len': InvoiceDetailsField.city,
  };

  /// Maps any thrown object to an [InvoiceError]. Handles both server shapes:
  /// `P0001` with a stable code in `message`, and raw `23514` check violations
  /// naming a `sid_*` constraint; plus `42501` and network failures.
  static InvoiceError from(Object error) {
    if (error is InvoiceError) return error;
    if (error is PostgrestException) {
      final code = error.code;
      final msg = error.message.trim();
      final details = error.details;
      final detail = details is String && details.trim().isNotEmpty
          ? details.trim()
          : null;
      if (_unavailableCodes.contains(code)) {
        return InvoiceError(InvoiceErrorCode.unavailable,
            rawCode: code, rawMessage: msg);
      }
      if (code == '42501') {
        return InvoiceError(InvoiceErrorCode.permissionDenied,
            rawCode: code, rawMessage: msg);
      }
      if (code == '23514') {
        for (final e in _constraintField.entries) {
          if (msg.contains(e.key)) {
            return InvoiceError(InvoiceErrorCode.detailsFieldInvalid,
                field: e.value, rawCode: code, rawMessage: msg);
          }
        }
        if (msg.contains('sid_nl_regime_country')) {
          return InvoiceError(InvoiceErrorCode.detailsRegimeCountry,
              field: InvoiceDetailsField.country,
              rawCode: code,
              rawMessage: msg);
        }
        return InvoiceError(InvoiceErrorCode.detailsFieldInvalid,
            rawCode: code, rawMessage: msg);
      }
      final mapped = _byMessage[msg];
      if (mapped != null) {
        return InvoiceError(mapped,
            detail: detail, rawCode: code, rawMessage: msg);
      }
      if (code == null && _looksOffline(msg)) {
        return InvoiceError(InvoiceErrorCode.network,
            rawCode: code, rawMessage: msg);
      }
      // Unknown code: never keep `details` (the failing row can hold the IBAN).
      return InvoiceError(InvoiceErrorCode.unknown,
          rawCode: code, rawMessage: msg);
    }
    if (_isNetwork(error)) {
      return InvoiceError(InvoiceErrorCode.network,
          rawMessage: error.runtimeType.toString());
    }
    return InvoiceError(InvoiceErrorCode.unknown,
        rawMessage: error.runtimeType.toString());
  }

  static bool _isNetwork(Object e) {
    final t = e.runtimeType.toString();
    return t == 'SocketException' ||
        t == 'TimeoutException' ||
        t == 'ClientException' ||
        t == '_ClientSocketException' ||
        t == 'HandshakeException';
  }

  static bool _looksOffline(String m) {
    final l = m.toLowerCase();
    return l.contains('socketexception') ||
        l.contains('failed host lookup') ||
        l.contains('connection');
  }

  /// Debug-build log of the real error (code + message, plus server detail only
  /// for our own stable `P0001` codes, never for other SQLSTATEs).
  void logDebug(String where) {
    if (!kDebugMode) return;
    // Only our own stable P0001 codes carry safe details. Any other SQLSTATE
    // (23514, 23502, 22001, 23505 ...) puts the failing row, with the IBAN,
    // in `details`.
    final d = (rawCode == 'P0001' && code != InvoiceErrorCode.unknown)
        ? detail
        : null;
    debugPrint('[invoice] $where failed: code=$rawCode message=$rawMessage'
        '${d == null ? '' : ' details=$d'} -> ${code.name}');
  }
}
