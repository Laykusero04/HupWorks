// T-0230 QA entry point (emulator only, not part of the app).
// Based on t0228_qa_main.dart. Runs the REAL HupWorksApp (real router, real
// sign-up/login, real keystore session). Only the network is faked: an
// in-process Supabase (gotrue + a small PostgREST engine with embeds and
// filters + the RPCs these tasks touch). File-backed DB in
// Directory.systemTemp/qa_db.json (survives `am force-stop`).
// The fake enforces the real rules where they matter:
//   deliver_order      refuses an empty/blank message (migrations/0030)
//   complete_order     only the client, only when delivered (0030)
//   record_attendance_punch / resolve_attendance_token follow 0051
//                      (geofence 200 m, shift window +-60 min, one in + one
//                      out per shift, qr_once = one in)
//   unblock_user       deletes only the CALLER's own block row (0039)
//   reviews            one review per (order, reviewer) -> 23505
//
// Runtime control file Directory.systemTemp/qa.cfg (KEY=VALUE per line):
//   LOCALE=en|nl      app language (polled; absent = untouched / device)
//   ONBOARDED=1       marks first-run onboarding as seen at start-up
//   CLEARPREFS=1      removes has_seen_onboarding and app_locale_code at start-up (signed-in user without flag or saved language)
//   CONFIRM=1 CONFIRMED=a@x SAVEFAIL=1 GETFAIL=1 TTL=<s> DUPEMPTY=1 OVERFLOW=1
//                     (as in t0228)
//   UNBLOCKFAIL=1     unblock_user answers HTTP 500
//   DELIVERFAIL=1     deliver_order answers HTTP 500
//   SCAN=<token>#<n>  harness resolves the token and pushes the REAL
//                     AttendanceConfirmScreen (stands in for the camera scan;
//                     the camera itself is not exercised). n changes = new push.
//   SHOWNOTIF=<notification id>#<n>  show a real system-tray notification
//                     for that notification row (tap handler = the app's)
// Backend log: Directory.systemTemp/qa_backend.log (writes + RPCs, one line each)
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:freelancer/app.dart';
import 'package:freelancer/core/auth/secure_session_storage.dart';
import 'package:freelancer/core/locale/locale_controller.dart';
import 'package:freelancer/core/notifications/notification_payload.dart';
import 'package:freelancer/core/notifications/notification_tap_handler.dart';
import 'package:freelancer/core/notifications/push_notification_prefs.dart';
import 'package:freelancer/core/onboarding/onboarding_prefs.dart';
import 'package:freelancer/data/models/notification_model.dart';
import 'package:freelancer/router/app_router.dart' show rootNavigatorKey;
import 'package:freelancer/screen/attendance/attendance_confirm_screen.dart';
import 'package:freelancer/services/attendance_service.dart';
import 'package:freelancer/services/local_notification_service.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const _url = 'https://qa-test.invalid';
const _photoPort = 8099;

File get _cfgFile => File('${Directory.systemTemp.path}/qa.cfg');
File get _dbFile => File('${Directory.systemTemp.path}/qa_db.json');
File get _logFile => File('${Directory.systemTemp.path}/qa_backend.log');
File get _reqFile => File('${Directory.systemTemp.path}/qa_req.log');

Map<String, String> _cfg() {
  final m = <String, String>{};
  try {
    if (_cfgFile.existsSync()) {
      for (final l in _cfgFile.readAsLinesSync()) {
        final i = l.indexOf('=');
        if (i > 0) m[l.substring(0, i).trim()] = l.substring(i + 1).trim();
      }
    }
  } catch (_) {}
  return m;
}

void _log(String s) {
  final line = '${DateTime.now().toUtc().toIso8601String()} $s';
  debugPrint('QABACKEND $s');
  try {
    _logFile.writeAsStringSync('$line\n', mode: FileMode.append);
  } catch (_) {}
}

void _reqLog(String s) {
  try {
    _reqFile.writeAsStringSync('${DateTime.now().toUtc().toIso8601String()} $s\n', mode: FileMode.append);
  } catch (_) {}
}

// ----------------------------- fake database ------------------------------
Map<String, Map<String, dynamic>> _users = {};
Map<String, Map<String, Map<String, dynamic>>> _tables = {};
int _seq = 1000;

void _loadDb() {
  try {
    if (_dbFile.existsSync()) {
      final j = jsonDecode(_dbFile.readAsStringSync()) as Map<String, dynamic>;
      _users = (j['users'] as Map).map((k, v) => MapEntry(k as String, Map<String, dynamic>.from(v as Map)));
      _tables = (j['tables'] as Map).map((k, v) => MapEntry(
          k as String, (v as Map).map((a, b) => MapEntry(a as String, Map<String, dynamic>.from(b as Map)))));
      _seq = j['seq'] as int;
      return;
    }
  } catch (_) {}
  _seed();
  _saveDb();
}

void _saveDb() => _dbFile.writeAsStringSync(jsonEncode({'users': _users, 'tables': _tables, 'seq': _seq}));

String _uuid(int n) => '${(n * 7919 % 99999999 + 10000000).toString().padLeft(8, '0')}-0000-4000-8000-${n.toString().padLeft(12, '0')}';
String _newId() => _uuid(_seq++);
String _now() => DateTime.now().toUtc().toIso8601String();

String _keyOf(String table) => switch (table) {
      'profiles' || 'seller_profiles' || 'user_private_details' => table == 'profiles' ? 'id' : 'user_id',
      _ => 'id',
    };

Map<String, Map<String, dynamic>> _t(String table) {
  final real = switch (table) { 'my_profile' => 'profiles', 'my_seller_profile' => 'seller_profiles', _ => table };
  return _tables[real] ??= {};
}

void _put(String table, Map<String, dynamic> row) {
  final t = _t(table);
  final key = _keyOf(table);
  row[key] ??= _newId();
  t['${row[key]}'] = row;
}

void _addUser(String email, String id, String role, String name, {bool confirmed = true, bool onboarded = true}) {
  _users[email] = {'id': id, 'password': 'Passw0rd!x', 'confirmed': confirmed};
  _put('profiles', {
    'id': id,
    'role': role,
    'name': name,
    'email': email,
    'phone': null,
    'country': 'NL',
    'profile_image_url': null,
    'seller_onboarding_completed': role != 'seller' || onboarded,
    'rating': 4.5,
    'review_count': 3,
    'created_at': '2026-11-01T10:00:00Z',
  });
  if (role == 'seller') {
    _put('seller_profiles', {
      'user_id': id,
      'job_title': 'Allround medewerker',
      'bio': 'Ervaren in horeca en logistiek.',
      'skills': ['Horeca', 'Logistiek'],
      'hourly_rate': 18,
      'country': 'NL',
    });
  }
}

String _two(int n) => n.toString().padLeft(2, '0');
String _hms(DateTime d) => '${_two(d.hour)}:${_two(d.minute)}:00';
String _ymd(DateTime d) => '${d.year}-${_two(d.month)}-${_two(d.day)}';

