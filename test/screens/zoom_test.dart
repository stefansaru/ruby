// The grids of the case screen can be enlarged with two fingers and moved
// with one (owner, 2026-12-01; docs/features/Screens.md). What is checked
// here: a tap still lands on the square that is seen under the finger, at
// any size and place; enlarging and moving never place anybody; the button
// that brings the whole grid back; a lesson's walkthrough keeps the grid at
// its normal size; two grids are enlarged as one; the cards still scroll.
//
// Set RUBY_SHOTS to a folder to have a 12 by 12 case on a small phone saved
// there, at the normal size and enlarged (zoom_1x.png, zoom_2x.png).

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/person_card.dart' show nbsp, unbroken;
import 'package:ruby/screens/solved_card.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/walkthrough.dart';
import 'package:ruby/widgets/zoom_view.dart';

import '../support/lesson_play.dart';

final GlobalKey _boundary = GlobalKey();

/// The first case of the packs, easiest tier first, that [wanted] holds
/// for: never "case number so and so", the packs are made again now and
/// then.
(List<String>, int) _find(bool Function(CaseDef) wanted) {
  for (final pack in casePacks.values) {
    for (var i = 0; i < pack.length; i++) {
      if (wanted(parseCase(pack[i]))) return (pack, i);
    }
  }
  fail('no case in the packs has what this test needs');
}

