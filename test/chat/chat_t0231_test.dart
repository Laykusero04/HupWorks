import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/core/utils/shift_schedule.dart';
import 'package:freelancer/data/models/chat_thread_context.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/widgets/chat_blocked_banner.dart';
import 'package:freelancer/screen/widgets/chat_thread_context_header.dart';
import 'package:freelancer/screen/widgets/profile_photo_viewer.dart';

/// T-0231: one line of job context, tap-to-open chat photos, unblock banner.
void main() {
  Widget host(Widget child,
      {Locale locale = const Locale('en'), double scale = 1.0}) {
    return MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (context, c) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: c!,
      ),
      home: Scaffold(body: SingleChildScrollView(child: child)),
    );
  }

  void narrow(WidgetTester t) {
    t.view.physicalSize = const Size(320, 640);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
  }

  group('ChatThreadContextHeader', () {
    ChatThreadContextItem item({bool inWindow = false, String? label}) =>
        ChatThreadContextItem(
          kind: ChatThreadContextKind.order,
          id: 'o1',
          title: 'Garden help for a very long job title that keeps going',
          statusLabel: 'Active',
          statusKey: 'active',
          preferredContactLabel: label,
          isWithinPreferredWindow: inWindow,
        );

    Widget header(ChatThreadContextItem i) => ChatThreadContextHeader(
        items: [i], isClientViewer: true, highlightedOrderId: 'o1');

    testWidgets('outside the window: one short preferred line (EN)', (t) async {
      await t.pumpWidget(host(header(item(label: '08:00–10:00 / 16:00–18:00'))));
      expect(find.textContaining('Prefers messages 08:00–10:00 / 16:00–18:00'),
          findsOneWidget);
    });

    testWidgets('outside the window (NL)', (t) async {
      await t.pumpWidget(host(header(item(label: '08:00–10:00')),
          locale: const Locale('nl')));
      expect(find.textContaining('Voorkeur voor berichten: 08:00–10:00'),
          findsOneWidget);
      expect(find.textContaining('Prefer'), findsNothing);
    });

    testWidgets('inside the window or without a label: nothing extra',
        (t) async {
      await t.pumpWidget(host(header(item(label: '08:00–10:00', inWindow: true))));
      expect(find.textContaining('Prefers'), findsNothing);
      await t.pumpWidget(host(header(item())));
      expect(find.textContaining('Prefers'), findsNothing);
    });

    for (final locale in ['en', 'nl']) {
      testWidgets('no overflow at $locale 2.0x on 320dp', (t) async {
        narrow(t);
        await t.pumpWidget(host(header(item(label: '08:00–10:00 / 16:00–18:00')),
            locale: Locale(locale), scale: 2.0));
        expect(t.takeException(), isNull);
      });
    }
  });

  group('preferred contact label', () {
    test('is joined with a locale-neutral slash', () {
      final s = ShiftSchedule(
          shiftStart: const TimeOfDay(hour: 9, minute: 0),
          shiftEnd: const TimeOfDay(hour: 17, minute: 0));
      expect(s.preferredContactWindowsLabel, '08:00–10:00 / 16:00–18:00');
    });
  });

  group('ChatBlockedBanner', () {
    Widget banner({
      required bool showUnblock,
      VoidCallback? onUnblock,
      bool busy = false,
      bool boxed = true,
    }) =>
        ChatBlockedBanner(
          message: 'blocked message',
          showUnblock: showUnblock,
          busy: busy,
          boxed: boxed,
          onUnblock: onUnblock ?? () {},
        );

    testWidgets('only the blocker sees Unblock', (t) async {
      await t.pumpWidget(host(banner(showUnblock: false)));
      expect(find.text('Unblock'), findsNothing);
      await t.pumpWidget(host(banner(showUnblock: true)));
      expect(find.text('Unblock'), findsOneWidget);
    });

    testWidgets('tap calls back; busy disables it', (t) async {
      var taps = 0;
      await t.pumpWidget(host(banner(showUnblock: true, onUnblock: () => taps++)));
      await t.tap(find.text('Unblock'));
      expect(taps, 1);
      await t.pumpWidget(host(
          banner(showUnblock: true, busy: true, onUnblock: () => taps++)));
      await t.tap(find.byType(TextButton), warnIfMissed: false);
      expect(taps, 1);
    });

    testWidgets('tap target is at least 48dp', (t) async {
      await t.pumpWidget(host(banner(showUnblock: true, boxed: false)));
      final size = t.getSize(find.byType(TextButton));
      expect(size.height, greaterThanOrEqualTo(48));
      expect(size.width, greaterThanOrEqualTo(48));
    });

    for (final locale in ['en', 'nl']) {
      testWidgets('no overflow at $locale 2.0x on 320dp', (t) async {
        narrow(t);
        await t.pumpWidget(host(
            ChatBlockedBanner(
              message: lookupAppLocalizations(Locale(locale)).contactBlockedByMe,
              showUnblock: true,
              onUnblock: () {},
            ),
            locale: Locale(locale),
            scale: 2.0));
        expect(t.takeException(), isNull);
        expect(
            find.text(lookupAppLocalizations(Locale(locale)).unblock),
            findsOneWidget);
      });
    }
  });

  group('blocked bottom area on a small phone (F1)', () {
    // 320dp wide; 569 high, or 319 with a keyboard of 250 open.
    for (final locale in ['en', 'nl']) {
      for (final keyboard in [false, true]) {
        testWidgets('$locale 2.0x, keyboard=$keyboard: Unblock and message box reachable',
            (t) async {
          t.view.physicalSize = Size(320, keyboard ? 319 : 569);
          t.view.devicePixelRatio = 1;
          addTearDown(t.view.reset);
          final l10n = lookupAppLocalizations(Locale(locale));
          var unblocks = 0;
          await t.pumpWidget(MaterialApp(
            locale: Locale(locale),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(2.0)),
              child: child!,
            ),
            home: Scaffold(
              body: Builder(builder: (context) {
                final free = MediaQuery.sizeOf(context).height;
                return Column(children: [
                  const Expanded(child: SizedBox.expand()),
                  ChatBottomBar(
                    maxHeight: free * 0.4,
                    child: Column(children: [
                      ChatBlockedBanner(
                        boxed: false,
                        message: l10n.blockUserBodyOpenObligation,
                        showUnblock: true,
                        onUnblock: () => unblocks++,
                      ),
                      Container(
                        key: const Key('composer'),
                        height: 60,
                        color: Colors.white,
                        child: const TextField(),
                      ),
                    ]),
                  ),
                ]);
              }),
            ),
          ));
          expect(t.takeException(), isNull);
          // Composer is at the bottom and on screen straight away.
          final composer = t.getRect(find.byKey(const Key('composer')));
          expect(composer.bottom, lessThanOrEqualTo(t.view.physicalSize.height));
          // Unblock can be scrolled to and tapped.
          await t.ensureVisible(find.text(l10n.unblock));
          await t.pump();
          await t.tap(find.text(l10n.unblock));
          expect(unblocks, 1);
          // The bar never takes more than 40% of the screen.
          final bar = t.getSize(find.byType(ChatBottomBar));
          expect(bar.height, lessThanOrEqualTo(t.view.physicalSize.height * 0.4 + 0.5));
        });
      }
    }
  });

  group('chat photo viewer', () {
    Widget opener({required String? url}) => host(Builder(
          builder: (c) => TextButton(
            onPressed: () =>
                showProfilePhoto(c, imageUrl: url, isProfile: false),
            child: const Text('open'),
          ),
        ));

    testWidgets('opens full screen with a close button; back closes it',
        (t) async {
      await t.pumpWidget(opener(url: 'https://qa-test.invalid/p.jpg'));
      await t.tap(find.text('open'));
      await t.pump();
      expect(find.byType(InteractiveViewer), findsOneWidget);
      expect(find.byTooltip('Close'), findsOneWidget);
      // System back.
      await t.binding.handlePopRoute();
      await t.pumpAndSettle();
      expect(find.byType(InteractiveViewer), findsNothing);
      // Close button.
      await t.tap(find.text('open'));
      await t.pump();
      await t.tap(find.byTooltip('Close'));
      await t.pumpAndSettle();
      expect(find.byType(InteractiveViewer), findsNothing);
    });

    testWidgets('a photo that fails to load shows an error, not an avatar',
        (t) async {
      await t.pumpWidget(opener(url: 'https://qa-test.invalid/p.jpg'));
      await t.tap(find.text('open'));
      await t.pump();
      await t.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 300)));
      await t.pump();
      expect(find.byIcon(Icons.broken_image_outlined), findsOneWidget);
      expect(find.text('This photo could not be loaded.'), findsOneWidget);
    });

    testWidgets('error text has a Material above it (no debug underline)',
        (t) async {
      await t.pumpWidget(opener(url: null));
      await t.tap(find.text('open'));
      await t.pump();
      final text = find.text('This photo could not be loaded.');
      expect(find.ancestor(of: text, matching: find.byType(Material)),
          findsWidgets);
      final style = DefaultTextStyle.of(t.element(text)).style;
      expect(style.decoration ?? TextDecoration.none, TextDecoration.none);
    });

    testWidgets('missing url shows the error state', (t) async {
      await t.pumpWidget(opener(url: null));
      await t.tap(find.text('open'));
      await t.pump();
      expect(find.byIcon(Icons.broken_image_outlined), findsOneWidget);
    });
  });

  test('unblock texts do not promise that messaging returns', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final nl = lookupAppLocalizations(const Locale('nl'));
    expect(en.unblockConfirmBody, 'Your block will be removed.');
    expect(nl.unblockConfirmBody, 'Je blokkade wordt opgeheven.');
    expect(en.unblockSuccess, 'User unblocked');
    expect(nl.unblockSuccess, 'Gebruiker gedeblokkeerd');
    expect(en.unblockConfirmBody.toLowerCase(), isNot(contains('message')));
    expect(nl.unblockConfirmBody.toLowerCase(), isNot(contains('bericht')));
  });

  test('chat screen wires photo tap and unblock', () {
    final src = File(
            'lib/screen/seller screen/seller message/chat_inbox.dart')
        .readAsStringSync();
    expect(src, contains('BlockService.unblockUser'));
    expect(src, contains('isProfile: false'));
    expect(src.contains('ChatPreferredContactBanner('), isFalse);
    expect(src.contains('Icons.work_outline_rounded'), isFalse);
  });
}
