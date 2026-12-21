import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:freelancer/core/invoice/invoice_error.dart';
import 'package:freelancer/core/invoice/invoice_validators.dart';
import 'package:freelancer/data/models/seller_invoice_details.dart';
import 'package:freelancer/l10n/l10n.dart';
import 'package:freelancer/screen/widgets/constant.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_errors.dart';
import 'package:freelancer/services/invoice_service.dart';

/// Light cyan tint behind text in [kSecondaryOnTint].
const _tealTint = Color(0xFFE0F7FA);

typedef InvoiceDetailsLoader = Future<SellerInvoiceDetails?> Function();
typedef InvoiceDetailsSaver = Future<void> Function(SellerInvoiceDetails d);

/// Seller "Invoice details" form (T-0206, spec T-0203 section 3.2).
///
/// Country NL (default) shows the Dutch form (name, address, KvK, BTW id, IBAN,
/// VAT regime, payment term); any other country shows the simple form (free
/// text tax id, tax name, tax rate). Seller teal. Save is allowed only when the
/// regime's required fields are valid; the DB re-checks everything.
///
/// Returns `true` from `Navigator.pop` after a successful save so a caller
/// (the Phase 2 gate) can continue where it left off.
class InvoiceDetailsScreen extends StatefulWidget {
  const InvoiceDetailsScreen({
    super.key,
    this.loader = InvoiceService.getMyDetails,
    this.saver = InvoiceService.saveMyDetails,
    this.onSaved,
  });

  final InvoiceDetailsLoader loader;
  final InvoiceDetailsSaver saver;

  /// Called after a successful save. Default: pop the screen with `true`.
  final VoidCallback? onSaved;

  @override
  State<InvoiceDetailsScreen> createState() => _InvoiceDetailsScreenState();
}

class _InvoiceDetailsScreenState extends State<InvoiceDetailsScreen> {
  static const _termChoices = [7, 14, 30];

  final _name = TextEditingController();
  final _street = TextEditingController();
  final _postal = TextEditingController();
  final _city = TextEditingController();
  final _kvk = TextEditingController();
  final _vatId = TextEditingController();
  final _iban = TextEditingController();
  final _bic = TextEditingController();
  final _countryCode = TextEditingController();
  final _taxLabel = TextEditingController();
  final _taxRate = TextEditingController();

  final _focus = <InvoiceDetailsField, FocusNode>{};
  final _touched = <InvoiceDetailsField>{};

  bool _loading = true;
  bool _loadFailed = false;
  bool _saving = false;
  bool _submitted = false;
  bool _hadRow = false;
  bool _isOther = false; // country mode: false = Netherlands
  TaxRegime _nlRegime = TaxRegime.nlStandard;
  int _term = SellerInvoiceDetails.defaultPaymentTermDays;
  SellerInvoiceDetails? _initial;

  /// Columns the form does not show; carried through so a save never wipes them.
  String? _tradeName;
  String? _addressLine2;
  String? _invoiceFooter;
  InvoiceError? _serverError;

  List<TextEditingController> get _controllers => [
        _name,
        _street,
        _postal,
        _city,
        _kvk,
        _vatId,
        _iban,
        _bic,
        _countryCode,
        _taxLabel,
        _taxRate,
      ];

