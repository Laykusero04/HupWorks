import 'package:flutter/material.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/seller%20screen/seller%20message/model/chat_model.dart';
import 'package:freelancer/screen/widgets/constant.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_common.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_detail_screen.dart';
import 'package:freelancer/services/invoice_service.dart';
import 'package:intl/intl.dart';

/// Chat card for message types `invoice` and `credit_note` (T-0203 3.8).
/// Role colour: teal for the seller, orange for the employer. The amount sits
/// on its own line and wraps, never truncated, even at NL 2.0x. No IBAN here:
/// the card carries only number, amount, due date and status.
///
/// The data comes from `my_invoices` by `message.invoiceId`. When that row is
/// not readable (older data, no access, backend missing) the card falls back
/// to the plain text line the server wrote, like older builds do.
class ChatInvoiceCard extends StatefulWidget {
  const ChatInvoiceCard({
    super.key,
    required this.message,
    required this.isMine,
    required this.formatTime,
    required this.smallAvatar,
  });

  final Message message;
  final bool isMine;
  final String Function(DateTime) formatTime;
  final Widget smallAvatar;

  @override
  State<ChatInvoiceCard> createState() => _ChatInvoiceCardState();
}

class _ChatInvoiceCardState extends State<ChatInvoiceCard> {
  Invoice? _inv;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    InvoiceService.changes.addListener(_onChanged);
    _load();
  }

  @override
  void dispose() {
    InvoiceService.changes.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) _load();
  }

  Future<void> _load() async {
    final id = widget.message.invoiceId;
    if (id == null) {
      setState(() => _loading = false);
      return;
    }
    try {
      final inv = await InvoiceService.getInvoice(id);
      if (!mounted) return;
      setState(() {
        _inv = inv;
        _loading = false;
      });
    } catch (_) {
      // Logged by the service. Keep an earlier result, else show the text.
      if (mounted) setState(() => _loading = false);
    }
  }

  void _open() {
    final inv = _inv;
    if (inv == null) return;
    Navigator.of(context).push<void>(MaterialPageRoute(
      builder: (_) =>
          InvoiceDetailScreen(invoiceId: inv.id, isSellerHint: inv.isSeller),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final inv = _inv;
    final maxW = (MediaQuery.of(context).size.width * 0.82).clamp(0.0, 420.0);
    final child = _loading && inv == null
        ? const SizedBox(
            height: 56,
            width: 56,
            child: Center(
                child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2))),
          )
        : inv == null
            ? _fallback(context)
            : _card(context, inv, maxW);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment:
            widget.isMine ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!widget.isMine) ...[
            widget.smallAvatar,
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: widget.isMine
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                child,
                const SizedBox(height: 4),
                Padding(
                  padding: EdgeInsets.only(
                      left: widget.isMine ? 0 : 6,
                      right: widget.isMine ? 6 : 0),
                  child: Text(widget.formatTime(widget.message.createdAt),
                      style: kTextStyle.copyWith(
                          color: kLightNeutralColor, fontSize: 10)),
                ),
              ],
            ),
          ),
          if (widget.isMine) const SizedBox(width: 4),
        ],
      ),
    );
  }

  /// Plain bubble with the server's text line (what older builds show).
  Widget _fallback(BuildContext context) {
    return Container(
      constraints:
          BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.72),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: kDarkWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kBorderColorTextField),
      ),
      child: Text(widget.message.content,
          style: kTextStyle.copyWith(color: kNeutralColor)),
    );
  }

  Widget _card(BuildContext context, Invoice inv, double maxW) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final colors = InvoiceRoleColors.of(inv.isSeller);
    final number = inv.invoiceNumber ?? '';
    final title = inv.isCreditNote
        ? l10n.invCardCreditTitle(number)
        : l10n.invCardTitle(number);
    String date(DateTime? d) =>
        d == null ? '' : DateFormat.yMMMd(lang).format(d);
    final sub = inv.isCreditNote
        ? null
        : inv.status == InvoiceStatus.paid
            ? l10n.invCardPaidOn(date(inv.paidOn ?? inv.paidAt))
            : inv.status == InvoiceStatus.cancelled
                ? null
                : inv.dueDate == null
                    ? null
                    : l10n.invCardDue(date(inv.dueDate));
    return Semantics(
      container: true,
      label: '$title, ${invoiceMoney(context, inv.grossTotalCents)}',
      child: Container(
        constraints: BoxConstraints(maxWidth: maxW),
        decoration: BoxDecoration(
          color: kWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: colors.fill.withValues(alpha: 0.35), width: 1.2),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              color: colors.tint,
              child: Wrap(
                spacing: 8,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Icon(Icons.receipt_long_outlined,
                      size: 18, color: colors.onTint),
                  Text(title,
                      style: kTextStyle.copyWith(
                          color: colors.onTint,
                          fontWeight: FontWeight.bold,
                          fontSize: 13)),
                  InvoiceStatusChip(invoice: inv),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(invoiceMoney(context, inv.grossTotalCents),
                      style: kTextStyle.copyWith(
                          color: kNeutralColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          fontFeatures: const [FontFeature.tabularFigures()])),
                  if (sub != null) ...[
                    const SizedBox(height: 4),
                    Text(sub,
                        style: kTextStyle.copyWith(
                            color: kSubTitleColor, fontSize: 13)),
                  ],
                  if (!inv.isCreditNote) ...[
                    const SizedBox(height: 8),
                    Text(l10n.invPaymentNoticeShort,
                        style: kTextStyle.copyWith(
                            color: kSubTitleColor, fontSize: 12, height: 1.3)),
                  ],
                  const SizedBox(height: 12),
                  invoiceCapScale(
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: invoicePrimaryStyle(seller: inv.isSeller),
                        onPressed: _open,
                        child: Text(
                            inv.isCreditNote
                                ? l10n.invCardViewCredit
                                : l10n.invCardView,
                            maxLines: 2,
                            textAlign: TextAlign.center),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
