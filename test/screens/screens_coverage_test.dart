// Added by the coverage audit of 2026-12-01 (docs/testing/Coverage.md): the
// menu with the drawn icons and the drawn card of languages, the sound of a
// menu closed without a choice, a long hint cut short, the "Next lesson"
// button of a solved lesson, and the wait for a random case on the wooden
// bar.
import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/ask_dialog.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/random_case.dart';
import 'package:ruby/services/sounds.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/ui_art.dart';
import 'package:ruby/widgets/walkthrough.dart';

import '../support/doors.dart';
import '../support/lesson_play.dart';

class _Heard implements SoundPlayer {
  final List<String> paths = <String>[];

  @override
  Future<void> play(String path, {double volume = 1}) async => paths.add(path);
}

/// Plain drawings under the names of [ui]; those in [panels] get insets.
Future<Art> _art(
  WidgetTester tester,
  List<String> ui_, {
  List<String> panels = const <String>[],
}) async {
  final images = <String, ui.Image>{};
  await tester.runAsync(() async {
    for (final name in <String>[...ui_, ...panels]) {
      final recorder = ui.PictureRecorder();
      Canvas(recorder).drawRect(
        const Rect.fromLTWH(0, 0, 9, 9),
        Paint()..color = const Color(0xFF996633),
      );
      images['ui/$name'] = await recorder.endRecording().toImage(9, 9);
    }
  });
  return Art(
    images,
    panels: <String, PanelInsets>{
      for (final n in panels)
        n: const PanelInsets(left: 3, top: 3, right: 3, bottom: 3),
    },
  );
}

