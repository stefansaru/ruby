// A walk through the app that writes down every text it sees: the case
// list with all its tabs, the menu, the list of languages, the
// glossary, a lesson with its walkthrough, a hint on the grid step by
// step, the cards of a
// term and of an object, a solved case, an everyday case with a wrong
// placement, and the Christmas door with a case.
//
// test/lang/walk_test.dart takes the walk in the tests' marked language
// (everything must carry the mark) and in every real language (nothing
// may read as it does in English).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/term_picture.dart';

import 'doors.dart';
import 'lesson_play.dart';
import 'taps.dart';

/// What the walk saw: every text, under the name of the place it was at.
class Seen {
  final Map<String, Set<String>> texts = <String, Set<String>>{};

  /// Texts that are Flutter's own (the Back tooltip): not the game's.
  final Set<String> material = <String>{};

  Set<String> get all => <String>{for (final s in texts.values) ...s};
}

/// Writes down what is on screen now.
void look(WidgetTester tester, Seen seen, String where) {
  final into = seen.texts.putIfAbsent(where, () => <String>{});
  for (final w in tester.widgetList<RichText>(find.byType(RichText))) {
    into.add(w.text.toPlainText());
  }
  for (final w in tester.widgetList<Tooltip>(find.byType(Tooltip))) {
    if (w.message != null) into.add(w.message!);
  }
  for (final w in tester.widgetList<Icon>(find.byType(Icon))) {
    if (w.semanticLabel != null) into.add(w.semanticLabel!);
  }
  final context = tester.element(find.byType(Navigator).first);
  final own = Localizations.of<MaterialLocalizations>(
    context,
    MaterialLocalizations,
  );
  if (own != null) {
    seen.material.addAll(<String>[
      own.backButtonTooltip,
      own.closeButtonTooltip,
      own.showMenuTooltip,
      own.modalBarrierDismissLabel,
      own.dialogLabel,
      own.popupMenuLabel,
      own.scrimLabel,
      own.bottomSheetLabel,
    ]);
  }
}

/// A text that is in no language: digits and signs ("3 / 13", "5x5"), one
/// letter (a token), a flag.
bool languageFree(String text) =>
    RegExp(r'^[\W\d_x]*$', unicode: true).hasMatch(text) ||
    RegExp(r'^[A-Z]\d*$').hasMatch(text) ||
    text.runes.every((int r) => r >= 0x1F1E6 && r <= 0x1F1FF);

Future<void> _tapSquare(WidgetTester tester, CaseDef c, int cell) =>
    tapSquare(tester, c, cell);

/// Steps through the hint on the grid from its first step to its last,
/// looking at each, then closes it. The walk fails when the lamp opened
/// no hint.
Future<void> _walkHint(WidgetTester tester, Seen seen, String where) async {
  await tester.tap(find.byTooltip(words.hintButton));
  await tester.pumpAndSettle();
  expect(
    find.byKey(const ValueKey<String>('hint-bar')),
    findsOneWidget,
    reason: where,
  );
  look(tester, seen, where);
  final next = find.byKey(const ValueKey<String>('hint-next'));
  for (var i = 0; i < 40 && next.evaluate().isNotEmpty; i++) {
    await tester.tap(next);
    await tester.pumpAndSettle();
    look(tester, seen, where);
  }
  await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
  await tester.pumpAndSettle();
}

Future<void> _placeAt(WidgetTester tester, CaseDef c, int p, int cell) async {
  // A tap on the card of the one already selected would let go of them.
  final session = tester
      .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
      .session;
  if (session.selected != p) {
    final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
    await tester.ensureVisible(card);
    await tester.pumpAndSettle();
    // Near its top corner: in the middle a linked word of a statement
    // may lie, and a tap there opens the word's card instead.
    await tester.tapAt(tester.getTopLeft(card) + const Offset(12, 12));
    await tester.pump();
  }
  await _tapSquare(tester, c, cell);
}

/// True when nobody is on the board of the case on screen.
bool _empty(WidgetTester tester) => tester
    .widget<CaseGrid>(find.byKey(const ValueKey<String>('grid-0')))
    .session
    .empty;

