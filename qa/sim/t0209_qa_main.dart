// T-0209 QA entry point (simulator only, not part of the app).
// Renders the REAL Settings screen (seller) and InvoiceDetailsScreen with an
// in-process fake Supabase (no network, fake JWT, fake data). One debug build
// is driven at runtime through /private/tmp/qa_t0209.cmd (KEY=VALUE lines,
// bump SEQ to apply). Keys: LOCALE, SCALE, ACT, SAVE, SCROLL.
//   flutter run -t qa/sim/t0209_qa_main.dart -d <sim>
import 'dart:async';
import 'dart:convert';
import 'dart:io' show File;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:freelancer/core/locale/locale_controller.dart';
import 'package:freelancer/core/locale/locale_scope.dart';
import 'package:freelancer/core/theme/app_theme.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/router/app_router.dart' show withSellerTheme;
import 'package:freelancer/router/route_names.dart';
import 'package:freelancer/screen/seller%20screen/setting/seller_setting.dart';
import 'package:freelancer/screen/client%20screen/client_setting/client_setting.dart';
import 'package:freelancer/screen/widgets/invoice/invoice_details_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const _cmdPath = '/private/tmp/qa_t0209.cmd';
const _uid = '00000000-0000-4000-8000-000000000002';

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
  final exp = DateTime.now()
          .toUtc()
          .add(const Duration(hours: 10))
          .millisecondsSinceEpoch ~/
      1000;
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

// ---- fake backend state ----
Map<String, Object?>? _details;
String _saveMode = 'ok'; // ok | constraint | server | offline
bool _loadFail = false;
String _role = 'seller';

