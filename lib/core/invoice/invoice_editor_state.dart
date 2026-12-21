import 'package:freelancer/core/invoice/invoice_money.dart';
import 'package:freelancer/data/models/invoice_model.dart';
import 'package:freelancer/data/models/seller_invoice_details.dart';

/// What is wrong with one editor field (format only; the DB re-checks all).
enum EditorIssue {
  required,
  tooLong,
  invalidNumber,
  invalidCountry,
}

enum LineField { description, quantity, price }

enum HeaderField {
  billToName,
  billToAddressLine1,
  billToAddressLine2,
  billToPostalCode,
  billToCity,
  billToCountry,
  billToVatId,
  reference,
  notes,
}

/// Why the invoice can not be sent yet (advisory list shown in the editor;
/// `send_invoice` is the real check, Phase 3).
enum SendBlocker {
  noLines,
  billToName,
  billToAddress,
  billToPostalCode,
  billToCity,
  billToCountry,
  lineProblem,
  detailsIncomplete,
}

/// VAT codes a regime may use (server-validated, T-0205 contract).
List<String> allowedVatCodes(TaxRegime regime) => switch (regime) {
      TaxRegime.nlStandard => const ['nl_21', 'nl_9', 'nl_0'],
      TaxRegime.nlKor => const ['kor'],
      TaxRegime.other => const ['other'],
    };

String defaultVatCode(TaxRegime regime) => allowedVatCodes(regime).first;

/// One editable line. Text fields are kept as the user typed them.
class EditorLine {
  EditorLine({
    required this.key,
    this.description = '',
    this.quantityText = '',
    this.unit = InvoiceUnit.piece,
    this.priceText = '',
    required this.vatCode,
    this.hourReportId,
    this.workDate,
    this.hourQuantity,
  });

  /// Stable id for widget state (controllers, focus).
  final String key;
  String description;
  String quantityText;
  InvoiceUnit unit;
  String priceText;
  String vatCode;

  /// Set for lines that come from an accepted hour report: quantity, unit and
  /// date are owned by the DB, only price, VAT and text can change.
  final String? hourReportId;
  final DateTime? workDate;
  final double? hourQuantity;

  bool get isHourLine => hourReportId != null;

  double? get quantity =>
      isHourLine ? hourQuantity : InvoiceMoney.parseQuantity(quantityText);
  int? get priceCents => InvoiceMoney.parseCents(priceText);

  /// Problems with this line, by field.
  Map<LineField, EditorIssue> issues() {
    final m = <LineField, EditorIssue>{};
    final d = description.trim();
    if (d.length > maxDescription) {
      m[LineField.description] = EditorIssue.tooLong;
    } else if (d.isEmpty && !isHourLine) {
      m[LineField.description] = EditorIssue.required;
    }
    if (!isHourLine) {
      if (quantityText.trim().isEmpty) {
        m[LineField.quantity] = EditorIssue.required;
      } else if (InvoiceMoney.parseQuantity(quantityText) == null) {
        m[LineField.quantity] = EditorIssue.invalidNumber;
      }
    }
    if (priceText.trim().isEmpty) {
      m[LineField.price] = EditorIssue.required;
    } else if (priceCents == null) {
      m[LineField.price] = EditorIssue.invalidNumber;
    }
    return m;
  }

  /// Wire form for `save_invoice_draft`. Only call when [issues] is empty.
  Map<String, dynamic> toJson() {
    final d = description.trim();
    if (isHourLine) {
      return {
        'hour_report_id': hourReportId,
        'unit_price_cents': priceCents,
        'vat_code': vatCode,
        if (d.isNotEmpty) 'description': d,
      };
    }
    return {
      'description': d,
      'quantity': quantity,
      'unit': unit.wire,
      'unit_price_cents': priceCents,
      'vat_code': vatCode,
      if (workDate != null) 'work_date': _ymd(workDate!),
    };
  }

  static const maxDescription = 300;
}

String _ymd(DateTime d) => '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Pure state of the invoice draft editor: header text, lines, validation and
/// the wire payloads. No Flutter, no network. Totals are NOT computed here;
/// [estimatedNetCents] is only a labelled preview while there are unsaved
/// changes, the DB value shown after a save is the real one.
class InvoiceDraftState {
  InvoiceDraftState({
    required this.invoiceId,
    required this.regime,
    String localeName = 'en',
  }) : _locale = localeName;

