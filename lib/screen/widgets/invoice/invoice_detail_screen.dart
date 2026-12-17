import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:freelancer/core/invoice/invoice_error.dart';
import 'package:freelancer/core/invoice/invoice_pdf_share.dart';
import 'package:freelancer/core/invoice/invoice_validators.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/widgets/constant.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_common.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_document_card.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_errors.dart';
import 'package:freelancer/screen/widgets/invoice/payment_notice_banner.dart';
import 'package:freelancer/services/invoice_service.dart';
import 'package:intl/intl.dart';

/// Detail of a SENT invoice, a paid or cancelled invoice, or a credit note
/// (drafts use the editor). One screen for both roles, decided by the data:
///
/// * Seller (teal): share PDF, mark paid / undo paid (only the seller),
///   cancel with a credit note, sees the employer's "I've paid" notice.
/// * Employer (orange): pay block with the seller's IBAN from the invoice
///   snapshot (copy buttons), share PDF, "I've paid" notice (once). The
///   employer can never mark an invoice as paid or cancel it.
///
/// Everything shown is read from `my_invoices` / `my_invoice_lines` (the
/// snapshot), refetched on open, after every action, on pull-to-refresh and
/// when an invoice notification arrives ([InvoiceService.changes]).
class InvoiceDetailScreen extends StatefulWidget {
  const InvoiceDetailScreen({
    super.key,
    required this.invoiceId,
    this.isSellerHint,
  });
  final String invoiceId;

  /// Role while loading (theme before the data is there).
  final bool? isSellerHint;

  @override
  State<InvoiceDetailScreen> createState() => _InvoiceDetailScreenState();
}

class _InvoiceDetailScreenState extends State<InvoiceDetailScreen> {
  Invoice? _inv;
  List<InvoiceLine> _lines = const [];
  Object? _error;
  bool _loading = true;
  bool _busy = false;
  bool _dialogOpen = false; // one confirm dialog / action at a time
  final _shareKey = GlobalKey();