void _seed() {
  // --- wizard / sign-up accounts from T-0228 (kept for the leftover check) ---
  _addUser('old-freelancer@example.invalid', _uuid(11), 'seller', 'Olga Oldseller');
  _addUser('old-employer@example.invalid', _uuid(12), 'client', 'Bakkerij Oldclient');
  _addUser('wiz-freelancer@example.invalid', _uuid(14), 'seller', 'Wanda Wizard', onboarded: false);
  _t('profiles')[_uuid(14)]!['seller_onboarding_completed'] = false;

  // --- T-0230 cast ---
  final e = _uuid(31), f = _uuid(32), n = _uuid(33), h = _uuid(34);
  _addUser('employer@example.invalid', e, 'client', 'Bakkerij De Gouden Lepel B.V.');
  _addUser('freelancer@example.invalid', f, 'seller', 'Sam Freelancer');
  _addUser('nolisting@example.invalid', n, 'seller', 'Nina Nolisting');
  _addUser('blocked@example.invalid', h, 'seller', 'Bo Blocked');
  _put('services', {
    'id': _uuid(40), 'seller_id': f, 'status': 'active', 'title': 'Horeca bediening en keukenhulp',
    'description': 'Flexibele inzet.', 'price': 22, 'rating': 4.6, 'review_count': 2, 'images': <String>[],
    'delivery_time': 1, 'revision_count': 1, 'category_id': null, 'created_at': '2026-11-02T10:00:00Z',
  });

  final now = DateTime.now().toUtc();
  final start = now.subtract(const Duration(hours: 1));
  final end = start.add(const Duration(hours: 6));
  final far = now.add(const Duration(hours: 7)); // outside the +-1h windows
  final farEnd = far.add(const Duration(hours: 4));

  int jp = 100, jo = 200, od = 300;
  Map<String, dynamic> job(String id, String title, String mode, {String status = 'open', DateTime? s, DateTime? en, String? loc}) => {
        'id': id, 'client_id': e, 'title': title, 'description': 'Omschrijving van $title.', 'job_type': 'one_time',
        'location': 'Amsterdam', 'location_type': 'On-site', 'latitude': 52.3702, 'longitude': 4.8952,
        'attendance_mode': mode, 'workers_needed': 1, 'status': status,
        'work_date': s == null ? null : _ymd(s), 'shift_start': s == null ? null : _hms(s), 'shift_end': en == null ? null : _hms(en),
        'budget': 400, 'created_at': '2026-12-01T10:00:00Z',
      };
  Map<String, dynamic> order(String id, String jobId, String offerId, String seller, String status, double price,
          {String? deadline, DateTime? s, DateTime? en, bool paid = false, String? completedAt}) =>
      {
        'id': id, 'service_id': null, 'job_offer_id': offerId, 'client_id': e, 'seller_id': seller, 'price': price,
        'status': status, 'created_at': '2026-12-10T10:00:00Z', 'delivery_deadline': deadline,
        'work_date': s == null ? null : _ymd(s), 'shift_start': s == null ? null : _hms(s), 'shift_end': en == null ? null : _hms(en),
        'completed_at': completedAt, 'payment_received_at': paid ? '2026-12-12T10:00:00Z' : null,
      };
  void offer(String id, String jobId, String seller, double price, {String? cover, String status = 'accepted'}) => _put('job_offers', {
        'id': id, 'job_post_id': jobId, 'seller_id': seller, 'price': price, 'price_basis': 'fixed', 'delivery_time': 7,
        'delivery_time_unit': 'days', 'cover_letter': cover, 'status': status, 'created_at': '2026-12-05T10:00:00Z',
      });
  String dl(int days, int hours) => now.add(Duration(days: days, hours: hours)).toIso8601String();

  // (title, mode, order status, deadline, seller)
  final specs = <(String, String, String, String?, String, bool, DateTime?, DateTime?)>[
    ('Magazijnmedewerker nachtshift', 'qr_in_out', 'active', dl(14, 7), f, false, start, end), // A1 order 300
    ('Bakkerij hulp weekend', 'qr_once', 'active', dl(5, 3), f, false, start, end), // A2 301
    ('Bezorging leeg bericht', 'disabled', 'active', dl(3, 2), f, false, null, null), // A3 302
    ('Bezorging met tekst', 'disabled', 'active', null, f, false, null, null), // A4 303 no deadline
    ('Schilderwerk gang', 'disabled', 'delivered', dl(-2, 0), f, false, null, null), // D1 304 past deadline
    ('Tuin onderhoud', 'disabled', 'delivered', dl(2, 0), f, false, null, null), // D2 305
    ('Website tekst schrijven', 'disabled', 'completed', dl(-9, 0), f, false, null, null), // C1 306 unreviewed
    ('Logo ontwerp', 'disabled', 'completed', dl(-12, 0), f, true, null, null), // C2 307 reviewed
    ('Verhuishulp aangevraagd', 'disabled', 'pending', dl(9, 0), f, false, null, null), // P1 308
    ('Catering opbouw geannuleerd', 'disabled', 'cancelled', dl(4, 0), f, false, null, null), // X1 309
    ('Fotografie annulering gevraagd', 'disabled', 'cancellation_requested', dl(6, 4), f, false, null, null), // X2 310
    ('Te late klus', 'disabled', 'active', dl(-1, -5), f, false, null, null), // A5 311 overdue
    ('Evenement helper voorkeurstijd', 'disabled', 'active', dl(8, 0), n, false, far, farEnd), // N1 312 (Nina)
    ('Afwas oude klus', 'disabled', 'completed', dl(-30, 0), h, true, null, null), // H1 313 (Bo, paid)
    ('Shiftklus deadline verlopen', 'disabled', 'active', dl(-3, 0), f, false, start, end), // S1 314 shift contract, hire deadline in the past
  ];
  for (var i = 0; i < specs.length; i++) {
    final sp = specs[i];
    final jid = _uuid(jp + i), oid = _uuid(jo + i), rid = _uuid(od + i);
    _put('job_posts', job(jid, sp.$1, sp.$2, status: sp.$3 == 'pending' ? 'open' : 'filled', s: sp.$7, en: sp.$8));
    offer(oid, jid, sp.$5, 300.0 + i * 25, cover: i == 0 ? 'Ik heb ervaring met nachtdiensten.' : null);
    _put('orders', order(rid, jid, oid, sp.$5, sp.$3, 300.0 + i * 25, deadline: sp.$4, s: sp.$7, en: sp.$8, paid: sp.$6,
        completedAt: sp.$3 == 'completed' ? '2026-12-08T10:00:00Z' : null));
  }
  // order #4 (index 3) has no deadline: delivery_deadline null already.
  // deliveries
  _put('order_deliveries', {'id': _uuid(400), 'order_id': _uuid(od + 4), 'message': 'De gang is klaar, twee lagen verf.', 'attachment_url': null, 'delivered_at': '2026-12-15T10:00:00Z'});
  _put('order_deliveries', {'id': _uuid(401), 'order_id': _uuid(od + 5), 'message': 'Work finished.', 'attachment_url': null, 'delivered_at': '2026-12-15T11:00:00Z'});
  _put('order_deliveries', {'id': _uuid(402), 'order_id': _uuid(od + 6), 'message': 'Tekst staat in de gedeelde map.', 'attachment_url': null, 'delivered_at': '2026-12-08T09:00:00Z'});
  // reviews: C2 reviewed by both sides
  _put('reviews', {'id': _uuid(410), 'order_id': _uuid(od + 7), 'reviewer_id': e, 'reviewed_id': f, 'rating': 5, 'comment': 'Top', 'created_at': '2026-12-13T10:00:00Z'});
  _put('reviews', {'id': _uuid(411), 'order_id': _uuid(od + 7), 'reviewer_id': f, 'reviewed_id': e, 'rating': 5, 'comment': 'Fijn', 'created_at': '2026-12-13T11:00:00Z'});
  // hour reports on A1 (two pending, one accepted)
  for (var i = 0; i < 3; i++) {
    _put('hour_reports', {
      'id': _uuid(420 + i), 'order_id': _uuid(od), 'job_post_id': _uuid(jp), 'seller_id': f, 'client_id': e,
      'work_date': _ymd(now.subtract(Duration(days: i + 1))), 'minutes': 480.0 - i * 30, 'status': i == 2 ? 'accepted' : 'pending',
      'created_at': now.subtract(Duration(days: i + 1)).toIso8601String(),
    });
  }
  // attendance tokens
  _put('job_attendance_tokens', {'id': _uuid(430), 'job_post_id': _uuid(jp), 'token': 'qrinout-token-0001-abcdef', 'is_active': true});
  _put('job_attendance_tokens', {'id': _uuid(431), 'job_post_id': _uuid(jp + 1), 'token': 'qronce-token-0002-abcdef', 'is_active': true});

  // open jobs for the apply checks (employer view of the applications too)
  for (var i = 0; i < 3; i++) {
    _put('job_posts', job(_uuid(150 + i), ['Barista gezocht (apply leeg)', 'Barista gezocht (apply Hi)', 'Barista gezocht (apply lang)'][i], 'disabled'));
  }

  // notifications
  void notif(int id, String user, String title, String type, String ref, {bool read = false, int ago = 1}) => _put('notifications', {
        'id': _uuid(id), 'user_id': user, 'title': title, 'body': 'Tik om te openen.', 'type': type, 'reference_id': ref, 'read': read,
        'created_at': now.subtract(Duration(minutes: ago)).toIso8601String(),
      });
  notif(500, e, 'Hours submitted for review', 'hour_report', _uuid(od), ago: 5);
  notif(501, e, 'Worker clocked in', 'attendance', _uuid(od), ago: 15);
  notif(502, e, 'Worker clocked out', 'attendance', _uuid(od), ago: 25);
  notif(503, f, 'Hours submitted for review', 'hour_report', _uuid(od), ago: 5);
  notif(504, f, 'Worker clocked in', 'attendance', _uuid(od), ago: 15);

  // conversations + messages
  _put('conversations', {'id': _uuid(800), 'client_id': e, 'seller_id': f, 'last_message': 'Zie foto', 'last_message_at': now.toIso8601String()});
  _put('conversations', {'id': _uuid(801), 'client_id': e, 'seller_id': n, 'last_message': 'Tot dan!', 'last_message_at': now.toIso8601String()});
  _put('conversations', {'id': _uuid(802), 'client_id': e, 'seller_id': h, 'last_message': 'Bedankt voor de hulp', 'last_message_at': now.toIso8601String()});
  void msg(int id, String conv, String sender, String content, {String? att, int ago = 10}) => _put('messages', {
        'id': _uuid(id), 'conversation_id': conv, 'sender_id': sender, 'content': content, 'attachment_url': att, 'message_type': 'text',
        'read': true, 'created_at': now.subtract(Duration(minutes: ago)).toIso8601String(),
      });
  msg(900, _uuid(800), e, 'Hoi Sam, kun je morgen om 08:00 beginnen?', ago: 30);
  msg(901, _uuid(800), f, 'Ja, dat komt goed. Ik stuur even een foto van de locatie.', ago: 25);
  msg(902, _uuid(800), f, '', att: 'http://127.0.0.1:$_photoPort/ok.png', ago: 20);
  msg(903, _uuid(800), e, '', att: 'http://127.0.0.1:$_photoPort/missing.png', ago: 15);
  msg(904, _uuid(801), e, 'Hoi Nina, tot dan!', ago: 40);
  msg(905, _uuid(802), e, 'Bedankt voor de hulp', ago: 60);
}

