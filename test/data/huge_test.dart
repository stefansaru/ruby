import 'dart:async';

// The "Very hard" level (owner, 2026-11-27): the one tier that is about
// size. A hundred cases since 2026-12-01 (sixty before): 34 of 10x10, 33
// each of 11x11 and 12x12.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/more_settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/main.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/random_case.dart';
import 'package:ruby/services/store.dart';

import '../support/doors.dart';

void main() {
  test('the plan: a third each of 10, 11 and 12, in that order', () {
    final slots = campaign(Tier.huge);
    // Two hundred since 2026-12-09 (owner), a hundred before.
    expect(slots, hasLength(200));
    for (var i = 0; i < slots.length; i++) {
      final side = i < 68 ? 10 : (i < 134 ? 11 : 12);
      expect(slots[i].grids, <(int, int)>[(side, side)], reason: slots[i].id);
      expect(slots[i].people, side);
    }
    // Only places that are drawn.
    final waiting = <String>{for (final s in moreSettings) s.id};
    for (final cfg in slots) {
      expect(waiting, isNot(contains(cfg.setting)));
    }
  });

  test('the pack holds the plan, case by case', () {
    final pack = casePacks['huge']!;
    final slots = campaign(Tier.huge);
    expect(pack, hasLength(slots.length));
    final titles = <String>{};
    for (var i = 0; i < pack.length; i++) {
      final head = readHeader(pack[i]);
      expect(head.id, slots[i].id);
      expect(head.setting, slots[i].setting);
      expect(head.sizes, slots[i].grids);
      expect(head.people, slots[i].people);
      titles.add('${head.setting} ${head.title}');
    }
    expect(titles, hasLength(pack.length), reason: 'a title twice in a place');
  });

  test('it is called "Very hard"', () {
    expect(tierLabel(Tier.huge), 'Very hard');
  });

  testWidgets('its tab lists every case; a random one says it can take '
      'minutes and can be given up', (tester) async {
    Progress.init(MemoryStore());
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await openDoor(tester, Progress.mode.value);
    await tester.dragUntilVisible(
      find.text('Very hard'),
      find.byType(TabBar),
      const Offset(-200, 0),
    );
    await tester.tap(find.text('Very hard'));
    await tester.pumpAndSettle();
    final first = readHeader(casePacks['huge']!.first);
    // Rows by their case: no titles since 2026-12-05 (APP-UX-025).
    expect(find.byKey(ValueKey<String>(first.id)), findsOneWidget);
    // To the end of the list, however long its rows are in the game's
    // own font: a list builds its rows as it goes, so the end is reached
    // in steps.
    final list = tester.state<ScrollableState>(
      find
          .descendant(
            of: find.byType(ListView).last,
            matching: find.byType(Scrollable),
          )
          .first,
    );
    for (var i = 0; i < 200; i++) {
      final end = list.position.maxScrollExtent;
      if (list.position.pixels >= end) break;
      list.position.jumpTo(end);
      await tester.pumpAndSettle();
    }
    final last = readHeader(casePacks['huge']!.last);
    expect(find.byKey(ValueKey<String>(last.id)), findsOneWidget);
    // The button is under every list since 2026-12-01, this one too. A
    // very hard case takes minutes: the wait says so and can be ended.
    final waiting = Completer<String>();
    final real = RandomCases.inBackground;
    addTearDown(() => RandomCases.inBackground = real);
    RandomCases.inBackground = (Tier tier) => waiting.future;
    await tester.tap(find.byKey(const ValueKey<String>('random-huge')));
    await tester.pump();
    expect(find.text(randomMakingLong), findsOneWidget);
    expect(find.text(randomCancel), findsOneWidget);
    waiting.completeError(StateError(RandomCases.givenUp));
    await tester.pump();
    await tester.pump();
    expect(find.text(randomLabel), findsOneWidget);
    // Given up by the player: no notice of a failure.
    expect(find.text(noticeNoRandomCase), findsNothing);
    // And the case opens.
    await tester.tap(find.byKey(ValueKey<String>(last.id)));
    await tester.pumpAndSettle();
    // (Until 2026-11-29 this looked for a "12" among the statements, which
    // held only while the last case happened to say one.)
    expect(find.byTooltip('Hint'), findsOneWidget);
    // The title shows under the bar only on a tap since the owner's "Only
    // on tap" (2026-12-04, `showTitleOnOpen` false).
    {
      final top = tester.getRect(
        find.byKey(const ValueKey<String>('case-bar-top')),
      );
      await tester.tapAt(Offset(top.center.dx, top.top + 2));
      await tester.pump();
    }
    // Its number and level (APP-UX-022 since 2026-12-05).
    expect(
      find.text(words.caseLine(casePacks['huge']!.length, Tier.huge)),
      findsOneWidget,
    );
  });
}
