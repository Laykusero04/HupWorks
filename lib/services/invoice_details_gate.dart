import 'package:freelancer/core/invoice/invoice_validators.dart';
import 'package:freelancer/data/models/seller_invoice_details.dart';
import 'package:freelancer/services/invoice_service.dart';

/// Is the seller's invoice setup complete enough to create and send an invoice?
/// (T-0206, used by Phase 2 before "Create invoice" opens the editor.)
///
/// Same rule as `send_invoice` in the DB: legal name, address, city, postal
/// code, IBAN, and per regime KvK + BTW id (standard), KvK (KOR), or tax label
/// + rate (other). Values are never returned, only field names.
abstract final class InvoiceDetailsGate {
  /// Fields still missing or invalid. Empty = complete.
  static Set<InvoiceDetailsField> missingFields(SellerInvoiceDetails? d) {
    if (d == null) {
      return {
        InvoiceDetailsField.legalName,
        InvoiceDetailsField.addressLine1,
        InvoiceDetailsField.postalCode,
        InvoiceDetailsField.city,
        InvoiceDetailsField.iban,
        InvoiceDetailsField.kvkNumber,
        InvoiceDetailsField.vatId,
      };
    }
    return InvoiceValidators.validate(d).keys.toSet();
  }

  static bool isComplete(SellerInvoiceDetails? d) => missingFields(d).isEmpty;

  /// Loads the own details and checks them. A failed read counts as "unknown",
  /// reported as [InvoiceGateResult.unknown] so the caller can show an error
  /// instead of wrongly sending the user to the form.
  static Future<InvoiceGateResult> check({
    Future<SellerInvoiceDetails?> Function() loader =
        InvoiceService.getMyDetails,
  }) async {
    try {
      final d = await loader();
      return isComplete(d)
          ? InvoiceGateResult.complete
          : InvoiceGateResult.incomplete;
    } catch (_) {
      return InvoiceGateResult.unknown;
    }
  }
}

enum InvoiceGateResult { complete, incomplete, unknown }
