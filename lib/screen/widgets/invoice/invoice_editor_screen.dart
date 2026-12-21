import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:freelancer/core/invoice/invoice_editor_state.dart';
import 'package:freelancer/core/invoice/invoice_error.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/data/models/seller_invoice_details.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/widgets/constant.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_common.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_countries.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_details_screen.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_errors.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_preview_screen.dart';
import 'package:freelancer/screen/widgets/invoice/payment_notice_banner.dart';
import 'package:freelancer/services/invoice_details_gate.dart';
import 'package:freelancer/services/invoice_service.dart';

/// Opens the seller invoice details form on top of the current screen.
/// Returns true when the seller saved.
Future<bool> openInvoiceDetailsForm(BuildContext context) async {
  final r = await Navigator.of(context).push<bool>(MaterialPageRoute(
    builder: (_) => const InvoiceDetailsScreen(),
  ));
  return r ?? false;
}

class _Loaded {
  _Loaded(this.invoice, this.lines, this.details);
  final Invoice invoice;
  final List<InvoiceLine> lines;
  final SellerInvoiceDetails? details;
}

/// Seller draft editor (T-0207, spec T-0203 3.5).
///
/// Lines are prefilled from the accepted hour reports the seller picked.
/// Totals shown are the DB's, read again after every save; while there are
/// unsaved changes only a labelled estimate is shown. Explicit "Save draft"
/// (also done before Preview). Sending is Phase 3: there is no Send button yet.
///
/// Pops with `'deleted'` after a delete, otherwise `null`.
class InvoiceEditorScreen extends StatefulWidget {
  const InvoiceEditorScreen({super.key, required this.invoiceId});
  final String invoiceId;

  @override
  State<InvoiceEditorScreen> createState() => _InvoiceEditorScreenState();
}

class _InvoiceEditorScreenState extends State<InvoiceEditorScreen> {
  InvoiceDraftState? _state;
  Invoice? _invoice;
  SellerInvoiceDetails? _details;

  bool _loading = true;
  Object? _loadError;
  bool _saving = false;
  bool _submitted = false;
  bool _leaving = false;
  bool _savedOnce = false;
  bool _totalsStale = false;
  Object? _saveError;