  @override
  void initState() {
    super.initState();
    for (final c in _controllers) {
      c.addListener(_onChanged);
    }
    _load();
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focus.values) {
      f.dispose();
    }
    super.dispose();
  }

  FocusNode _node(InvoiceDetailsField f) => _focus.putIfAbsent(f, () {
        final n = FocusNode();
        n.addListener(() {
          if (!n.hasFocus && mounted) {
            if (f == InvoiceDetailsField.iban) _regroupIban();
            setState(() => _touched.add(f));
          }
        });
        return n;
      });

  void _regroupIban() {
    final t = _iban.text;
    if (t.trim().isEmpty) return;
    final g = InvoiceValidators.groupIban(t);
    if (g != t) _iban.text = g;
  }

  void _onChanged() {
    if (!mounted || _loading) return;
    setState(() => _serverError = null);
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _loadFailed = false;
    });
    SellerInvoiceDetails? d;
    var failed = false;
    try {
      d = await widget.loader();
    } catch (_) {
      failed = true; // already logged by the service
    }
    if (!mounted) return;
    if (!failed) _fill(d);
    setState(() {
      _loading = false;
      _loadFailed = failed;
      _hadRow = d != null;
    });
  }

  void _fill(SellerInvoiceDetails? d) {
    for (final c in _controllers) {
      c.removeListener(_onChanged);
    }
    final v = d ?? const SellerInvoiceDetails();
    _isOther = v.taxRegime == TaxRegime.other;
    _nlRegime = _isOther ? TaxRegime.nlStandard : v.taxRegime;
    _name.text = v.legalName ?? '';
    _street.text = v.addressLine1 ?? '';
    _postal.text = v.postalCode ?? '';
    _city.text = v.city ?? '';
    _kvk.text = v.kvkNumber ?? '';
    _vatId.text = v.vatId ?? '';
    _iban.text = v.iban == null ? '' : InvoiceValidators.groupIban(v.iban!);
    _bic.text = v.bic ?? '';
    _countryCode.text = _isOther ? v.country : '';
    _taxLabel.text = v.otherTaxLabel ?? '';
    _taxRate.text = v.otherTaxRateBp == null
        ? ''
        : InvoiceValidators.bpToPercentText(v.otherTaxRateBp!);
    _term = v.paymentTermDays;
    _tradeName = v.tradeName;
    _addressLine2 = v.addressLine2;
    _invoiceFooter = v.invoiceFooter;
    _initial = _current();
    for (final c in _controllers) {
      c.addListener(_onChanged);
    }
  }

  SellerInvoiceDetails _current() {
    String? t(TextEditingController c) {
      final s = c.text.trim();
      return s.isEmpty ? null : s;
    }

    final ibanText = _iban.text.trim().isEmpty
        ? null
        : InvoiceValidators.normalizeIban(_iban.text);
    final vat = _vatId.text.trim().isEmpty
        ? null
        : (_isOther
            ? _vatId.text.trim()
            : InvoiceValidators.normalizeVatId(_vatId.text));
    final bic = _bic.text.trim().isEmpty
        ? null
        : _bic.text.replaceAll(RegExp(r'\s'), '').toUpperCase();
    return SellerInvoiceDetails(
      legalName: t(_name),
      tradeName: _tradeName,
      addressLine1: t(_street),
      addressLine2: _addressLine2,
      postalCode: t(_postal),
      city: t(_city),
      country: _isOther ? _countryCode.text.trim().toUpperCase() : 'NL',
      taxRegime: _isOther ? TaxRegime.other : _nlRegime,
      kvkNumber: t(_kvk),
      vatId: vat,
      otherTaxLabel: _isOther ? t(_taxLabel) : null,
      otherTaxRateBp:
          _isOther ? InvoiceValidators.percentToBp(_taxRate.text) : null,
      iban: ibanText,
      bic: bic,
      paymentTermDays: _term,
      invoiceFooter: _invoiceFooter,
    );
  }

  Map<InvoiceDetailsField, InvoiceFieldIssue> _issues() {
    final d = _current();
    final m = InvoiceValidators.validate(d);
    if (_isOther) {
      // A typed but unparsable rate is "invalid", not "required".
      if (_taxRate.text.trim().isNotEmpty && d.otherTaxRateBp == null) {
        m[InvoiceDetailsField.otherTaxRate] = InvoiceFieldIssue.invalid;
      }
      // The simple form has no KvK field: ignore it.
      m.remove(InvoiceDetailsField.kvkNumber);
      // An empty country code is "required" in this form.
      if (_countryCode.text.trim().isEmpty) {
        m[InvoiceDetailsField.country] = InvoiceFieldIssue.required;
      }
    }
    return m;
  }

  bool get _dirty => !_loading && !_loadFailed && _current() != _initial;

  String? _shown(InvoiceDetailsField f,
      Map<InvoiceDetailsField, InvoiceFieldIssue> issues) {
    final l10n = context.l10n;
    final server = _serverError;
    if (server != null && server.field == f) {
      return invoiceFieldIssueText(l10n, f, InvoiceFieldIssue.invalid);
    }
    final issue = issues[f];
    if (issue == null) return null;
    if (!_submitted && !_touched.contains(f)) return null;
    // Required hints only after the user left the field or tried to save.
    return invoiceFieldIssueText(l10n, f, issue);
  }

  static const _fieldOrder = [
    InvoiceDetailsField.country,
    InvoiceDetailsField.legalName,
    InvoiceDetailsField.addressLine1,
    InvoiceDetailsField.postalCode,
    InvoiceDetailsField.city,
    InvoiceDetailsField.kvkNumber,
    InvoiceDetailsField.vatId,
    InvoiceDetailsField.otherTaxLabel,
    InvoiceDetailsField.otherTaxRate,
    InvoiceDetailsField.iban,
    InvoiceDetailsField.bic,
  ];

  /// After a failed save: bring the first invalid field into view and focus it.
  void _scrollToFirst(Map<InvoiceDetailsField, InvoiceFieldIssue> issues) {
    if (!mounted) return;
    for (final f in _fieldOrder) {
      if (!issues.containsKey(f)) continue;
      final node = _focus[f];
      final ctx = node?.context;
      if (node == null || ctx == null) continue;
      Scrollable.ensureVisible(ctx,
          alignment: 0.1, duration: const Duration(milliseconds: 250));
      node.requestFocus();
      return;
    }
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    final issues = _issues();
    setState(() {
      _submitted = true;
      _serverError = null;
    });
    if (issues.isNotEmpty) {
      WidgetsBinding.instance
          .addPostFrameCallback((_) => _scrollToFirst(issues));
      return;
    }
    setState(() => _saving = true);
    try {
      await widget.saver(_current());
      if (!mounted) return;
      _initial = _current();
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.invSavedSnack)));
      setState(() => _saving = false);
      final cb = widget.onSaved;
      if (cb != null) {
        cb();
      } else {
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _serverError = InvoiceError.from(e);
      });
    }
  }

  /// Seller teal regardless of where the screen is mounted.
  ThemeData _tealTheme() {
    final base = Theme.of(context);
    return base.copyWith(
      colorScheme: base.colorScheme.copyWith(
        primary: kSecondaryFill,
        secondary: kSecondaryFill,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: kSecondaryFill,
        selectionHandleColor: kSecondaryFill,
      ),
      progressIndicatorTheme:
          const ProgressIndicatorThemeData(color: kSecondaryFill),
    );
  }

  /// True from text scale 1.5 up: the hint moves into the scroll content.
  bool get _bigText => MediaQuery.textScalerOf(context).scale(10) >= 15;

  Future<bool> _confirmDiscard() async {
    final l10n = context.l10n;
    final theme = _tealTheme();
    final r = await showDialog<bool>(
      context: context,
      builder: (ctx) => Theme(
        data: theme,
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.3,
          child: AlertDialog(
            title: Text(l10n.invDiscardTitle),
            content: Text(l10n.invDiscardBody),
            actions: [
              TextButton(
                style: TextButton.styleFrom(
                    foregroundColor: kSecondaryFill,
                    minimumSize: const Size(48, 48)),
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.invKeepEditing),
              ),
              TextButton(
                style: TextButton.styleFrom(
                    foregroundColor: kSecondaryFill,
                    minimumSize: const Size(48, 48)),
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n.invDiscard),
              ),
            ],
          ),
        ),
      ),
    );
    return r ?? false;
  }

  void _switchCountry(bool other) {
    if (other == _isOther) return;
    setState(() {
      _isOther = other;
      // Shared fields stay; the tax fields swap, so clear them.
      _kvk.clear();
      _vatId.clear();
      _taxLabel.clear();
      _taxRate.clear();
      _countryCode.clear();
      _touched.removeAll([
        InvoiceDetailsField.kvkNumber,
        InvoiceDetailsField.vatId,
        InvoiceDetailsField.country,
        InvoiceDetailsField.otherTaxLabel,
        InvoiceDetailsField.otherTaxRate,
      ]);
      _nlRegime = TaxRegime.nlStandard;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = _tealTheme();

    return Theme(
      data: theme,
      child: PopScope(
        canPop: !_dirty || _saving,
        onPopInvokedWithResult: (didPop, _) async {
          if (didPop) return;
          final nav = Navigator.of(context);
          if (await _confirmDiscard() && mounted) nav.pop();
        },
        child: Scaffold(
          backgroundColor: kWhite,
          appBar: AppBar(
            backgroundColor: kWhite,
            elevation: 0,
            scrolledUnderElevation: 0,
            iconTheme: const IconThemeData(color: kNeutralColor),
            centerTitle: true,
            title: Text(
              l10n.invDetailsTitle,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: kTextStyle.copyWith(
                  color: kNeutralColor, fontWeight: FontWeight.bold),
            ),
          ),
          body: _loading
              ? const Center(
                  child: CircularProgressIndicator(color: kSecondaryFill))
              : _loadFailed
                  ? _buildLoadError(l10n)
                  : _buildForm(l10n),
        ),
      ),
    );
  }

  Widget _buildLoadError(AppLocalizations l10n) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, color: StatusColors.warning),
            const SizedBox(height: 12),
            Text(l10n.invLoadError,
                textAlign: TextAlign.center,
                style: kTextStyle.copyWith(color: kNeutralColor)),
            const SizedBox(height: 16),
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: kSecondaryFill,
                  side: const BorderSide(color: kSecondaryFill),
                  minimumSize: const Size(48, 48),
                ),
                onPressed: _load,
                child: Text(l10n.invTryAgain, textAlign: TextAlign.center),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForm(AppLocalizations l10n) {
    final issues = _issues();
    final hasVisibleIssues = _submitted && issues.isNotEmpty;
    final serverMsg = _serverError != null && _serverError!.field == null
        ? invoiceErrorMessage(l10n, _serverError!)
        : null;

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
                    _noteCard(Icons.lock_outline, l10n.invPrivacyNote),
                    const SizedBox(height: 12),
                    _noteCard(Icons.home_outlined, l10n.invAddressPrivacyNote),
                    const SizedBox(height: 16),
                    _countryDropdown(l10n),
                    if (_isOther) ...[
                      const SizedBox(height: 12),
                      _text(
                        InvoiceDetailsField.country,
                        _countryCode,
                        l10n.invFieldCountryCode,
                        issues,
                        caps: TextCapitalization.characters,
                        formatters: [
                          LengthLimitingTextInputFormatter(2),
                          FilteringTextInputFormatter.allow(RegExp('[A-Za-z]')),
                        ],
                      ),
                    ],
                    const SizedBox(height: 12),
                    _text(InvoiceDetailsField.legalName, _name,
                        l10n.invFieldLegalName, issues,
                        maxLength: InvoiceValidators.maxNameLength,
                        caps: TextCapitalization.words,
                        hints: const [AutofillHints.name]),
                    const SizedBox(height: 12),
                    _text(InvoiceDetailsField.addressLine1, _street,
                        l10n.invFieldStreet, issues,
                        maxLength: InvoiceValidators.maxAddressLength,
                        caps: TextCapitalization.words,
                        hints: const [AutofillHints.streetAddressLine1]),
                    const SizedBox(height: 12),
                    _text(InvoiceDetailsField.postalCode, _postal,
                        l10n.invFieldPostal, issues,
                        maxLength: InvoiceValidators.maxPostalLength,
                        caps: TextCapitalization.characters,
                        hints: const [AutofillHints.postalCode]),
                    const SizedBox(height: 12),
                    _text(InvoiceDetailsField.city, _city, l10n.invFieldCity,
                        issues,
                        maxLength: InvoiceValidators.maxCityLength,
                        caps: TextCapitalization.words,
                        hints: const [AutofillHints.addressCity]),
                    const SizedBox(height: 12),
                    if (!_isOther) ...[
                      _text(InvoiceDetailsField.kvkNumber, _kvk,
                          l10n.invFieldKvk, issues,
                          helper: l10n.invKvkHelper,
                          sensitive: true,
                          keyboard: TextInputType.number,
                          formatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(8),
                          ]),
                      const SizedBox(height: 12),
                      _text(InvoiceDetailsField.vatId, _vatId,
                          l10n.invFieldVatId, issues,
                          helper: l10n.invVatIdHelper,
                          sensitive: true,
                          caps: TextCapitalization.characters),
                    ] else ...[
                      _text(InvoiceDetailsField.vatId, _vatId,
                          l10n.invFieldOtherTaxId, issues,
                          maxLength: 40, sensitive: true),
                      const SizedBox(height: 12),
                      _text(InvoiceDetailsField.otherTaxLabel, _taxLabel,
                          l10n.invFieldOtherTaxLabel, issues,
                          formatters: [LengthLimitingTextInputFormatter(30)]),
                      const SizedBox(height: 12),
                      _text(InvoiceDetailsField.otherTaxRate, _taxRate,
                          l10n.invFieldOtherTaxRate, issues,
                          helper: l10n.invOtherTaxRateHelper,
                          keyboard: const TextInputType.numberWithOptions(
                              decimal: true)),
                    ],
                    const SizedBox(height: 12),
                    _text(InvoiceDetailsField.iban, _iban, l10n.invFieldIban,
                        issues,
                        sensitive: true,
                        maxScale: 1.3,
                        helper: _isOther
                            ? l10n.invOtherCountryInfo
                            : l10n.invIbanHelper,
                        caps: TextCapitalization.characters),
                    const SizedBox(height: 12),
                    _text(
                        InvoiceDetailsField.bic, _bic, l10n.invFieldBic, issues,
                        sensitive: true, caps: TextCapitalization.characters),
                    if (!_isOther) ...[
                      const SizedBox(height: 20),
                      _regimeSection(l10n),
                    ],
                    const SizedBox(height: 20),
                    _termDropdown(l10n, issues),
                    const SizedBox(height: 20),
                    _noteCard(
                        Icons.fact_check_outlined, l10n.invAccountantNote),
                    if (_bigText &&
                        (serverMsg != null || hasVisibleIssues)) ...[
                      const SizedBox(height: 16),
                      _errorWidget(serverMsg ?? l10n.invFixErrors),
                    ],
                    if (_hadRow) ...[
                      const SizedBox(height: 8),
                      Text(
                        l10n.invChangesNewOnly,
                        style: kTextStyle.copyWith(
                            color: kSubTitleColor, fontSize: 12),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
        _bottomBar(
            l10n, hasVisibleIssues && !_bigText, _bigText ? null : serverMsg),
      ],
    );
  }

  Widget _noteCard(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _tealTint,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: kSecondaryOnTint),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: kTextStyle.copyWith(
                  color: kSecondaryOnTint, fontSize: 13, height: 1.35),
            ),
          ),
        ],
      ),
    );
  }

  Widget _errorWidget(String msg) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 2),
          child:
              Icon(Icons.error_outline, size: 16, color: StatusColors.danger),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(msg,
              style: kTextStyle.copyWith(
                  color: StatusColors.danger, fontSize: 12)),
        ),
      ],
    );
  }

  Widget _text(
    InvoiceDetailsField field,
    TextEditingController c,
    String label,
    Map<InvoiceDetailsField, InvoiceFieldIssue> issues, {
    String? helper,
    TextInputType? keyboard,
    TextCapitalization caps = TextCapitalization.none,
    List<TextInputFormatter>? formatters,
    List<String>? hints,
    int? maxLength,
    bool sensitive = false,
    double? maxScale,
  }) {
    final err = _shown(field, issues);
    Widget w = Semantics(
      liveRegion: err != null,
      child: TextField(
        controller: c,
        focusNode: _node(field),
        keyboardType: keyboard,
        textCapitalization: caps,
        inputFormatters: [
          ...?formatters,
          if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
        ],
        autocorrect: !sensitive,
        enableSuggestions: !sensitive,
        autofillHints: hints,
        style: kTextStyle.copyWith(color: kNeutralColor),
        decoration: InputDecoration(
          labelText: label,
          helperText: helper,
          helperMaxLines: 4,
          error: err == null ? null : _errorWidget(err),
          border: const OutlineInputBorder(),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: kSecondaryFill, width: 2),
          ),
        ),
      ),
    );
    if (maxScale != null) {
      w = MediaQuery.withClampedTextScaling(maxScaleFactor: maxScale, child: w);
    }
    // Extra room under helper text so it does not touch the next field.
    return helper == null
        ? w
        : Padding(padding: const EdgeInsets.only(bottom: 8), child: w);
  }

  Widget _countryDropdown(AppLocalizations l10n) {
    return DropdownButtonFormField<bool>(
      initialValue: _isOther,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: l10n.invCountry,
        border: const OutlineInputBorder(),
      ),
      items: [
        DropdownMenuItem(
            value: false, child: Text(l10n.invCountryNl, softWrap: true)),
        DropdownMenuItem(
            value: true, child: Text(l10n.invCountryOther, softWrap: true)),
      ],
      onChanged: (v) => _switchCountry(v ?? false),
    );
  }

  Widget _regimeSection(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.invVatSectionTitle,
            style: kTextStyle.copyWith(
                color: kNeutralColor, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        _regimeCard(TaxRegime.nlStandard, l10n.invRegimeStandard,
            l10n.invRegimeStandardHelper),
        const SizedBox(height: 8),
        _regimeCard(
            TaxRegime.nlKor, l10n.invRegimeKor, l10n.invRegimeKorHelper),
      ],
    );
  }

  Widget _regimeCard(TaxRegime regime, String title, String helper) {
    final selected = _nlRegime == regime;
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => setState(() {
          _nlRegime = regime;
          _serverError = null;
        }),
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: selected ? _tealTint : kWhite,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? kSecondaryFill : kBorderColorTextField,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                selected ? Icons.check_circle : Icons.radio_button_unchecked,
                color: selected ? kSecondaryFill : kSubTitleColor,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: kTextStyle.copyWith(
                            color: kNeutralColor, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(helper,
                        style: kTextStyle.copyWith(
                            color: kSubTitleColor, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _termDropdown(AppLocalizations l10n,
      Map<InvoiceDetailsField, InvoiceFieldIssue> issues) {
    final values = {..._termChoices, _term}.toList()..sort();
    return DropdownButtonFormField<int>(
      initialValue: _term,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: l10n.invPaymentTerm,
        border: const OutlineInputBorder(),
      ),
      items: [
        for (final v in values)
          DropdownMenuItem(value: v, child: Text(l10n.invDaysCount(v))),
      ],
      onChanged: (v) => setState(() => _term = v ?? _term),
    );
  }

  Widget _bottomBar(
      AppLocalizations l10n, bool showFixHint, String? serverMsg) {
    return Material(
      color: kWhite,
      elevation: 8,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (serverMsg != null || showFixHint) ...[
                MediaQuery.withClampedTextScaling(
                  maxScaleFactor: 1.3,
                  child: _errorWidget(serverMsg ?? l10n.invFixErrors),
                ),
                const SizedBox(height: 8),
              ],
              MediaQuery.withClampedTextScaling(
                maxScaleFactor: 1.3,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: ElevatedButton(
                    onPressed: _saving ? null : _save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kSecondaryFill,
                      foregroundColor: kWhite,
                      minimumSize: const Size.fromHeight(48),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: _saving
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: kWhite),
                          )
                        : Text(l10n.invSave,
                            maxLines: 2, textAlign: TextAlign.center),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