Future<void> _openMenu(WidgetTester tester) async {
  await tester.tap(find.byType(PopupMenuButton<String>));
  await tester.pumpAndSettle();
}

Future<void> _back(WidgetTester tester) async {
  // Not `pageBack`: it looks for a Back button with its English tooltip.
  tester.state<NavigatorState>(find.byType(Navigator).first).pop();
  await tester.pumpAndSettle();
}

/// Looks at a case screen: its cards, a term, an object, a hint, a wrong
/// placement, and the case solved.
Future<void> _lookAtCase(
  WidgetTester tester,
  Seen seen,
  String where,
  CaseDef c,
) async {
  look(tester, seen, where);
  final context = tester.element(find.byType(CaseScreen));
  final mode = c.lost != null ? Mode.christmas : Mode.detective;
  // The card of a term and the card of an object, as a tap on a linked
  // word opens them.
  for (final id in <String>[
    'beside',
    'alone',
    if (c.kinds.isNotEmpty)
      'obj:${c.kinds.first.canOccupy ? 'sit' : 'block'}:${c.kinds.first.name}',
  ]) {
    showTerm(context, id, mode).ignore();
    await tester.pumpAndSettle();
    look(tester, seen, '$where, card of $id');
    Navigator.of(context).pop();
    await tester.pumpAndSettle();
  }
  // The hint, told on the grid from its first step to its last.
  await _walkHint(tester, seen, '$where, hint');
  // Someone on a wrong square: the misplaced line, and the hint that
  // names it.
  final answer = c.solution!;
  final wrong = c.cells
      .map((Cell x) => x.index)
      .firstWhere((int x) => x != answer[0] && c.canOccupy(x));
  await _placeAt(tester, c, 0, wrong);
  await tester.pumpAndSettle();
  look(tester, seen, '$where, misplaced');
  await _walkHint(tester, seen, '$where, hint of a wrong placement');
  // Someone on the board; Start again clears it at once (owner,
  // 2026-12-02; APP-GAM-005), and Undo brings it back.
  if (_empty(tester)) await _placeAt(tester, c, 0, answer[0]);
  expect(_empty(tester), isFalse, reason: where);
  await tester.tap(find.byTooltip(words.restartButton));
  await tester.pumpAndSettle();
  look(tester, seen, '$where, start again');
  expect(_empty(tester), isTrue, reason: where);
  // Everyone but the last on their square, the last on a wrong one: the
  // notice that something does not fit. Then solved.
  for (var p = 0; p < c.people.length; p++) {
    await _placeAt(tester, c, p, answer[p]);
  }
  await tester.pumpAndSettle();
  look(tester, seen, '$where, solved');
}

