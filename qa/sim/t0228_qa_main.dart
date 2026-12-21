// T-0228 QA entry point (emulator only, not part of the app).
// Runs the REAL HupWorksApp: real sign-up/login screens, real GoRouter, real
// secure storage (Android keystore) for the Supabase session and the pending
// sign-up details. Only the network is faked: an in-process Supabase (gotrue +
// PostgREST subset), fake JWT, fake data, no network access. Fake DB persists
// in Directory.systemTemp/qa_db.json so it survives `adb shell am force-stop`.
//
// Runtime control file Directory.systemTemp/qa.cfg (KEY=VALUE per line), pushed
// with `adb shell run-as com.hupworks.app`:
//   LOCALE=en|nl      app language (polled)
//   CONFIRM=1         sign-up returns NO session (email confirmation needed)
//   CONFIRMED=a@x,b@y emails whose confirmation link was "clicked"
//   SAVEFAIL=1        writes to user_private_details answer HTTP 500
//   TTL=<sec>         session lifetime (short value forces a token refresh event)
//   DUPEMPTY=1        sign-up of an existing email returns empty identities, no session
//   GETFAIL=1         reads of user_private_details answer HTTP 500
//   OVERFLOW=1        draws a deliberate overflow over the app (detector check)
//   ONBOARDED=1       marks first-run onboarding as seen at start-up
// Backend log: Directory.systemTemp/qa_backend.log
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:freelancer/app.dart';
import 'package:freelancer/core/auth/secure_session_storage.dart';
import 'package:freelancer/core/locale/locale_controller.dart';
import 'package:freelancer/core/notifications/push_notification_prefs.dart';
import 'package:freelancer/core/onboarding/onboarding_prefs.dart';
import 'package:freelancer/router/app_router.dart' show rootNavigatorKey;
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const _url = 'https://qa-test.invalid';

File get _cfgFile => File('${Directory.systemTemp.path}/qa.cfg');
File get _dbFile => File('${Directory.systemTemp.path}/qa_db.json');
File get _logFile => File('${Directory.systemTemp.path}/qa_backend.log');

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

// ----------------------------- fake database ------------------------------
// users: email -> {id, password, confirmed, meta}
Map<String, Map<String, dynamic>> _users = {};
// tables: name -> id column value -> row
Map<String, Map<String, Map<String, dynamic>>> _tables = {};
int _seq = 100;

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

String _uuid(int n) => '00000000-0000-4000-8000-${n.toString().padLeft(12, '0')}';

void _addUser(String email, String id, String role, String name, {bool confirmed = true}) {
  _users[email] = {'id': id, 'password': 'Passw0rd!x', 'confirmed': confirmed};
  (_tables['profiles'] ??= {})[id] = {
    'id': id,
    'role': role,
    'name': name,
    'email': email,
    'phone': null,
    'country': 'NL',
    'profile_image_url': null,
    'seller_onboarding_completed': role != 'seller',
    'created_at': '2026-11-01T10:00:00Z',
  };
  if (role == 'seller') {
    (_tables['seller_profiles'] ??= {})[id] = {'user_id': id};
  }
}

