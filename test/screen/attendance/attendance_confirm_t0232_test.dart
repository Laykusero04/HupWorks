import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/core/utils/attendance_location.dart';
import 'package:freelancer/data/models/attendance_punch_model.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/attendance/attendance_confirm_screen.dart';
import 'package:freelancer/screen/widgets/button_global.dart';

import '../../support/qa_supabase.dart';

/// T-0232: the confirm screen offers exactly one action, the punch the server
/// suggested, or only "Done" when there is nothing left to record.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final punchTypes = <String>[];
  var rpcCalls = 0;

  setUpAll(() async {
    await initQaSupabase(tables: {
      'record_attendance_punch': (req) {
        rpcCalls++;
        final body = jsonDecode(req.body) as Map<String, dynamic>;
        punchTypes.add(body['p_punch_type'] as String);
        return {
          'success': true,
          'punch_id': 'p-new',
          'punch_type': body['p_punch_type'],
          'punched_at': '2026-12-17T08:00:00Z',
          'is_clocked_in': body['p_punch_type'] == 'in',
          'minutes_worked_today': 0,
          'job_post_id': 'jp',
          'order_id': 'o',
        };
      },
    });
  });

  AttendanceResolveResult resolve({
    String mode = 'qr_in_out',
    String suggested = 'in',
    bool clockedIn = false,
    bool checkedInToday = false,
    bool shiftComplete = false,
    bool withPunches = false,
  }) =>
      AttendanceResolveResult(
        jobPostId: 'jp',
        orderId: 'o',
        title: 'Warehouse help',
        clientName: 'Acme',
        latitude: 52.1,
        longitude: 4.5,
        attendanceMode: mode,
        suggestedAction: suggested,
        isClockedIn: clockedIn,
        checkedInToday: checkedInToday,
        shiftComplete: shiftComplete,
        lastPunchedAt: clockedIn ? DateTime(2026, 12, 17, 8, 2) : null,
        todayPunches: withPunches
            ? [
                AttendancePunchSummary(
                    id: 'p1',
                    punchType: 'in',
                    punchedAt: DateTime(2026, 12, 17, 8, 2)),
              ]
            : const [],
      );

  Future<void> pumpScreen(
    WidgetTester t,
    AttendanceResolveResult r, {
    Locale locale = const Locale('en'),
    double scale = 1.0,
    Size size = const Size(360, 800),
    List<bool?>? popped,
  }) async {
    t.view.physicalSize = size;
    t.view.devicePixelRatio = 1.0;
    addTearDown(t.view.reset);
    await t.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: locale,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: child!,
      ),
      home: Builder(
        builder: (c) => Scaffold(
          body: TextButton(
            onPressed: () async {
              final v = await Navigator.of(c).push<bool>(MaterialPageRoute(
                  builder: (_) => AttendanceConfirmScreen(
                      token: 'tok',
                      resolve: r,
                      readPosition: () async =>
                          (latitude: 52.1, longitude: 4.5))));
              popped?.add(v);
            },
            child: const Text('open'),
          ),
        ),
      ),
    ));
    await t.tap(find.text('open'));
    await t.pumpAndSettle();
  }

  void expectNoOldControls() {
    expect(find.text('Record'), findsNothing);
    expect(find.textContaining('Use suggested'), findsNothing);
    // Exactly one big action button, no chip pair.
    expect(find.byType(ButtonGlobalWithoutIcon), findsOneWidget);
  }

  testWidgets('qr_in_out, not clocked in: one Clock in button', (t) async {
    await pumpScreen(t, resolve());
    expect(find.text('Clock in'), findsOneWidget);
    expect(find.text('Clock out'), findsNothing);
    expect(find.text('Done'), findsNothing);
    expect(find.text('Not clocked in today'), findsOneWidget);
    expectNoOldControls();
  });

  testWidgets('qr_in_out, clocked in: one Clock out button', (t) async {
    await pumpScreen(t, resolve(suggested: 'out', clockedIn: true, withPunches: true));
    expect(find.text('Clock out'), findsOneWidget);
    expect(find.text('Clock in'), findsNothing);
    expect(find.text('Done'), findsNothing);
    expectNoOldControls();
  });

  testWidgets('qr_in_out, shift complete: status line and only Done', (t) async {
    final popped = <bool?>[];
    await pumpScreen(
        t, resolve(suggested: 'out', shiftComplete: true, withPunches: true),
        popped: popped);
    expect(find.text("You're done for this shift."), findsOneWidget);
    expect(find.text('Clock out'), findsNothing);
    expect(find.text('Clock in'), findsNothing);
    expect(find.text('Done'), findsOneWidget);
    await t.tap(find.text('Done'));
    await t.pumpAndSettle();
    expect(popped, [true]);
  });

  testWidgets('old server without shift_complete still allows the suggested punch',
      (t) async {
    // fromJson of a pre-0051 response: no shift_complete / checked_out fields.
    final r = AttendanceResolveResult.fromJson({
      'job_post_id': 'jp',
      'order_id': 'o',
      'title': 'Warehouse help',
      'client_name': 'Acme',
      'latitude': 52.1,
      'longitude': 4.5,
      'attendance_mode': 'qr_in_out',
      'suggested_action': 'out',
      'is_clocked_in': true,
      'checked_in_today': true,
    });
    expect(r.shiftComplete, isFalse);
    await pumpScreen(t, r);
    expect(find.text('Clock out'), findsOneWidget);
    expect(find.text('Done'), findsNothing);
  });

  testWidgets('qr_once, not checked in: Check in for today', (t) async {
    await pumpScreen(t, resolve(mode: 'qr_once'));
    expect(find.text('Check in for today'), findsOneWidget);
    expect(find.text('Done'), findsNothing);
  });

  testWidgets('qr_once, already checked in: message and only Done', (t) async {
    await pumpScreen(t, resolve(mode: 'qr_once', checkedInToday: true));
    expect(find.text('Check in for today'), findsNothing);
    expect(find.text('Done'), findsOneWidget);
    expect(find.text('You have already checked in today for this job.'),
        findsWidgets);
  });

  Future<void> tapAndWait(WidgetTester t, String label) async {
    await t.tap(find.text(label));
    await t.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)));
    await t.pumpAndSettle();
  }

  group('what is sent to the server', () {
    setUp(() {
      punchTypes.clear();
      rpcCalls = 0;
    });

    testWidgets('Clock in sends exactly one "in" punch', (t) async {
      await pumpScreen(t, resolve());
      await tapAndWait(t, 'Clock in');
      expect(punchTypes, ['in']);
    });

    testWidgets('Clock out sends exactly one "out" punch', (t) async {
      await pumpScreen(t, resolve(suggested: 'out', clockedIn: true));
      await tapAndWait(t, 'Clock out');
      expect(punchTypes, ['out']);
    });

    testWidgets('qr_once always sends "in", whatever the server suggested',
        (t) async {
      await pumpScreen(t, resolve(mode: 'qr_once', suggested: 'out'));
      await tapAndWait(t, 'Check in for today');
      expect(punchTypes, ['in']);
    });

    testWidgets('Done (shift complete) sends no RPC and closes', (t) async {
      final popped = <bool?>[];
      await pumpScreen(t, resolve(suggested: 'out', shiftComplete: true),
          popped: popped);
      await tapAndWait(t, 'Done');
      expect(rpcCalls, 0);
      expect(popped, [true]);
    });

    testWidgets('Done (qr_once already checked in) sends no RPC', (t) async {
      await pumpScreen(t, resolve(mode: 'qr_once', checkedInToday: true));
      await tapAndWait(t, 'Done');
      expect(rpcCalls, 0);
    });
  });

  testWidgets('action button is pinned below the scrollable content at NL 2.0x small',
      (t) async {
    await pumpScreen(
        t, resolve(suggested: 'out', clockedIn: true, withPunches: true),
        locale: const Locale('nl'), scale: 2.0, size: const Size(320, 569));
    final button = find.text('Uitklokken');
    expect(button, findsOneWidget);
    // Visible without scrolling: inside the screen.
    expect(t.getRect(button).bottom, lessThanOrEqualTo(569));
    expect(t.takeException(), isNull);
  });

  testWidgets('NL labels: clock in', (t) async {
    await pumpScreen(t, resolve(), locale: const Locale('nl'));
    expect(find.text('Inklokken'), findsOneWidget);
  });

  testWidgets('NL labels: shift done', (t) async {
    await pumpScreen(t, resolve(suggested: 'out', shiftComplete: true),
        locale: const Locale('nl'));
    expect(find.text('Je dienst zit erop.'), findsOneWidget);
    expect(find.text('Klaar'), findsOneWidget);
  });

  for (final locale in ['en', 'nl']) {
    for (final r in {
      'in': resolve(),
      'out': resolve(suggested: 'out', clockedIn: true, withPunches: true),
      'complete': resolve(suggested: 'out', shiftComplete: true, withPunches: true),
      'once': resolve(mode: 'qr_once'),
    }.entries) {
      testWidgets('no overflow at $locale 2.0x on 320dp (${r.key})', (t) async {
        await pumpScreen(t, r.value,
            locale: Locale(locale), scale: 2.0, size: const Size(320, 568));
        expect(t.takeException(), isNull);
      });
    }
  }

  group('server refusals map to a plain sentence', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final nl = lookupAppLocalizations(const Locale('nl'));
    test('Not clocked in', () {
      expect(attendanceRpcMessage(en, Exception('Not clocked in')),
          'You are not clocked in yet.');
      expect(attendanceRpcMessage(nl, Exception('Not clocked in')),
          'Je bent nog niet ingeklokt.');
    });
    test('Already clocked in', () {
      const raw = 'Already clocked in. Clock out first.';
      expect(attendanceRpcMessage(en, Exception(raw)),
          'You are already clocked in. Clock out first.');
      expect(attendanceRpcMessage(nl, Exception(raw)),
          'Je bent al ingeklokt. Klok eerst uit.');
    });
    test('other refusals are unchanged', () {
      expect(
          attendanceRpcMessage(
              en, Exception('Already completed attendance for this shift')),
          en.attendanceShiftAlreadyComplete);
    });
  });
}