// ----------------------------- fake JWT -----------------------------------
String _b64(Map<String, Object?> j) => base64Url.encode(utf8.encode(jsonEncode(j))).replaceAll('=', '');

Map<String, Object?> _userJson(String email) {
  final u = _users[email]!;
  final prof = _tables['profiles']?[u['id']];
  return {
    'id': u['id'],
    'aud': 'authenticated',
    'role': 'authenticated',
    'email': email,
    'phone': '',
    'app_metadata': <String, dynamic>{},
    'user_metadata': u['meta'] ?? {'name': prof?['name'], 'role': prof?['role']},
    'identities': [
      {'id': u['id'], 'user_id': u['id'], 'identity_data': {'email': email}, 'provider': 'email', 'created_at': '2026-11-01T10:00:00Z'}
    ],
    'created_at': '2026-11-01T10:00:00Z',
    'confirmed_at': u['confirmed'] == true ? '2026-11-01T10:00:00Z' : null,
    'email_confirmed_at': u['confirmed'] == true ? '2026-11-01T10:00:00Z' : null,
  };
}

Map<String, Object?> _sessionJson(String email) {
  final ttl = int.tryParse(_cfg()['TTL'] ?? '') ?? 36000;
  final exp = DateTime.now().toUtc().add(Duration(seconds: ttl)).millisecondsSinceEpoch ~/ 1000;
  final jwt = [
    _b64({'alg': 'HS256', 'typ': 'JWT'}),
    _b64({'sub': _users[email]!['id'], 'aud': 'authenticated', 'role': 'authenticated', 'email': email, 'exp': exp}),
    'sig'
  ].join('.');
  return {
    'access_token': jwt,
    'token_type': 'bearer',
    'expires_in': ttl,
    'expires_at': exp,
    'refresh_token': 'r-$email',
    'user': _userJson(email),
  };
}

String? _emailFromAuth(http.BaseRequest r) {
  final h = r.headers['Authorization'] ?? r.headers['authorization'] ?? '';
  if (!h.startsWith('Bearer ')) return null;
  final parts = h.substring(7).split('.');
  if (parts.length != 3) return null;
  try {
    final p = jsonDecode(utf8.decode(base64Url.decode(base64Url.normalize(parts[1])))) as Map;
    return p['email'] as String?;
  } catch (_) {
    return null;
  }
}


// ----------------------------- fake HTTP ----------------------------------
http.StreamedResponse _resp(http.BaseRequest r, Object? body, [int code = 200]) {
  final bytes = utf8.encode(body == null ? '' : jsonEncode(body));
  final n = body is List ? body.length : 1;
  return http.StreamedResponse(Stream.value(r.method == 'HEAD' ? <int>[] : bytes), code,
      headers: {'content-type': 'application/json', 'content-range': n == 0 ? '*/0' : '0-${n - 1}/$n'}, request: r);
}

http.StreamedResponse _err(http.BaseRequest r, int code, String msg, {String? errCode}) =>
    _resp(r, {'code': errCode ?? '$code', 'error_code': errCode, 'message': msg, 'msg': msg, 'details': null, 'hint': null}, code);

class _Raise implements Exception {
  _Raise(this.msg, [this.code = 'P0001', this.status = 400]);
  final String msg;
  final String code;
  final int status;
}

// ---- tiny PostgREST engine ----
List<String> _splitTop(String s) {
  final out = <String>[];
  var depth = 0, last = 0;
  for (var i = 0; i < s.length; i++) {
    final c = s[i];
    if (c == '(') depth++;
    if (c == ')') depth--;
    if (c == ',' && depth == 0) {
      out.add(s.substring(last, i));
      last = i + 1;
    }
  }
  if (last < s.length) out.add(s.substring(last));
  return out.map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
}

class _Emb {
  _Emb(this.alias, this.table, this.hint, this.inner, this.inside);
  final String? alias;
  final String table;
  final String? hint;
  final bool inner;
  final String inside;
}

List<_Emb> _parseEmbeds(String select) {
  final out = <_Emb>[];
  for (final tok in _splitTop(select)) {
    final p = tok.indexOf('(');
    if (p < 0) continue;
    var head = tok.substring(0, p);
    final inside = tok.substring(p + 1, tok.lastIndexOf(')'));
    String? alias;
    final c = head.indexOf(':');
    if (c >= 0) {
      alias = head.substring(0, c);
      head = head.substring(c + 1);
    }
    final parts = head.split('!');
    var inner = false;
    String? hint;
    for (final h in parts.skip(1)) {
      if (h == 'inner') {
        inner = true;
      } else {
        hint = h;
      }
    }
    out.add(_Emb(alias, parts.first, hint, inner, inside));
  }
  return out;
}