void _seed() {
  // Existing accounts created before T-0172: no date of birth, no consent.
  _addUser('old-freelancer@example.invalid', _uuid(11), 'seller', 'Olga Oldseller');
  (_tables['profiles']![_uuid(11)]!)['seller_onboarding_completed'] = true;
  _addUser('old-employer@example.invalid', _uuid(12), 'client', 'Bakkerij Oldclient');
  // Freelancer who has not finished the setup wizard and has no date of birth.
  _addUser('wiz-freelancer@example.invalid', _uuid(14), 'seller', 'Wanda Wizard');
  // A second pre-existing account for the "different email" test.
  _addUser('other-employer@example.invalid', _uuid(13), 'client', 'Other Employer');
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
    _resp(r, {'code': errCode ?? code, 'error_code': errCode, 'message': msg, 'msg': msg}, code);

class _Fake extends http.BaseClient {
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
        if (segs[2] == 'rpc') return _rpc(r, segs.length > 3 ? segs[3] : '');
        return _rest(r, segs[2], bodyText);
      }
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

  http.StreamedResponse _rpc(http.BaseRequest r, String name) {
    if (name == 'get_min_app_build') return _resp(r, 0);
    return _resp(r, <Object?>[]);
  }

  bool _matches(Map<String, dynamic> row, Map<String, String> q) {
    for (final e in q.entries) {
      if (const {'select', 'order', 'limit', 'offset', 'on_conflict', 'columns'}.contains(e.key)) continue;
      final v = e.value;
      if (v.startsWith('eq.')) {
        if ('${row[e.key]}' != v.substring(3)) return false;
      }
    }
    return true;
  }

  http.StreamedResponse _rest(http.BaseRequest r, String table, String body) {
    final cfg = _cfg();
    final email = _emailFromAuth(r);
    final single = (r.headers['Accept'] ?? r.headers['accept'] ?? '').contains('vnd.pgrst.object');
    final real = switch (table) { 'my_profile' => 'profiles', 'my_seller_profile' => 'seller_profiles', _ => table };
    final t = (_tables[real] ??= {});
    final q = r.url.queryParameters;
    if ((r.method == 'GET' || r.method == 'HEAD') && email != null && email.startsWith('old-')) {
      final seeded = _seededRows(table, email, single);
      if (seeded != null) return _resp(r, seeded);
    }
    if (r.method == 'GET' || r.method == 'HEAD') {
      final rows = t.values.where((row) => _matches(row, q)).toList();
      if (table == 'user_private_details') {
        if (cfg['GETFAIL'] == '1') {
          _log('REST GET user_private_details -> 500 (GETFAIL)');
          return _err(r, 500, 'qa forced lookup failure', errCode: 'XX000');
        }
        _log('REST GET user_private_details ${q['user_id']} -> ${rows.length} row(s)');
      }
      if (single) {
        if (rows.isEmpty) return _err(r, 406, 'JSON object requested, multiple (or no) rows returned', errCode: 'PGRST116');
        return _resp(r, rows.first);
      }
      return _resp(r, rows);
    }
    // POST (insert/upsert), PATCH, DELETE
    final decoded = body.isNotEmpty ? jsonDecode(body) : null;
    if (table == 'user_private_details') {
      _log('REST ${r.method} user_private_details by=$email body=$body prefer=${r.headers['Prefer'] ?? r.headers['prefer']}');
      if (cfg['SAVEFAIL'] == '1') {
        _log('REST user_private_details -> 500 (SAVEFAIL)');
        return _err(r, 500, 'qa forced failure', errCode: 'XX000');
      }
    } else {
      _log('REST ${r.method} $table by=$email body=$body');
    }
    final list = decoded is List ? decoded.cast<Map>() : (decoded is Map ? [decoded] : <Map>[]);
    if (r.method == 'POST') {
      for (final raw in list) {
        final row = raw.cast<String, dynamic>();
        final key = table == 'profiles' ? 'id' : 'user_id';
        final id = '${row[key]}';
        final prev = t[id];
        if (prev != null && !(r.headers['Prefer'] ?? r.headers['prefer'] ?? '').contains('merge-duplicates')) {
          return _err(r, 409, 'duplicate key', errCode: '23505');
        }
        final merged = {...?prev, ...row};
        // DB trigger: consented_at is set when consent_version is set.
        if (table == 'user_private_details' && row['consent_version'] != null && merged['consented_at'] == null) {
          merged['consented_at'] = DateTime.now().toUtc().toIso8601String();
        }
        t[id] = merged;
      }
    } else if (r.method == 'PATCH') {
      for (final row in t.values.where((row) => _matches(row, q))) {
        row.addAll(list.isEmpty ? {} : list.first.cast<String, dynamic>());
      }
    }
    _saveDb();
    return _resp(r, null, 201);
  }
}

