import 'package:flutter/material.dart';
import 'package:freelancer/core/invoice/invoice_error.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/data/models/seller_invoice_details.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/widgets/constant.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_common.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_detail_screen.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_document_card.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_errors.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_send_sheet.dart';
import 'package:freelancer/screen/widgets/invoice/payment_notice_banner.dart';
import 'package:freelancer/services/invoice_service.dart';

class _Data {
  _Data(this.invoice, this.lines, this.details);
  final Invoice invoice;
  final List<InvoiceLine> lines;
  final SellerInvoiceDetails? details;
}

/// Read-only look at what the employer will get (T-0203 3.6), always read back
/// from the DB so the amounts are the server's. For a draft the seller block
/// comes from the live invoice details, for a sent invoice from the snapshot.
///
/// A draft shows "Send invoice" (confirm sheet, then `send_invoice`). After a
/// successful send the flow screens (editor, picker) are popped and the
/// invoice detail opens with the number the server assigned.
class InvoicePreviewScreen extends StatefulWidget {
  const InvoicePreviewScreen({super.key, required this.invoiceId});
  final String invoiceId;

  @override
  State<InvoicePreviewScreen> createState() => _InvoicePreviewScreenState();
}

class _InvoicePreviewScreenState extends State<InvoicePreviewScreen> {
  _Data? _data;
  Object? _error;
  bool _loading = true;
  bool _sendOpen = false; // one send sheet at a time

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final inv = await InvoiceService.getInvoice(widget.invoiceId);
      if (inv == null) {
        throw const InvoiceError(InvoiceErrorCode.invoiceNotFound);
      }
      final lines = await InvoiceService.listLines(widget.invoiceId);
      final d = inv.isDraft ? await InvoiceService.getMyDetails() : null;
      if (!mounted) return;
      setState(() {
        _data = _Data(inv, lines, d);
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Theme(
      data: invoiceTealTheme(context),
      child: Scaffold(
        backgroundColor: kWhite,
        appBar: AppBar(
          backgroundColor: kWhite,
          elevation: 0,
          scrolledUnderElevation: 0,
          iconTheme: const IconThemeData(color: kNeutralColor),
          centerTitle: true,
          title: Text(l10n.invPreviewTitle,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: kTextStyle.copyWith(
                  color: kNeutralColor, fontWeight: FontWeight.bold)),
        ),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
                ? Padding(
                    padding: const EdgeInsets.all(16),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: InvoiceErrorCard(
                          message: invoiceErrorMessage(l10n, _error!),
                          onRetry: _load),
                    ),
                  )
                : _content(l10n, _data!),
      ),
    );
  }

  Future<void> _send(_Data d) async {
    if (_sendOpen) return;
    _sendOpen = true;
    final l10n = context.l10n;
    final nav = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final Map<String, dynamic>? result;
    try {
      result = await showInvoiceSendSheet(
        context,
        invoiceId: widget.invoiceId,
        customerName: d.invoice.billToName ?? '',
        grossCents: d.invoice.grossTotalCents,
        paymentTermDays: d.details?.paymentTermDays,
      );
    } finally {
      _sendOpen = false;
    }
    if (result == null) return;
    final number = (result['invoice_number'] as String?) ?? '';
    final chatOk = result['chat_posted'] != false;
    // Leave the draft screens (editor, picker, this preview) behind: they
    // would show a sent invoice as an editable draft. Only routes that are
    // not go_router pages are popped.
    nav.popUntil((r) => r.settings is Page || r.isFirst);
    messenger.showSnackBar(SnackBar(
        content: Text(
            chatOk ? l10n.invSentSnack(number) : l10n.invSentNoChat)));
    await nav.push<void>(MaterialPageRoute(
      builder: (_) => InvoiceDetailScreen(
          invoiceId: widget.invoiceId, isSellerHint: true),
    ));
  }

  Widget _content(AppLocalizations l10n, _Data d) {
    final inv = d.invoice;
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (inv.isDraft)
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: StatusColors.neutralBg,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.visibility_outlined,
                                size: 18, color: kNeutralColor),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(l10n.invPreviewChip,
                                  style: kTextStyle.copyWith(
                                      color: kNeutralColor,
                                      fontWeight: FontWeight.w600)),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 12),
                    InvoiceDocumentCard(
                        invoice: inv, lines: d.lines, draftDetails: d.details),
                    const SizedBox(height: 16),
                    const PaymentNoticeBanner(),
                  ],
                ),
              ),
            ),
          ),
        ),
        InvoiceBottomBar(children: [
          if (inv.isDraft)
            ElevatedButton(
              style: invoicePrimaryStyle(),
              onPressed: () => _send(d),
              child: Text(l10n.invSendInvoiceHook,
                  maxLines: 2, textAlign: TextAlign.center),
            ),
          OutlinedButton(
            style: invoiceSecondaryStyle(),
            onPressed: () => Navigator.of(context).maybePop(),
            child: Text(inv.isDraft ? l10n.invPreviewBack : l10n.invBack,
                maxLines: 2, textAlign: TextAlign.center),
          ),
        ]),
      ],
    );
  }
}