  final String invoiceId;

  /// Seller's tax regime; changes when the seller edits invoice details.
  TaxRegime regime;
  final String _locale;

  static const maxLines = 50;

  final Map<HeaderField, String> header = {
    for (final f in HeaderField.values) f: '',
  };
  final List<EditorLine> lines = [];
  int _seq = 0;

  /// Builds the state from the saved draft ([inv], [saved] lines from the DB).
  factory InvoiceDraftState.fromSaved(
    Invoice inv,
    List<InvoiceLine> saved, {
    required TaxRegime regime,
    String localeName = 'en',
    String Function(InvoiceLine line)? autoDescription,
  }) {
    final s = InvoiceDraftState(
        invoiceId: inv.id, regime: regime, localeName: localeName);
    s.header[HeaderField.billToName] = inv.billToName ?? '';
    s.header[HeaderField.billToAddressLine1] = inv.billToAddressLine1 ?? '';
    s.header[HeaderField.billToAddressLine2] = inv.billToAddressLine2 ?? '';
    s.header[HeaderField.billToPostalCode] = inv.billToPostalCode ?? '';
    s.header[HeaderField.billToCity] = inv.billToCity ?? '';
    s.header[HeaderField.billToCountry] = inv.billToCountry ?? '';
    s.header[HeaderField.billToVatId] = inv.billToVatId ?? '';
    s.header[HeaderField.reference] = inv.reference ?? '';
    s.header[HeaderField.notes] = inv.notes ?? '';
    for (final l in saved) {
      s.lines.add(EditorLine(
        key: s._nextKey(),
        description: (l.description.trim().isEmpty ||
                    _autoDescPattern.hasMatch(l.description)) &&
                l.hourReportId != null &&
                autoDescription != null
            ? autoDescription(l)
            : l.description,
        quantityText: InvoiceMoney.quantityToInput(l.quantity, localeName),
        unit: l.unit,
        priceText: InvoiceMoney.centsToInput(l.unitPriceCents, localeName),
        vatCode: l.vatCode,
        hourReportId: l.hourReportId,
        workDate: l.workDate,
        hourQuantity: l.hourReportId == null ? null : l.quantity,
      ));
    }
    s.markSaved();
    return s;
  }

  /// The server's auto text for hour lines ("2026-11-03, 480 min", English).
  static final _autoDescPattern =
      RegExp(r'^\d{4}-\d{2}-\d{2}, \d+(\.\d+)? min$');

  String _nextKey() => 'l${_seq++}';

  /// New regime (after the seller edited invoice details): lines whose VAT
  /// code the regime does not allow get its default code. The seller saves
  /// the result like any other edit; the DB re-checks at save and send.
  void applyRegime(TaxRegime r) {
    regime = r;
    final ok = allowedVatCodes(r);
    for (final l in lines) {
      if (!ok.contains(l.vatCode)) l.vatCode = ok.first;
    }
  }

  // ---- Dirty tracking --------------------------------------------------