Future<CaseDef> _open(
  WidgetTester tester,
  (List<String>, int) which, {
  Size screen = const Size(360, 780),
}) async {
  tester.view.physicalSize = screen * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final (pack, index) = which;
  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: MaterialApp(
        theme: ThemeData(fontFamily: 'Roboto'),
        home: CaseScreen(pack: pack, index: index),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return parseCase(pack[index]);
}

final Finder _view = find.byType(ZoomView);
final Finder _reset = find.byKey(const ValueKey<String>('zoom-reset'));

/// Anybody placed has "name  ·  square" on their card (no-break spaces
/// before the dot and in the square, R46).
final Finder _placed = find.textContaining('$nbsp$nbsp·  ');

ZoomViewState _zoom(WidgetTester tester) => tester.state<ZoomViewState>(_view);

Matrix4 _matrix(WidgetTester tester) => _zoom(tester).controller.value;

double _scale(WidgetTester tester) => _matrix(tester).getMaxScaleOnAxis();

Offset _moved(WidgetTester tester) {
  final at = _matrix(tester).getTranslation();
  return Offset(at.x, at.y);
}

void _expectNormal(WidgetTester tester) {
  expect(_scale(tester), closeTo(1, 1e-9));
  expect(_moved(tester).distance, closeTo(0, 1e-9));
}

/// The middle of every square on the screen. Only right when asked at the
/// normal size: [_seen] takes it from there to where it is seen now.
List<Offset> _centres(WidgetTester tester, CaseDef c) {
  expect(_scale(tester), 1, reason: 'measure at the normal size');
  return <Offset>[
    for (final x in c.cells)
      () {
        final box = tester.getRect(
          find.byKey(ValueKey<String>('grid-${x.grid}')),
        );
        final g = GridGeometry(c.grids[x.grid], box.size);
        return box.topLeft + g.rectOf(x.row, x.col).center;
      }(),
  ];
}

/// Where a point of the normal size is seen now: through the matrix of the
/// view, worked out here and not asked of the render tree, so that the
/// test is a second opinion on where a tap must land.
Offset _seen(WidgetTester tester, Offset normal) {
  final origin = tester.getTopLeft(_view);
  return origin + MatrixUtils.transformPoint(_matrix(tester), normal - origin);
}

/// Enlarges [scale] times with [normal] (a point at the normal size) as
/// near the middle of the view as the edges allow.
Future<void> _zoomOn(WidgetTester tester, Offset normal, double scale) async {
  final view = tester.getRect(_view);
  final local = normal - view.topLeft;
  final dx = (view.width / 2 - scale * local.dx).clamp(
    -(scale - 1) * view.width,
    0.0,
  );
  final dy = (view.height / 2 - scale * local.dy).clamp(
    -(scale - 1) * view.height,
    0.0,
  );
  _zoom(tester).controller.value = Matrix4.identity()
    ..translateByDouble(dx, dy, 0, 1)
    ..scaleByDouble(scale, scale, 1, 1);
  await tester.pump();
}

/// Two fingers that start [from] either side of [centre] and move apart
/// to [to] either side.
Future<void> _pinch(
  WidgetTester tester,
  Offset centre, {
  double from = 15,
  double to = 100,
  VoidCallback? during,
}) async {
  final a = await tester.startGesture(centre - Offset(from, 0), pointer: 1);
  final b = await tester.startGesture(centre + Offset(from, 0), pointer: 2);
  await tester.pump();
  for (var i = 1; i <= 10; i++) {
    final half = from + (to - from) * i / 10;
    await a.moveTo(centre - Offset(half, 0));
    await b.moveTo(centre + Offset(half, 0));
    await tester.pump(const Duration(milliseconds: 16));
  }
  during?.call();
  await a.up();
  await b.up();
  await tester.pumpAndSettle();
}

Finder _card(String id) => find.byKey(ValueKey<String>('person-$id'));

Future<void> _tapPerson(WidgetTester tester, String id) async {
  await tester.ensureVisible(_card(id));
  await tester.pumpAndSettle();
  // On the token: a key word of a statement is a link to the glossary.
  await tester.tapAt(tester.getTopLeft(_card(id)) + const Offset(30, 30));
  await tester.pumpAndSettle();
}

/// The card of person [p] says they are on [cell].
Finder _on(CaseDef c, int p, int cell) => find.descendant(
  of: _card(c.people[p].id),
  matching: find.textContaining(
    '$nbsp$nbsp·  ${unbroken(words.square(c, cell))}',
  ),
);

Walkthrough? _overlay(WidgetTester tester) => walkthroughOf(tester);

bool _oneGrid(CaseDef c) => c.grids.length == 1;

void main() {
  setUp(() => Progress.init(MemoryStore()));

  testWidgets('at the normal size a tap places on exactly that square, and '
      'at once', (tester) async {
    final c = await _open(
      tester,
      _find((c) => _oneGrid(c) && c.grids.first.rows >= 6),
    );
    expect(_view, findsOneWidget);
    _expectNormal(tester);
    expect(_reset, findsNothing);
    final centres = _centres(tester, c);
    await _tapPerson(tester, c.people[0].id);
    final cell = c.solution![0];
    await tester.tapAt(centres[cell]);
    // One frame and no time gone by: nothing waits to see whether a
    // second tap follows.
    await tester.pump();
    expect(_on(c, 0, cell), findsOneWidget);
    expect(_placed, findsOneWidget);
    await tester.pumpAndSettle();
    _expectNormal(tester);
  });

  testWidgets('enlarged and moved, a tap where a square is seen places on '
      'that square; the solved case shows the whole grid again', (
    tester,
  ) async {
    final c = await _open(
      tester,
      _find((c) => _oneGrid(c) && c.grids.first.rows >= 6),
    );
    final centres = _centres(tester, c);
    final view = tester.getRect(_view);
    final answer = c.solution!;
    final places = <Offset>{};
    for (var p = 0; p < c.people.length; p++) {
      await _tapPerson(tester, c.people[p].id);
      // Another place and another size for every person.
      final scale = p.isEven ? 2.5 : 4.0;
      await _zoomOn(tester, centres[answer[p]], scale);
      expect(_scale(tester), closeTo(scale, 1e-9));
      places.add(_moved(tester));
      final at = _seen(tester, centres[answer[p]]);
      expect(view.deflate(1).contains(at), isTrue, reason: 'in view');
      expect(at, isNot(centres[answer[p]]));
      await tester.tapAt(at);
      await tester.pump();
      expect(_on(c, p, answer[p]), findsOneWidget, reason: 'person $p');
      await tester.pumpAndSettle();
      // What is around the grid stays where it was.
      expect(tester.getRect(_view), view);
    }
    expect(places.length, greaterThan(2), reason: 'the grid was moved');
    expect(find.byType(SolvedCard), findsOneWidget);
    _expectNormal(tester);
    expect(_reset, findsNothing);
  });

  testWidgets('two fingers moving apart enlarge and place nobody', (
    tester,
  ) async {
    final c = await _open(tester, _find(_oneGrid));
    final middle = tester.getCenter(
      find.byKey(const ValueKey<String>('grid-0')),
    );
    await _pinch(
      tester,
      middle,
      during: () {
        expect(_scale(tester), greaterThan(1.5));
        expect(_placed, findsNothing);
      },
    );
    expect(_scale(tester), greaterThan(1.5));
    expect(_scale(tester), lessThanOrEqualTo(ZoomView.maxScale + 1e-9));
    expect(_placed, findsNothing);
    expect(_reset, findsOneWidget);

    // Moving together again never makes the grid smaller than it is.
    await _pinch(tester, middle, from: 150, to: 5);
    expect(_scale(tester), closeTo(1, 1e-6));
    expect(_moved(tester).distance, closeTo(0, 1e-6));
    expect(_placed, findsNothing);
    expect(_reset, findsNothing);

    // And a tap still places after all that.
    final centres = _centres(tester, c);
    await _tapPerson(tester, c.people[0].id);
    await tester.tapAt(centres[c.solution![0]]);
    await tester.pumpAndSettle();
    expect(_on(c, 0, c.solution![0]), findsOneWidget);
  });

  testWidgets('a drag moves the enlarged grid and places nobody; at the '
      'normal size it does nothing', (tester) async {
    await _open(tester, _find(_oneGrid));
    final view = tester.getRect(_view);

    // Nothing to move at the normal size, in any direction.
    for (final by in <Offset>[const Offset(80, 0), const Offset(0, 120)]) {
      await tester.dragFrom(view.center, by);
      await tester.pumpAndSettle();
      _expectNormal(tester);
      expect(_placed, findsNothing);
    }

    await _zoomOn(tester, view.center, 2.5);
    final before = _moved(tester);
    await tester.dragFrom(view.center, const Offset(70, 50));
    await tester.pump();
    expect(_placed, findsNothing);
    await tester.pumpAndSettle();
    final after = _moved(tester);
    expect(after.dx, greaterThan(before.dx + 20));
    expect(after.dy, greaterThan(before.dy + 20));
    expect(_scale(tester), closeTo(2.5, 1e-6));
    expect(_placed, findsNothing);

    // However far it is flung, an edge of the grid never comes inside.
    await tester.flingFrom(view.center, const Offset(300, 300), 3000);
    await tester.pumpAndSettle();
    expect(_moved(tester).dx, closeTo(0, 1e-6));
    expect(_moved(tester).dy, closeTo(0, 1e-6));
    for (var i = 0; i < 3; i++) {
      await tester.flingFrom(view.center, const Offset(-300, -300), 3000);
      await tester.pumpAndSettle();
    }
    expect(_moved(tester).dx, closeTo(-1.5 * view.width, 1e-6));
    expect(_moved(tester).dy, closeTo(-1.5 * view.height, 1e-6));
    expect(_placed, findsNothing);
    expect(tester.getRect(_view), view);
  });

  testWidgets('the button that shows the whole grid is there only while '
      'enlarged, and a tap after it still lands right', (tester) async {
    final c = await _open(tester, _find(_oneGrid));
    final centres = _centres(tester, c);
    expect(_reset, findsNothing);
    await _zoomOn(tester, tester.getCenter(_view), 3);
    expect(_reset, findsOneWidget);
    expect(find.byTooltip(words.zoomResetButton), findsOneWidget);
    expect(words.zoomResetButton, 'Show the whole grid');
    // In the bar, where it covers no square: the margin of the grid is
    // too narrow to hold it since the numbers went round it (2026-12-01).
    final view = tester.getRect(_view);
    final button = tester.getRect(_reset);
    expect(view.overlaps(button), isFalse);
    expect(
      find.descendant(of: find.byType(AppBar), matching: _reset),
      findsOneWidget,
    );

    await tester.tap(_reset);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));
    // On its way: neither where it was nor back yet.
    expect(_scale(tester), inExclusiveRange(1, 3));
    await tester.pumpAndSettle();
    _expectNormal(tester);
    expect(_reset, findsNothing);
    expect(_placed, findsNothing);

    await _tapPerson(tester, c.people[0].id);
    await tester.tapAt(centres[c.solution![0]]);
    await tester.pumpAndSettle();
    expect(_on(c, 0, c.solution![0]), findsOneWidget);
  });

  testWidgets('the button right after a flick: the grid comes back and '
      'stays back', (tester) async {
    await _open(tester, _find(_oneGrid));
    final view = tester.getRect(_view);
    await _zoomOn(tester, view.center, 3);
    // Let go while moving fast: the grid glides on by itself.
    final finger = await tester.startGesture(view.center);
    for (var i = 1; i <= 5; i++) {
      await finger.moveBy(const Offset(-30, -30));
      await tester.pump(const Duration(milliseconds: 16));
    }
    await finger.up();
    await tester.pump();
    await tester.tap(_reset);
    await tester.pumpAndSettle();
    _expectNormal(tester);
    expect(_placed, findsNothing);
  });

  testWidgets('a new case opens at the normal size', (tester) async {
    final first = _find(_oneGrid);
    await _open(tester, first);
    await _zoomOn(tester, tester.getCenter(_view), 3);
    expect(_reset, findsOneWidget);
    final (pack, index) = first;
    final other = (index + 1) % pack.length;
    await tester.pumpWidget(
      MaterialApp(
        home: CaseScreen(
          key: const ValueKey<String>('next'),
          pack: pack,
          index: other,
        ),
      ),
    );
    await tester.pumpAndSettle();
    _expectNormal(tester);
    expect(_reset, findsNothing);
  });

  testWidgets('a lesson cannot be enlarged while its walkthrough leads, '
      'and can after the X', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final shown = lessonsFor(Mode.detective);
    // The first lesson with a step that waits for somebody to be placed:
    // there the walkthrough lets touches through to one square.
    final index = shown.indexWhere(
      (Lesson l) => l.steps.any((LessonStep s) => s.act == Act.place),
    );
    expect(index, isNonNegative);
    final lesson = shown[index];
    await tester.pumpWidget(
      MaterialApp(
        home: CaseScreen.lesson(lessons: shown, index: index),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.widget<ZoomView>(_view).enabled, isFalse);
    final grid = find.byKey(const ValueKey<String>('grid-0'));

    // On the first step, over the dimmed grid.
    await _pinch(tester, tester.getCenter(grid));
    _expectNormal(tester);

    // On to the step that waits for a square, doing what each step asks.
    int at() => int.parse(_overlay(tester)!.count.split('/').first.trim()) - 1;
    for (var guard = 0; lesson.steps[at()].act != Act.place; guard++) {
      expect(guard, lessThan(lesson.steps.length));
      await doLessonStep(tester);
    }
    final overlay = _overlay(tester)!;
    expect(overlay.overlay.open, isTrue);
    final hole =
        tester.getTopLeft(find.byType(WalkthroughOverlay)) +
        overlay.holes.single.center;
    expect(tester.getRect(grid).contains(hole), isTrue);
    final placedBefore = _placed.evaluate().length;
    // Two fingers that start inside the lit square and move apart.
    await _pinch(tester, hole, from: 5);
    _expectNormal(tester);
    expect(_reset, findsNothing);
    expect(_placed.evaluate().length, placedBefore);
    expect(at(), lesson.steps.indexOf(lesson.steps[at()]));
    expect(_overlay(tester)!.holes.single, overlay.holes.single);

    await tester.tap(find.byKey(const ValueKey<String>('walkthrough-close')));
    await tester.pumpAndSettle();
    expect(_overlay(tester), isNull);
    expect(tester.widget<ZoomView>(_view).enabled, isTrue);
    await _pinch(tester, tester.getCenter(grid));
    expect(_scale(tester), greaterThan(1.5));
    expect(_reset, findsOneWidget);
    expect(_placed.evaluate().length, placedBefore);
  });

  testWidgets('a case with two grids is enlarged as one surface, and a tap '
      'on the second grid lands right', (tester) async {
    final c = await _open(tester, _find((c) => c.grids.length == 2));
    expect(_view, findsOneWidget);
    expect(find.byType(CaseGrid), findsNWidgets(2));
    final centres = _centres(tester, c);
    final view = tester.getRect(_view);
    // Both grids, and their names above them, are inside the one view.
    for (var g = 0; g < 2; g++) {
      final grid = tester.getRect(find.byKey(ValueKey<String>('grid-$g')));
      expect(view.expandToInclude(grid), view);
    }

    await _pinch(tester, view.center);
    expect(_scale(tester), greaterThan(1.5));
    expect(_placed, findsNothing);
    expect(tester.takeException(), isNull);
    await tester.tap(_reset);
    await tester.pumpAndSettle();
    _expectNormal(tester);

    // Somebody whose square is on the second grid.
    final p = List<int>.generate(
      c.people.length,
      (int i) => i,
    ).firstWhere((int i) => c.cells[c.solution![i]].grid == 1);
    final cell = c.solution![p];
    await _tapPerson(tester, c.people[p].id);
    await _zoomOn(tester, centres[cell], 3);
    await tester.tapAt(_seen(tester, centres[cell]));
    await tester.pumpAndSettle();
    expect(_on(c, p, cell), findsOneWidget);
    expect(_placed, findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final wide in <bool>[false, true]) {
    testWidgets('the cards still scroll, and a drag down the grid is not '
        'theirs (${wide ? 'landscape' : 'portrait'})', (tester) async {
      // A case with many people, so that the list is longer than its room.
      await _open(
        tester,
        _find((c) => _oneGrid(c) && c.people.length >= 8),
        screen: wide ? const Size(640, 360) : const Size(360, 640),
      );
      final list = find.descendant(
        of: find.byWidgetPredicate(
          (Widget w) => w is SingleChildScrollView && w.controller != null,
        ),
        matching: find.byType(Scrollable),
      );
      ScrollPosition position() => tester.state<ScrollableState>(list).position;
      expect(position().maxScrollExtent, greaterThan(100));
      final view = tester.getRect(_view);

      for (final scale in <double>[1, 2.5]) {
        if (scale > 1) await _zoomOn(tester, view.center, scale);
        position().jumpTo(0);
        await tester.pumpAndSettle();
        // A drag that starts on the grid is the grid's.
        await tester.dragFrom(view.center, const Offset(0, -90));
        await tester.pumpAndSettle();
        expect(position().pixels, 0);
        // A drag on the list scrolls it, and leaves the grid alone.
        final grid = _matrix(tester).clone();
        await tester.dragFrom(tester.getCenter(list), const Offset(0, -90));
        await tester.pumpAndSettle();
        expect(position().pixels, greaterThan(40));
        expect(_matrix(tester), grid);
        expect(_placed, findsNothing);
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('turning the phone shows the whole grid again', (tester) async {
    await _open(tester, _find(_oneGrid));
    await _zoomOn(tester, tester.getCenter(_view), 3);
    tester.view.physicalSize = const Size(780, 360) * 3;
    await tester.pumpAndSettle();
    _expectNormal(tester);
    expect(_reset, findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('pictures of a 12 by 12 case on a small phone, when '
      'RUBY_SHOTS is set', (tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    for (final (String family, String path) in <(String, String)>[
      ('Roboto', 'C:/Windows/Fonts/arial.ttf'),
      ('Tiny5', 'assets/fonts/Tiny5.ttf'),
    ]) {
      final file = File(path);
      if (!file.existsSync()) continue;
      final loader = FontLoader(family)
        ..addFont(
          Future<ByteData>.value(file.readAsBytesSync().buffer.asByteData()),
        );
      await tester.runAsync(loader.load);
    }
    Future<void> save(String name) => tester.runAsync(() async {
      final boundary =
          _boundary.currentContext!.findRenderObject()!
              as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      File('$dir/$name.png')
        ..createSync(recursive: true)
        ..writeAsBytesSync(bytes!.buffer.asUint8List());
    });

    final c = await _open(
      tester,
      _find(
        (c) =>
            _oneGrid(c) && c.grids.first.rows == 12 && c.grids.first.cols == 12,
      ),
      screen: const Size(320, 568),
    );
    // Everybody but the last two, so that there are heads to look at.
    final centres = _centres(tester, c);
    for (var p = 0; p + 2 < c.people.length; p++) {
      await _tapPerson(tester, c.people[p].id);
      await tester.tapAt(centres[c.solution![p]]);
      await tester.pumpAndSettle();
    }
    await save('zoom_1x');
    await _zoomOn(tester, tester.getCenter(_view), 2.5);
    await tester.pumpAndSettle();
    await save('zoom_2x');
    // The corner the button is in, where it is nearest to a square.
    await _zoomOn(tester, tester.getTopLeft(_view), 1.5);
    await tester.pumpAndSettle();
    await save('zoom_corner');
    await tester.pumpWidget(const SizedBox());
    Art.loaded.value = null;
  });

  testWidgets('APP-GAM-006 a hint stays open through a pinch: its marks are '
      'enlarged with the grid, and a tap on the green mark, where it is '
      'seen, places the person', (tester) async {
    final c = await _open(tester, _find(_oneGrid));
    final centres = _centres(tester, c);
    await tester.tap(find.byTooltip('Hint'));
    await tester.pumpAndSettle();
    final bar = find.byKey(const ValueKey<String>('hint-bar'));
    final next = find.byKey(const ValueKey<String>('hint-next'));
    for (var i = 0; i < 40 && next.evaluate().isNotEmpty; i++) {
      await tester.tap(next);
      await tester.pumpAndSettle();
    }
    CaseGrid grid() =>
        tester.widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')));
    final marks = grid().marks!;
    expect(marks.left, hasLength(1));
    final square = marks.left.single;

    // Two fingers apart over the grid: larger, and the hint is still open.
    await _pinch(tester, centres[square]);
    expect(_scale(tester), greaterThan(1.5));
    expect(bar, findsOneWidget);
    expect(grid().marks!.left, <int>{square});
    expect(_reset, findsOneWidget);
    expect(_placed, findsNothing);

    // The mark is where the square is seen now: a tap there places.
    await tester.tapAt(_seen(tester, centres[square]));
    await tester.pumpAndSettle();
    expect(bar, findsNothing);
    expect(grid().marks, isNull);
    expect(
      find.textContaining('$nbsp$nbsp·  ${unbroken(words.square(c, square))}'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