String _singular(String t) => t.endsWith('s') ? t.substring(0, t.length - 1) : t;

/// Returns (isToMany, rows).
(bool, List<Map<String, dynamic>>) _related(String parent, Map<String, dynamic> row, _Emb e) {
  final tgt = _t(e.table).values.toList();
  if (e.table == 'seller_profiles' && e.hint == null && parent == 'profiles') {
    return (false, tgt.where((r) => '${r['user_id']}' == '${row['id']}').toList());
  }
  String? col = e.hint;
  if (col != null && col.endsWith('_fkey')) {
    col = col.substring(0, col.length - 5);
    if (col.startsWith('${parent}_')) col = col.substring(parent.length + 1);
  }
  if (col != null) {
    if (row.containsKey(col)) {
      final v = row[col];
      return (false, v == null ? [] : tgt.where((r) => '${r[_keyOf(e.table)]}' == '$v').toList());
    }
    return (true, tgt.where((r) => '${r[col]}' == '${row['id']}').toList());
  }
  const manyTables = {'reviews', 'order_deliveries', 'job_post_skills', 'hour_reports', 'attendance_punches', 'messages', 'job_offers', 'user_blocks', 'orders'};
  final c1 = '${_singular(e.table)}_id';
  if (!manyTables.contains(e.table) || row.containsKey(c1)) {
    final v = row[c1];
    return (false, v == null ? [] : tgt.where((r) => '${r['id']}' == '$v').toList());
  }
  return (true, tgt.where((r) => '${r['${_singular(parent)}_id']}' == '${row['id']}').toList());
}

Map<String, dynamic>? _expand(String table, Map<String, dynamic> row, String select) {
  final out = Map<String, dynamic>.from(row);
  for (final e in _parseEmbeds(select)) {
    final (many, rows) = _related(table, row, e);
    final key = e.alias ?? e.table;
    if (many) {
      out[key] = rows.map((r) => _expand(e.table, r, e.inside)).toList();
    } else {
      out[key] = rows.isEmpty ? null : _expand(e.table, rows.first, e.inside);
      if (e.inner && out[key] == null) return null;
    }
  }
  return out;
}

dynamic _path(Map<String, dynamic> row, String key) {
  dynamic cur = row;
  for (final p in key.split('.')) {
    if (cur is Map) {
      cur = cur[p];
    } else {
      return null;
    }
  }
  return cur;
}

bool _op(dynamic v, String expr) {
  final i = expr.indexOf('.');
  var op = i < 0 ? expr : expr.substring(0, i);
  var val = i < 0 ? '' : expr.substring(i + 1);
  var neg = false;
  if (op == 'not') {
    neg = true;
    final j = val.indexOf('.');
    op = val.substring(0, j);
    val = val.substring(j + 1);
  }
  bool r;
  switch (op) {
    case 'eq':
      r = v != null && '$v' == val;
    case 'neq':
      r = v == null || '$v' != val;
    case 'in':
      final list = val.substring(1, val.length - 1).split(',').map((e) => e.replaceAll('"', '').trim()).toList();
      r = v != null && list.contains('$v');
    case 'is':
      r = switch (val) { 'null' => v == null, 'true' => v == true, 'false' => v == false, _ => false };
    case 'ilike' || 'like':
      final re = RegExp('^${RegExp.escape(val).replaceAll('%', '.*')}\$', caseSensitive: false);
      r = v != null && re.hasMatch('$v');
    case 'gt' || 'gte' || 'lt' || 'lte':
      if (v == null) {
        r = false;
      } else {
        final a = num.tryParse('$v'), b = num.tryParse(val);
        final c = (a != null && b != null) ? a.compareTo(b) : '$v'.compareTo(val);
        r = switch (op) { 'gt' => c > 0, 'gte' => c >= 0, 'lt' => c < 0, _ => c <= 0 };
      }
    default:
      r = true;
  }
  return neg ? !r : r;
}

bool _cond(Map<String, dynamic> row, String c) {
  c = c.trim();
  if (c.startsWith('and(') || c.startsWith('or(')) {
    final isAnd = c.startsWith('and(');
    final inner = c.substring(c.indexOf('(') + 1, c.length - 1);
    final parts = _splitTop(inner).map((p) => _cond(row, p));
    return isAnd ? parts.every((x) => x) : parts.any((x) => x);
  }
  final i = c.indexOf('.');
  final col = c.substring(0, i);
  return _op(_path(row, col), c.substring(i + 1));
}

const _reserved = {'select', 'order', 'limit', 'offset', 'on_conflict', 'columns'};

bool _matches(Map<String, dynamic> row, Map<String, List<String>> q) {
  for (final e in q.entries) {
    if (_reserved.contains(e.key)) continue;
    for (final v in e.value) {
      if (e.key == 'or') {
        if (!_cond(row, 'or$v')) return false;
      } else if (e.key == 'and') {
        if (!_cond(row, 'and$v')) return false;
      } else if (!_op(_path(row, e.key), v)) {
        return false;
      }
    }
  }
  return true;
}

List<Map<String, dynamic>> _query(String table, Map<String, List<String>> q) {
  final select = (q['select'] ?? const ['*']).first;
  var rows = <Map<String, dynamic>>[];
  for (final r in _t(table).values.toList()) {
    final x = _expand(table, r, select);
    if (x != null && _matches(x, q)) rows.add(x);
  }
  final orders = q['order'] ?? const [];
  for (final o in orders.reversed) {
    for (final part in o.split(',').reversed) {
      final bits = part.split('.');
      final col = bits[0];
      final desc = bits.length > 1 && bits[1] == 'desc';
      rows.sort((a, b) {
        final x = a[col], y = b[col];
        if (x == null && y == null) return 0;
        if (x == null) return 1;
        if (y == null) return -1;
        final c = (x is num && y is num) ? x.compareTo(y) : '$x'.compareTo('$y');
        return desc ? -c : c;
      });
    }
  }
  final off = int.tryParse((q['offset'] ?? const ['0']).first) ?? 0;
  if (off > 0) rows = rows.skip(off).toList();
  final lim = int.tryParse((q['limit'] ?? const ['']).first);
  if (lim != null) rows = rows.take(lim).toList();
  return rows;
}

class _Fake extends http.BaseClient {
  String? _uid(http.BaseRequest r) {
    final email = _emailFromAuth(r);
    return email == null ? null : _users[email]?['id'] as String?;
  }

  @override
  Future<http.StreamedResponse> send(http.BaseRequest r) async {
    String bodyText = '';
    if (r is http.Request) bodyText = r.body;
    final segs = r.url.pathSegments;
    try {
      if (segs.length >= 2 && segs[0] == 'auth' && segs[1] == 'v1') {
        return _auth(r, segs.sublist(2), bodyText);
      }
      if (segs.length >= 3 && segs[0] == 'storage') {
        _log('STORAGE ${r.method} ${segs.sublist(3).join('/')}');
        return _resp(r, {'Key': segs.sublist(3).join('/'), 'Id': 'qa'});
      }
      if (segs.length >= 3 && segs[0] == 'rest' && segs[1] == 'v1') {
        final slow = int.tryParse(_cfg()['SLOWSERVICES'] ?? '');
        if (slow != null && segs[2] == 'services') {
          _log('SLOWSERVICES delaying services read by ${slow}ms');
          await Future<void>.delayed(Duration(milliseconds: slow));
        }
        if (segs[2] == 'rpc') return _rpc(r, segs.length > 3 ? segs[3] : '', bodyText);
        return _rest(r, segs[2], bodyText);
      }
    } on _Raise catch (e) {
      _log('RAISE ${r.method} ${r.url.path} ${e.msg}');
      return _err(r, e.status, e.msg, errCode: e.code);
    } catch (e, st) {
      _log('FAKE ERROR ${r.method} ${r.url.path} $e\n$st');
      return _err(r, 500, 'qa fake error $e');
    }
    return _resp(r, <Object?>[]);
  }

