// A placed piece pulses (owner, 2026-12-03; APP-GAM-015): twice on its
// square, and then the list shows the next person's card; once on a wrong
// square, and nothing scrolls. With reduced motion nothing pulses and the
// list goes to the next card at once. While a lesson's walkthrough leads
// the piece pulses and the list is left to the step.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart' show Mode;
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/lesson_play.dart';
import '../support/taps.dart';

CaseGrid _grid(WidgetTester tester) =>
    tester.widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')));

/// A case with one grid and enough people that its list of cards scrolls
/// on a phone.
String _longCase() => casePacks['hard']!.firstWhere((String text) {
  final c = parseCase(text);
  return c.grids.length == 1 && c.people.length >= 6;
});

Future<CaseDef> _open(WidgetTester tester, {bool reduced = false}) async {
  tester.view.physicalSize = const Size(360, 780);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final text = _longCase();
  await tester.pumpWidget(
    MaterialApp(
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: reduced),
        child: child!,
      ),
      home: CaseScreen(pack: <String>[text], index: 0),
    ),
  );
  await tester.pumpAndSettle();
  return parseCase(text);
}

/// How far the list of cards is scrolled.
double _listAt(WidgetTester tester, CaseDef c) => tester
    .state<ScrollableState>(
      find
          .ancestor(
            of: find.byKey(ValueKey<String>('person-${c.people.first.id}')),
            matching: find.byType(Scrollable),
          )
          .first,
    )
    .position
    .pixels;

void main() {
  setUp(() => Progress.init(MemoryStore()));

  test('APP-GAM-015 a placed piece swells and settles once per pulse', () {
    expect(placeSwell(0, 2), closeTo(0, 1e-9));
    expect(placeSwell(0.25, 2), closeTo(0.17, 1e-9));
    expect(placeSwell(0.5, 2), closeTo(0, 1e-9));
    expect(placeSwell(0.75, 2), closeTo(0.17, 1e-9));
    expect(placeSwell(1, 2), closeTo(0, 1e-9));
    expect(placeSwell(0.5, 1), closeTo(0.17, 1e-9));
    expect(placeSwell(2, 1), closeTo(0, 1e-9));
  });

  testWidgets('APP-GAM-015 a piece on its square pulses twice and then the '
      'list shows the next card (owner, 2026-12-03)', (tester) async {
    final c = await _open(tester);
    // The next card is far down the list: placing the first person
    // must bring it up.
    final first = c.people.indexWhere((Person p) => !p.isSilent);
    expect(_grid(tester).session.selected, first);
    final next = c.people.indexWhere(
      (Person p) => !p.isSilent && c.people.indexOf(p) != first,
    );
    final before = _listAt(tester, c);
    await tapSquare(tester, c, c.solution![first]);
    expect(_grid(tester).placed, first);
    expect(_grid(tester).placedPulses, 2);
    expect(_grid(tester).session.selected, next);
    // While it pulses the list stays where it is.
    await tester.pump(CaseScreen.placePulse);
    expect(_grid(tester).placed, first);
    expect(_listAt(tester, c), before);
    await tester.pump(CaseScreen.placePulse);
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pumpAndSettle();
    expect(_grid(tester).placed, -1);
    expect(
      _listAt(tester, c),
      greaterThan(before),
      reason: 'the list scrolled to the next card',
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-GAM-015 a piece on a wrong square pulses once and nothing '
      'scrolls (owner, 2026-12-03)', (tester) async {
    final c = await _open(tester);
    final first = c.people.indexWhere((Person p) => !p.isSilent);
    final session = _grid(tester).session;
    final wrong = c.cells
        .firstWhere(
          (x) =>
              c.canOccupy(x.index) &&
              x.index != c.solution![first] &&
              session.personAt(x.index) < 0,
        )
        .index;
    final at = _listAt(tester, c);
    await tapSquare(tester, c, wrong);
    expect(_grid(tester).placed, first);
    expect(_grid(tester).placedPulses, 1);
    expect(session.misplaced(first), isTrue);
    await tester.pump(CaseScreen.placePulse);
    await tester.pumpAndSettle();
    expect(_grid(tester).placed, -1);
    expect(_listAt(tester, c), at);
    expect(session.selected, first, reason: 'the selection stays');
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-GAM-015 with reduced motion nothing pulses and the list '
      'goes to the next card at once (owner, 2026-12-03)', (tester) async {
    final c = await _open(tester, reduced: true);
    final first = c.people.indexWhere((Person p) => !p.isSilent);
    final next = c.people.indexWhere(
      (Person p) => !p.isSilent && c.people.indexOf(p) != first,
    );
    final before = _listAt(tester, c);
    await tapSquare(tester, c, c.solution![first]);
    expect(_grid(tester).placed, -1);
    expect(_grid(tester).session.selected, next);
    await tester.pump();
    expect(_listAt(tester, c), greaterThan(before));
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-GAM-015 in a lesson the placed piece pulses and the list '
      'is left to the step (owner, 2026-12-03)', (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Progress.setMode(Mode.detective);
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen.lesson(lessons: lessons, index: 0)),
    );
    await tester.pumpAndSettle();
    while (lessonStepOf(tester)!.act != Act.place) {
      await doLessonStep(tester);
    }
    final c = _grid(tester).session.c;
    final step = lessonStepOf(tester)!;
    await tester.tapAt(squareCentre(tester, c, lessonSquare(c, step.square)));
    await tester.pump();
    final person = lessonPerson(c, step.person);
    expect(_grid(tester).placed, person);
    await tester.pumpAndSettle();
    expect(_grid(tester).placed, -1);
    expect(tester.takeException(), isNull);
  });
}
