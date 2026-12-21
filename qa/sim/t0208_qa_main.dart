// T-0208 QA entry point (simulator only, not part of the app).
// Renders the REAL seller contract details (Invoices section), gate sheet, hour
// picker, editor, preview and invoice list. Backend is faked in-process:
// Supabase HTTP (orders, empty lists) + InvoiceService.testTransport (an in-
// memory invoice DB that also computes totals). No network, fake JWT, fake data.
// Driven at runtime by /private/tmp/qa_t0208.cmd (KEY=VALUE, bump SEQ).
// Keys: LOCALE, SCALE, ACT (steps separated by '|'), SCROLL.
//   flutter run -t qa/sim/t0208_qa_main.dart -d <sim>
import 'dart:async';
import 'dart:convert';
import 'dart:io' show File, FileMode, Directory;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:freelancer/core/locale/locale_controller.dart';
import 'package:freelancer/core/locale/locale_scope.dart';
import 'package:freelancer/core/theme/app_theme.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/router/app_router.dart' show withSellerTheme;
import 'package:freelancer/core/invoice/invoice_pdf_share.dart';
import 'package:freelancer/screen/client%20screen/client%20orders/client_order_details.dart';
import 'package:freelancer/screen/seller%20screen/orders/seller_order_details.dart';
import 'package:freelancer/screen/seller%20screen/seller%20message/model/chat_model.dart';
import 'package:freelancer/screen/widgets/invoice/chat_invoice_card.dart';
import 'package:freelancer/screen/widgets/invoice/client_invoices_section.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_detail_screen.dart';
import 'package:freelancer/screen/widgets/invoice/hour_report_picker_screen.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_editor_screen.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_list_screen.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_preview_screen.dart';
import 'package:freelancer/services/invoice_service.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const _cmdPath = '/private/tmp/qa_t0208.cmd';
const _donePath = '/private/tmp/qa_t0208.done';
const _uid = '00000000-0000-4000-8000-000000000002';
const _orderId = '11111111-2222-4333-8444-555555555555';

Map<String, String> _readCmd() {
  final m = <String, String>{};
  final f = File(_cmdPath);
  if (f.existsSync()) {
    for (final l in f.readAsLinesSync()) {
      final i = l.indexOf('=');
      if (i > 0) m[l.substring(0, i)] = l.substring(i + 1);
    }
  }
  return m;
}

String _b64(Map<String, Object?> j) =>
    base64Url.encode(utf8.encode(jsonEncode(j))).replaceAll('=', '');

String _session() {
  final exp = DateTime.now().toUtc().add(const Duration(hours: 10)).millisecondsSinceEpoch ~/ 1000;
  final jwt = [
    _b64({'alg': 'HS256', 'typ': 'JWT'}),
    _b64({'sub': _uid, 'aud': 'authenticated', 'role': 'authenticated', 'exp': exp}),
    'sig'
  ].join('.');
  return jsonEncode({
    'access_token': jwt,
    'token_type': 'bearer',
    'expires_in': 36000,
    'expires_at': exp,
    'refresh_token': 'r',
    'user': {
      'id': _uid,
      'aud': 'authenticated',
      'role': 'authenticated',
      'email': 'qa-seller@example.invalid',
      'app_metadata': <String, dynamic>{},
      'user_metadata': <String, dynamic>{},
      'created_at': '2026-01-01T00:00:00Z',
    },
  });
}

class _Store extends LocalStorage {
  const _Store();
  @override
  Future<void> initialize() async {}
  @override
  Future<bool> hasAccessToken() async => true;
  @override
  Future<String?> accessToken() async => _session();
  @override
  Future<void> removePersistedSession() async {}
  @override
  Future<void> persistSession(String s) async {}
}

// ======================= fake invoice DB ===================================
Map<String, Object?>? _details;
List<Map<String, Object?>> _reports = [];
final Map<String, Map<String, Object?>> _inv = {};
final Map<String, List<Map<String, Object?>>> _lines = {};
String _saveMode = 'ok'; // ok | server | offline | invalid_line
bool _listFail = false;
bool _reportsFail = false;
bool _unavail = false;
int _idSeq = 0;
String _contractStatus = 'active';
String _role = 'seller'; // seller | client
String _sendMode = 'ok'; // ok | fail
const _otherUid = '00000000-0000-4000-8000-000000000009';
void _calls(String s) {
  File('/private/tmp/qa_t0208.calls').writeAsStringSync('$_role $s\n', mode: FileMode.append);
}

Map<String, Object?> _detailsRow(String regime,
        {String country = 'NL',
        String? kvk,
        String? vat,
        String? label,
        int? rateBp,
        String? iban = 'NL91ABNA0417164300',
        String? city = 'Leiden'}) =>
    {
      'user_id': _uid,
      'legal_name': 'Sam Tester Consulting',
      'trade_name': null,
      'address_line1': 'Voorbeeldstraat 12',
      'address_line2': null,
      'postal_code': '2311 AB',
      'city': city,
      'country': country,
      'tax_regime': regime,
      'kvk_number': kvk,
      'vat_id': vat,
      'other_tax_label': label,
      'other_tax_rate_bp': rateBp,
      'iban': iban,
      'bic': null,
      'payment_term_days': 14,
      'invoice_footer': null,
    };

Map<String, Object?> _detailsFor(String k) => switch (k) {
      'std' => _detailsRow('nl_standard', kvk: '12345678', vat: 'NL123456789B01'),
      'kor' => _detailsRow('nl_kor', kvk: '12345678'),
      'other' => _detailsRow('other', country: 'BE', vat: 'BE0123456789', label: 'VAT', rateBp: 2100),
      // incomplete: IBAN and city missing (resume case)
      'incomplete' => _detailsRow('nl_standard', kvk: '12345678', vat: 'NL123456789B01', iban: null, city: null),
      _ => {},
    };