  http.StreamedResponse _auth(http.BaseRequest r, List<String> p, String body) {
    final cfg = _cfg();
    final route = p.isEmpty ? '' : p.first;
    final Map<String, dynamic> b = body.isNotEmpty ? (jsonDecode(body) as Map).cast<String, dynamic>() : {};
    if (route == 'signup') {
      final email = (b['email'] as String).trim().toLowerCase();
      if (_users.containsKey(email) && cfg['DUPEMPTY'] == '1') {
        // Real Supabase with email confirmation on: obfuscated user, empty identities, no session.
        _log('AUTH signup already-registered $email -> user with empty identities, no session');
        return _resp(r, {
          'id': _uuid(_seq++),
          'aud': 'authenticated',
          'role': '',
          'email': email,
          'phone': '',
          'app_metadata': <String, dynamic>{},
          'user_metadata': <String, dynamic>{},
          'identities': <Object?>[],
          'created_at': DateTime.now().toUtc().toIso8601String(),
          'confirmation_sent_at': DateTime.now().toUtc().toIso8601String(),
        });
      }
      if (_users.containsKey(email)) {
        _log('AUTH signup duplicate $email');
        return _err(r, 422, 'User already registered', errCode: 'user_already_exists');
      }
      final id = _uuid(_seq++);
      final meta = (b['data'] as Map?)?.cast<String, dynamic>() ?? {};
      final confirmNeeded = cfg['CONFIRM'] == '1';
      _users[email] = {'id': id, 'password': b['password'], 'confirmed': !confirmNeeded, 'meta': meta};
      // The DB trigger creates the profile from the metadata.
      final role = (meta['role'] as String?) ?? 'client';
      (_tables['profiles'] ??= {})[id] = {
        'id': id,
        'role': role,
        'name': meta['name'] ?? 'New User',
        'email': email,
        'phone': null,
        'country': 'NL',
        'profile_image_url': null,
        'seller_onboarding_completed': role != 'seller',
        'created_at': DateTime.now().toUtc().toIso8601String(),
      };
      if (role == 'seller') (_tables['seller_profiles'] ??= {})[id] = {'user_id': id};
      _saveDb();
      _log('AUTH signup $email role=$role confirmNeeded=$confirmNeeded');
      if (confirmNeeded) {
        return _resp(r, {..._userJson(email), 'confirmation_sent_at': DateTime.now().toUtc().toIso8601String()});
      }
      return _resp(r, _sessionJson(email));
    }
    if (route == 'token') {
      final grant = r.url.queryParameters['grant_type'];
      if (grant == 'password') {
        final email = (b['email'] as String).trim().toLowerCase();
        final u = _users[email];
        if (u == null || u['password'] != b['password']) {
          _log('AUTH login bad credentials $email');
          return _err(r, 400, 'Invalid login credentials', errCode: 'invalid_credentials');
        }
        if (u['confirmed'] != true) {
          final ok = (cfg['CONFIRMED'] ?? '').split(',').map((e) => e.trim().toLowerCase()).contains(email);
          if (!ok) {
            _log('AUTH login $email email not confirmed');
            return _err(r, 400, 'Email not confirmed', errCode: 'email_not_confirmed');
          }
          u['confirmed'] = true;
          _saveDb();
        }
        _log('AUTH login ok $email');
        return _resp(r, _sessionJson(email));
      }
      if (grant == 'refresh_token') {
        final tok = (b['refresh_token'] as String?) ?? '';
        final email = tok.startsWith('r-') ? tok.substring(2) : '';
        if (!_users.containsKey(email)) return _err(r, 400, 'Invalid Refresh Token', errCode: 'refresh_token_not_found');
        return _resp(r, _sessionJson(email));
      }
    }
    if (route == 'user') {
      final email = _emailFromAuth(r);
      if (email == null || !_users.containsKey(email)) return _err(r, 401, 'invalid JWT', errCode: 'bad_jwt');
      return _resp(r, _userJson(email));
    }
    if (route == 'logout') return _resp(r, null, 204);
    if (route == 'resend' || route == 'recover') return _resp(r, <String, Object?>{});
    _log('AUTH unhandled ${r.method} ${r.url}');
    return _resp(r, <String, Object?>{});
  }


  http.StreamedResponse _rest(http.BaseRequest r, String table, String body) {
    final cfg = _cfg();
    final uid = _uid(r);
    final q = r.url.queryParametersAll;
    final accept = (r.headers['Accept'] ?? r.headers['accept'] ?? '');
    final single = accept.contains('vnd.pgrst.object');
    final prefer = (r.headers['Prefer'] ?? r.headers['prefer'] ?? '');
    final wantRep = prefer.contains('return=representation');
    _reqLog('${r.method} $table ?${r.url.query}');

    if (r.method == 'GET' || r.method == 'HEAD') {
      if (table == 'user_private_details') {
        if (cfg['GETFAIL'] == '1') {
          _log('REST GET user_private_details -> 500 (GETFAIL)');
          return _err(r, 500, 'qa forced lookup failure', errCode: 'XX000');
        }
      }
      final rows = _query(table, q);
      if (single) {
        if (rows.length != 1) return _err(r, 406, 'JSON object requested, multiple (or no) rows returned', errCode: 'PGRST116');
        return _resp(r, rows.first);
      }
      return _resp(r, rows);
    }

    final decoded = body.isNotEmpty ? jsonDecode(body) : null;
    final list = decoded is List ? decoded.cast<Map>() : (decoded is Map ? [decoded] : <Map>[]);
    if (table == 'user_private_details') {
      _log('REST ${r.method} user_private_details by=$uid body=$body');
      if (cfg['SAVEFAIL'] == '1') {
        _log('REST user_private_details -> 500 (SAVEFAIL)');
        return _err(r, 500, 'qa forced failure', errCode: 'XX000');
      }
    } else {
      _log('REST ${r.method} $table by=${_shortUser(uid)} body=$body ?${r.url.query}');
    }
    final t = _t(table);
    final key = _keyOf(table);
    var result = <Map<String, dynamic>>[];
    if (r.method == 'POST') {
      for (final raw in list) {
        final row = raw.cast<String, dynamic>();
        row['created_at'] ??= _now();
        if (table == 'messages') row['read'] ??= false;
        if (table == 'job_offers') row['status'] ??= 'pending';
        final id = '${row[key] ?? ''}';
        final prev = id.isEmpty ? null : t[id];
        if (prev != null && !prefer.contains('merge-duplicates')) {
          return _err(r, 409, 'duplicate key value violates unique constraint', errCode: '23505');
        }
        if (table == 'reviews') {
          final dup = t.values.any((x) => x['order_id'] == row['order_id'] && x['reviewer_id'] == row['reviewer_id']);
          if (dup) return _err(r, 409, 'duplicate key value violates unique constraint "reviews_order_reviewer"', errCode: '23505');
        }
        if (table == 'job_offers') {
          final dup = t.values.any((x) => x['job_post_id'] == row['job_post_id'] && x['seller_id'] == row['seller_id']);
          if (dup) return _err(r, 409, 'duplicate key value violates unique constraint', errCode: '23505');
        }
        final merged = {...?prev, ...row};
        if (table == 'user_private_details' && row['consent_version'] != null && merged['consented_at'] == null) {
          merged['consented_at'] = _now();
        }
        if (table == 'profiles') merged['id'] ??= id;
        _put(table, merged);
        result.add(merged);
      }
    } else if (r.method == 'PATCH') {
      final patch = list.isEmpty ? <String, dynamic>{} : list.first.cast<String, dynamic>();
      for (final row in t.values.toList()) {
        final x = _expand(table, row, '*');
        if (x != null && _matches(x, q)) {
          row.addAll(patch);
          result.add(row);
        }
      }
    } else if (r.method == 'DELETE') {
      for (final row in t.values.toList()) {
        final x = _expand(table, row, '*');
        if (x != null && _matches(x, q)) {
          if (table == 'user_blocks' && row['blocker_id'] != uid) continue; // RLS: own rows only
          t.remove('${row[key]}');
          result.add(row);
        }
      }
    }
    _saveDb();
    if (!wantRep) return _resp(r, null, r.method == 'POST' ? 201 : 204);
    final select = (q['select'] ?? const ['*']).first;
    final out = result.map((x) => _expand(table, x, select)).whereType<Map<String, dynamic>>().toList();
    if (single) {
      if (out.length != 1) return _err(r, 406, 'JSON object requested, multiple (or no) rows returned', errCode: 'PGRST116');
      return _resp(r, out.first, r.method == 'POST' ? 201 : 200);
    }
    return _resp(r, out, r.method == 'POST' ? 201 : 200);
  }

