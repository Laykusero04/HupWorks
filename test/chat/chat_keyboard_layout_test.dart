import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:freelancer/data/models/chat_thread_context.dart';
import 'package:freelancer/l10n/app_localizations.dart';
import 'package:freelancer/screen/widgets/chat_blocked_banner.dart';
import 'package:freelancer/screen/widgets/chat_thread_context_header.dart';

/// T-0231 F1 (round 2): the blocked chat with the keyboard open at 2.0x text on
/// the real QA device numbers: 480x854 px at density 240 (1.5) = 320x569
/// logical, keyboard about 320 logical. Uses real viewInsets, so the Scaffold
/// shrinks its body the way it does in the app.
void main() {
  const keyboard = 320.0;
  const composerKey = Key('composer');

  ChatThreadContextItem job() => const ChatThreadContextItem(
        kind: ChatThreadContextKind.order,
        id: 'o1',
        title: 'Magazijnmedewerker voor een lange klus in Leiden',
        statusLabel: 'Active',
        statusKey: 'active',
        preferredContactLabel: '08:00–10:00 / 16:00–18:00',
      );

  /// [insideTab]: the chat opens inside the tab page, whose own Scaffold already
  /// takes the keyboard inset away, so the chat sees an inset of 0.
  Widget chat(Locale locale, String state, VoidCallback onUnblock,
      {required bool keyboardOpen,
      bool insideTab = false,
      double textScale = 2}) {
    final l10n = lookupAppLocalizations(locale);
    Widget composer() => Container(
          key: composerKey,
          height: 56,
          color: Colors.white,
          child: const TextField(),
        );
    Widget bottom() {
      switch (state) {
        case 'open-job-by-me':
          return Column(children: [
            ChatBlockedBanner(
              boxed: false,
              message: l10n.blockUserBodyOpenObligation,
              showUnblock: true,
              onUnblock: onUnblock,
            ),
            composer(),
          ]);
        case 'locked-by-me':
          return ChatBlockedBanner(
              message: l10n.contactBlockedByMe,
              showUnblock: true,
              onUnblock: onUnblock);
        case 'both-blocked':
          return ChatBlockedBanner(
              message: l10n.contactBlocked,
              showUnblock: false,
              onUnblock: onUnblock);
        default:
          return composer();
      }
    }

    Widget page() => Builder(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Sam Freelancer')),
            body: ChatBodyLayout(
              header:
                  ChatThreadContextHeader(items: [job()], isClientViewer: true),
              list: const SizedBox.expand(),
              bottomBuilder: (maxHeight) =>
                  ChatBottomBar(maxHeight: maxHeight, child: bottom()),
            ),
          ),
        );

    return MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        return MediaQuery(
          data: mq.copyWith(
            textScaler: TextScaler.linear(textScale),
            viewInsets: EdgeInsets.only(bottom: keyboardOpen ? keyboard : 0),
          ),
          child: child!,
        );
      },
      home: insideTab ? Scaffold(body: page()) : page(),
    );
  }

  for (final locale in ['en', 'nl']) {
    for (final state in [
      'open-job-by-me',
      'locked-by-me',
      'both-blocked',
      'normal',
    ]) {
      for (final insideTab in [false, true]) {
        testWidgets(
            '$locale 2.0x keyboard open, $state, '
            '${insideTab ? 'inside the tab page' : 'full page'}', (t) async {
          t.view.physicalSize = const Size(480, 854);
          t.view.devicePixelRatio = 1.5;
          addTearDown(t.view.reset);
          var unblocks = 0;
          await t.pumpWidget(chat(Locale(locale), state, () => unblocks++,
              keyboardOpen: true, insideTab: insideTab));
          await t.pump();
          expect(t.takeException(), isNull, reason: 'no overflow');
          expect(find.byType(ChatThreadContextHeader), findsNothing,
              reason: 'strip gives way');

          final l10n = lookupAppLocalizations(Locale(locale));
          const bodyBottom = 569.33 - keyboard;
          if (state == 'open-job-by-me' || state == 'normal') {
            final composer = t.getRect(find.byKey(composerKey));
            expect(composer.bottom, lessThanOrEqualTo(bodyBottom + 0.5),
                reason: 'message box above the keyboard');
            expect(composer.top, greaterThanOrEqualTo(0));
          }
          if (state == 'open-job-by-me' || state == 'locked-by-me') {
            await t.ensureVisible(find.text(l10n.unblock));
            await t.pump();
            await t.tap(find.text(l10n.unblock));
            expect(unblocks, 1, reason: 'Unblock reachable by scrolling');
          } else if (state == 'both-blocked') {
            expect(find.text(l10n.unblock), findsNothing);
          }
        });
      }
    }

    testWidgets('$locale 2.0x keyboard closed: strip and note both shown',
        (t) async {
      t.view.physicalSize = const Size(480, 854);
      t.view.devicePixelRatio = 1.5;
      addTearDown(t.view.reset);
      await t.pumpWidget(
          chat(Locale(locale), 'open-job-by-me', () {}, keyboardOpen: false));
      await t.pump();
      expect(t.takeException(), isNull);
      expect(find.byType(ChatThreadContextHeader), findsOneWidget);
      expect(find.byKey(composerKey), findsOneWidget);
    });
  }

  testWidgets('normal phone, 1.0x: the strip stays while typing', (t) async {
    t.view.physicalSize = const Size(1080, 2400);
    t.view.devicePixelRatio = 3;
    addTearDown(t.view.reset);
    await t.pumpWidget(chat(const Locale('nl'), 'open-job-by-me', () {},
        keyboardOpen: true, insideTab: true, textScale: 1));
    await t.pump();
    expect(t.takeException(), isNull);
    expect(find.byType(ChatThreadContextHeader), findsOneWidget);
    expect(find.byKey(composerKey), findsOneWidget);
  });
}