  final _ctrls = <String, TextEditingController>{};
  final _focus = <String, FocusNode>{};

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    for (final c in _ctrls.values) {
      c.dispose();
    }
    for (final f in _focus.values) {
      f.dispose();
    }
    super.dispose();
  }

  TextEditingController _ctrl(String key, String initial) =>
      _ctrls.putIfAbsent(key, () => TextEditingController(text: initial));

  FocusNode _node(String key) => _focus.putIfAbsent(key, () => FocusNode());

  Future<_Loaded> _fetch() async {
    final inv = await InvoiceService.getInvoice(widget.invoiceId);
    if (inv == null) {
      throw const InvoiceError(InvoiceErrorCode.invoiceNotFound);
    }
    final lines = await InvoiceService.listLines(widget.invoiceId);
    final d = await InvoiceService.getMyDetails();
    return _Loaded(inv, lines, d);
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _loadError = null;
    });
    try {
      final r = await _fetch();
      if (!mounted) return;
      final lang = Localizations.localeOf(context).languageCode;
      final l10n = context.l10n;
      for (final c in _ctrls.values) {
        c.dispose();
      }
      _ctrls.clear();
      setState(() {
        _invoice = r.invoice;
        _details = r.details;
        _state = InvoiceDraftState.fromSaved(r.invoice, r.lines,
            regime: r.details?.taxRegime ?? TaxRegime.nlStandard,
            localeName: lang,
            autoDescription: (l) => localizedLineDescription(l10n, lang, l));
        if ((_state!.header[HeaderField.billToCountry] ?? '').isEmpty) {
          _state!.header[HeaderField.billToCountry] = 'NL';
          _state!.markSaved();
        }
        _totalsStale = false;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loadError = e;
        _loading = false;
      });
    }
  }

  void _changed() {
    if (!mounted) return;
    setState(() {
      _saveError = null;
    });
  }

  // ---- Actions ---------------------------------------------------------

  Future<bool> _save() async {
    final s = _state;
    if (s == null || _saving) return false;
    FocusScope.of(context).unfocus();
    if (!s.canSave) {
      setState(() {
        _submitted = true;
        _saveError = null;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToFirst());
      return false;
    }
    setState(() {
      _saving = true;
      _saveError = null;
    });
    try {
      await InvoiceService.saveDraft(s.invoiceId,
          header: s.toHeaderJson(), lines: s.toLinesJson());
    } catch (e) {
      if (!mounted) return false;
      setState(() {
        _saving = false;
        _saveError = e;
      });
      return false;
    }
    s.markSaved();
    _savedOnce = true;
    var stale = false;
    Invoice? fresh;
    try {
      fresh = await InvoiceService.getInvoice(s.invoiceId);
    } catch (_) {
      stale = true; // logged by the service
    }
    if (!mounted) return true;
    setState(() {
      _saving = false;
      _submitted = false;
      if (fresh != null) _invoice = fresh;
      _totalsStale = stale || fresh == null;
    });
    return true;
  }

  Future<void> _preview() async {
    final s = _state;
    if (s == null) return;
    if (s.isDirty && !await _save()) return;
    if (!mounted) return;
    await Navigator.of(context).push<void>(MaterialPageRoute(
      builder: (_) => InvoicePreviewScreen(invoiceId: widget.invoiceId),
    ));
  }

  Future<void> _delete() async {
    final l10n = context.l10n;
    final ok = await showInvoiceConfirm(context,
        title: l10n.invDeleteTitle,
        body: l10n.invDeleteBody,
        confirmLabel: l10n.invDelete,
        cancelLabel: l10n.invCancel);
    if (!ok || !mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    final nav = Navigator.of(context);
    setState(() => _saving = true);
    try {
      await InvoiceService.deleteDraft(widget.invoiceId);
      messenger
          .showSnackBar(SnackBar(content: Text(l10n.invDraftDeletedSnack)));
      _leaving = true;
      if (mounted) nav.pop('deleted');
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _saveError = e;
      });
    }
  }

  Future<void> _editDetails() async {
    final saved = await openInvoiceDetailsForm(context);
    if (!saved || !mounted) return;
    try {
      final d = await InvoiceService.getMyDetails();
      if (!mounted) return;
      setState(() {
        _details = d;
        // Regime may have changed: VAT choices and line codes follow it.
        _state?.applyRegime(d?.taxRegime ?? TaxRegime.nlStandard);
      });
    } catch (_) {}
  }

  Future<bool> _confirmDiscard() {
    final l10n = context.l10n;
    return showInvoiceConfirm(context,
        title: l10n.invDiscardTitle,
        body: l10n.invEditorDiscardBody,
        confirmLabel: l10n.invDiscard,
        cancelLabel: l10n.invKeepEditing);
  }

  void _scrollToFirst() {
    final s = _state;
    if (!mounted || s == null) return;
    final keys = <String>[];
    final hi = s.headerIssues();
    for (final f in HeaderField.values) {
      if (hi.containsKey(f)) keys.add('h:${f.name}');
    }
    final li = s.lineIssues();
    for (final l in s.lines) {
      final m = li[l.key];
      if (m == null) continue;
      for (final f in LineField.values) {
        if (m.containsKey(f)) keys.add('l:${l.key}:${f.name}');
      }
    }
    for (final k in keys) {
      final node = _focus[k];
      final ctx = node?.context;
      if (node == null || ctx == null) continue;
      Scrollable.ensureVisible(ctx,
          alignment: 0.1, duration: const Duration(milliseconds: 250));
      node.requestFocus();
      return;
    }
  }

  // ---- Build -----------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final s = _state;
    return Theme(
      data: invoiceTealTheme(context),
      child: PopScope(
        canPop: s == null || !s.isDirty || _leaving,
        onPopInvokedWithResult: (didPop, _) async {
          if (didPop) return;
          final nav = Navigator.of(context);
          if (await _confirmDiscard() && mounted) {
            _leaving = true;
            nav.pop();
          }
        },
        child: Scaffold(
          backgroundColor: kWhite,
          appBar: AppBar(
            backgroundColor: kWhite,
            elevation: 0,
            scrolledUnderElevation: 0,
            iconTheme: const IconThemeData(color: kNeutralColor),
            centerTitle: true,
            title: Text(l10n.invEditorTitle,
                maxLines: 2,
                textAlign: TextAlign.center,
                style: kTextStyle.copyWith(
                    color: kNeutralColor, fontWeight: FontWeight.bold)),
            actions: [
              if (s != null)
                PopupMenuButton<String>(
                  color: kWhite,
                  onSelected: (v) {
                    if (v == 'delete') _delete();
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(
                        value: 'delete',
                        child: Text(l10n.invDeleteDraft,
                            style: kTextStyle.copyWith(color: kNeutralColor))),
                  ],
                ),
            ],
          ),
          body: _loading
              ? const Center(child: CircularProgressIndicator())
              : _loadError != null
                  ? Padding(
                      padding: const EdgeInsets.all(16),
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: InvoiceErrorCard(
                            message: invoiceErrorMessage(l10n, _loadError!),
                            onRetry: _load),
                      ),
                    )
                  : _form(l10n, s!),
        ),
      ),
    );
  }

  Widget _form(AppLocalizations l10n, InvoiceDraftState s) {
    final big = invoiceBigText(context);
    final hi =
        _submitted ? s.headerIssues() : const <HeaderField, EditorIssue>{};
    final li = _submitted
        ? s.lineIssues()
        : const <String, Map<LineField, EditorIssue>>{};
    final showFix = _submitted && (hi.isNotEmpty || li.isNotEmpty);
    final saveMsg =
        _saveError == null ? null : invoiceErrorMessage(l10n, _saveError!);
    final hintText = saveMsg ?? (showFix ? l10n.invFixErrors : null);
    final hint = hintText == null ? null : _hint(hintText);

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (big && hint != null) ...[
                      hint,
                      const SizedBox(height: 12)
                    ],
                    _statusLine(l10n, s),
                    const SizedBox(height: 12),
                    _billToSection(l10n, s, hi),
                    const SizedBox(height: 20),
                    _linesSection(l10n, s, li),
                    const SizedBox(height: 20),
                    _extraSection(l10n, s, hi),
                    const SizedBox(height: 20),
                    _totalsSection(l10n, s),
                    const SizedBox(height: 16),
                    _vatSchemeRow(l10n, s),
                    _payToRow(l10n),
                    ..._blockers(l10n, s),
                    const SizedBox(height: 16),
                    const PaymentNoticeBanner(),
                  ],
                ),
              ),
            ),
          ),
        ),
        InvoiceBottomBar(
          hint: big ? null : hint,
          children: [
            ElevatedButton(
              style: invoicePrimaryStyle(),
              onPressed: _saving ? null : _save,
              child: _saving
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: kWhite))
                  : Text(l10n.invSaveDraft,
                      maxLines: 2, textAlign: TextAlign.center),
            ),
            OutlinedButton(
              style: invoiceSecondaryStyle(),
              onPressed: _saving ? null : _preview,
              child: Text(l10n.invPreview,
                  maxLines: 2, textAlign: TextAlign.center),
            ),
            // Phase 3 hook: "Send invoice" goes here (send_invoice RPC,
            // confirm sheet). Intentionally absent in Phase 2.
          ],
        ),
      ],
    );
  }

  Widget _hint(String text) {
    return invoiceCapScale(Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.error_outline, size: 18, color: Color(0xFFB91C1C)),
        const SizedBox(width: 6),
        Expanded(
          child: Text(text,
              style: kTextStyle.copyWith(
                  color: const Color(0xFFB91C1C), fontSize: 13)),
        ),
      ],
    ));
  }

  /// Did anything ever reach the DB through a save? A draft the server just
  /// created (hour lines, prefilled customer name) is not "saved" work yet:
  /// `updated_at` still equals `created_at`. Without those timestamps (older
  /// rows, tests) fall back to "has any content".
  bool _hasBeenSaved(InvoiceDraftState s) {
    if (_savedOnce) return true;
    final c = _invoice?.createdAt;
    final u = _invoice?.updatedAt;
    if (c != null && u != null) return u.difference(c).inSeconds > 2;
    final blank = s.lines.isEmpty &&
        s.header.entries.every(
            (e) => e.key == HeaderField.billToCountry || e.value.isEmpty);
    return !blank;
  }

  /// Chip + "Draft saved / Unsaved changes" on one wrapping row. "Number
  /// assigned when sent" is a separate muted caption, dropped at large text
  /// (it is on the preview and the list rows) so the header stays short.
  Widget _statusLine(AppLocalizations l10n, InvoiceDraftState s) {
    final dirty = s.isDirty;
    final saved = _hasBeenSaved(s);
    final showState = dirty || saved;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (_invoice != null) InvoiceStatusChip(invoice: _invoice!),
            if (showState)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(dirty ? Icons.edit_note : Icons.cloud_done_outlined,
                      size: 16, color: kSubTitleColor),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(dirty ? l10n.invUnsaved : l10n.invDraftSaved,
                        style: kTextStyle.copyWith(
                            color: kSubTitleColor, fontSize: 12)),
                  ),
                ],
              ),
          ],
        ),
        if (!invoiceBigText(context)) ...[
          const SizedBox(height: 4),
          Text(l10n.invNumberWhenSent,
              style: kTextStyle.copyWith(color: kSubTitleColor, fontSize: 12)),
        ],
      ],
    );
  }

  // ---- Fields ----------------------------------------------------------

  String? _issueText(AppLocalizations l10n, EditorIssue? i,
      {LineField? lineField}) {
    if (i == null) return null;
    return switch (i) {
      EditorIssue.required => l10n.invErrRequired,
      EditorIssue.tooLong => l10n.invErrTooLong,
      EditorIssue.invalidCountry => l10n.invErrCountry,
      EditorIssue.invalidNumber =>
        lineField == LineField.quantity ? l10n.invErrQty : l10n.invErrPrice,
    };
  }

  Widget _text({
    required String key,
    required String initial,
    required String label,
    required ValueChanged<String> onChanged,
    String? error,
    TextInputType? keyboard,
    int minLines = 1,
    int maxLines = 1,
    TextCapitalization caps = TextCapitalization.none,
    List<TextInputFormatter>? formatters,
    bool capScale = false,
    String? hint,
    String? prefix,
  }) {
    final field = TextField(
      controller: _ctrl(key, initial),
      focusNode: _node(key),
      keyboardType: keyboard,
      minLines: minLines,
      maxLines: maxLines,
      textCapitalization: caps,
      inputFormatters: formatters,
      onChanged: (v) {
        onChanged(v);
        _changed();
      },
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixText: prefix,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        errorText: error,
        errorMaxLines: 3,
        border: const OutlineInputBorder(),
        focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: kSecondaryFill, width: 2)),
      ),
    );
    return capScale ? invoiceCapScale(field) : field;
  }

  Widget _headerText(InvoiceDraftState s, HeaderField f, String label,
      Map<HeaderField, EditorIssue> issues,
      {TextCapitalization caps = TextCapitalization.none,
      String? hint,
      int maxLines = 1,
      List<TextInputFormatter>? formatters}) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: _text(
        key: 'h:${f.name}',
        initial: s.header[f] ?? '',
        label: label,
        onChanged: (v) => s.setHeader(f, v),
        error: _issueText(l10n, issues[f]),
        caps: caps,
        hint: hint,
        minLines: 1,
        maxLines: maxLines,
        keyboard: maxLines > 1 ? TextInputType.multiline : null,
        formatters: formatters,
      ),
    );
  }

  Widget _countryField(AppLocalizations l10n, InvoiceDraftState s) {
    final lang = Localizations.localeOf(context).languageCode;
    final cur = (s.header[HeaderField.billToCountry] ?? 'NL').toUpperCase();
    final codes = [...invoiceCountryCodes];
    if (!codes.contains(cur)) codes.add(cur); // legacy value stays selectable
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        key: ValueKey('country-$cur'),
        initialValue: cur,
        isExpanded: true,
        menuMaxHeight: 320,
        decoration: InputDecoration(
          labelText: l10n.invBillToCountry,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          border: const OutlineInputBorder(),
        ),
        items: [
          for (final c in codes)
            DropdownMenuItem(
                value: c, child: Text(invoiceCountryLabel(c, lang))),
        ],
        onChanged: (v) {
          if (v == null) return;
          s.setHeader(HeaderField.billToCountry, v);
          _changed();
        },
      ),
    );
  }

  Widget _sectionTitle(String t) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(t,
            style: kTextStyle.copyWith(
                color: kNeutralColor,
                fontWeight: FontWeight.bold,
                fontSize: 16)),
      );

  Widget _billToSection(AppLocalizations l10n, InvoiceDraftState s,
      Map<HeaderField, EditorIssue> hi) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionTitle(l10n.invSecBillTo),
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(l10n.invBillToHint,
              style: kTextStyle.copyWith(color: kSubTitleColor, fontSize: 12)),
        ),
        _headerText(s, HeaderField.billToName, l10n.invBillToName, hi,
            caps: TextCapitalization.words),
        _headerText(s, HeaderField.billToAddressLine1, l10n.invFieldStreet, hi,
            caps: TextCapitalization.words),
        _headerText(s, HeaderField.billToAddressLine2, l10n.invBillToLine2, hi,
            caps: TextCapitalization.words, hint: l10n.invOptional),
        _headerText(s, HeaderField.billToPostalCode, l10n.invFieldPostal, hi,
            caps: TextCapitalization.characters),
        _headerText(s, HeaderField.billToCity, l10n.invFieldCity, hi,
            caps: TextCapitalization.words),
        _countryField(l10n, s),
        _headerText(s, HeaderField.billToVatId, l10n.invBillToVatId, hi,
            caps: TextCapitalization.characters, hint: l10n.invOptional),
      ],
    );
  }

  Widget _extraSection(AppLocalizations l10n, InvoiceDraftState s,
      Map<HeaderField, EditorIssue> hi) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionTitle(l10n.invSecExtra),
        _headerText(s, HeaderField.reference, l10n.invReference, hi,
            hint: l10n.invOptional),
        _headerText(s, HeaderField.notes, l10n.invNotes, hi,
            caps: TextCapitalization.sentences,
            hint: l10n.invOptional,
            maxLines: 5),
      ],
    );
  }

  // ---- Lines -----------------------------------------------------------

  Widget _linesSection(AppLocalizations l10n, InvoiceDraftState s,
      Map<String, Map<LineField, EditorIssue>> li) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionTitle(l10n.invSecLines),
        if (s.lines.isEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(l10n.invLinesEmpty,
                style: kTextStyle.copyWith(color: kSubTitleColor)),
          ),
        for (var i = 0; i < s.lines.length; i++)
          _lineCard(l10n, s, s.lines[i], i, li[s.lines[i].key] ?? const {}),
        invoiceCapScale(OutlinedButton.icon(
          style: invoiceSecondaryStyle(),
          onPressed: s.canAddLine
              ? () => setState(() {
                    s.addLine();
                    _saveError = null;
                  })
              : null,
          icon: const Icon(Icons.add),
          label: Text(l10n.invAddLine, textAlign: TextAlign.center),
        )),
      ],
    );
  }

  Widget _lineCard(AppLocalizations l10n, InvoiceDraftState s, EditorLine l,
      int index, Map<LineField, EditorIssue> issues) {
    final big = invoiceBigText(context);
    final k = l.key;

    final desc = _text(
      key: 'l:$k:${LineField.description.name}',
      initial: l.description,
      label: l10n.invLineDescription,
      hint: l.isHourLine ? l10n.invOptional : null,
      onChanged: (v) => l.description = v,
      error: _issueText(l10n, issues[LineField.description]),
      minLines: 1,
      maxLines: 4,
      keyboard: TextInputType.multiline,
      caps: TextCapitalization.sentences,
    );

    final qty = l.isHourLine
        ? Text(
            l10n.invLineHoursQty(
                l10n.invHoursAbbrev(invoiceQty(context, l.hourQuantity ?? 0))),
            style: kTextStyle.copyWith(
                color: kNeutralColor, fontWeight: FontWeight.w600))
        : _text(
            key: 'l:$k:${LineField.quantity.name}',
            initial: l.quantityText,
            label: l10n.invLineQty,
            onChanged: (v) => l.quantityText = v,
            error: _issueText(l10n, issues[LineField.quantity],
                lineField: LineField.quantity),
            keyboard: const TextInputType.numberWithOptions(decimal: true),
            formatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            ],
          );

    final price = _text(
      key: 'l:$k:${LineField.price.name}',
      initial: l.priceText,
      label: l10n.invLinePrice,
      prefix: '€ ',
      onChanged: (v) => l.priceText = v,
      error:
          _issueText(l10n, issues[LineField.price], lineField: LineField.price),
      keyboard:
          const TextInputType.numberWithOptions(decimal: true, signed: true),
      formatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,\-]')),
      ],
    );

    final unit = l.isHourLine
        ? null
        : DropdownButtonFormField<InvoiceUnit>(
            key: ValueKey('unit-$k'),
            initialValue: l.unit,
            isExpanded: true,
            decoration: InputDecoration(
                labelText: l10n.invLineUnit,
                border: const OutlineInputBorder()),
            items: [
              for (final u in InvoiceUnit.values)
                DropdownMenuItem(
                    value: u, child: Text(invoiceUnitLabel(l10n, u))),
            ],
            onChanged: (v) {
              if (v == null) return;
              l.unit = v;
              _changed();
            },
          );

    final codes = allowedVatCodes(s.regime);
    final vatCodes = codes.contains(l.vatCode) ? codes : [...codes, l.vatCode];
    // One allowed code (KOR, other): a plain read-only field with normal
    // contrast instead of a disabled dropdown.
    final vat = vatCodes.length <= 1
        ? InputDecorator(
            decoration: InputDecoration(
              labelText: l10n.invLineVat,
              helperText: l10n.invVatLocked,
              helperMaxLines: 2,
              floatingLabelBehavior: FloatingLabelBehavior.always,
              border: const OutlineInputBorder(),
              suffixIcon: const Icon(Icons.lock_outline,
                  size: 18, color: kSubTitleColor),
            ),
            child: Text(invoiceVatLabel(l10n, l.vatCode),
                style: kTextStyle.copyWith(color: kNeutralColor)),
          )
        : DropdownButtonFormField<String>(
            key: ValueKey('vat-$k-${l.vatCode}'),
            initialValue: l.vatCode,
            isExpanded: true,
            decoration: InputDecoration(
                labelText: l10n.invLineVat, border: const OutlineInputBorder()),
            items: [
              for (final c in vatCodes)
                DropdownMenuItem(
                    value: c, child: Text(invoiceVatLabel(l10n, c))),
            ],
            onChanged: (v) {
              if (v == null) return;
              l.vatCode = v;
              _changed();
            },
          );

    Widget pair(Widget a, Widget? b) {
      if (b == null) return a;
      if (big) {
        return Column(children: [a, const SizedBox(height: 12), b]);
      }
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: a),
          const SizedBox(width: 12),
          Expanded(child: b),
        ],
      );
    }

    return Container(
      key: ValueKey('line-$k'),
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kBorderColorTextField),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(l10n.invLineNumber(index + 1),
                    style: kTextStyle.copyWith(
                        color: kNeutralColor, fontWeight: FontWeight.bold)),
              ),
              IconButton(
                tooltip: l10n.invRemoveLine,
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                icon: const Icon(Icons.delete_outline, color: kSubTitleColor),
                onPressed: () => setState(() {
                  s.removeLine(k);
                  _saveError = null;
                }),
              ),
            ],
          ),
          if (l.isHourLine) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.schedule, size: 16, color: kSecondaryOnTint),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(l10n.invLineFromHours,
                      style: kTextStyle.copyWith(
                          color: kSecondaryOnTint, fontSize: 12)),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
          desc,
          const SizedBox(height: 12),
          pair(qty, unit),
          const SizedBox(height: 12),
          pair(price, vat),
        ],
      ),
    );
  }

  // ---- Totals, pay-to, blockers ---------------------------------------

  Widget _totalsSection(AppLocalizations l10n, InvoiceDraftState s) {
    final inv = _invoice;
    final dirty = s.isDirty;
    final est = dirty ? s.estimatedNetCents : null;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: StatusColors.neutralBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _sectionTitle(l10n.invTotalsTitle),
          if (dirty) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.edit_note, size: 18, color: Color(0xFF9A3412)),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                      est == null
                          ? l10n.invUnsaved
                          : '${l10n.invUnsaved}. ${l10n.invEstimate(invoiceMoney(context, est))}',
                      style: kTextStyle.copyWith(
                          color: const Color(0xFF9A3412),
                          fontSize: 13,
                          fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
          if (inv != null) InvoiceTotalsView(invoice: inv, muted: dirty),
          const SizedBox(height: 8),
          Text(
              _totalsStale
                  ? l10n.invTotalsStale
                  : dirty
                      ? l10n.invTotalsUnsavedNote
                      : l10n.invTotalsFromServer,
              style: kTextStyle.copyWith(color: kSubTitleColor, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _vatSchemeRow(AppLocalizations l10n, InvoiceDraftState s) {
    final scheme = switch (s.regime) {
      TaxRegime.nlStandard => l10n.invRegimeStandard,
      TaxRegime.nlKor => l10n.invRegimeKor,
      TaxRegime.other => l10n.invRegimeOtherShort,
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(l10n.invVatSchemeRow(scheme),
          style: kTextStyle.copyWith(color: kNeutralColor)),
    );
  }

  Widget _payToRow(AppLocalizations l10n) {
    final iban = _details?.iban;
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      children: [
        if (iban != null && iban.length >= 6)
          Text(l10n.invPayTo(_maskIban(iban)),
              style: kTextStyle.copyWith(color: kNeutralColor)),
        TextButton(
          style: TextButton.styleFrom(
              foregroundColor: kSecondaryFill, minimumSize: const Size(48, 48)),
          onPressed: _editDetails,
          child: Text(l10n.invEditDetailsLink),
        ),
      ],
    );
  }

  static String _maskIban(String iban) {
    final n = iban.replaceAll(RegExp(r'\s'), '');
    return '${n.substring(0, 2)}•• •••• ${n.substring(n.length - 4)}';
  }

  List<Widget> _blockers(AppLocalizations l10n, InvoiceDraftState s) {
    final list = s.sendBlockers(
        detailsComplete: InvoiceDetailsGate.isComplete(_details));
    if (list.isEmpty) return const [];
    String t(SendBlocker b) => switch (b) {
          SendBlocker.noLines => l10n.invBlkNoLines,
          SendBlocker.billToName => l10n.invBlkName,
          SendBlocker.billToAddress => l10n.invBlkAddress,
          SendBlocker.billToPostalCode => l10n.invBlkPostal,
          SendBlocker.billToCity => l10n.invBlkCity,
          SendBlocker.billToCountry => l10n.invBlkCountry,
          SendBlocker.lineProblem => l10n.invBlkLines,
          SendBlocker.detailsIncomplete => l10n.invBlkDetails,
        };
    return [
      const SizedBox(height: 16),
      Semantics(
        container: true,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: StatusColors.warningBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.invBlockersTitle,
                  style: kTextStyle.copyWith(
                      color: const Color(0xFF9A3412),
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              for (final b in list)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.radio_button_unchecked,
                          size: 16, color: Color(0xFF9A3412)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(t(b),
                            style: kTextStyle.copyWith(
                                color: const Color(0xFF9A3412), fontSize: 13)),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    ];
  }
}