  String _shortUser(String? uid) {
    if (uid == null) return 'anon';
    for (final e in _users.entries) {
      if (e.value['id'] == uid) return e.key.split('@').first;
    }
    return uid;
  }

  // ------------------------------ RPCs ------------------------------------
  List<Map<String, dynamic>> _pairOrders(String a, String b) => _t('orders')
      .values
      .where((o) => (o['client_id'] == a && o['seller_id'] == b) || (o['client_id'] == b && o['seller_id'] == a))
      .toList();

  List<String> _openOrderIds(String a, String b) => _pairOrders(a, b).where((o) {
        final s = '${o['status']}'.toLowerCase();
        return const {'pending', 'active', 'delivered', 'cancellation_requested'}.contains(s) ||
            (s == 'completed' && o['payment_received_at'] == null);
      }).map((o) => '${o['id']}').toList();

  bool _isBlocked(String a, String b) => _t('user_blocks').values.any(
      (x) => (x['blocker_id'] == a && x['blocked_id'] == b) || (x['blocker_id'] == b && x['blocked_id'] == a));

  DateTime _parseTs(dynamic v) => DateTime.parse('$v').toUtc();

  /// Shift window per migrations/0051 `_attendance_shift_window`.
  (DateTime, DateTime) _window(Map<String, dynamic> order, Map<String, dynamic> post) {
    final wd = order['work_date'] ?? post['work_date'];
    final st = order['shift_start'] ?? post['shift_start'];
    final en = order['shift_end'] ?? post['shift_end'];
    final nowU = DateTime.now().toUtc();
    final base = wd != null ? DateTime.parse('${wd}T00:00:00Z') : DateTime.utc(nowU.year, nowU.month, nowU.day);
    Duration tod(dynamic s) {
      final p = '$s'.split(':').map(int.parse).toList();
      return Duration(hours: p[0], minutes: p[1]);
    }

    if (st != null && en != null) {
      final ws = base.add(tod(st)).subtract(const Duration(minutes: 60));
      final endTod = tod(en);
      final we = (endTod <= tod(st) ? base.add(const Duration(days: 1)).add(endTod) : base.add(endTod)).add(const Duration(minutes: 60));
      return (ws, we);
    }
    return (base, base.add(const Duration(days: 1)));
  }

  double _haversineKm(double la1, double lo1, double la2, double lo2) {
    const r = 6371.0;
    double rad(double d) => d * math.pi / 180;
    final dLa = rad(la2 - la1), dLo = rad(lo2 - lo1);
    final a = math.pow(math.sin(dLa / 2), 2) + math.cos(rad(la1)) * math.cos(rad(la2)) * math.pow(math.sin(dLo / 2), 2);
    return 2 * r * math.asin(math.sqrt(a));
  }

  Map<String, dynamic> _tokenCtx(String token, String uid, {required bool forPunch}) {
    final tk = _t('job_attendance_tokens').values.where((x) => x['token'] == token && x['is_active'] == true);
    if (tk.isEmpty) throw _Raise('Invalid or expired attendance QR code');
    final post = _t('job_posts')['${tk.first['job_post_id']}']!;
    final mode = '${post['attendance_mode'] ?? 'disabled'}';
    if (mode != 'qr_in_out' && mode != 'qr_once') throw _Raise('QR attendance is not enabled for this job');
    return {'post': post, 'mode': mode};
  }

  Map<String, dynamic>? _orderForPost(String postId, String uid) {
    final offers = _t('job_offers').values.where((o) => o['job_post_id'] == postId).map((o) => o['id']).toSet();
    final orders = _t('orders').values
        .where((o) => offers.contains(o['job_offer_id']) && o['seller_id'] == uid && '${o['status']}'.toLowerCase() != 'cancelled')
        .toList()
      ..sort((a, b) => '${b['created_at']}'.compareTo('${a['created_at']}'));
    return orders.isEmpty ? null : orders.first;
  }

  List<Map<String, dynamic>> _punches(String uid, String postId, DateTime ws, DateTime we) => _t('attendance_punches')
      .values
      .where((p) {
        final at = _parseTs(p['punched_at']);
        return p['seller_id'] == uid && p['job_post_id'] == postId && !at.isBefore(ws) && at.isBefore(we);
      })
      .toList()
    ..sort((a, b) => '${a['punched_at']}'.compareTo('${b['punched_at']}'));

  void _notify(String user, String title, String body, String type, String ref) => _put('notifications', {
        'id': _newId(), 'user_id': user, 'title': title, 'body': body, 'type': type, 'reference_id': ref, 'read': false, 'created_at': _now(),
      });