// Fixed demo rows so core screens have content (only for the old-* accounts).
Object? _seededRows(String table, String email, bool single) {
  final me = _users[email]!['id'] as String;
  final isSeller = email.contains('freelancer');
  final other = _uuid(13);
  Map<String, Object?> person(String id, String name, String role) =>
      {'id': id, 'role': role, 'name': name, 'email': '', 'country': 'NL', 'created_at': '2026-11-01T10:00:00Z', 'rating': 4.5, 'balance': 0};
  final meP = person(me, isSeller ? 'Olga Oldseller' : 'Bakkerij Oldclient', isSeller ? 'seller' : 'client');
  final otP = person(other, isSeller ? 'Bakkerij De Gouden Lepel B.V.' : 'Sam Freelancer Consulting', isSeller ? 'client' : 'seller');
  switch (table) {
    case 'notifications':
      return [
        for (var i = 0; i < 3; i++)
          {
            'id': _uuid(500 + i),
            'user_id': me,
            'title': ['Nieuwe sollicitatie ontvangen voor je opdracht', 'Contract started', 'Reminder: shift tomorrow 08:00'][i],
            'body': 'Tap to open. This is a longer demo body text to check wrapping inside the notification row on small screens.',
            'type': 'message',
            'reference_id': null,
            'read': i > 0,
            'created_at': '2026-12-1${i}T10:00:00Z',
          }
      ];
    case 'orders':
      final row = {
        'id': _uuid(600),
        'service_id': _uuid(700),
        'status': 'active',
        'price': 1250.0,
        'client_id': isSeller ? other : me,
        'seller_id': isSeller ? me : other,
        'created_at': '2026-12-10T10:00:00Z',
        'delivery_deadline': '2026-12-31T10:00:00Z',
        'work_date': '2026-12-18',
        'shift_start': '08:00:00',
        'shift_end': '16:30:00',
        'services': null,
        'client': isSeller ? otP : meP,
        'seller': isSeller ? meP : otP,
        'job_offers': {
          'id': _uuid(900),
          'job_posts': {
            'id': _uuid(901),
            'title': 'Magazijnmedewerker nachtshift met een heel lange titel om af te kappen',
            'location_type': 'On-site',
            'attendance_mode': 'qr_in_out',
            'client': {'name': isSeller ? 'Bakkerij De Gouden Lepel B.V.' : 'Bakkerij Oldclient'},
          },
        },
        'order_deliveries': <Object?>[],
        'reviews': <Object?>[],
      };
      return single ? row : [row];
    case 'conversations':
      return [
        {
          'id': _uuid(800),
          'client_id': isSeller ? other : me,
          'seller_id': isSeller ? me : other,
          'last_message': 'Hoi! Kun je morgen om 08:00 beginnen met de lange tekst om het af te kappen?',
          'last_message_at': '2026-12-16T10:00:00Z',
          'client': isSeller ? otP : meP,
          'seller': isSeller ? meP : otP,
        }
      ];
  }
  return null;
}

// ----------------------------- main ---------------------------------------
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  dotenv.testLoad(fileInput: '');
  final cfg0 = _cfg();
  final prefs = await SharedPreferences.getInstance();
  if (cfg0['ONBOARDED'] == '1') await prefs.setBool('has_seen_onboarding', true);
  if (cfg0['LOCALE'] != null) await prefs.setString('app_locale_code', cfg0['LOCALE']!);
  _loadDb();
  _log('START users=${_users.keys.join(",")}');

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
  await OnboardingPrefs.load();
  final lc = await LocaleController.create();
  runApp(HupWorksApp(localeController: lc));

  OverlayEntry? overflow;
  var lastLocale = lc.locale.languageCode;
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
  });
}
