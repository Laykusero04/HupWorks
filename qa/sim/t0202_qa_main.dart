// T-0202 QA entry point (simulator only, not part of the app).
// Renders REAL app widgets with real fonts on an iOS simulator, with an
// in-process fake Supabase (no network, all data fake).
//   flutter run -t qa/sim/t0201_qa_main.dart -d <sim> \
//     --dart-define=MODE=onboard|budget --dart-define=LOCALE=en|nl \
//     --dart-define=SCALE=1.0
import 'dart:async';
import 'dart:convert';
import 'dart:io' show File, Platform;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:freelancer/core/locale/locale_controller.dart';
import 'package:freelancer/core/locale/locale_scope.dart';
import 'package:freelancer/core/theme/app_theme.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/client screen/client job post/create_new_job_post.dart';
import 'package:freelancer/screen/splash screen/onboard.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Simulator shares the host filesystem: config is read from QA_CFG (a file of
// KEY=VALUE lines) because dart-defines are compile-time and simctl env is flaky.
final Map<String, String> _cfg = () {
  final m = <String, String>{};
  const path = '/private/tmp/qa_t0202.cfg';
  final f = File(path);
  if (f.existsSync()) {
    for (final l in f.readAsLinesSync()) {
      final i = l.indexOf('=');
      if (i > 0) m[l.substring(0, i)] = l.substring(i + 1);
    }
  }
  return m;
}();
String _env(String k, String d) => _cfg[k] ?? Platform.environment[k] ?? d;
final _mode = _env('MODE', 'onboard');
final _loc = _env('LOCALE', 'en');
final _scale = _env('SCALE', '1.0');
final _page = int.parse(_env('PAGE', '6'));
final _vscroll = _env('VSCROLL', '0') == '1';
final _swipe = _env('SWIPE', '0') == '1';
const _uid = '00000000-0000-4000-8000-000000000001';

String _b64(Map<String, Object?> j) =>
    base64Url.encode(utf8.encode(jsonEncode(j))).replaceAll('=', '');