Widget _menuApp() => MaterialApp(
  home: Scaffold(
    appBar: AppBar(actions: const <Widget>[AppMenu()]),
    body: const SizedBox.expand(),
  ),
);

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(() {
    Art.loaded.value = null;
    Sounds.reset();
  });

  testWidgets('APP-UX-011 a menu closed without a choice sounds as it '
      'closes', (tester) async {
    final heard = _Heard();
    Sounds.player = heard;
    await Sounds.load(
      assets: <String>[
        for (final s in Sfx.values) '${Sounds.folder}${s.file}.wav',
      ],
    );
    await tester.pumpWidget(_menuApp());
    await tester.tap(find.byTooltip(words.menuLabel));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(20, 500));
    await tester.pumpAndSettle();
    expect(heard.paths, <String>[
      '${Sounds.folder}${Sfx.menuOpen.file}.wav',
      '${Sounds.folder}${Sfx.menuClose.file}.wav',
    ]);
  });

  testWidgets('APP-UX-012 with the art the menu shows the drawn icons of the '
      'glossary and the licences, and the languages on a drawn card', (
    tester,
  ) async {
    Art.loaded.value = await _art(
      tester,
      <String>[UiArt.glossary, UiArt.licences, UiArt.language],
      panels: <String>[UiArt.panelCard],
    );
    await tester.pumpWidget(_menuApp());
    await tester.tap(find.byTooltip(words.menuLabel));
    await tester.pumpAndSettle();
    for (final (String icon, String label) in <(String, String)>[
      (UiArt.glossary, words.glossaryLabel),
      (UiArt.licences, words.licensesLabel),
    ]) {
      final row = find.ancestor(
        of: find.text(label),
        matching: find.byType(PopupMenuItem<String>),
      );
      expect(
        find.descendant(
          of: row,
          matching: find.byWidgetPredicate(
            (Widget w) => w is UiIcon && w.name == icon,
          ),
        ),
        findsOneWidget,
        reason: label,
      );
    }
    await tester.tap(find.text(words.languageLabel));
    await tester.pumpAndSettle();
    final dialog = find.byKey(const ValueKey<String>('languages'));
    expect(tester.widget(dialog), isA<Dialog>());
    expect(
      find.descendant(
        of: dialog,
        matching: find.byWidgetPredicate(
          (Widget w) => w is NineSlice && w.name == UiArt.panelCard,
        ),
      ),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const ValueKey<String>('language-fr')));
    await tester.pumpAndSettle();
    expect(Progress.language.value, Language.fr);
    expect(dialog, findsNothing);
  });

  testWidgets('APP-UX-012 with the art a question of two answers is on the '
      'drawn card, and each answer says which was chosen', (tester) async {
    Art.loaded.value = await _art(
      tester,
      const <String>[],
      panels: <String>[UiArt.panelCard],
    );
    late BuildContext context;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (c) {
            context = c;
            return const SizedBox.expand();
          },
        ),
      ),
    );
    for (final (String key, bool want) in <(String, bool)>[
      ('lesson-leave-yes', true),
      ('lesson-leave-no', false),
    ]) {
      final asked = askLeaveLesson(context);
      await tester.pumpAndSettle();
      final dialog = find.byKey(const ValueKey<String>('lesson-leave-ask'));
      expect(tester.widget(dialog), isA<Dialog>(), reason: 'not Material');
      expect(
        find.descendant(
          of: dialog,
          matching: find.byWidgetPredicate(
            (Widget w) => w is NineSlice && w.name == UiArt.panelCard,
          ),
        ),
        findsOneWidget,
      );
      expect(find.text(words.lessonLeaveAsk), findsOneWidget);
      await tester.tap(find.byKey(ValueKey<String>(key)));
      await tester.pumpAndSettle();
      expect(await asked, want, reason: key);
      expect(dialog, findsNothing);
    }
  });

  testWidgets('APP-GAM-006 a long hint can be cut short: straight to its '
      'last step', (tester) async {
    late List<String> pack;
    var index = -1;
    late int steps;
    for (final p in casePacks.values) {
      for (var i = 0; i < p.length && index < 0; i++) {
        final c = parseCase(p[i]);
        if (c.grids.length != 1 || c.grids.first.cols > 6) continue;
        final s = CaseSession(c);
        final n = hintWalk(c, s.pos, s.hint()!).steps.length;
        if (n > 4) {
          pack = p;
          index = i;
          steps = n;
        }
      }
      if (index >= 0) break;
    }
    expect(index, greaterThanOrEqualTo(0), reason: 'no case with a long hint');
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: CaseScreen(pack: pack, index: index),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(words.hintButton));
    await tester.pumpAndSettle();
    final last = find.byKey(const ValueKey<String>('hint-last'));
    await tester.ensureVisible(last);
    await tester.tap(last);
    await tester.pumpAndSettle();
    final count = tester.widget<Text>(
      find.byKey(const ValueKey<String>('hint-count')),
    );
    expect(count.data, words.hintStepOf(steps, steps));
    expect(last, findsNothing);
  });

  testWidgets('a solved lesson leads on to the next one', (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final lessons = lessonsFor(Mode.detective);
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen.lesson(lessons: lessons, index: 0)),
    );
    await tester.pumpAndSettle();
    var guard = 0;
    while (await doLessonStep(tester)) {
      expect(++guard, lessThan(100));
    }
    final next = find.byKey(const ValueKey<String>('solved-next'));
    await tester.ensureVisible(next);
    await tester.tap(next);
    await tester.pumpAndSettle();
    final screen = tester.widget<CaseScreen>(find.byType(CaseScreen));
    expect(screen.index, 1);
    expect(screen.lessons, same(lessons));
  });

  testWidgets('a step that lights the hint or the start-again button shows '
      'that button through the dimmed screen', (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final first = lessonsFor(Mode.detective).first;
    final reading = <Lesson>[
      Lesson(
        teaches: first.teaches,
        text: first.text,
        steps: const <LessonStep>[
          LessonStep.say('Hint', 'This lamp.', spot: Spot.hint()),
          LessonStep.say('Again', 'This arrow.', spot: Spot.restart()),
          LessonStep.say('Words', 'This line.', spot: Spot.message()),
          LessonStep.say('More', 'This plus.', spot: Spot.more('A')),
        ],
      ),
    ];
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen.lesson(lessons: reading, index: 0)),
    );
    await tester.pumpAndSettle();
    final next = find.byKey(const ValueKey<String>('walkthrough-next'));
    for (final tooltip in <String>[words.hintButton, words.restartButton]) {
      final overlay = walkthroughOf(tester)!;
      final origin = tester.getTopLeft(find.byType(WalkthroughOverlay));
      expect(overlay.holes, hasLength(1), reason: tooltip);
      expect(
        overlay.holes.single
            .inflate(1)
            .contains(tester.getCenter(find.byTooltip(tooltip)) - origin),
        isTrue,
        reason: tooltip,
      );
      await tester.tap(next);
      await tester.pumpAndSettle();
    }
    // No message and no "+" on this board: nothing is lit, and the steps
    // can still be read through.
    for (var i = 0; i < 2; i++) {
      expect(walkthroughOf(tester)!.holes, isEmpty);
      await tester.tap(next);
      await tester.pumpAndSettle();
    }
  });

  testWidgets('APP-UX-012 on the wooden bar the wait for a case says so and '
      'can be ended', (tester) async {
    Art.loaded.value = await _art(
      tester,
      const <String>[],
      panels: <String>[UiArt.panelBar],
    );
    final waiting = Completer<String>();
    final real = RandomCases.inBackground;
    addTearDown(() => RandomCases.inBackground = real);
    RandomCases.inBackground = (Tier tier) => waiting.future;
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await openDoor(tester, Progress.mode.value);
    await tester.tap(find.text('Very easy'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('random-tutorial')));
    await tester.pump();
    expect(find.text(randomMaking), findsOneWidget);
    // Swiped back to the Tutorial tab while it is made: the bar stays,
    // with its Cancel (owner, 2026-12-03: no random bar there otherwise).
    await tester.tap(find.text('Tutorial'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(randomMaking), findsOneWidget);
    final cancel = tester.widget<TextButton>(
      find.byKey(const ValueKey<String>('random-cancel')),
    );
    expect(
      cancel.style!.foregroundColor!.resolve(<WidgetState>{}),
      UiArt.cream,
    );
    waiting.completeError(StateError(RandomCases.givenUp));
    await tester.pump();
    await tester.pump();
    // Given up on the Tutorial tab: the bar goes; under Very easy it is
    // ready again.
    expect(find.text(randomLabel), findsNothing);
    await tester.tap(find.text('Very easy'));
    await tester.pumpAndSettle();
    expect(find.text(randomLabel), findsOneWidget);
  });
}