  bool get _isSeller => _inv?.isSeller ?? widget.isSellerHint ?? true;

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
    if (!_busy) _load(silent: true);
  }

  Future<void> _load({bool silent = false}) async {
    if (!silent || _inv == null) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final inv = await InvoiceService.getInvoice(widget.invoiceId);
      if (inv == null) {
        throw const InvoiceError(InvoiceErrorCode.invoiceNotFound);
      }
      final lines = await InvoiceService.listLines(widget.invoiceId);
      if (!mounted) return;
      setState(() {
        _inv = inv;
        _lines = lines;
        _loading = false;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      if (silent && _inv != null) return; // keep what is on screen
      setState(() {
        _error = e;
        _loading = false;
      });
    }
  }

  // ---- Actions ---------------------------------------------------------

  /// Runs a write; shows the localised error on failure (the real code is
  /// logged by the service in debug builds) and always refetches, so a stale
  /// status (for example "already paid") is corrected on screen.
  Future<bool> _run(Future<void> Function() action, {String? okMessage}) async {
    if (_busy) return false;
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    var ok = false;
    try {
      await action();
      ok = true;
      if (okMessage != null) {
        messenger.showSnackBar(SnackBar(content: Text(okMessage)));
      }
    } catch (e) {
      messenger.showSnackBar(
          SnackBar(content: Text(invoiceErrorMessage(l10n, e))));
    }
    if (!mounted) return ok;
    setState(() => _busy = false);
    await _load(silent: true);
    return ok;
  }

  Future<void> _share() async {
    final inv = _inv;
    if (inv == null || _busy) return;
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    Rect? origin;
    final box = _shareKey.currentContext?.findRenderObject();
    if (box is RenderBox && box.hasSize) {
      origin = box.localToGlobal(Offset.zero) & box.size;
    }
    setState(() => _busy = true);
    try {
      await InvoicePdfShare.share(inv, _lines, origin: origin);
    } catch (e, st) {
      if (kDebugMode) debugPrint('invoice pdf share failed: $e\n$st');
      messenger.showSnackBar(SnackBar(content: Text(l10n.invPdfFailed)));
    }
    if (mounted) setState(() => _busy = false);
  }

  /// Runs [body] unless another action or dialog is already in flight, so a
  /// double tap cannot open two dialogs or call an RPC twice.
  Future<void> _exclusive(Future<void> Function() body) async {
    if (_busy || _dialogOpen) return;
    _dialogOpen = true;
    try {
      await body();
    } finally {
      _dialogOpen = false;
    }
  }

  Future<void> _markPaid() => _exclusive(_markPaidImpl);
  Future<void> _undoPaid() => _exclusive(_undoPaidImpl);
  Future<void> _cancelInvoice() => _exclusive(_cancelInvoiceImpl);
  Future<void> _iPaid() => _exclusive(_iPaidImpl);

  Future<void> _markPaidImpl() async {
    final inv = _inv!;
    final l10n = context.l10n;
    final choice = await showDialog<_PaidChoice>(
      context: context,
      builder: (ctx) => _MarkPaidDialog(invoice: inv),
    );
    if (choice == null || !mounted) return;
    await _run(
      () => InvoiceService.markPaid(inv.id, paidOn: choice.paidOn),
      okMessage: l10n.invMarkedPaidSnack,
    );
  }

  Future<void> _undoPaidImpl() async {
    final l10n = context.l10n;
    final ok = await showInvoiceConfirm(context,
        title: l10n.invUndoPaidTitle,
        body: l10n.invUndoPaidBody,
        confirmLabel: l10n.invUndoPaid,
        cancelLabel: l10n.invCancel);
    if (!ok || !mounted) return;
    await _run(() => InvoiceService.markUnpaid(widget.invoiceId),
        okMessage: l10n.invUndoPaidSnack);
  }

  Future<void> _cancelInvoiceImpl() async {
    final l10n = context.l10n;
    final reason = await showDialog<String>(
      context: context,
      builder: (ctx) => const _CancelDialog(),
    );
    if (reason == null || !mounted) return;
    final ok = await _run(
        () => InvoiceService.cancelInvoice(widget.invoiceId, reason));
    if (!ok || !mounted) return;
    // `_run` refetched: the cancelled invoice now carries the credit note
    // number the server assigned.
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(l10n.invCreditNoteSnack(_inv?.creditNoteNumber ?? ''))));
  }

  Future<void> _iPaidImpl() async {
    final l10n = context.l10n;
    final ok = await showInvoiceConfirm(context,
        title: l10n.invIPaidTitle,
        body: l10n.invIPaidBody,
        confirmLabel: l10n.invIPaidConfirm,
        cancelLabel: l10n.invCancel,
        seller: false);
    if (!ok || !mounted) return;
    // No snackbar: the "You told the freelancer ..." note appears on screen.
    await _run(() => InvoiceService.notifyPaid(widget.invoiceId));
  }

  void _open(String id) {
    Navigator.of(context).push<void>(MaterialPageRoute(
      builder: (_) => InvoiceDetailScreen(
          invoiceId: id, isSellerHint: _isSeller),
    ));
  }

  Future<void> _copy(String text) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(ClipboardData(text: text));
    messenger.showSnackBar(SnackBar(content: Text(l10n.invCopied)));
  }

  // ---- Build -----------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final seller = _isSeller;
    final title = (_inv?.isCreditNote ?? false)
        ? l10n.invDetailTitleCredit
        : l10n.invDetailTitle;
    return Theme(
      data: invoiceRoleTheme(context, seller),
      child: Scaffold(
        backgroundColor: kWhite,
        appBar: AppBar(
          backgroundColor: kWhite,
          elevation: 0,
          scrolledUnderElevation: 0,
          iconTheme: const IconThemeData(color: kNeutralColor),
          centerTitle: true,
          title: Text(title,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: kTextStyle.copyWith(
                  color: kNeutralColor, fontWeight: FontWeight.bold)),
        ),
        // The action bar is the Scaffold's bottom bar, so snackbars appear
        // above it instead of covering the buttons.
        bottomNavigationBar: (_inv == null || _loading || _error != null)
            ? null
            : InvoiceBottomBar(children: _actions(l10n, _inv!)),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
                ? Padding(
                    padding: const EdgeInsets.all(16),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: InvoiceErrorCard(
                          seller: seller,
                          message: invoiceErrorMessage(l10n, _error!),
                          onRetry: _load),
                    ),
                  )
                : _content(l10n, _inv!),
      ),
    );
  }

  Widget _content(AppLocalizations l10n, Invoice inv) {
    final seller = inv.isSeller;
    final lang = Localizations.localeOf(context).languageCode;
    final colors = InvoiceRoleColors.of(seller);
    String date(DateTime? v) =>
        v == null ? '' : DateFormat.yMMMd(lang).format(v);

    final canPayBlock = !seller &&
        !inv.isCreditNote &&
        inv.status == InvoiceStatus.sent &&
        (inv.sellerIban ?? '').isNotEmpty;

    final body = <Widget>[
      _header(l10n, inv, lang),
      const SizedBox(height: 12),
      ..._statusNotes(l10n, inv, date),
      if (canPayBlock) ...[
        _payBlock(l10n, inv, date),
        const SizedBox(height: 12),
      ],
      // Only while payment is still open: paid, cancelled and credit notes
      // need no "pay directly" reminder.
      if (!inv.isCreditNote && inv.status == InvoiceStatus.sent) ...[
        PaymentNoticeBanner(
            variant: seller
                ? PaymentNoticeVariant.full
                : PaymentNoticeVariant.employer),
        const SizedBox(height: 12),
      ],
      InvoiceDocumentCard(
        invoice: inv,
        lines: _lines,
        showIban: seller,
        showStatusRow: false,
      ),
      const SizedBox(height: 12),
      _history(l10n, inv, date),
      if (seller && _canCancel(inv)) ...[
        const SizedBox(height: 12),
        invoiceCapScale(
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFB91C1C),
              side: const BorderSide(color: Color(0xFFB91C1C)),
              minimumSize: const Size(48, 48),
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            icon: const Icon(Icons.block, size: 18),
            onPressed: _busy ? null : _cancelInvoice,
            label: Text(l10n.invCancelInvoice,
                maxLines: 2, textAlign: TextAlign.center),
          ),
        ),
      ],
    ];

    return RefreshIndicator(
      color: colors.fill,
      onRefresh: () => _load(silent: true),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: body,
            ),
          ),
        ),
      ),
    );
  }

  bool _canCancel(Invoice inv) =>
      !inv.isCreditNote &&
      (inv.status == InvoiceStatus.sent || inv.status == InvoiceStatus.paid);

  /// Bottom buttons, primary first. Role gating lives here: the employer list
  /// never contains mark-paid, undo or cancel.
  List<Widget> _actions(AppLocalizations l10n, Invoice inv) {
    final seller = inv.isSeller;
    Widget label(String t) =>
        Text(t, maxLines: 2, textAlign: TextAlign.center);
    final share = KeyedSubtree(
      key: _shareKey,
      child: ElevatedButton(
          style: invoicePrimaryStyle(seller: seller),
          onPressed: _busy ? null : _share,
          child: label(l10n.invSharePdf)),
    );
    final shareSecondary = KeyedSubtree(
      key: _shareKey,
      child: OutlinedButton(
          style: invoiceSecondaryStyle(seller: seller),
          onPressed: _busy ? null : _share,
          child: label(l10n.invSharePdf)),
    );
    if (seller) {
      if (!inv.isCreditNote && inv.status == InvoiceStatus.sent) {
        return [
          ElevatedButton(
            style: invoicePrimaryStyle(),
            onPressed: _busy ? null : _markPaid,
            child: label(l10n.invMarkPaid),
          ),
          shareSecondary,
        ];
      }
      if (!inv.isCreditNote && inv.status == InvoiceStatus.paid) {
        return [
          share,
          OutlinedButton(
            style: invoiceSecondaryStyle(),
            onPressed: _busy ? null : _undoPaid,
            child: label(l10n.invUndoPaid),
          ),
        ];
      }
      return [share];
    }
    // Employer.
    if (!inv.isCreditNote &&
        inv.status == InvoiceStatus.sent &&
        !inv.employerSentPaidNotice) {
      return [
        share,
        OutlinedButton(
          style: invoiceSecondaryStyle(seller: false),
          onPressed: _busy ? null : _iPaid,
          child: label(l10n.invIPaid),
        ),
      ];
    }
    return [share];
  }

  Widget _header(AppLocalizations l10n, Invoice inv, String lang) {
    final colors = InvoiceRoleColors.of(inv.isSeller);
    final seller = inv.isSeller;
    final who = seller
        ? (inv.billToName ?? '').trim()
        : (inv.sellerLegalName ?? '').trim();
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.tint,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Icon(Icons.receipt_long_outlined, color: colors.onTint),
              if (inv.invoiceNumber != null)
                Text(inv.invoiceNumber!,
                    style: kTextStyle.copyWith(
                        color: colors.onTint,
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
              InvoiceStatusChip(invoice: inv),
              if (inv.isOverdue &&
                  inv.status == InvoiceStatus.sent &&
                  !inv.isCreditNote)
                _overdueChip(l10n, inv, lang),
            ],
          ),
          if (who.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(seller ? who : l10n.invFromSeller(who),
                style: kTextStyle.copyWith(color: colors.onTint)),
          ],
          const SizedBox(height: 6),
          // One line, scaled down when needed: a number never splits mid-way.
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(invoiceMoney(context, inv.grossTotalCents),
                maxLines: 1,
                style: kTextStyle.copyWith(
                    color: kNeutralColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                    fontFeatures: const [FontFeature.tabularFigures()])),
          ),
        ],
      ),
    );
  }

  Widget _overdueChip(AppLocalizations l10n, Invoice inv, String lang) {
    return invoiceCapScale(Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
          color: StatusColors.warningBg,
          borderRadius: BorderRadius.circular(999)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.schedule, size: 14, color: Color(0xFF9A3412)),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
              inv.dueDate == null
                  ? l10n.invStatusOverdue
                  : l10n.invOverdueSince(
                      DateFormat.yMMMd(lang).format(inv.dueDate!)),
              style: kTextStyle.copyWith(
                  color: const Color(0xFF9A3412),
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
        ),
      ]),
    ));
  }

  /// Notice colour rule: grey = information, role tint = selected/active,
  /// amber = needs attention (the seller must check their bank).
  Widget _note(IconData icon, String text,
      {String? title, bool attention = false, Widget? action}) {
    final bg = attention ? StatusColors.warningBg : StatusColors.neutralBg;
    final fg = attention ? const Color(0xFF9A3412) : kNeutralColor;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(12, 12, 12, action == null ? 12 : 2),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          border: attention
              ? Border.all(color: const Color(0xFFFDBA74))
              : Border.all(color: kBorderColorTextField),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: fg),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title != null)
                    Text(title,
                        style: kTextStyle.copyWith(
                            color: fg, fontWeight: FontWeight.bold)),
                  Text(text,
                      style: kTextStyle.copyWith(
                          color: kNeutralColor, fontSize: 13, height: 1.35)),
                  if (action != null) action,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _linkButton(String label, VoidCallback onTap, {required bool seller}) =>
      invoiceCapScale(Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton(
          style: TextButton.styleFrom(
              foregroundColor: InvoiceRoleColors.of(seller).fill,
              minimumSize: const Size(48, 48),
              padding: EdgeInsets.zero),
          onPressed: onTap,
          child: Text(label, maxLines: 2),
        ),
      ));

  List<Widget> _statusNotes(
      AppLocalizations l10n, Invoice inv, String Function(DateTime?) date) {
    final seller = inv.isSeller;
    final out = <Widget>[];
    if (inv.isCreditNote) {
      out.add(_note(
          Icons.info_outline,
          seller ? l10n.invRefundOutside : l10n.invCreditNoteEmployer,
          title: (inv.creditsInvoiceNumber ?? '').isEmpty
              ? null
              : l10n.invCreditFor(inv.creditsInvoiceNumber!),
          action: (inv.creditsInvoiceId == null ||
                  (inv.creditsInvoiceNumber ?? '').isEmpty)
              ? null
              : _linkButton(l10n.invOpenOriginal(inv.creditsInvoiceNumber!),
                  () => _open(inv.creditsInvoiceId!),
                  seller: seller)));
      return out;
    }
    switch (inv.status) {
      case InvoiceStatus.sent:
        if (seller && inv.employerSentPaidNotice) {
          out.add(_note(
              Icons.notifications_active_outlined, l10n.invSellerNoticeBody,
              title:
                  '${l10n.invSellerNoticeTitle} (${date(inv.employerPaidNoticeAt)})',
              attention: true));
        } else if (!seller && inv.employerSentPaidNotice) {
          out.add(_note(Icons.check_circle_outline,
              l10n.invIPaidDone(date(inv.employerPaidNoticeAt))));
        }
      case InvoiceStatus.paid:
        final when = date(inv.paidOn ?? inv.paidAt);
        out.add(_note(Icons.check_circle_outline,
            seller ? l10n.invPaidOnLabel(when) : l10n.invPaidByFreelancer(when)));
      case InvoiceStatus.cancelled:
        out.add(_note(
            Icons.block,
            seller
                ? [
                    if ((inv.cancelReason ?? '').isNotEmpty)
                      l10n.invReasonLine(inv.cancelReason!),
                    if (inv.paidAt != null) l10n.invRefundOutside,
                  ].join('\n')
                : l10n.invCancelledEmployer,
            title: (inv.creditNoteNumber ?? '').isEmpty
                ? null
                : l10n.invCreditedBy(inv.creditNoteNumber!),
            action: (inv.creditNoteId == null)
                ? null
                : _linkButton(l10n.invOpenCreditNote,
                    () => _open(inv.creditNoteId!),
                    seller: seller)));
      case InvoiceStatus.draft:
        break;
    }
    return out;
  }

  /// Employer pay block: seller name, amount, IBAN (from the invoice
  /// snapshot only), payment reference, due date, copy buttons.
  Widget _payBlock(
      AppLocalizations l10n, Invoice inv, String Function(DateTime?) date) {
    final colors = InvoiceRoleColors.of(false);
    final name = (inv.sellerLegalName ?? '').trim();
    final iban = InvoiceValidators.groupIban(inv.sellerIban!);
    Widget row(String label, String value,
        {String? copy,
        String? copyLabel,
        bool bold = false,
        Color? color}) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: kTextStyle.copyWith(
                          color: kSubTitleColor, fontSize: 12)),
                  Text(value,
                      style: kTextStyle.copyWith(
                          color: color ?? kNeutralColor,
                          fontWeight: bold ? FontWeight.bold : FontWeight.w600,
                          fontFeatures: const [FontFeature.tabularFigures()])),
                ],
              ),
            ),
            if (copy != null)
              IconButton(
                tooltip: copyLabel,
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                icon: Icon(Icons.copy_outlined, color: colors.fill),
                onPressed: () => _copy(copy),
              ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.fill, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
              name.isEmpty ? l10n.invPayBlockTitleNoName : l10n.invPayBlockTitle(name),
              style: kTextStyle.copyWith(
                  color: kNeutralColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16)),
          const SizedBox(height: 6),
          row(l10n.invAmountLabel, invoiceMoney(context, inv.grossTotalCents),
              bold: true),
          row(l10n.invIbanLabel, iban,
              copy: inv.sellerIban!.replaceAll(' ', ''),
              copyLabel: l10n.invCopyIban),
          if (name.isNotEmpty) row(l10n.invAccountHolderLabel, name),
          if ((inv.sellerBic ?? '').isNotEmpty)
            row(l10n.invBicLabel, inv.sellerBic!),
          if ((inv.invoiceNumber ?? '').isNotEmpty)
            row(l10n.invPayRefLabel, inv.invoiceNumber!,
                copy: inv.invoiceNumber, copyLabel: l10n.invCopyRef),
          if (inv.dueDate != null)
            inv.isOverdue
                ? row(l10n.invDueDate,
                    '${date(inv.dueDate)} · ${l10n.invOverdueWord}',
                    color: const Color(0xFF9A3412), bold: true)
                : row(l10n.invDueDate, date(inv.dueDate)),
        ],
      ),
    );
  }

  Widget _history(
      AppLocalizations l10n, Invoice inv, String Function(DateTime?) date) {
    final items = <String>[
      if (inv.sentAt != null) l10n.invTlSent(date(inv.sentAt)),
      if (inv.employerPaidNoticeAt != null && !inv.isCreditNote)
        l10n.invTlNotice(date(inv.employerPaidNoticeAt)),
      if (inv.status == InvoiceStatus.paid && inv.paidAt != null)
        l10n.invPaidOnLabel(date(inv.paidOn ?? inv.paidAt)),
      if (inv.status == InvoiceStatus.cancelled && inv.cancelledAt != null)
        l10n.invTlCancelled(date(inv.cancelledAt)),
    ];
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.invHistoryTitle,
            style: kTextStyle.copyWith(
                color: kNeutralColor, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        for (final t in items)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Icon(Icons.circle, size: 8, color: kSubTitleColor),
                ),
                const SizedBox(width: 8),
                Expanded(
                    child: Text(t,
                        style: kTextStyle.copyWith(color: kSubTitleColor))),
              ],
            ),
          ),
      ],
    );
  }
}