/// Takes the walk in the language in use and returns what it saw.
Future<Seen> walkApp(WidgetTester tester) async {
  final seen = Seen();
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 2.5;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const DetectiveSudokuApp());
  await tester.pumpAndSettle();
  // The main page: its three doors (APP-UX-017).
  look(tester, seen, 'main page');
  await openDoor(tester, Progress.mode.value);

  // The case list: every tab.
  final tabs = find.byType(Tab);
  for (var i = 0; i < tabs.evaluate().length; i++) {
    await tester.ensureVisible(tabs.at(i));
    await tester.tap(tabs.at(i), warnIfMissed: false);
    await tester.pumpAndSettle();
    look(tester, seen, 'list, tab $i');
  }
  await tester.ensureVisible(tabs.first);
  await tester.tap(tabs.first, warnIfMissed: false);
  await tester.pumpAndSettle();

  // The menu and the list of languages.
  await _openMenu(tester);
  look(tester, seen, 'menu');
  await tester.tap(find.text(words.languageLabel));
  await tester.pumpAndSettle();
  look(tester, seen, 'languages');
  await tester.tap(
    find.byKey(ValueKey<String>('language-${activeLanguage.code}')),
  );
  await tester.pumpAndSettle();

  // The glossary, from top to bottom.
  await _openMenu(tester);
  await tester.tap(find.text(words.glossaryLabel));
  await tester.pumpAndSettle();
  for (var i = 0; i < 80; i++) {
    look(tester, seen, 'glossary');
    final list = tester.state<ScrollableState>(find.byType(Scrollable).first);
    if (list.position.pixels >= list.position.maxScrollExtent) break;
    list.position.jumpTo(
      (list.position.pixels + 600).clamp(0, list.position.maxScrollExtent),
    );
    await tester.pump();
  }
  await _back(tester);

  // A lesson: three steps of its walkthrough, then the case itself.
  final lesson = parseCase(lessons.first.text);
  await tester.tap(find.byKey(ValueKey<String>(lesson.id)));
  await tester.pumpAndSettle();
  for (var i = 0; i < 3; i++) {
    look(tester, seen, 'lesson, step ${i + 1}');
    final next = find.byKey(const ValueKey<String>('walkthrough-next'));
    if (next.evaluate().isEmpty || walkthroughOf(tester)?.onNext == null) {
      break;
    }
    await tester.tap(next);
    await tester.pumpAndSettle();
  }
  // A step that waits for the player's move says so.
  for (var i = 0; i < 8; i++) {
    final next = find.byKey(const ValueKey<String>('walkthrough-next'));
    if (next.evaluate().isEmpty || walkthroughOf(tester)?.onNext == null) {
      break;
    }
    await tester.tap(next);
    await tester.pumpAndSettle();
  }
  look(tester, seen, 'lesson, a step that waits');
  await tester.tap(find.byKey(const ValueKey<String>('walkthrough-close')));
  await tester.pumpAndSettle();
  await _lookAtCase(tester, seen, 'lesson', lesson);
  await _back(tester);

  // An everyday case with two grids when the first pack has one, else
  // the first case.
  final pack = casePacks.values.first;
  await tester.tap(tabs.at(1), warnIfMissed: false);
  await tester.pumpAndSettle();
  await tester.tap(find.byType(ListTile).first);
  await tester.pumpAndSettle();
  await _lookAtCase(tester, seen, 'case', parseCase(pack.first));
  await _back(tester);

  // A case with two grids and a case with a rule of its own, opened
  // directly: their grid names and rule lines.
  for (final text in <String>[
    for (final p in casePacks.values)
      ...p.where((String t) => readHeader(t).sizes.length > 1).take(1),
    for (final p in casePacks.values)
      ...p.where((String t) => t.contains('\nrule ')).take(1),
  ].take(3)) {
    final context = tester.element(find.byType(Navigator).first);
    Navigator.of(context)
        .push(
          MaterialPageRoute<void>(
            builder: (_) => CaseScreen(pack: <String>[text], index: 0),
          ),
        )
        .ignore();
    await tester.pumpAndSettle();
    look(tester, seen, 'case ${readHeader(text).id}');
    await _back(tester);
  }

  // Christmas: back to the main page, through its door to its list and
  // a case.
  await _back(tester);
  await openDoor(tester, Mode.christmas);
  final festive = find.byType(Tab);
  for (var i = 0; i < festive.evaluate().length; i++) {
    await tester.ensureVisible(festive.at(i));
    await tester.tap(festive.at(i), warnIfMissed: false);
    await tester.pumpAndSettle();
    look(tester, seen, 'Christmas list, tab $i');
  }
  // The tabs scroll sideways: back to the second before it is tapped.
  await tester.ensureVisible(festive.at(1));
  await tester.pumpAndSettle();
  await tester.tap(festive.at(1), warnIfMissed: false);
  await tester.pumpAndSettle();
  await tester.tap(find.byType(ListTile).first);
  await tester.pumpAndSettle();
  final first = christmasPacks.values.firstWhere(
    (List<String> p) => p.isNotEmpty,
  );
  await _lookAtCase(tester, seen, 'Christmas case', parseCase(first.first));
  await _back(tester);
  await _openMenu(tester);
  look(tester, seen, 'menu at Christmas');
  await _back(tester);
  expect(tester.takeException(), isNull);
  return seen;
}
