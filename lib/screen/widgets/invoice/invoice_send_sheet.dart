import 'package:flutter/material.dart';
import 'package:freelancer/core/invoice/invoice_error.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/widgets/constant.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_common.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_errors.dart';
import 'package:freelancer/screen/widgets/invoice/payment_notice_banner.dart';
import 'package:freelancer/services/invoice_service.dart';

/// "Send invoice to {name}?" confirm sheet (T-0203 3.6). Calls `send_invoice`
/// itself so a failure stays inside the sheet ("Not sent. Nothing was
/// changed.") and the seller can retry; the number is only consumed by the
/// server when the send succeeds. Returns the RPC result
/// (`invoice_number`, ...) or null when cancelled.
Future<Map<String, dynamic>?> showInvoiceSendSheet(
  BuildContext context, {
  required String invoiceId,
  required String customerName,
  required int grossCents,
  int? paymentTermDays,
}) {
  final theme = invoiceTealTheme(context);
  return showModalBottomSheet<Map<String, dynamic>>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    isDismissible: true,
    backgroundColor: kWhite,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (ctx) => Theme(
      data: theme,
      child: _SendSheet(
        invoiceId: invoiceId,
        customerName: customerName,
        grossCents: grossCents,
        paymentTermDays: paymentTermDays,
      ),
    ),
  );
}

class _SendSheet extends StatefulWidget {
  const _SendSheet({
    required this.invoiceId,
    required this.customerName,
    required this.grossCents,
    this.paymentTermDays,
  });
  final String invoiceId;
  final String customerName;
  final int grossCents;
  final int? paymentTermDays;

  @override
  State<_SendSheet> createState() => _SendSheetState();
}

class _SendSheetState extends State<_SendSheet> {
  bool _sending = false;
  bool _unconfirmed = false;
  Object? _error;

  /// True when the failure leaves the outcome unknown (lost response) or the
  /// server says the invoice is no longer a draft: the invoice is re-read.
  bool _needsRecheck(Object e) {
    final c = InvoiceError.from(e).code;
    return c == InvoiceErrorCode.network ||
        c == InvoiceErrorCode.wrongStatus ||
        c == InvoiceErrorCode.unknown;
  }

  Future<void> _send() async {
    if (_sending) return;
    setState(() {
      _sending = true;
      _error = null;
      _unconfirmed = false;
    });
    try {
      final r = await InvoiceService.sendInvoice(widget.invoiceId);
      if (!mounted) return;
      Navigator.of(context).pop(r);
    } catch (e) {
      if (_needsRecheck(e)) {
        // The response may have been lost: the invoice is the truth. If it is
        // sent, this is a success; "nothing was changed" is only said when the
        // re-read shows a draft.
        try {
          final inv = await InvoiceService.getInvoice(widget.invoiceId);
          if (!mounted) return;
          if (inv != null && !inv.isDraft && inv.invoiceNumber != null) {
            Navigator.of(context).pop(<String, dynamic>{
              'invoice_id': inv.id,
              'invoice_number': inv.invoiceNumber,
              // unknown after a lost response: do not claim a chat failure
              'chat_posted': true,
            });
            return;
          }
          if (inv == null || inv.status == InvoiceStatus.draft) {
            if (!mounted) return;
            setState(() {
              _sending = false;
              _error = e;
            });
            return;
          }
        } catch (_) {
          // could not confirm
        }
        if (!mounted) return;
        setState(() {
          _sending = false;
          _error = e;
          _unconfirmed = true;
        });
        return;
      }
      if (!mounted) return;
      setState(() {
        _sending = false;
        _error = e;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final name = widget.customerName.trim().isEmpty
        ? l10n.invNoCustomerName
        : widget.customerName.trim();
    final days = widget.paymentTermDays;
    return PopScope(
      canPop: !_sending,
      child: SafeArea(
        child: invoiceCapScale(
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Content (and any error) scrolls; the buttons below stay
              // reachable at large text on small screens.
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Align(
                        child: CircleAvatar(
                          backgroundColor: invoiceTealTint,
                          child: Icon(Icons.send_outlined,
                              color: kSecondaryOnTint),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(l10n.invSendTitle(name),
                          textAlign: TextAlign.center,
                          style: kTextStyle.copyWith(
                              color: kNeutralColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 18)),
                      const SizedBox(height: 8),
                      Text(l10n.invSendBody,
                          textAlign: TextAlign.center,
                          style: kTextStyle.copyWith(color: kSubTitleColor)),
                      const SizedBox(height: 12),
                      Text(
                          l10n.invSendTotalLine(
                              invoiceMoney(context, widget.grossCents)),
                          textAlign: TextAlign.center,
                          style: kTextStyle.copyWith(
                              color: kNeutralColor,
                              fontWeight: FontWeight.w600)),
                      if (days != null)
                        Text(l10n.invSendDueLine(l10n.invDueAfterSend(days)),
                            textAlign: TextAlign.center,
                            style: kTextStyle.copyWith(color: kNeutralColor)),
                      const SizedBox(height: 12),
                      const PaymentNoticeBanner(
                          variant: PaymentNoticeVariant.short),
                      if (_error != null) ...[
                        const SizedBox(height: 12),
                        _SendError(error: _error!, unconfirmed: _unconfirmed),
                      ],
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ElevatedButton(
                      style: invoicePrimaryStyle(),
                      onPressed: _sending ? null : _send,
                      child: _sending
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: kWhite))
                          : Text(l10n.invSendConfirm,
                              textAlign: TextAlign.center),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      autofocus: true,
                      style: TextButton.styleFrom(
                          foregroundColor: kSecondaryFill,
                          minimumSize: const Size(48, 48)),
                      onPressed:
                          _sending ? null : () => Navigator.pop(context),
                      child: Text(l10n.invCancel, textAlign: TextAlign.center),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Amber card: "Not sent. Nothing was changed." plus the specific reason when
/// the server gave one (missing details, blocked contact, ...).
class _SendError extends StatelessWidget {
  const _SendError({required this.error, this.unconfirmed = false});
  final Object error;

  /// The outcome could not be confirmed (lost response and the re-read
  /// failed): never claim "nothing was changed" then.
  final bool unconfirmed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (unconfirmed) return InvoiceErrorCard(message: l10n.invSendUnknown);
    final e = InvoiceError.from(error);
    final specific = e.code == InvoiceErrorCode.network ||
            e.code == InvoiceErrorCode.unknown ||
            e.code == InvoiceErrorCode.wrongStatus
        ? null
        : invoiceErrorMessage(l10n, error);
    return InvoiceErrorCard(
      message: specific == null
          ? l10n.invSendFailed
          : '${l10n.invSendFailed}\n$specific',
    );
  }
}
