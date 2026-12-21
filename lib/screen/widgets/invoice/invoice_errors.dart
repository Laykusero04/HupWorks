import 'package:freelancer/core/invoice/invoice_error.dart';
import 'package:freelancer/core/invoice/invoice_validators.dart';
import 'package:freelancer/l10n/l10n.dart';

/// Localised, friendly text for a failed invoice call. Never the raw server
/// code, never a value. The real error is logged by `InvoiceService` in debug
/// builds.
String invoiceErrorMessage(AppLocalizations l10n, Object error) {
  final e = InvoiceError.from(error);
  return switch (e.code) {
    InvoiceErrorCode.network => l10n.invErrOffline,
    InvoiceErrorCode.notAuthenticated ||
    InvoiceErrorCode.invoiceForbidden ||
    InvoiceErrorCode.permissionDenied =>
      l10n.invErrPermission,
    InvoiceErrorCode.orderNotFound ||
    InvoiceErrorCode.invoiceNotFound =>
      l10n.invErrNotFound,
    InvoiceErrorCode.orderNotInvoiceable => l10n.invErrOrderNotInvoiceable,
    InvoiceErrorCode.tooManyDrafts => l10n.invErrTooManyDrafts,
    InvoiceErrorCode.hourReportNotInvoiceable => l10n.invErrHoursNotInvoiceable,
    InvoiceErrorCode.hourReportAlreadyInvoiced ||
    InvoiceErrorCode.hourReportDuplicate =>
      l10n.invErrHoursAlready,
    InvoiceErrorCode.wrongStatus ||
    InvoiceErrorCode.wrongKind =>
      l10n.invErrWrongStatus,
    InvoiceErrorCode.invalidHeader ||
    InvoiceErrorCode.invalidLines ||
    InvoiceErrorCode.invalidLine ||
    InvoiceErrorCode.invalidVat =>
      l10n.invErrInvalidContent,
    InvoiceErrorCode.tooManyLines => l10n.invErrTooManyLines,
    InvoiceErrorCode.contactBlocked => l10n.invErrContactBlocked,
    InvoiceErrorCode.detailsMissing => l10n.invErrDetailsMissing,
    InvoiceErrorCode.incomplete => l10n.invErrIncomplete,
    InvoiceErrorCode.totalNotPositive => l10n.invErrTotalNotPositive,
    InvoiceErrorCode.totalTooLarge => l10n.invErrTotalTooLarge,
    InvoiceErrorCode.paidOnFuture => l10n.invErrPaidOnFuture,
    InvoiceErrorCode.paidOnBeforeIssue => l10n.invErrPaidOnBeforeIssue,
    InvoiceErrorCode.noticeAlreadySent => l10n.invErrNoticeAlready,
    InvoiceErrorCode.reasonRequired => l10n.invErrReasonRequired,
    InvoiceErrorCode.orderHasInvoices => l10n.invErrOrderHasInvoices,
    InvoiceErrorCode.detailsFieldInvalid => l10n.invErrDetailsRejected,
    InvoiceErrorCode.detailsRegimeCountry => l10n.invErrRegimeCountry,
    InvoiceErrorCode.unavailable ||
    InvoiceErrorCode.unknown =>
      l10n.invErrGeneric,
  };
}

/// Inline text under a details-form field.
String invoiceFieldIssueText(
  AppLocalizations l10n,
  InvoiceDetailsField field,
  InvoiceFieldIssue issue,
) {
  if (issue == InvoiceFieldIssue.required) return l10n.invErrRequired;
  return switch (field) {
    InvoiceDetailsField.kvkNumber => l10n.invErrKvk,
    InvoiceDetailsField.vatId => l10n.invErrVatId,
    InvoiceDetailsField.iban => l10n.invErrIban,
    InvoiceDetailsField.bic => l10n.invErrBic,
    InvoiceDetailsField.country => l10n.invErrCountry,
    InvoiceDetailsField.otherTaxRate => l10n.invErrRate,
    InvoiceDetailsField.otherTaxLabel => l10n.invErrLabelLong,
    _ => l10n.invErrTooLong,
  };
}