String _day(int back) {
  final d = DateTime(2026, 12, 5).subtract(Duration(days: back));
  return '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}

List<Map<String, Object?>> _reportsFor(String k) {
  Map<String, Object?> r(int i, int back, double min, int? price) => {
        'hour_report_id': 'hr-$i',
        'work_date': _day(back),
        'minutes': min,
        'suggested_quantity': min / 60,
        'suggested_unit_price_cents': price,
      };
  return switch (k) {
    'many' => [r(1, 9, 480, 4500), r(2, 8, 450, 4500), r(3, 7, 510, 4500), r(4, 3, 240, 4500)],
    'norate' => [r(1, 9, 480, null), r(2, 8, 450, 4500)],
    'big' => [r(1, 9, 480, 98765432), r(2, 8, 450, 98765432)],
    _ => [],
  };
}

int _rateBp(String code) => switch (code) {
      'nl_21' => 2100,
      'nl_9' => 900,
      'other' => 2100,
      _ => 0,
    };

Map<String, Object?> _mkInv(String id,
    {String status = 'draft',
    String? number,
    String kind = 'invoice',
    String? billTo = 'Bakkerij De Gouden Lepel B.V.',
    bool overdue = false,
    String? issue,
    String? due,
    String? creditNote,
    String? credits,
    String? detKey,
    bool notice = false,
    String? cancelReason,
    String? orderId = _orderId}) {
  final snap = status != 'draft';
  final d = Map<String, Object?>.from(detKey != null ? _detailsFor(detKey) : (_details ?? _detailsFor('std')));
  final seller = _role == 'seller';
  return {
    'id': id,
    'kind': kind,
    'status': status,
    'my_role': _role,
    'seller_id': seller ? _uid : _otherUid,
    'client_id': seller ? _otherUid : _uid,
    'order_id': orderId,
    'invoice_number': number,
    'issue_date': issue,
    'due_date': due,
    'currency': 'EUR',
    'credits_invoice_id': null,
    'credits_invoice_number': credits,
    'credit_note_id': null,
    'credit_note_number': creditNote,
    'reference': null,
    'notes': null,
    'bill_to_name': billTo,
    'bill_to_address_line1': billTo == null ? null : 'Stationsplein 4',
    'bill_to_address_line2': null,
    'bill_to_postal_code': billTo == null ? null : '1012 AB',
    'bill_to_city': billTo == null ? null : 'Amsterdam',
    'bill_to_country': billTo == null ? null : 'NL',
    'bill_to_vat_id': null,
    if (snap) ...{
      'seller_legal_name': d['legal_name'],
      'seller_address_line1': d['address_line1'],
      'seller_postal_code': d['postal_code'],
      'seller_city': d['city'],
      'seller_country': d['country'],
      'seller_tax_regime': d['tax_regime'],
      'seller_kvk_number': d['kvk_number'],
      'seller_vat_id': d['vat_id'],
      'seller_iban': d['iban'],
      'seller_bic': 'ABNANL2A',
      'seller_trade_name': d['trade_name'],
      'seller_other_tax_label': d['other_tax_label'],
      'seller_footer': d['invoice_footer'],
      'tax_note': d['tax_regime'] == 'nl_kor'
          ? 'Vrijgesteld van btw op grond van de kleineondernemersregeling (KOR). / VAT exempt under the Dutch small business scheme (KOR).'
          : null,
    },
    'employer_paid_notice_at': notice ? '2026-12-01T09:00:00Z' : null,
    'employer_paid_notice_by': notice ? _otherUid : null,
    'cancel_reason': cancelReason,
    'paid_by': status == 'paid' ? _uid : null,
    'net_total_cents': 0,
    'vat_total_cents': 0,
    'gross_total_cents': 0,
    'vat_breakdown': <Object?>[],
    'sent_at': snap ? '2026-11-20T10:00:00Z' : null,
    'paid_at': status == 'paid' ? '2026-11-28T10:00:00Z' : null,
    'paid_on': status == 'paid' ? '2026-11-28' : null,
    'cancelled_at': status == 'cancelled' ? '2026-11-29T10:00:00Z' : null,
    'is_overdue': overdue,
    'created_at': '2026-11-18T10:00:00Z',
    'updated_at': '2026-11-18T10:00:00Z',
  };
}

Map<String, Object?> _line(String inv, int pos, String desc, double qty, String unit, int price, String vat,
        {String? hr, String? date}) =>
    {
      'id': '$inv-l$pos',
      'invoice_id': inv,
      'position': pos,
      'description': desc,
      'quantity': qty,
      'unit': unit,
      'unit_price_cents': price,
      'vat_code': vat,
      'vat_rate_bp': _rateBp(vat),
      'line_net_cents': (qty * price).round(),
      'hour_report_id': hr,
      'work_date': date,
    };

void _recompute(String id) {
  final ls = _lines[id] ?? [];
  final byCode = <String, List<int>>{};
  var net = 0;
  for (final l in ls) {
    final q = (l['quantity'] as num).toDouble();
    final p = (l['unit_price_cents'] as num).toInt();
    final n = (q * p).round();
    l['line_net_cents'] = n;
    l['vat_rate_bp'] = _rateBp(l['vat_code'] as String);
    net += n;
    byCode.putIfAbsent(l['vat_code'] as String, () => [0]);
    byCode[l['vat_code'] as String]![0] += n;
  }
  var vat = 0;
  final br = <Object?>[];
  byCode.forEach((c, v) {
    final vc = c == 'kor' ? 0 : (v[0] * _rateBp(c) / 10000).round();
    vat += vc;
    br.add({'vat_code': c, 'rate_bp': _rateBp(c), 'net_cents': v[0], 'vat_cents': vc});
  });
  final i = _inv[id]!;
  i['net_total_cents'] = net;
  i['vat_total_cents'] = vat;
  i['gross_total_cents'] = net + vat;
  i['vat_breakdown'] = br;
}

void _addDraft(String id, List<Map<String, Object?>> ls, {String? billTo, String? vat}) {
  _inv[id] = _mkInv(id, billTo: billTo);
  _lines[id] = ls;
  _recompute(id);
}

void _addSent(String id, String status, String num,
    {bool overdue = false,
    String? bill,
    int price = 125000,
    String? credit,
    String? credits,
    String kind = 'invoice',
    String? detKey,
    bool notice = false,
    String? cancelReason,
    String vat = 'nl_21',
    List<Map<String, Object?>>? lines,
    String issue = '2026-11-20',
    String due = '2026-12-04'}) {
  _inv[id] = _mkInv(id,
      status: status,
      number: num,
      overdue: overdue,
      billTo: bill ?? 'Bakkerij De Gouden Lepel B.V.',
      issue: issue,
      due: due,
      creditNote: credit,
      credits: credits,
      kind: kind,
      detKey: detKey,
      notice: notice,
      cancelReason: cancelReason);
  _lines[id] = lines ?? [_line(id, 1, 'Consultancy', 10, 'hour', price, vat)];
  _recompute(id);
}

void _seedInvoices(String k) {
  _inv.clear();
  _lines.clear();
  if (k == 'none') return;
  if (k == 'senddraft') {
    _addDraft('dr1', [
      _line('dr1', 1, '${_day(20)}, 480 min', 8, 'hour', 4500, 'nl_21', hr: 'x1', date: _day(20)),
      _line('dr1', 2, 'Travel costs', 1, 'fixed', 3250, 'nl_21'),
    ], billTo: 'Bakkerij De Gouden Lepel B.V.');
    return;
  }
  if (k == 'sent') {
    _addSent('s1', 'sent', '2026-0007');
    return;
  }
  if (k == 'sentnotice') {
    _addSent('s6', 'sent', '2026-0009', notice: true);
    return;
  }
  if (k == 'sentlong') {
    _addSent('s2', 'sent', '2026-0006', overdue: true, bill: 'Internationale Vereniging voor Duurzame Landbouw en Voedselzekerheid Nederland', price: 98765432);
    return;
  }
  if (k == 'paid') {
    _addSent('s3', 'paid', '2026-0005');
    return;
  }
  if (k == 'phase3') {
    _addSent('s1', 'sent', '2026-0007');
    _addSent('s2', 'sent', '2026-0006', overdue: true, bill: 'Internationale Vereniging voor Duurzame Landbouw en Voedselzekerheid Nederland', price: 98765432);
    _addSent('s3', 'paid', '2026-0005');
    _addSent('s4', 'cancelled', '2026-0004', credit: '2026-0008', cancelReason: 'Wrong hours on the invoice, a new one follows.');
    _addSent('s5', 'sent', '2026-0008', credits: '2026-0004', kind: 'credit_note', price: -125000);
    return;
  }
  if (k == 'pdf') {
    _addSent('pstd', 'sent', '2026-0001', lines: [
      _line('pstd', 1, '', 8, 'hour', 4500, 'nl_21', hr: 'h1', date: '2026-11-03'),
      _line('pstd', 2, '', 8, 'hour', 4500, 'nl_21', hr: 'h2', date: '2026-11-04'),
      _line('pstd', 3, 'Extra: reiskosten', 1, 'fixed', 2500, 'nl_21'),
      _line('pstd', 4, 'Brochure printing', 2, 'piece', 1800, 'nl_9'),
    ], issue: '2026-11-14', due: '2026-11-28');
    _addSent('pkor', 'sent', '2026-0002', detKey: 'kor', vat: 'kor', lines: [
      _line('pkor', 1, '', 8, 'hour', 4500, 'kor', hr: 'h3', date: '2026-11-05'),
      _line('pkor', 2, 'Website maintenance', 3, 'hour', 5000, 'kor'),
    ]);
    _addSent('pen', 'sent', '2026-0003', detKey: 'other', vat: 'other', lines: [
      _line('pen', 1, '', 6, 'hour', 6000, 'other', hr: 'h4', date: '2026-11-06'),
      _line('pen', 2, 'Consulting workshop', 1, 'day', 45000, 'other'),
    ]);
    _addSent('pcn', 'sent', '2026-0004', kind: 'credit_note', credits: '2026-0001', price: -50000, lines: [
      _line('pcn', 1, 'Consultancy', -10, 'hour', 5000, 'nl_21'),
    ]);
    _inv['pcn']!['cancel_reason'] = 'Wrong hours on the invoice';
    _inv['pcn']!['notes'] = 'Wrong hours on the invoice';
    _inv['pcn']!['credits_invoice_id'] = 'pstd';
    _addSent('pman', 'sent', '2026-0005', issue: '2026-11-20', due: '2026-12-04', lines: [
      _line('pman', 1, 'Logo design', 1, 'fixed', 45000, 'nl_21'),
      _line('pman', 2, 'Brochure printing', 2, 'piece', 1800, 'nl_9'),
    ]);
    return;
  }
  if (k == 'draft') {
    _addDraft('dr1', [_line('dr1', 1, 'Website maintenance', 6, 'hour', 4500, 'nl_21')]);
    return;
  }
  // many: draft, sent, overdue, paid, cancelled + credit note
  _addDraft('dr1', [
    _line('dr1', 1, '${_day(20)}, 480 min', 8, 'hour', 4500, 'nl_21', hr: 'x1', date: _day(20)),
    _line('dr1', 2, 'Travel costs', 1, 'fixed', 3250, 'nl_21'),
  ]);
  _addDraft('dr2', [_line('dr2', 1, 'Website maintenance', 6, 'hour', 4500, 'nl_21')], billTo: 'Bakkerij De Gouden Lepel B.V.');
  void sent(String id, String status, String num, {bool overdue = false, String? bill, int price = 125000, String? credit, String? credits, String kind = 'invoice'}) {
    _inv[id] = _mkInv(id,
        status: status,
        number: num,
        overdue: overdue,
        billTo: bill ?? 'Bakkerij De Gouden Lepel B.V.',
        issue: '2026-11-20',
        due: '2026-12-04',
        creditNote: credit,
        credits: credits,
        kind: kind);
    _lines[id] = [_line(id, 1, 'Consultancy', 10, 'hour', price, 'nl_21')];
    _recompute(id);
  }

  sent('s1', 'sent', '2026-0007');
  sent('s2', 'sent', '2026-0006', overdue: true, bill: 'Internationale Vereniging voor Duurzame Landbouw en Voedselzekerheid Nederland', price: 98765432);
  sent('s3', 'paid', '2026-0005');
  sent('s4', 'cancelled', '2026-0004', credit: '2026-0008');
  sent('s5', 'sent', '2026-0008', credits: '2026-0004', kind: 'credit_note', price: -125000);
}

String _defaultVat() => switch ((_details ?? const {})['tax_regime']) {
      'nl_kor' => 'kor',
      'other' => 'other',
      _ => 'nl_21',
    };

Future<dynamic> _transport(String op, Map<String, dynamic> a) async {
  await Future<void>.delayed(const Duration(milliseconds: 60));
  if (_unavail) throw const PostgrestException(message: 'Could not find the function', code: 'PGRST202');
  switch (op) {
    case 'probe':
      return null;
    case 'getMyDetails':
      return (_details == null || _details!.isEmpty) ? null : Map<String, Object?>.from(_details!);
    case 'saveMyDetails':
      _details = Map<String, Object?>.from(a['payload'] as Map);
      return null;
    case 'listMyInvoices':
      if (_listFail) throw http.ClientException('qa offline');
      final oid = a['orderId'];
      final l = _inv.values
          .where((i) => (oid == null || i['order_id'] == oid) && (_role == 'seller' || i['status'] != 'draft'))
          .toList();
      l.sort((x, y) => ((y['invoice_number'] ?? 'zzzz') as String).compareTo((x['invoice_number'] ?? 'zzzz') as String));
      return l;
    case 'getInvoice':
      final gi = _inv[a['id']];
      if (gi != null && _role == 'client' && gi['status'] == 'draft') return null;
      return gi;
    case 'listLines':
      return _lines[a['id']] ?? [];
    case 'list_invoiceable_hour_reports':
      if (_reportsFail) throw const PostgrestException(message: 'qa boom', code: 'XX000');
      return _reports;
    case 'create_invoice_draft':
      final id = 'new${++_idSeq}';
      final ids = (a['p_hour_report_ids'] as List).cast<String>();
      _inv[id] = _mkInv(id, billTo: null);
      _lines[id] = [
        for (final r in _reports)
          if (ids.contains(r['hour_report_id']))
            _line(id, 1 + ids.indexOf(r['hour_report_id'] as String), '${r['work_date']}, ${(r['minutes'] as num).round()} min', (r['suggested_quantity'] as num).toDouble(), 'hour',
                (r['suggested_unit_price_cents'] as int?) ?? 0, _defaultVat(),
                hr: r['hour_report_id'] as String, date: r['work_date'] as String),
      ];
      _recompute(id);
      return id;
    case 'save_invoice_draft':
      switch (_saveMode) {
        case 'offline':
          throw http.ClientException('qa offline');
        case 'server':
          throw const PostgrestException(message: 'qa server error', code: 'XX000');
        case 'invalid_line':
          throw const PostgrestException(message: 'invoice_invalid_line', code: 'P0001');
      }
      final id = a['p_invoice_id'] as String;
      final h = Map<String, dynamic>.from(a['p_header'] as Map);
      final i = _inv[id]!;
      h.forEach((k, v) => i[k] = (v is String && v.isEmpty) ? null : v);
      final old = {for (final l in _lines[id] ?? []) if (l['hour_report_id'] != null) l['hour_report_id']: l};
      var pos = 0;
      _lines[id] = [
        for (final l in (a['p_lines'] as List).cast<Map>())
          () {
            pos++;
            final hr = l['hour_report_id'] as String?;
            final o = hr == null ? null : old[hr];
            return _line(id, pos, (l['description'] ?? '') as String,
                hr != null ? (o?['quantity'] as num?)?.toDouble() ?? 1 : (l['quantity'] as num).toDouble(),
                hr != null ? 'hour' : l['unit'] as String,
                (l['unit_price_cents'] as num).toInt(), l['vat_code'] as String,
                hr: hr, date: (o?['work_date'] ?? l['work_date']) as String?);
          }()
      ];
      _recompute(id);
      return null;
    case 'send_invoice':
      _calls('send_invoice');
      if (_sendMode == 'fail') throw const PostgrestException(message: 'qa server error', code: 'XX000');
      final id = a['p_invoice_id'] as String;
      final lost = _sendMode == 'lost';
      final i = _inv[id]!;
      final d = _details ?? _detailsFor('std');
      i['status'] = 'sent';
      i['invoice_number'] = '2026-0009';
      i['issue_date'] = '2026-12-05';
      i['due_date'] = '2026-12-19';
      i['sent_at'] = '2026-12-05T10:00:00Z';
      i['seller_legal_name'] = d['legal_name'];
      i['seller_address_line1'] = d['address_line1'];
      i['seller_postal_code'] = d['postal_code'];
      i['seller_city'] = d['city'];
      i['seller_country'] = d['country'];
      i['seller_tax_regime'] = d['tax_regime'];
      i['seller_kvk_number'] = d['kvk_number'];
      i['seller_vat_id'] = d['vat_id'];
      i['seller_iban'] = d['iban'];
      i['seller_bic'] = 'ABNANL2A';
      // Lost response: the server committed the send, the phone never hears back.
      if (lost) throw http.ClientException('qa lost response');
      return {
        'invoice_id': id,
        'invoice_number': '2026-0009',
        'issue_date': '2026-12-05',
        'due_date': '2026-12-19',
        'gross_total_cents': i['gross_total_cents'],
        'chat_posted': true,
      };
    case 'mark_invoice_paid':
      _calls('mark_invoice_paid paid_on=${a['p_paid_on']}');
      if (_role != 'seller') throw const PostgrestException(message: 'invoice_forbidden', code: 'P0001');
      final i = _inv[a['p_invoice_id']]!;
      i['status'] = 'paid';
      i['paid_at'] = DateTime.now().toUtc().toIso8601String();
      i['paid_on'] = a['p_paid_on'] ?? _day(0);
      i['paid_by'] = _uid;
      return null;
    case 'mark_invoice_unpaid':
      _calls('mark_invoice_unpaid');
      if (_role != 'seller') throw const PostgrestException(message: 'invoice_forbidden', code: 'P0001');
      final i = _inv[a['p_invoice_id']]!;
      i['status'] = 'sent';
      i['paid_at'] = null;
      i['paid_on'] = null;
      i['paid_by'] = null;
      return null;
    case 'notify_invoice_paid':
      _calls('notify_invoice_paid');
      final i = _inv[a['p_invoice_id']]!;
      if (_role != 'client') throw const PostgrestException(message: 'invoice_forbidden', code: 'P0001');
      if (i['employer_paid_notice_at'] != null) {
        throw const PostgrestException(message: 'invoice_notice_already_sent', code: 'P0001');
      }
      i['employer_paid_notice_at'] = DateTime.now().toUtc().toIso8601String();
      i['employer_paid_notice_by'] = _uid;
      return null;
    case 'cancel_invoice':
      _calls('cancel_invoice reason=${a['p_reason']}');
      if (_role != 'seller') throw const PostgrestException(message: 'invoice_forbidden', code: 'P0001');
      final oid = a['p_invoice_id'] as String;
      final o = _inv[oid]!;
      const cid = 'cn-new';
      _inv[cid] = _mkInv(cid,
          status: 'sent', number: '2026-0010', kind: 'credit_note', credits: o['invoice_number'] as String?,
          issue: '2026-12-05', due: '2026-12-05', cancelReason: a['p_reason'] as String?);
      _lines[cid] = [for (final l in _lines[oid]!) {...l, 'id': 'cn-${l['id']}', 'invoice_id': cid, 'quantity': -(l['quantity'] as num)}];
      _recompute(cid);
      o['status'] = 'cancelled';
      o['credit_note_id'] = cid;
      o['credit_note_number'] = '2026-0010';
      o['cancelled_at'] = DateTime.now().toUtc().toIso8601String();
      o['cancel_reason'] = a['p_reason'];
      return cid;
    case 'delete_invoice_draft':
      _inv.remove(a['p_invoice_id']);
      _lines.remove(a['p_invoice_id']);
      return null;
  }
  throw StateError('qa: unhandled op $op');
}

// ======================= fake Supabase HTTP ================================
http.Response _json(Object? b, [int code = 200]) =>
    http.Response(jsonEncode(b), code, headers: {'content-type': 'application/json'});

class _Fake extends http.BaseClient {
  @override
  Future<http.StreamedResponse> send(http.BaseRequest r) async {
    final name = r.url.pathSegments.isEmpty ? '' : r.url.pathSegments.last;
    final single = (r.headers['Accept'] ?? r.headers['accept'] ?? '').contains('vnd.pgrst.object');
    final Object? body = switch (name) {
      'orders' when !single => <Object?>[],
      'orders' => {
          'id': _orderId,
          'status': _contractStatus,
          'price': 1250.0,
          'client_id': _role == 'seller' ? _otherUid : _uid,
          'seller_id': _role == 'seller' ? _uid : _otherUid,
          'created_at': '2026-11-10T10:00:00Z',
          'delivery_deadline': '2026-12-31T10:00:00Z',
          'services': null,
          'client': {'id': _otherUid, 'name': 'Bakkerij De Gouden Lepel B.V.', 'profile_image_url': null},
          'seller': {'id': _role == 'seller' ? _uid : _otherUid, 'name': 'Sam Tester Consulting', 'profile_image_url': null},
          'job_offers': null,
          'order_deliveries': <Object?>[],
          'reviews': <Object?>[],
        },
      'my_profile' || 'my_seller_profile' => {
          'id': _uid,
          'role': 'seller',
          'name': 'Sam Tester',
          'email': 'qa-seller@example.invalid',
          'country': 'NL',
        },
      _ => <Object?>[],
    };
    final res = _json(body);
    return http.StreamedResponse(Stream.value(res.bodyBytes), res.statusCode, headers: res.headers, request: r);
  }
}

// ======================= in-app driver =====================================
Element? _find(bool Function(Widget) test, {int nth = 0}) {
  Element? hit;
  var n = 0;
  void visit(Element e) {
    if (hit != null) return;
    if (test(e.widget)) {
      if (n++ == nth) {
        hit = e;
        return;
      }
    }
    e.visitChildren(visit);
  }

  WidgetsBinding.instance.rootElement!.visitChildren(visit);
  return hit;
}

Future<void> _wait([int ms = 500]) => Future<void>.delayed(Duration(milliseconds: ms));

Future<void> _tapElement(Element e) async {
  await Scrollable.ensureVisible(e, alignment: 0.5);
  await _wait(300);
  final box = e.renderObject! as RenderBox;
  final pos = box.localToGlobal(box.size.center(Offset.zero));
  GestureBinding.instance.handlePointerEvent(PointerDownEvent(position: pos, pointer: 7));
  GestureBinding.instance.handlePointerEvent(PointerUpEvent(position: pos, pointer: 7));
  await _wait(700);
}

Future<void> _tapText(String s, {int nth = 0}) async {
  final e = _find((w) => w is Text && w.data == s, nth: nth);
  if (e == null) {
    debugPrint('QA: text not found: $s');
    return;
  }
  await _tapElement(e);
}

Future<void> _tapKey(String k) async {
  final e = _find((w) => w.key == ValueKey<String>(k));
  if (e == null) {
    debugPrint('QA: key not found: $k');
    return;
  }
  await _tapElement(e);
}

Future<void> _tapIcon(IconData icon, {int nth = 0}) async {
  final e = _find((w) => w is Icon && w.icon == icon, nth: nth);
  if (e == null) {
    debugPrint('QA: icon not found');
    return;
  }
  await _tapElement(e);
}

/// Types into a TextField as a user would (fires onChanged / dirty tracking).
Future<void> _setField(String label, String value, {int nth = 0}) async {
  final e = _find((w) => w is TextField && w.decoration?.labelText == label, nth: nth);
  if (e == null) {
    debugPrint('QA: field not found: $label#$nth');
    return;
  }
  await Scrollable.ensureVisible(e, alignment: 0.3);
  EditableTextState? st;
  void v(Element c) {
    if (st != null) return;
    if (c is StatefulElement && c.state is EditableTextState) {
      st = c.state as EditableTextState;
      return;
    }
    c.visitChildren(v);
  }

  e.visitChildren(v);
  st?.userUpdateTextEditingValue(
      TextEditingValue(text: value, selection: TextSelection.collapsed(offset: value.length)), SelectionChangedCause.keyboard);
  await _wait(200);
}

Future<void> _scroll(String v) async {
  if (v.isEmpty) return;
  ScrollableState? best;
  // 'L<f>' = the LAST (top-most: dialog / sheet) scrollable that can scroll.
  final last = v.startsWith('L');
  if (last) v = v.substring(1);
  void visit(Element e) {
    if (e.widget is Offstage && (e.widget as Offstage).offstage) return;
    if (e is StatefulElement && e.state is ScrollableState) {
      final s = e.state as ScrollableState;
      if (s.axisDirection == AxisDirection.down && s.position.hasContentDimensions) {
        if (last) {
          if (s.position.maxScrollExtent > 0) best = s;
        } else if (best == null || s.position.maxScrollExtent > best!.position.maxScrollExtent) {
          best = s;
        }
      }
    }
    e.visitChildren(visit);
  }

  // Only the top-most route's scrollables count.
  WidgetsBinding.instance.rootElement!.visitChildren(visit);
  if (best == null) return;
  final f = v == 'max' ? 1.0 : double.parse(v);
  best!.position.jumpTo(best!.position.maxScrollExtent * f);
  debugPrint('QA: scrolled to $v of ${best!.position.maxScrollExtent}');
  await _wait(400);
}

class _ChatDemo extends StatelessWidget {
  const _ChatDemo();
  @override
  Widget build(BuildContext context) {
    final mine = _role == 'seller' ? _uid : _otherUid;
    final theirs = _role == 'seller' ? _otherUid : _uid;
    Message m(String id, String type, String? inv, String sender, String text) => Message(
        id: id,
        conversationId: 'c1',
        senderId: sender,
        content: text,
        isRead: true,
        createdAt: DateTime(2026, 12, 5, 10, 30),
        messageType: type,
        invoiceId: inv);
    final avatar = CircleAvatar(radius: 12, child: Text(_role == 'seller' ? 'B' : 'S', style: const TextStyle(fontSize: 11)));
    String fmt(DateTime d) => '10:30';
    Widget card(String id, String type, String? inv, String sender, String text) => ChatInvoiceCard(
        message: m(id, type, inv, sender, text), isMine: sender == _uid, formatTime: fmt, smallAvatar: avatar);
    return Scaffold(
      appBar: AppBar(title: Text(_role == 'seller' ? 'Bakkerij De Gouden Lepel' : 'Sam Tester Consulting')),
      body: ListView(padding: const EdgeInsets.all(12), children: [
        card('m1', 'invoice', 's1', mine, 'Invoice 2026-0007 - EUR 1,512.50'),
        card('m2', 'invoice', 's2', mine, 'Invoice 2026-0006 - EUR 119,506,172.00'),
        card('m3', 'invoice', 's3', mine, 'Invoice 2026-0005 - EUR 1,512.50'),
        card('m4', 'credit_note', 's5', mine, 'Credit note 2026-0008 - EUR -1,512.50'),
        // Fallback: the invoice row is not readable (older data / no access).
        card('m5', 'invoice', 'ghost', mine, 'Invoice 2026-0099 - EUR 100.00'),
        card('m6', 'invoice', 's1', theirs, 'Invoice 2026-0007 - EUR 1,512.50'),
      ]),
    );
  }
}

late GoRouter _router;
late AppLocalizations _l;

Future<void> _blank() async {
  _router.routerDelegate.navigatorKey.currentState?.popUntil((r) => r.settings is Page || r.isFirst);
  await _wait(200);
  _router.go('/blank');
  await _wait(400);
}

Future<void> _push(String path, [int ms = 1800]) async {
  await _blank();
  _router.push(path);
  await _wait(ms);
}

String _text(String key) => switch (key) {
      'gateAdd' => _l.invGateAdd,
      'gateNotNow' => _l.invGateNotNow,
      'create' => _l.invCreateInvoice,
      'createOwn' => _l.invCreateOwnLines,
      'seeAll' => _l.invSeeAll,
      'pickerCreate' => _l.invPickerCreate,
      'pickerClear' => _l.invPickerClear,
      'pickerAll' => _l.invPickerSelectAll,
      'addLine' => _l.invAddLine,
      'saveDraft' => _l.invSaveDraft,
      'preview' => _l.invPreview,
      'deleteDraft' => _l.invDeleteDraft,
      'delete' => _l.invDelete,
      'save' => _l.invSave,
      'editDetails' => _l.invEditDetailsLink,
      'fAll' => _l.invFilterAll,
      'fDraft' => _l.invStatusDraft,
      'fSent' => _l.invStatusSent,
      'fPaid' => _l.invStatusPaid,
      'fCancelled' => _l.invStatusCancelled,
      'sendInvoice' => _l.invSendInvoiceHook,
      'sendConfirm' => _l.invSendConfirm,
      'cancel' => _l.invCancel,
      'markPaid' => _l.invMarkPaid,
      'markPaidConfirm' => _l.invMarkPaidConfirm,
      'paidChange' => _l.invPaidOnChange,
      'undoPaid' => _l.invUndoPaid,
      'undoPaidConfirm' => _l.invUndoPaid,
      'cancelInv' => _l.invCancelInvoice,
      'cancelInvConfirm' => _l.invCancelInvConfirm,
      'iPaid' => _l.invIPaid,
      'iPaidConfirm' => _l.invIPaidConfirm,
      'sharePdf' => _l.invSharePdf,
      'viewInvoice' => _l.invCardView,
      'viewCredit' => _l.invCardViewCredit,
      'openCredit' => _l.invOpenCreditNote,
      'ok' => 'OK',
      _ => key,
    };

String _tip(String k) => switch (k) {
      'copyIban' => _l.invCopyIban,
      'copyRef' => _l.invCopyRef,
      _ => k,
    };

/// Appends every visible Text string (offstage routes skipped) to the probe file.
void _probe(String name) {
  final out = <String>[];
  void visit(Element e) {
    final w = e.widget;
    if (w is Offstage && w.offstage) return;
    if (w is Text) {
      final t = w.data ?? w.textSpan?.toPlainText() ?? '';
      if (t.trim().isNotEmpty) out.add(t.replaceAll('\n', ' '));
    }
    e.visitChildren(visit);
  }

  WidgetsBinding.instance.rootElement!.visitChildren(visit);
  File('/private/tmp/qa_t0208.probe').writeAsStringSync('$_role $name :: ${out.join(' | ')}\n', mode: FileMode.append);
}

String _label(String key) => switch (key) {
      'legalName' => _l.invFieldLegalName,
      'street' => _l.invFieldStreet,
      'postal' => _l.invFieldPostal,
      'city' => _l.invFieldCity,
      'kvk' => _l.invFieldKvk,
      'vatId' => _l.invFieldVatId,
      'iban' => _l.invFieldIban,
      'billName' => _l.invBillToName,
      'billCountry' => _l.invBillToCountry,
      'billVat' => _l.invBillToVatId,
      'price' => _l.invLinePrice,
      'qty' => _l.invLineQty,
      'desc' => _l.invLineDescription,
      'descOpt' => _l.invLineDescriptionOpt,
      'ref' => _l.invReference,
      'reason' => _l.invCancelReasonLabel,
      _ => key,
    };

void _seed(String spec) {
  _saveMode = 'ok';
  _listFail = false;
  _reportsFail = false;
  _unavail = false;
  _contractStatus = 'active';
  _role = 'seller';
  _sendMode = 'ok';
  for (final kv in spec.split(',')) {
    final p = kv.split('=');
    final v = p.length > 1 ? p[1] : '';
    switch (p[0]) {
      case 'details':
        _details = v == 'none' ? null : Map.of(_detailsFor(v));
      case 'reports':
        _reports = _reportsFor(v);
      case 'invoices':
        _seedInvoices(v);
      case 'save':
        _saveMode = v;
      case 'unavailable':
        _unavail = true;
      case 'listfail':
        _listFail = true;
      case 'reportsfail':
        _reportsFail = true;
      case 'status':
        _contractStatus = v;
      case 'role':
        _role = v;
      case 'sendfail':
        _sendMode = 'fail';
      case 'sendlost':
        _sendMode = 'lost';
    }
  }
}

Future<void> _step(String step) async {
  final i = step.indexOf(':');
  final cmd = i < 0 ? step : step.substring(0, i);
  final arg = i < 0 ? '' : step.substring(i + 1);
  switch (cmd) {
    case 'seed':
      _seed(arg);
    case 'wait':
      await _wait(int.parse(arg));
    case 'blank':
      await _blank();
    case 'contract':
      await _push('/contract', 3500);
    case 'picker':
      await _push('/picker');
    case 'editor':
      await _push('/editor/$arg');
    case 'preview':
      await _push('/preview/$arg');
    case 'detail':
      await _push('/detail/$arg');
    case 'cclient':
      await _push('/client-contract', 3500);
    case 'csection':
      await _push('/csection', 2500);
    case 'chat':
      await _push('/chat', 2500);
    case 'tapt':
      await _tapText(arg);
    case 'tapt2':
      await _tapText(arg, nth: 1);
    case 'tiptap':
      final e = _find((w) => w is IconButton && w.tooltip == _tip(arg));
      if (e == null) {
        debugPrint('QA: tooltip not found $arg');
      } else {
        await _tapElement(e);
      }
    case 'probe':
      _probe(arg);
    case 'pdf':
      final parts = arg.split(':');
      final inv = await InvoiceService.getInvoice(parts[0]);
      final ls = await InvoiceService.listLines(parts[0]);
      final bytes = await InvoicePdfShare.bytes(inv!, ls);
      Directory('/private/tmp/qa_t0208_pdf').createSync(recursive: true);
      File('/private/tmp/qa_t0208_pdf/${parts[1]}.pdf').writeAsBytesSync(bytes);
      debugPrint('QA: pdf ${parts[1]} ${bytes.length} bytes');
    case 'overflow':
      await _push('/overflow');
    case 'list':
      await _push('/list');
    case 'tap':
      await _tapText(_text(arg));
    case 'tap2':
      await _tapText(_text(arg), nth: 1);
    case 'tapkey':
      await _tapKey(arg);
    case 'tapicon':
      await _tapIcon(arg == 'more' ? Icons.more_horiz : arg == 'add' ? Icons.add : Icons.delete_outline);
    case 'tapicon2':
      await _tapIcon(Icons.delete_outline, nth: 1);
    case 'set':
      final e = arg.indexOf('=');
      var lab = arg.substring(0, e);
      var nth = 0;
      final h = lab.indexOf('#');
      if (h > 0) {
        nth = int.parse(lab.substring(h + 1));
        lab = lab.substring(0, h);
      }
      final dec = _l.localeName == 'nl' ? ',' : '.';
      await _setField(_label(lab), arg.substring(e + 1).replaceAll('~', dec), nth: nth);
    case 'back':
      await WidgetsBinding.instance.handlePopRoute();
      await _wait(800);
    case 'scroll':
      await _scroll(arg);
    case 'show':
      final e = _find((w) => w.key == ValueKey<String>(arg));
      if (e != null) await Scrollable.ensureVisible(e, alignment: 0.4);
      await _wait(400);
    case 'pickvat':
      // opens the line's VAT dropdown and picks the option by text
      await _tapKey('vat-$arg');
    case 'pickitem':
      await _tapText(arg);
    default:
      debugPrint('QA: unknown step $step');
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({
    'app_locale_code': 'en',
    'guide_seen_${_uid}_seller_seller_contract_details_v1': true,
    'guide_hint_${_uid}_seller': true,
    'guide_seen_${_uid}_client_contract_details_v1': true,
    'guide_hint_${_uid}_client': true,
  });
  await Supabase.initialize(
    url: 'https://qa-test.invalid',
    anonKey: 'qa',
    httpClient: _Fake(),
    debug: false,
    authOptions: const FlutterAuthClientOptions(localStorage: _Store(), detectSessionInUri: false, autoRefreshToken: false),
  );
  InvoiceService.testTransport = _transport;
  final lc = await LocaleController.create();
  final scale = ValueNotifier<double>(1.0);
  _l = lookupAppLocalizations(const Locale('en'));
  _router = GoRouter(initialLocation: '/blank', routes: [
    GoRoute(path: '/blank', builder: (_, __) => const Scaffold(body: Center(child: Text('QA blank')))),
    GoRoute(path: '/contract', builder: (c, __) => withSellerTheme(c, const SellerOrderDetails(orderId: _orderId))),
    GoRoute(path: '/picker', builder: (c, __) => withSellerTheme(c, const HourReportPickerScreen(orderId: _orderId))),
    GoRoute(path: '/editor/:id', builder: (c, s) => withSellerTheme(c, InvoiceEditorScreen(invoiceId: s.pathParameters['id']!))),
    GoRoute(path: '/preview/:id', builder: (c, s) => withSellerTheme(c, InvoicePreviewScreen(invoiceId: s.pathParameters['id']!))),
    GoRoute(
        path: '/overflow',
        builder: (_, __) => Scaffold(
            body: SafeArea(
                child: Column(children: [
              const Text('QA deliberate overflow'),
              Row(children: [
                Container(width: 700, height: 40, color: Colors.teal),
              ]),
              const Text('after'),
            ])))),
    GoRoute(path: '/detail/:id', builder: (c, s) => InvoiceDetailScreen(invoiceId: s.pathParameters['id']!, isSellerHint: _role == 'seller')),
    GoRoute(path: '/client-contract', builder: (c, __) => const ClientOrderDetails(orderId: _orderId)),
    GoRoute(
        path: '/csection',
        builder: (c, __) => Scaffold(
            appBar: AppBar(title: const Text('QA client section (standalone)')),
            body: const SingleChildScrollView(padding: EdgeInsets.all(16), child: ClientInvoicesSection(orderId: _orderId)))),
    GoRoute(path: '/chat', builder: (c, __) => const _ChatDemo()),
    GoRoute(path: '/list', builder: (c, __) => withSellerTheme(c, const InvoiceListScreen())),
  ]);
  runApp(ListenableBuilder(
    listenable: Listenable.merge([lc, scale]),
    builder: (_, __) => LocaleScope(
      controller: lc,
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: appTheme(),
        locale: lc.locale,
        supportedLocales: LocaleController.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        routerConfig: _router,
        builder: (c, child) => MediaQuery(
          data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale.value)),
          child: child!,
        ),
      ),
    ),
  ));

  var lastSeq = '';
  var busy = false;
  Timer.periodic(const Duration(milliseconds: 400), (_) async {
    if (busy) return;
    final c = _readCmd();
    final seq = c['SEQ'] ?? '';
    if (seq.isEmpty || seq == lastSeq) return;
    busy = true;
    lastSeq = seq;
    try {
      final loc = c['LOCALE'] ?? 'en';
      await lc.setLocale(Locale(loc));
      _l = lookupAppLocalizations(Locale(loc));
      scale.value = double.parse(c['SCALE'] ?? '1.0');
      await _wait(400);
      for (final s in (c['ACT'] ?? '').split('|')) {
        if (s.trim().isNotEmpty) await _step(s.trim());
      }
      await _scroll(c['SCROLL'] ?? '');
      debugPrint('QA: done seq=$seq');
      File(_donePath).writeAsStringSync(seq);
    } catch (e, st) {
      debugPrint('QA: ERROR $e\n$st');
      File(_donePath).writeAsStringSync('$seq-error');
    }
    busy = false;
  });
}