  http.StreamedResponse _rpc(http.BaseRequest r, String name, String body) {
    final cfg = _cfg();
    final uid = _uid(r);
    final dec = body.isNotEmpty ? jsonDecode(body) : null;
    final a = dec is Map ? dec.cast<String, dynamic>() : <String, dynamic>{};
    _reqLog('RPC $name $body');
    if (name != 'get_min_app_build') _log('RPC $name by=${_shortUser(uid)} args=$body');
    if (name == 'get_min_app_build') return _resp(r, 0);
    if (uid == null) throw _Raise('Not authenticated', 'P0001', 401);

    switch (name) {
      case 'deliver_order':
        if (cfg['DELIVERFAIL'] == '1') return _err(r, 500, 'qa forced failure', errCode: 'XX000');
        final msg = '${a['p_message'] ?? ''}'.trim();
        if (msg.isEmpty) throw _Raise('Please describe your delivery');
        final o = _t('orders')['${a['p_order_id']}'];
        if (o == null) throw _Raise('Order not found');
        if (o['seller_id'] != uid) throw _Raise('Only the seller can deliver this order');
        if (!const {'pending', 'active', 'delivered'}.contains('${o['status']}'.toLowerCase())) {
          throw _Raise('This order cannot be delivered from its current status');
        }
        final att = '${a['p_attachment_url'] ?? ''}'.trim();
        _put('order_deliveries', {'id': _newId(), 'order_id': o['id'], 'message': msg, 'attachment_url': att.isEmpty ? null : att, 'delivered_at': _now()});
        o['status'] = 'delivered';
        _notify('${o['client_id']}', 'Order delivered', 'Your order has been delivered.', 'order', '${o['id']}');
        _saveDb();
        return _resp(r, null, 204);
      case 'complete_order':
        final o = _t('orders')['${a['p_order_id']}'];
        if (o == null) throw _Raise('Order not found');
        if (o['client_id'] != uid) throw _Raise('Only the client can mark this order complete');
        if ('${o['status']}'.toLowerCase() != 'delivered') throw _Raise('Order can only be completed after the seller delivers');
        if (!_t('order_deliveries').values.any((d) => d['order_id'] == o['id'])) throw _Raise('Order can only be completed after the seller delivers');
        o['status'] = 'completed';
        o['completed_at'] ??= _now();
        _saveDb();
        return _resp(r, null, 204);
      case 'accept_hour_report' || 'decline_hour_report':
        final h = _t('hour_reports')['${a['p_report_id']}'];
        if (h == null) throw _Raise('Report not found');
        if (h['client_id'] != uid) throw _Raise('Only the client can review hours');
        h['status'] = name == 'accept_hour_report' ? 'accepted' : 'declined';
        h['decline_reason'] = a['p_reason'];
        h['decided_at'] = _now();
        _saveDb();
        return _resp(r, null, 204);
      case 'browse_open_job_posts':
        final posts = _t('job_posts').values.where((j) => j['status'] == 'open').map((j) {
          final c = _t('profiles')['${j['client_id']}'];
          return {
            ...j,
            'budget_min': j['budget'], 'budget_max': j['budget'], 'budget_basis': 'fixed', 'categories': null, 'job_post_skills': <Object?>[],
            'client': {'id': c?['id'], 'name': c?['name'], 'profile_image_url': null, 'rating': c?['rating'], 'created_at': c?['created_at']},
            'distance_km': null,
          };
        }).toList();
        return _resp(r, posts);
      case 'browse_nearby_sellers':
        final sellers = _t('profiles').values.where((p) => p['role'] == 'seller' && p['seller_onboarding_completed'] == true).map((p) {
          final sp = _t('seller_profiles')['${p['id']}'];
          return {
            'id': p['id'], 'name': p['name'], 'profile_image_url': null, 'country': 'NL', 'city': 'Amsterdam', 'rating': p['rating'],
            'verification_status': null, 'profile_photo_status': null, 'distance_km': null,
            'seller_profiles': {'job_title': sp?['job_title'], 'about': sp?['bio'], 'skills': sp?['skills']},
          };
        }).toList();
        return _resp(r, sellers);
      case 'pair_open_order_ids':
        return _resp(r, _openOrderIds('${a['p_user_a']}', '${a['p_user_b']}'));
      case 'pair_has_open_obligation':
        return _resp(r, _openOrderIds('${a['p_user_a']}', '${a['p_user_b']}').isNotEmpty);
      case 'pair_is_blocked':
        return _resp(r, _isBlocked('${a['p_user_a']}', '${a['p_user_b']}'));
      case 'pair_contact_blocked':
        final x = '${a['p_user_a']}', y = '${a['p_user_b']}';
        return _resp(r, _isBlocked(x, y) && _openOrderIds(x, y).isEmpty);
      case 'block_user':
        final other = '${a['p_blocked_id']}';
        if (other == uid) throw _Raise('You cannot block yourself');
        if (!_t('profiles').containsKey(other)) throw _Raise('User not found');
        final exists = _t('user_blocks').values.any((b) => b['blocker_id'] == uid && b['blocked_id'] == other);
        if (!exists) _put('user_blocks', {'id': _newId(), 'blocker_id': uid, 'blocked_id': other, 'reason': a['p_reason'], 'created_at': _now()});
        final ids = _openOrderIds(uid, other);
        _saveDb();
        return _resp(r, {'ok': true, 'has_open_obligation': ids.isNotEmpty, 'open_order_ids': ids});
      case 'unblock_user':
        if (cfg['UNBLOCKFAIL'] == '1') {
          _log('RPC unblock_user -> 500 (UNBLOCKFAIL)');
          return _err(r, 500, 'qa forced failure', errCode: 'XX000');
        }
        final other = '${a['p_blocked_id']}';
        // 0039: deletes ONLY the caller's own block (blocker_id = auth.uid()).
        final gone = _t('user_blocks').values.where((b) => b['blocker_id'] == uid && b['blocked_id'] == other).map((b) => '${b['id']}').toList();
        for (final id in gone) {
          _t('user_blocks').remove(id);
        }
        _log('RPC unblock_user deleted ${gone.length} row(s) (caller own only)');
        _saveDb();
        return _resp(r, {'ok': true});
      case 'resolve_attendance_token':
        final ctx = _tokenCtx('${a['p_token']}', uid, forPunch: false);
        final post = ctx['post'] as Map<String, dynamic>;
        final mode = ctx['mode'] as String;
        final o = _orderForPost('${post['id']}', uid);
        if (o == null) throw _Raise('You are not hired on this job');
        final (ws, we) = _window(o, post);
        final ps = _punches(uid, '${post['id']}', ws, we);
        final hasIn = ps.any((p) => p['punch_type'] == 'in');
        final hasOut = ps.any((p) => p['punch_type'] == 'out');
        final last = ps.isEmpty ? null : ps.last;
        var clockedIn = last != null && last['punch_type'] == 'in';
        final complete = mode == 'qr_once' ? hasIn : (hasIn && hasOut);
        String suggested;
        if (mode == 'qr_once') {
          suggested = 'in';
          clockedIn = false;
        } else if (complete) {
          suggested = 'out';
          clockedIn = false;
        } else if (clockedIn) {
          suggested = 'out';
        } else {
          suggested = 'in';
        }
        final client = _t('profiles')['${post['client_id']}'];
        return _resp(r, {
          'job_post_id': post['id'], 'order_id': o['id'], 'title': post['title'], 'location': post['location'],
          'location_type': post['location_type'], 'latitude': post['latitude'], 'longitude': post['longitude'],
          'client_name': client?['name'] ?? 'Client', 'attendance_mode': mode, 'suggested_action': suggested,
          'is_clocked_in': clockedIn, 'checked_in_today': hasIn, 'checked_out_this_shift': hasOut, 'shift_complete': complete,
          'shift_window_start': ws.toIso8601String(), 'shift_window_end': we.toIso8601String(),
          'last_punch_type': last?['punch_type'], 'last_punched_at': last?['punched_at'],
          'today_punches': ps.map((p) => {'id': p['id'], 'punch_type': p['punch_type'], 'punched_at': p['punched_at']}).toList(),
        });
      case 'record_attendance_punch':
        final type = '${a['p_punch_type'] ?? ''}'.trim().toLowerCase();
        if (type != 'in' && type != 'out') throw _Raise('Invalid punch type');
        final lat = (a['p_latitude'] as num?)?.toDouble(), lng = (a['p_longitude'] as num?)?.toDouble();
        if (lat == null || lng == null) throw _Raise('ATTENDANCE_LOCATION_REQUIRED');
        final ctx = _tokenCtx('${a['p_token']}', uid, forPunch: true);
        final post = ctx['post'] as Map<String, dynamic>;
        final mode = ctx['mode'] as String;
        if (post['latitude'] == null || post['longitude'] == null) throw _Raise('ATTENDANCE_NO_SITE_PIN');
        final km = _haversineKm(lat, lng, (post['latitude'] as num).toDouble(), (post['longitude'] as num).toDouble());
        if (km > 0.2) throw _Raise('ATTENDANCE_TOO_FAR');
        final o = _orderForPost('${post['id']}', uid);
        if (o == null) throw _Raise('You are not hired on this job');
        final (ws, we) = _window(o, post);
        final nowU = DateTime.now().toUtc();
        if (nowU.isBefore(ws) || !nowU.isBefore(we)) throw _Raise('Outside shift window');
        final ps = _punches(uid, '${post['id']}', ws, we);
        final hasIn = ps.any((p) => p['punch_type'] == 'in');
        final hasOut = ps.any((p) => p['punch_type'] == 'out');
        final lastType = ps.isEmpty ? null : ps.last['punch_type'];
        if (mode == 'qr_once') {
          if (type != 'in') throw _Raise('This job only requires a daily check-in scan');
          if (hasIn) throw _Raise('You already checked in for this shift');
        } else {
          if (hasIn && hasOut) throw _Raise('Already completed attendance for this shift');
          if (type == 'in') {
            if (hasIn) throw _Raise('You already checked in for this shift');
            if (lastType == 'in') throw _Raise('Already clocked in. Clock out first.');
          } else {
            if (hasOut) throw _Raise('Already clocked out for this shift');
            if (!hasIn || lastType != 'in') throw _Raise('Not clocked in');
          }
        }
        final pid = _newId();
        _put('attendance_punches', {
          'id': pid, 'job_post_id': post['id'], 'order_id': o['id'], 'seller_id': uid, 'client_id': post['client_id'],
          'punch_type': type, 'punched_at': _now(), 'scan_latitude': lat, 'scan_longitude': lng,
        });
        _log('PUNCH RECORDED type=$type mode=$mode job="${post['title']}" by=${_shortUser(uid)}');
        final who = _t('profiles')[uid]?['name'] ?? 'A worker';
        _notify('${post['client_id']}', type == 'in' ? 'Worker clocked in' : 'Worker clocked out',
            '$who ${type == 'in' ? 'clocked in' : 'clocked out'} for "${post['title']}".', 'attendance', '${o['id']}');
        if (type == 'out') {
          final inP = ps.lastWhere((p) => p['punch_type'] == 'in');
          final minutes = (DateTime.now().toUtc().difference(_parseTs(inP['punched_at'])).inSeconds / 60.0).clamp(0.1, 9999.0);
          final hid = _newId();
          _put('hour_reports', {
            'id': hid, 'order_id': o['id'], 'job_post_id': post['id'], 'seller_id': uid, 'client_id': post['client_id'],
            'work_date': _ymd(DateTime.now().toUtc()), 'minutes': double.parse(minutes.toStringAsFixed(1)), 'status': 'pending',
            'in_punch_id': inP['id'], 'out_punch_id': pid, 'created_at': _now(),
          });
          _notify('${post['client_id']}', 'Hours submitted for review',
              '$who submitted hours for "${post['title']}". Accept or decline in the order.', 'hour_report', '${o['id']}');
        }
        _saveDb();
        return _resp(r, {
          'success': true, 'punch_id': pid, 'punch_type': type, 'punched_at': _now(), 'is_clocked_in': type == 'in',
          'minutes_worked_today': 0, 'job_post_id': post['id'], 'order_id': o['id'],
        });
    }
    if (const {'expire_stale_cancellation_requests', 'create_hire_onboarding_draft'}.contains(name)) return _resp(r, null, 204);
    _log('UNHANDLED RPC $name');
    return _resp(r, <Object?>[]);
  }
}