String _session() {
  final exp =
      DateTime.now().toUtc().add(const Duration(hours: 10)).millisecondsSinceEpoch ~/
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
      'email': 'qa-user@example.invalid',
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

http.Response _json(Object? b) => http.Response(jsonEncode(b), 200,
    headers: {'content-type': 'application/json'});

class _Fake extends http.BaseClient {
  @override
  Future<http.StreamedResponse> send(http.BaseRequest r) async {
    final name = r.url.pathSegments.isEmpty ? '' : r.url.pathSegments.last;
    final Object? body = switch (name) {
      'my_profile' => {
          'id': _uid,
          'role': 'client',
          'name': 'Sam Tester',
          'email': 'qa-user@example.invalid',
          'country': 'NL',
          'phone': '+31600000000',
          'city': 'Leiden',
          'bio': 'QA bio',
          'profile_image_url': 'https://qa-test.invalid/avatar.png',
          'verification_status': 'verified',
        },
      'categories' => [
          {
            'id': '00000000-0000-4000-8000-0000000000c1',
            'name': 'Warehouse',
            'name_i18n': null,
            'description': null,
            'description_i18n': null,
            'is_custom': false,
            'icon': 'box',
          }
        ],
      _ => <Object?>[],
    };
    final res = _json(body);
    return http.StreamedResponse(Stream.value(res.bodyBytes), 200,
        headers: res.headers, request: r);
  }
}

// ---- tiny in-app driver (pointer events + text entry) ----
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

Future<void> _tapText(String s) async {
  final e = _find((w) => w is Text && w.data == s);
  if (e == null) {
    debugPrint('QA: text not found: $s');
    return;
  }
  await Scrollable.ensureVisible(e, alignment: 0.5);
  await Future<void>.delayed(const Duration(milliseconds: 300));
  final box = e.renderObject! as RenderBox;
  final pos = box.localToGlobal(box.size.center(Offset.zero));
  GestureBinding.instance.handlePointerEvent(PointerDownEvent(position: pos, pointer: 7));
  GestureBinding.instance.handlePointerEvent(PointerUpEvent(position: pos, pointer: 7));
  await Future<void>.delayed(const Duration(milliseconds: 600));
}

Future<void> _setField(String label, String value) async {
  final f = _find((w) => w is TextFormField && w.initialValue == null && false);
  void walk(Element e) {
    final w = e.widget;
    if (w is InputDecorator && w.decoration.labelText == label) {
      void inner(Element c) {
        if (c.widget is EditableText) {
          (c.widget as EditableText).controller.text = value;
          return;
        }
        c.visitChildren(inner);
      }

      e.visitChildren(inner);
      return;
    }
    e.visitChildren(walk);
  }

  WidgetsBinding.instance.rootElement!.visitChildren(walk);
  debugPrint('QA: set $label ${f == null}');
  await Future<void>.delayed(const Duration(milliseconds: 300));
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({
    'app_locale_code': _loc,
    for (final s in ['create_job', 'create_job_gate'])
      'guide_seen_${_uid}_client_${s}_v1': true,
  });
  await Supabase.initialize(
    url: 'https://qa-test.invalid',
    anonKey: 'qa',
    httpClient: _Fake(),
    debug: false,
    authOptions: const FlutterAuthClientOptions(
        localStorage: _Store(), detectSessionInUri: false, autoRefreshToken: false),
  );
  final lc = await LocaleController.create();
  final scale = double.parse(_scale);
  final router = GoRouter(routes: [
    GoRoute(
        path: '/',
        builder: (_, __) =>
            _mode == 'onboard' ? const OnBoard() : const CreateNewJobPost()),
    GoRoute(path: '/welcome', builder: (_, __) => const Scaffold()),
  ]);
  runApp(LocaleScope(
    controller: lc,
    child: MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: appTheme(),
      locale: lc.locale,
      supportedLocales: LocaleController.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: router,
      builder: (c, child) => MediaQuery(
        data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
    ),
  ));

  await Future<void>.delayed(const Duration(seconds: 5));
  final l10n = lookupAppLocalizations(Locale(_loc));
  if (_mode == 'onboard') {
    // jump the PageView to index 6 (language page = 0, so step 6 = index 6)
    final sc = _find((w) => w is Scrollable && w.axisDirection == AxisDirection.right);
    final st = (sc as StatefulElement).state as ScrollableState;
    final width = st.position.viewportDimension;
    st.position.jumpTo(width * _page);
    debugPrint('QA: jumped to onboarding page $_page');
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (_vscroll) {
      final v = _find((w) => w is Scrollable && w.axisDirection == AxisDirection.down);
      if (v != null) {
        final vs = (v as StatefulElement).state as ScrollableState;
        debugPrint('QA: vertical maxScrollExtent=${vs.position.maxScrollExtent}');
        vs.position.jumpTo(vs.position.maxScrollExtent);
      }
    }
    if (_swipe) {
      // real pointer drags: swipe left 2x then right 1x
      Future<void> drag(double dx) async {
        var pos = const Offset(300, 400);
        GestureBinding.instance.handlePointerEvent(PointerDownEvent(position: pos, pointer: 9));
        for (var i = 0; i < 10; i++) {
          pos = pos + Offset(dx / 10, 0);
          GestureBinding.instance.handlePointerEvent(PointerMoveEvent(position: pos, delta: Offset(dx / 10, 0), pointer: 9));
          await Future<void>.delayed(const Duration(milliseconds: 16));
        }
        GestureBinding.instance.handlePointerEvent(PointerUpEvent(position: pos, pointer: 9));
        await Future<void>.delayed(const Duration(milliseconds: 700));
        debugPrint('QA: page now ${st.position.pixels / width}');
      }
      await drag(-250);
      await drag(-250);
      await drag(250);
    }
  } else {
    await _setField(l10n.jobTitle, 'QA warehouse shift');
    await _tapText('Warehouse');
    await _tapText(l10n.continueLabel);
    await _setField(l10n.describeJobLabel, 'QA description');
    await _tapText(l10n.continueLabel);
    await _tapText(l10n.locationRemote);
    await _setField('Location', 'QA remote');
    await _tapText(l10n.continueLabel);
    debugPrint('QA: should be on Budget step');
  }
}
