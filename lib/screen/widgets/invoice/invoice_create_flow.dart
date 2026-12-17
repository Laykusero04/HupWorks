import 'package:flutter/material.dart';
import 'package:freelancer/data/models/seller_invoice_details.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/widgets/constant.dart';
import 'package:freelancer/screen/widgets/invoice/hour_report_picker_screen.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_common.dart';
import 'package:freelancer/services/invoice_details_gate.dart';
import 'package:freelancer/services/invoice_service.dart';

/// Opens the invoice details form. Returns true when the seller saved.
typedef InvoiceDetailsOpener = Future<bool> Function(BuildContext context);

/// "Add your invoice details first" sheet (T-0203 3.3). Returns true when the
/// seller chose "Add details".
Future<bool> showInvoiceGateSheet(BuildContext context,
    {required bool nonNl}) async {
  final theme = invoiceTealTheme(context);
  final r = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: kWhite,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (ctx) {
      final l10n = ctx.l10n;
      return Theme(
        data: theme,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: invoiceCapScale(
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Align(
                    child: CircleAvatar(
                      backgroundColor: invoiceTealTint,
                      child: Icon(Icons.receipt_long_outlined,
                          color: kSecondaryOnTint),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(l10n.invGateTitle,
                      textAlign: TextAlign.center,
                      style: kTextStyle.copyWith(
                          color: kNeutralColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 18)),
                  const SizedBox(height: 8),
                  Text(nonNl ? l10n.invGateBodyOther : l10n.invGateBodyNl,
                      textAlign: TextAlign.center,
                      style: kTextStyle.copyWith(color: kSubTitleColor)),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    style: invoicePrimaryStyle(),
                    onPressed: () => Navigator.pop(ctx, true),
                    child: Text(l10n.invGateAdd, textAlign: TextAlign.center),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    style: TextButton.styleFrom(
                        foregroundColor: kSecondaryFill,
                        minimumSize: const Size(48, 48)),
                    onPressed: () => Navigator.pop(ctx, false),
                    child:
                        Text(l10n.invGateNotNow, textAlign: TextAlign.center),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
  return r ?? false;
}

/// "Create invoice" entry (T-0203 flow 2-3): checks the seller's invoice
/// details, shows the gate sheet when they are incomplete, sends the seller to
/// the details form and, after a successful save, continues into the hour
/// picker / editor. Returns true when a draft was created or changed, so the
/// caller can refresh.
abstract final class InvoiceCreateFlow {
  static Future<bool> start(
    BuildContext context, {
    required String orderId,
    required InvoiceDetailsOpener openDetails,
    Future<SellerInvoiceDetails?> Function() loadDetails =
        InvoiceService.getMyDetails,
  }) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    SellerInvoiceDetails? details;
    try {
      details = await loadDetails();
    } catch (_) {
      // Already logged by the service. Do not guess "incomplete".
      messenger.showSnackBar(SnackBar(content: Text(l10n.invLoadError)));
      return false;
    }
    if (!context.mounted) return false;
    if (!InvoiceDetailsGate.isComplete(details)) {
      final add = await showInvoiceGateSheet(context,
          nonNl: details != null && details.taxRegime.isNl == false);
      if (!add || !context.mounted) return false;
      final saved = await openDetails(context);
      if (!saved || !context.mounted) return false;
    }
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => HourReportPickerScreen(orderId: orderId),
      ),
    );
    return changed ?? false;
  }
}