// ----------------------------- photo server -------------------------------
Future<void> _startPhotoServer() async {
  final rec = ui.PictureRecorder();
  final canvas = Canvas(rec);
  const w = 1200.0, h = 800.0;
  canvas.drawRect(const Rect.fromLTWH(0, 0, w, h), Paint()..shader = ui.Gradient.linear(Offset.zero, const Offset(w, h), [Colors.teal, Colors.orange]));
  final tp = TextPainter(
    text: const TextSpan(text: 'QA PHOTO 1200x800', style: TextStyle(fontSize: 90, color: Colors.white, fontWeight: FontWeight.bold)),
    textDirection: TextDirection.ltr,
  )..layout();
  tp.paint(canvas, const Offset(120, 330));
  for (var i = 0; i < 12; i++) {
    canvas.drawCircle(Offset(100.0 + i * 90, 120), 30, Paint()..color = Colors.white.withValues(alpha: 0.7));
  }
  final img = await rec.endRecording().toImage(w.toInt(), h.toInt());
  final png = (await img.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List();
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, _photoPort);
  server.listen((req) async {
    if (req.uri.path == '/ok.png') {
      req.response.headers.contentType = ContentType('image', 'png');
      req.response.add(png);
    } else {
      req.response.statusCode = 404;
      req.response.write('not found');
    }
    await req.response.close();
  });
}

// ----------------------------- main ---------------------------------------
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  dotenv.testLoad(fileInput: '');
  final cfg0 = _cfg();
  final prefs = await SharedPreferences.getInstance();
  if (cfg0['CLEARPREFS'] == '1') {
    // Simulates a signed-in user from before the flag/language keys existed.
    await prefs.remove('has_seen_onboarding');
    await prefs.remove('app_locale_code');
  }
  if (cfg0['ONBOARDED'] == '1') await prefs.setBool('has_seen_onboarding', true);
  if (cfg0['LOCALE'] != null) await prefs.setString('app_locale_code', cfg0['LOCALE']!);
  _loadDb();
  _log('START users=${_users.keys.join(",")}');
  await _startPhotoServer();

  await Supabase.initialize(
    url: _url,
    anonKey: 'qa-anon-key',
    httpClient: _Fake(),
    debug: false,
    authOptions: FlutterAuthClientOptions(
      localStorage: SecureSessionStorage(persistSessionKey: supabaseSessionStorageKey(_url)),
      pkceAsyncStorage: SecurePkceStorage(),
      detectSessionInUri: false,
    ),
  );
  await PushNotificationPrefs.load();
  await initLocalNotifications();
  await OnboardingPrefs.load();
  final lc = await LocaleController.create();
  _log('LOCALE after create: ${lc.locale.languageCode} saved=${prefs.getString('app_locale_code')}');
  runApp(HupWorksApp(localeController: lc));

  OverlayEntry? overflow;
  var lastLocale = lc.locale.languageCode;
  String? lastScan = _cfg()['SCAN'];
  String? lastShow = _cfg()['SHOWNOTIF'];
  Timer.periodic(const Duration(milliseconds: 500), (_) async {
    final c = _cfg();
    final loc = c['LOCALE'] ?? lastLocale;
    if (loc != lastLocale) {
      lastLocale = loc;
      await lc.setLocale(Locale(loc));
    }
    final want = c['OVERFLOW'] == '1';
    if (want && overflow == null) {
      overflow = OverlayEntry(
        builder: (_) => Positioned(
          left: 0,
          right: 0,
          bottom: 120,
          child: Material(
            color: Colors.white,
            child: Row(children: [
              const Text('QA deliberate overflow'),
              Container(width: 2000, height: 40, color: Colors.teal),
            ]),
          ),
        ),
      );
      rootNavigatorKey.currentState?.overlay?.insert(overflow!);
    } else if (!want && overflow != null) {
      overflow!.remove();
      overflow = null;
    }

    final scan = c['SCAN'];
    if (scan != null && scan != lastScan) {
      lastScan = scan;
      final token = scan.split('#').first;
      try {
        final resolve = await AttendanceService.resolveAttendanceToken(token);
        _log('SCAN resolved token=$token mode=${resolve.attendanceMode} suggested=${resolve.suggestedAction} '
            'clockedIn=${resolve.isClockedIn} checkedInToday=${resolve.checkedInToday} shiftComplete=${resolve.shiftComplete}');
        final nav = rootNavigatorKey.currentState;
        if (nav != null) {
          nav.push(MaterialPageRoute<bool>(builder: (_) => AttendanceConfirmScreen(token: token, resolve: resolve)));
        }
      } catch (e) {
        _log('SCAN failed token=$token $e');
      }
    }

    final show = c['SHOWNOTIF'];
    if (show != null && show != lastShow) {
      lastShow = show;
      final id = show.split('#').first;
      final row = _tables['notifications']?[id];
      if (row != null) {
        final n = AppNotification.fromJson(Map<String, dynamic>.from(row));
        await LocalNotificationService.instance.show(n);
        _log('SHOWNOTIF tray notification shown id=$id type=${n.type}');
      }
    }
  });
}
