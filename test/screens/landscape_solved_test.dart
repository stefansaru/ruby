// The button of a solved card is always seen: in landscape the card is
// compact, the rosette and the stamp in one short row beside the sentence,
// and its button pinned at its bottom; a sentence too long scrolls inside
// the card (owner, 2026-12-08: "Compact card, button always seen";
// APP-UX-033).
//
// Every menu language, every mode, a lesson with tips, at 914x411, 780x360,
// 640x360 (phones on their side), 1280x800 (a tablet) and 360x640 (a small
// phone upright). Pictures of the solved screen in Romanian and Polish,
// Christmas and Detective, are written when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/landscape_solved flutter test test/screens/landscape_solved_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/ready_cases.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();
final Finder _next = find.byKey(const ValueKey<String>('solved-next'));
final Finder _another = find.byKey(const ValueKey<String>('solved-another'));

/// Phones on their side, a tablet on its side, a small phone upright.
const List<Size> _sizes = <Size>[
  Size(914, 411),
  Size(780, 360),
  Size(640, 360),
  Size(1280, 800),
  Size(360, 640),
];

const double _top = 24;

void _screen(WidgetTester tester, Size size) {
  tester.view.physicalSize = size * 3;
  tester.view.devicePixelRatio = 3;
  const pad = FakeViewPadding(top: _top * 3);
  tester.view.padding = pad;
  tester.view.viewPadding = pad;
}

/// The index in the easy pack of [mode] of the one-grid case whose solved
/// sentence is longest in the language in use, among the first forty.
int _longest(Mode mode) {
  final pack = packsFor(mode)['easy']!;
  var best = 0;
  var length = -1;
  for (var i = 0; i < pack.length - 1 && i < 40; i++) {
    final c = parseCase(pack[i]);
    if (c.grids.length != 1) continue;
    final n = describeSolved(c, c.solution!, mode).length;
    if (n > length) (best, length) = (i, n);
  }
  return best;
}

/// The lesson of [mode] with the most words in its tips that has a lesson
/// after it.
int _tipsLesson(Mode mode) {
  final lessons = lessonsFor(mode);
  var best = -1;
  var length = 0;
  for (var i = 0; i + 1 < lessons.length; i++) {
    final n = lessons[i].tips.fold<int>(
      0,
      (int sum, LessonStep t) => sum + t.title.length + t.text.length,
    );
    if (n > length) (best, length) = (i, n);
  }
  return best;
}

Future<void> _open(WidgetTester tester, Widget screen, Mode mode) async {
  Progress.setMode(mode);
  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: MaterialApp(
        key: UniqueKey(),
        debugShowCheckedModeBanner: false,
        theme: themeFor(lookFor(mode, Art.loaded.value)),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () =>
                    Navigator.of(context)
                        .push(MaterialPageRoute<void>(builder: (_) => screen)),
                child: const Text('go'),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('go'));
  await tester.pumpAndSettle();
}

CaseGrid _grid(WidgetTester tester) =>
    tester.widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')));

/// Solves the case on screen: everyone but the last put on their square,
/// the last by a tap, as the player would.
Future<void> _solve(WidgetTester tester) async {
  final session = _grid(tester).session;
  final c = session.c;
  final last = c.people.length - 1;
  for (var p = 0; p < last; p++) {
    session.place(p, c.solution![p]);
  }
  session.select(last);
  await tapSquare(tester, c, c.solution![last]);
  await tester.pumpAndSettle();
  expect(session.complete && session.solved, isTrue);
}