Map<String, Object?> _row({
  required String regime,
  String country = 'NL',
  String? kvk,
  String? vat,
  String? label,
  int? rateBp,
  String iban = 'NL91ABNA0417164300',
}) =>
    {
      'user_id': _uid,
      'legal_name': 'Sam Tester Consulting',
      'trade_name': null,
      'address_line1': 'Voorbeeldstraat 12',
      'address_line2': null,
      'postal_code': '2311 AB',
      'city': 'Leiden',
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

final _std = _row(regime: 'nl_standard', kvk: '12345678', vat: 'NL123456789B01');
final _kor = _row(regime: 'nl_kor', kvk: '12345678');
final _other = _row(
    regime: 'other', country: 'BE', vat: 'BE0123456789', label: 'VAT', rateBp: 2100);

http.Response _json(Object? b, [int code = 200]) => http.Response(
    jsonEncode(b), code,
    headers: {'content-type': 'application/json'});

class _Fake extends http.BaseClient {
  @override
  Future<http.StreamedResponse> send(http.BaseRequest r) async {
    final name = r.url.pathSegments.isEmpty ? '' : r.url.pathSegments.last;
    http.Response res;
    if (name == 'seller_invoice_details') {
      if (r.method == 'GET') {
        if (_loadFail) {
          res = _json({'code': 'XX000', 'message': 'qa load failure'}, 500);
        } else {
          // postgrest-dart maybeSingle expects a JSON list (0 or 1 rows).
          res = _json(_details == null ? <Object?>[] : [_details]);
        }
      } else {
        switch (_saveMode) {
          case 'offline':
            throw http.ClientException('qa offline');
          case 'server':
            res = _json({'code': 'XX000', 'message': 'qa server error'}, 500);
          case 'constraint':
            res = _json({
              'code': '23514',
              'message':
                  'new row for relation "seller_invoice_details" violates check constraint "sid_iban_valid"',
              'details': 'Failing row contains (redacted).',
              'hint': null
            }, 400);
          default:
            final body = await (r as http.Request).body;
            final j = jsonDecode(body);
            _details = Map<String, Object?>.from(j is List ? j.first : j);
            res = http.Response('', 201);
        }
      }
    } else {
      final Object? body = switch (name) {
        'my_profile' || 'my_seller_profile' => {
            'id': _uid,
            'role': _role,
            'name': 'Sam Tester',
            'email': 'qa-seller@example.invalid',
            'country': 'NL',
            'phone': '+31600000000',
            'city': 'Leiden',
            'bio': 'QA bio',
            'verification_status': 'verified',
          },
        _ => <Object?>[],
      };
      res = _json(body);
    }
    return http.StreamedResponse(Stream.value(res.bodyBytes), res.statusCode,
        headers: res.headers, request: r);
  }
}

// ---- tiny in-app driver ----
Element? _find(bool Function(Widget) test) {
  Element? hit;
  void visit(Element e) {
    if (hit != null) return;
    if (test(e.widget)) {
      hit = e;
      return;
    }
    e.visitChildren(visit);
  }

  WidgetsBinding.instance.rootElement!.visitChildren(visit);
  return hit;
}

Future<void> _wait([int ms = 500]) =>
    Future<void>.delayed(Duration(milliseconds: ms));

Future<void> _tapText(String s) async {
  final e = _find((w) => w is Text && w.data == s);
  if (e == null) {
    debugPrint('QA: text not found: $s');
    return;
  }
  await Scrollable.ensureVisible(e, alignment: 0.5);
  await _wait(300);
  final box = e.renderObject! as RenderBox;
  final pos = box.localToGlobal(box.size.center(Offset.zero));
  GestureBinding.instance.handlePointerEvent(PointerDownEvent(position: pos, pointer: 7));
  GestureBinding.instance.handlePointerEvent(PointerUpEvent(position: pos, pointer: 7));
  await _wait(700);
}

Future<void> _setField(String label, String value) async {
  final e = _find((w) => w is TextField && w.decoration?.labelText == label);
  if (e == null) {
    debugPrint('QA: field not found: $label');
    return;
  }
  (e.widget as TextField).controller!.text = value;
  await _wait(150);
}

Future<void> _scroll(String v) async {
  if (v.isEmpty) return;
  ScrollableState? best;
  void visit(Element e) {
    if (e is StatefulElement && e.state is ScrollableState) {
      final s = e.state as ScrollableState;
      if (s.axisDirection == AxisDirection.down &&
          (best == null ||
              s.position.maxScrollExtent > best!.position.maxScrollExtent)) {
        best = s;
      }
    }
    e.visitChildren(visit);
  }

  WidgetsBinding.instance.rootElement!.visitChildren(visit);
  if (best == null) return;
  final f = v == 'max' ? 1.0 : double.parse(v);
  best!.position.jumpTo(best!.position.maxScrollExtent * f);
  debugPrint('QA: scrolled to $v of ${best!.position.maxScrollExtent}');
  await _wait(400);
}

late GoRouter _router;
late AppLocalizations _l;

Future<void> _goBlank() async {
  _router.go('/blank');
  await _wait(500);
}

Future<void> _openForm() async {
  await _goBlank();
  _router.push(AppRoutes.sellerInvoiceDetails);
  await _wait(1800);
}

Future<void> _openSettings() async {
  await _goBlank();
  _router.go('/settings');
  await _wait(2500);
}

Future<void> _act(String act, String save) async {
  _saveMode = 'ok';
  _loadFail = false;
  switch (act) {
    case 'probe_overflow':
      _router.go('/probe');
      await _wait(1500);
    case 'settings_missing':
      _details = null;
      await _openSettings();
    case 'settings_complete':
      _details = Map.of(_std);
      await _openSettings();
    case 'form_nl_empty':
      _details = null;
      await _openForm();
    case 'form_nl_errors':
      _details = null;
      await _openForm();
      await _setField(_l.invFieldLegalName, 'Sam Tester');
      await _setField(_l.invFieldPostal, '2311 AB');
      await _setField(_l.invFieldKvk, '1234');
      await _setField(_l.invFieldVatId, 'NL123');
      await _setField(_l.invFieldIban, 'NL00BANK0000000000');
      await _tapText(_l.invSave);
    case 'form_nl_empty_submit':
      _details = null;
      await _openForm();
      await _tapText(_l.invSave);
    case 'form_nl_kor':
      _details = Map.of(_kor);
      await _openForm();
    case 'form_nl_std':
      _details = Map.of(_std);
      await _openForm();
    case 'form_other':
      _details = Map.of(_other);
      await _openForm();
    case 'form_other_errors':
      _details = Map.of(_other);
      await _openForm();
      await _setField(_l.invFieldOtherTaxLabel, '');
      await _setField(_l.invFieldOtherTaxRate, 'abc');
      await _setField(_l.invFieldIban, 'BE00');
      await _tapText(_l.invSave);
    case 'form_load_error':
      _details = null;
      _loadFail = true;
      await _openForm();
    case 'save_error_constraint':
      _details = Map.of(_std);
      await _openForm();
      _saveMode = 'constraint';
      await _setField(_l.invFieldCity, 'Leiden ');
      await _tapText(_l.invSave);
    case 'save_error_server':
      _details = Map.of(_std);
      await _openForm();
      _saveMode = 'server';
      await _setField(_l.invFieldCity, 'Leiden ');
      await _tapText(_l.invSave);
    case 'save_error_offline':
      _details = Map.of(_std);
      await _openForm();
      _saveMode = 'offline';
      await _setField(_l.invFieldCity, 'Leiden ');
      await _tapText(_l.invSave);
    case 'save_success':
      // Settings (Missing) -> tap row -> fill valid NL form -> Save -> back to Settings (Complete).
      _details = null;
      await _openSettings();
      await _tapText(_l.invDetailsTitle);
      await _wait(1500);
      await _setField(_l.invFieldLegalName, 'Sam Tester');
      await _setField(_l.invFieldStreet, 'Voorbeeldstraat 12');
      await _setField(_l.invFieldPostal, '2311 AB');
      await _setField(_l.invFieldCity, 'Leiden');
      await _setField(_l.invFieldKvk, '12345678');
      await _setField(_l.invFieldVatId, 'NL123456789B01');
      await _setField(_l.invFieldIban, 'NL91ABNA0417164300');
      await _tapText(_l.invSave);
      await _wait(1500);
    case 'discard_dialog':
      _details = Map.of(_std);
      await _openForm();
      await _setField(_l.invFieldCity, 'Den Haag');
      await WidgetsBinding.instance.handlePopRoute();
      await _wait(800);
    default:
      debugPrint('QA: unknown ACT $act');
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({'app_locale_code': 'en'});
  await Supabase.initialize(
    url: 'https://qa-test.invalid',
    anonKey: 'qa',
    httpClient: _Fake(),
    debug: false,
    authOptions: const FlutterAuthClientOptions(
        localStorage: _Store(), detectSessionInUri: false, autoRefreshToken: false),
  );
  final lc = await LocaleController.create();
  final scale = ValueNotifier<double>(1.0);
  _l = lookupAppLocalizations(const Locale('en'));
  _router = GoRouter(initialLocation: '/blank', routes: [
    GoRoute(path: '/blank', builder: (_, __) => const Scaffold(body: Center(child: Text('QA blank')))),
    GoRoute(
        path: '/probe',
        builder: (_, __) => Scaffold(
            body: Center(
                child: Row(children: [
          Text('Overflow probe overflow probe overflow probe overflow'),
          Text('x'),
        ].map((w) => SizedBox(width: 300, child: w is Text ? Text((w).data!, softWrap: false) : w)).toList())))),
    GoRoute(
        path: '/settings',
        builder: (c, __) => _role == 'client'
            ? const ClientSetting()
            : withSellerTheme(c, const SellerSetting())),
    GoRoute(
        path: AppRoutes.sellerInvoiceDetails,
        builder: (c, __) => withSellerTheme(c, const InvoiceDetailsScreen())),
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
      _role = c['ROLE'] ?? 'seller';
      await _wait(400);
      if ((c['ACT'] ?? '').isNotEmpty) await _act(c['ACT']!, c['SAVE'] ?? 'ok');
      await _scroll(c['SCROLL'] ?? '');
      debugPrint('QA: done seq=$seq act=${c['ACT']}');
      File('/private/tmp/qa_t0209.done').writeAsStringSync(seq);
    } catch (e, st) {
      debugPrint('QA: ERROR $e\n$st');
      File('/private/tmp/qa_t0209.done').writeAsStringSync('$seq-error');
    }
    busy = false;
  });
}