class _PaidChoice {
  const _PaidChoice(this.paidOn);

  /// Null = today (the server default).
  final DateTime? paidOn;
}

/// "Mark as paid?" with an optional date the money arrived (default today).
class _MarkPaidDialog extends StatefulWidget {
  const _MarkPaidDialog({required this.invoice});
  final Invoice invoice;

  @override
  State<_MarkPaidDialog> createState() => _MarkPaidDialogState();
}

class _MarkPaidDialogState extends State<_MarkPaidDialog> {
  late DateTime _today;
  late DateTime _date;
  bool _changed = false;

  @override
  void initState() {
    super.initState();
    final n = DateTime.now();
    _today = DateTime(n.year, n.month, n.day);
    _date = _today;
  }

  Future<void> _pick() async {
    final first = widget.invoice.issueDate ?? DateTime(2020);
    final picked = await showDatePicker(
      context: context,
      initialDate: _date.isBefore(first) ? first : _date,
      firstDate: first.isAfter(_today) ? _today : first,
      lastDate: _today,
      // The picker is a route above this dialog's Theme: re-apply teal.
      builder: (ctx, child) {
        final base = invoiceTealTheme(ctx);
        // Full teal (buttons too) and text scale capped so day numbers and the
        // month title stay readable at large text.
        return Theme(
          data: base.copyWith(
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: kSecondaryFill),
            ),
            datePickerTheme: const DatePickerThemeData(
              confirmButtonStyle: ButtonStyle(
                foregroundColor: WidgetStatePropertyAll(kSecondaryFill),
              ),
              cancelButtonStyle: ButtonStyle(
                foregroundColor: WidgetStatePropertyAll(kSecondaryFill),
              ),
            ),
          ),
          child: invoiceCapScale(child!),
        );
      },
    );
    if (picked != null && mounted) {
      setState(() {
        _date = picked;
        _changed = picked != _today;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    return Theme(
      data: invoiceTealTheme(context),
      child: invoiceCapScale(
        AlertDialog(
          scrollable: true,
          title: Text(l10n.invMarkPaidTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.invMarkPaidBody),
                const SizedBox(height: 12),
                Text(l10n.invPaidOnLabel(DateFormat.yMMMd(lang).format(_date)),
                    style: kTextStyle.copyWith(
                        color: kNeutralColor, fontWeight: FontWeight.w600)),
                TextButton(
                  style: TextButton.styleFrom(
                      foregroundColor: kSecondaryFill,
                      minimumSize: const Size(48, 48),
                      padding: EdgeInsets.zero,
                      alignment: AlignmentDirectional.centerStart),
                  onPressed: _pick,
                  child: Text(l10n.invPaidOnChange),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              style: TextButton.styleFrom(
                  foregroundColor: kSecondaryFill,
                  minimumSize: const Size(48, 48)),
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.invCancel),
            ),
            TextButton(
              style: TextButton.styleFrom(
                  foregroundColor: kSecondaryFill,
                  minimumSize: const Size(48, 48)),
              onPressed: () => Navigator.pop(
                  context, _PaidChoice(_changed ? _date : null)),
              child: Text(l10n.invMarkPaidConfirm),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Cancel this invoice?" with a required reason (1..500 characters).
class _CancelDialog extends StatefulWidget {
  const _CancelDialog();

  @override
  State<_CancelDialog> createState() => _CancelDialogState();
}

class _CancelDialogState extends State<_CancelDialog> {
  final _c = TextEditingController();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ok = _c.text.trim().isNotEmpty;
    return Theme(
      data: invoiceTealTheme(context),
      child: invoiceCapScale(
        AlertDialog(
          scrollable: true,
          title: Text(l10n.invCancelInvTitle),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.invCancelInvBody),
                const SizedBox(height: 12),
                TextField(
                  controller: _c,
                  maxLength: 500,
                  minLines: 1,
                  maxLines: 4,
                  textCapitalization: TextCapitalization.sentences,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    labelText: l10n.invCancelReasonLabel,
                    helperText: l10n.invCancelReasonHelper,
                    helperMaxLines: 2,
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    border: const OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              style: TextButton.styleFrom(
                  foregroundColor: kSecondaryFill,
                  minimumSize: const Size(48, 48)),
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.invBack),
            ),
            TextButton(
              style: TextButton.styleFrom(
                  foregroundColor: kSecondaryFill,
                  minimumSize: const Size(48, 48)),
              onPressed: ok ? () => Navigator.pop(context, _c.text.trim()) : null,
              child: Text(l10n.invCancelInvConfirm),
            ),
          ],
        ),
      ),
    );
  }
}