  String _saved = '';
  String _fingerprint() =>
      '${header.values.join('\u0001')}\u0002${lines.map((l) => [
            l.key,
            l.description,
            l.quantityText,
            l.unit.wire,
            l.priceText,
            l.vatCode,
          ].join('\u0001')).join('\u0003')}';

  void markSaved() => _saved = _fingerprint();
  bool get isDirty => _fingerprint() != _saved;

  // ---- Edits -----------------------------------------------------------

  void setHeader(HeaderField f, String v) => header[f] = v;

  /// Adds an empty manual line with the regime's default VAT code.
  EditorLine addLine() {
    final l = EditorLine(
      key: _nextKey(),
      unit: InvoiceUnit.hour,
      quantityText: '1',
      vatCode: defaultVatCode(regime),
    );
    lines.add(l);
    return l;
  }

  bool get canAddLine => lines.length < maxLines;

  void removeLine(String key) => lines.removeWhere((l) => l.key == key);

  EditorLine? lineByKey(String key) {
    for (final l in lines) {
      if (l.key == key) return l;
    }
    return null;
  }

  // ---- Validation ------------------------------------------------------

  static const _maxLen = {
    HeaderField.billToName: 200,
    HeaderField.billToAddressLine1: 200,
    HeaderField.billToAddressLine2: 200,
    HeaderField.billToPostalCode: 20,
    HeaderField.billToCity: 100,
    HeaderField.billToVatId: 40,
    HeaderField.reference: 200,
    HeaderField.notes: 1000,
  };

  /// Format problems that make a save pointless (the DB would reject it).
  Map<HeaderField, EditorIssue> headerIssues() {
    final m = <HeaderField, EditorIssue>{};
    for (final e in _maxLen.entries) {
      if ((header[e.key] ?? '').trim().length > e.value) {
        m[e.key] = EditorIssue.tooLong;
      }
    }
    final c = (header[HeaderField.billToCountry] ?? '').trim();
    if (c.isNotEmpty && !RegExp(r'^[A-Za-z]{2}$').hasMatch(c)) {
      m[HeaderField.billToCountry] = EditorIssue.invalidCountry;
    }
    return m;
  }

  /// Issues per line key (only lines that have some).
  Map<String, Map<LineField, EditorIssue>> lineIssues() {
    final m = <String, Map<LineField, EditorIssue>>{};
    for (final l in lines) {
      final i = l.issues();
      if (i.isNotEmpty) m[l.key] = i;
    }
    return m;
  }

  bool get canSave =>
      headerIssues().isEmpty &&
      lineIssues().isEmpty &&
      lines.length <= maxLines;

  /// Advisory "before you can send" list. Sorted by form order.
  List<SendBlocker> sendBlockers({bool detailsComplete = true}) {
    final out = <SendBlocker>[];
    String h(HeaderField f) => (header[f] ?? '').trim();
    if (lines.isEmpty) out.add(SendBlocker.noLines);
    if (lineIssues().isNotEmpty) out.add(SendBlocker.lineProblem);
    if (h(HeaderField.billToName).isEmpty) out.add(SendBlocker.billToName);
    if (h(HeaderField.billToAddressLine1).isEmpty) {
      out.add(SendBlocker.billToAddress);
    }
    if (h(HeaderField.billToPostalCode).isEmpty) {
      out.add(SendBlocker.billToPostalCode);
    }
    if (h(HeaderField.billToCity).isEmpty) out.add(SendBlocker.billToCity);
    if (h(HeaderField.billToCountry).isEmpty) {
      out.add(SendBlocker.billToCountry);
    }
    if (!detailsComplete) out.add(SendBlocker.detailsIncomplete);
    return out;
  }

  // ---- Wire payloads ---------------------------------------------------

  /// `p_header`: every key, empty string clears it. Country is upper-cased.
  Map<String, dynamic> toHeaderJson() {
    String h(HeaderField f) => (header[f] ?? '').trim();
    return {
      'reference': h(HeaderField.reference),
      'notes': h(HeaderField.notes),
      'bill_to_name': h(HeaderField.billToName),
      'bill_to_address_line1': h(HeaderField.billToAddressLine1),
      'bill_to_address_line2': h(HeaderField.billToAddressLine2),
      'bill_to_postal_code': h(HeaderField.billToPostalCode),
      'bill_to_city': h(HeaderField.billToCity),
      'bill_to_country': h(HeaderField.billToCountry).toUpperCase(),
      'bill_to_vat_id': h(HeaderField.billToVatId),
    };
  }

  /// `p_lines` (replace-all). No totals, no rates: the DB computes them.
  List<Map<String, dynamic>> toLinesJson() =>
      [for (final l in lines) l.toJson()];

  /// Preview only: sum of round(qty x price) of the lines as typed. The seller
  /// sees it labelled as an estimate while there are unsaved changes.
  int? get estimatedNetCents {
    var sum = 0;
    for (final l in lines) {
      final q = l.quantity;
      final p = l.priceCents;
      if (q == null || p == null) return null;
      sum += InvoiceMoney.estimateLineNet(q, p);
    }
    return sum;
  }

  String get localeName => _locale;
}