/// [button] lies whole on the screen, under the phone's bar, and a tap on
/// its top, middle and bottom reaches it.
void _seen(WidgetTester tester, Finder button, Size size, String why) {
  // Nothing overflows on the way.
  expect(tester.takeException(), isNull, reason: why);
  expect(button, findsOneWidget, reason: why);
  final r = tester.getRect(button);
  expect(r.top, greaterThanOrEqualTo(_top - 0.01), reason: '$why top $r');
  expect(r.bottom, lessThanOrEqualTo(size.height + 0.01), reason: '$why $r');
  expect(r.left, greaterThanOrEqualTo(-0.01), reason: '$why left $r');
  expect(r.right, lessThanOrEqualTo(size.width + 0.01), reason: '$why $r');
  expect(r.height, greaterThanOrEqualTo(40), reason: '$why height $r');
  final box = tester.renderObject(button);
  for (final at in <Offset>[
    r.topCenter + const Offset(0, 3),
    r.center,
    r.bottomCenter - const Offset(0, 3),
  ]) {
    expect(
      tester.hitTestOnBinding(at).path.any((HitTestEntry e) => e.target == box),
      isTrue,
      reason: '$why: the button is covered or cut at $at',
    );
  }
}

Future<void> _save(WidgetTester tester, String? dir, String name) async {
  if (dir == null) return;
  await tester.runAsync(() async {
    final boundary =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$dir/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

String _tag(Size s) => '${s.width.round()}x${s.height.round()}';

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(() {
    dropTestWordings();
    ReadyCases.reset();
  });

  for (final language in Language.values) {
    testWidgets('APP-UX-033 a solved case in ${language.code}: in landscape '
        'and on a small phone the "Next case" and "Generate another" '
        'buttons lie whole on the screen, in every mode, and move on', (
      tester,
    ) async {
      await loadGameFonts(tester);
      addTearDown(tester.view.reset);
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      speak(language);
      Progress.language.value = language;
      for (final mode in Mode.values) {
        final pack = packsFor(mode)['easy']!;
        final at = _longest(mode);
        for (final (int i, Size size) in _sizes.indexed) {
          _screen(tester, size);
          final why = '${language.code} ${mode.name} ${_tag(size)}';
          // "Next case": the case with the longest sentence, and the one
          // after it.
          await _open(
            tester,
            CaseScreen(pack: <String>[pack[at], pack[at + 1]], index: 0),
            mode,
          );
          await _solve(tester);
          _seen(tester, _next, size, '$why next');
          await tester.tapAt(tester.getCenter(_next));
          await tester.pumpAndSettle();
          expect(_next, findsNothing, reason: '$why: moved on');
          expect(
            _grid(tester).session.c.id,
            readHeader(pack[at + 1]).id,
            reason: '$why: the next case',
          );
          // "Generate another", on the last case of the level, in turn at
          // each size (it takes the same slot).
          if (i % Mode.values.length != mode.index) continue;
          final made = pack[at + 1];
          ReadyCases.maker = (_, {required Mode mode}) async => made;
          await _open(
            tester,
            CaseScreen(pack: pack, index: pack.length - 1),
            mode,
          );
          await _solve(tester);
          _seen(tester, _another, size, '$why another');
          await tester.tapAt(tester.getCenter(_another));
          await tester.pumpAndSettle();
          expect(_another, findsNothing, reason: '$why: moved on');
          expect(_grid(tester).session.c.id, readHeader(made).id, reason: why);
        }
      }
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }

  for (final language in <Language>[Language.enGb, Language.de, Language.ro]) {
    testWidgets('APP-UX-033 a solved lesson with tips in ${language.code}: '
        '"Next lesson" lies whole on the screen in every mode, and moves on', (
      tester,
    ) async {
      await loadGameFonts(tester);
      addTearDown(tester.view.reset);
      await tester.runAsync(Art.load);
      addTearDown(() => Art.loaded.value = null);
      speak(language);
      Progress.language.value = language;
      for (final mode in Mode.values) {
        final lessons = lessonsFor(mode);
        final at = _tipsLesson(mode);
        expect(lessons[at].tips, isNotEmpty);
        for (final size in _sizes) {
          _screen(tester, size);
          final why =
              '${language.code} ${mode.name} lesson ${at + 1} '
              '${_tag(size)}';
          await _open(
            tester,
            CaseScreen.lesson(lessons: lessons, index: at),
            mode,
          );
          // The walkthrough put away, the lesson solved by hand.
          await tester.tap(
            find.byKey(const ValueKey<String>('walkthrough-close')),
          );
          await tester.pumpAndSettle();
          await _solve(tester);
          expect(
            find.byKey(
              ValueKey<String>('solved-tip-${lessons[at].tips[0].title}'),
            ),
            findsOneWidget,
            reason: '$why: the tips',
          );
          _seen(tester, _next, size, '$why next lesson');
          final before = _grid(tester).session.c.id;
          await tester.tapAt(tester.getCenter(_next));
          await tester.pumpAndSettle();
          expect(_next, findsNothing, reason: '$why: moved on');
          expect(_grid(tester).session.c.id, isNot(before), reason: why);
        }
      }
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('APP-UX-033 in landscape the solved card is compact: the stamp '
      'in one row beside the sentence; upright on a phone it is as before', (
    tester,
  ) async {
    addTearDown(tester.view.reset);
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final pack = packsFor(Mode.christmas)['easy']!;
    final head = find.byKey(const ValueKey<String>('solved-head-row'));
    final stamp = find.byKey(const ValueKey<String>('solved-stamp'));
    for (final (Size size, bool compact) in <(Size, bool)>[
      (const Size(914, 411), true),
      (const Size(411, 914), false),
    ]) {
      _screen(tester, size);
      await _open(
        tester,
        CaseScreen(pack: <String>[pack[0], pack[1]], index: 0),
        Mode.christmas,
      );
      await _solve(tester);
      expect(head, compact ? findsOneWidget : findsNothing, reason: '$size');
      final s = tester.getRect(stamp);
      if (compact) {
        // Beside the sentence: the stamp and the start of the sentence on
        // one row, the stamp at three quarters of its size.
        expect(s.width, closeTo(96, 1));
        final sentence = tester.getRect(
          find.byKey(const ValueKey<String>('solved-sentence')),
        );
        expect(sentence.left, greaterThan(s.right));
        expect(sentence.top, lessThan(s.bottom));
      } else {
        expect(s.width, closeTo(128, 1));
      }
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-UX-033 pictures of the solved landscape screen with '
      'RUBY_SHOTS', (tester) async {
    final root = Platform.environment['RUBY_SHOTS'];
    if (root == null) return;
    await loadGameFonts(tester);
    WidgetsApp.debugAllowBannerOverride = false;
    addTearDown(() => WidgetsApp.debugAllowBannerOverride = true);
    addTearDown(tester.view.reset);
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    for (final language in <Language>[Language.ro, Language.pl]) {
      speak(language);
      Progress.language.value = language;
      for (final mode in <Mode>[Mode.christmas, Mode.detective]) {
        final pack = packsFor(mode)['easy']!;
        final at = _longest(mode);
        for (final size in _sizes) {
          _screen(tester, size);
          await _open(
            tester,
            CaseScreen(pack: <String>[pack[at], pack[at + 1]], index: 0),
            mode,
          );
          await _solve(tester);
          await _save(
            tester,
            root,
            '${language.code}_${mode.name}_${_tag(size)}',
          );
        }
        final lessons = lessonsFor(mode);
        final l = _tipsLesson(mode);
        for (final size in <Size>[const Size(914, 411), const Size(640, 360)]) {
          _screen(tester, size);
          await _open(
            tester,
            CaseScreen.lesson(lessons: lessons, index: l),
            mode,
          );
          await tester.tap(
            find.byKey(const ValueKey<String>('walkthrough-close')),
          );
          await tester.pumpAndSettle();
          await _solve(tester);
          await _save(
            tester,
            root,
            '${language.code}_${mode.name}_lesson_${_tag(size)}',
          );
        }
      }
    }
    await tester.pumpWidget(const SizedBox());
  });
}
