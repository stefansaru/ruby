/// The words of the game, as the rest of the code asks for them.
///
/// Every function here hands the question to the wording of the language
/// in use (`words`, lang/lang.dart) and returns its answer: no sentence is
/// written in this file. English is lang/en/; the interface every language
/// implements is lang/words.dart.
///
/// The text is built from the same clue object the engine checks, so a
/// sentence always means exactly what [Clue.holds] tests. `**` marks the
/// key words the view draws bold.
library;

import 'clue.dart';
import 'lang/lang.dart';
import 'logic_solver.dart';
import 'model.dart';
import 'story.dart';
import 'tier.dart';
import 'wrong_square.dart';

export 'lang/lang.dart'
    show
        Language,
        NameKind,
        Wording,
        activeLanguage,
        availableLanguages,
        setLanguage,
        words;
export 'story.dart';

/// The sentence shown to the player for [clue], in the story of [mode],
/// with `**` round its key words. [about] tells it about that find
/// whatever the case's turn is. (`linkedClue` in glossary.dart gives the
/// same sentence cut into pieces with its glossary links.)
String describeClue(
  CaseDef c,
  Clue clue, [
  Mode mode = Mode.detective,
  Find? about,
]) => stripLinks(words.clue(c, clue, mode, about));

/// The name on the card of person [p]: the thing's own for a thing.
String pieceTitle(CaseDef c, int p, [Mode mode = Mode.detective]) =>
    words.pieceTitle(c, p, mode);

/// The line on the card of the silent piece, without its links
/// (`linkedSilent` in glossary.dart cuts it with them).
String describeSilent(CaseDef c, [Mode mode = Mode.detective]) =>
    stripLinks(words.silentLine(c, mode));

/// TRANSITION (2026-12-02): the old name of [describeSilent]; removed when
/// no file outside lib/engine calls it.
String describeVictim(CaseDef c, [Mode mode = Mode.detective]) =>
    describeSilent(c, mode);

/// The line shown when the case is solved; [pos] is the answer. Without
/// its links (books, tools); [markedSolved] keeps them.
String describeSolved(CaseDef c, List<int> pos, [Mode mode = Mode.detective]) =>
    stripLinks(words.solvedLine(c, pos, mode));

/// [describeSolved] with its links: the area it names opens its card and
/// lights its squares (owner, 2026-12-07, problem 111: "Everywhere
/// tappable").
String markedSolved(CaseDef c, List<int> pos, [Mode mode = Mode.detective]) =>
    words.solvedLine(c, pos, mode);

/// The game in three steps, for the "How to play" sheet.
List<String> howToPlay([Mode mode = Mode.detective]) => words.howToPlay(mode);

/// Short notices of the case screen.
String get noticeBlocked => words.noticeBlocked;
String get noticeMisfit => words.noticeMisfit;
String get noticeSolved => words.noticeSolved;
String get noticeNoRandomCase => words.noticeNoRandomCase;

/// The last line of the card of [person] when the board [pos] has them on
/// a wrong square: "Wrong square: " and the first reason a hint would give
/// (owner, 2026-12-02; APP-GAM-015). Plain text: the whole line is bold.
/// Empty when they are not on a wrong square.
String noticeWrongSquare(
  CaseDef c,
  List<int> pos,
  int person, [
  Mode mode = Mode.detective,
]) {
  final why = wrongWhyOf(c, pos, person);
  return why == null ? '' : plainText(words.wrongSquare(c, person, why, mode));
}

/// The title of the case list in Christmas mode.
String get christmasTitleBar => words.christmasTitleBar;

/// The name of a level on its tab ("Normal").
String tierLabel(Tier tier) => words.tierLabel(tier);

/// [line], a list row's line ([Wording.packLine]: "School at Christmas ·
/// 6x6 · 5 characters"), without its count, the part after its last dot:
/// "School at Christmas · 6x6". What every row and tile of a list says
/// since 2026-12-12 (owner, the gameplay audit A-16: "the case list drops
/// the 'N characters' count everywhere"); until then what a row said when
/// the whole line did not fit its width (owner, 2026-12-09, R25 a: "drop
/// '· 5 characters' from a list row when it does not fit"). Every language
/// ends its line with the count after a dot (as [Wording.bookCast] reads it
/// too).
String packLineWithoutCount(String line) {
  final at = line.lastIndexOf('·');
  return at < 0 ? line : line.substring(0, at).trimRight();
}

/// [line] (a [Wording.packLine]) cut at its first dot: the place
/// ("School at Christmas") and the rest ("6x6 · 5 characters"). A tile of
/// a list on a tablet says the two on two lines (2026-12-09, R23 a): one
/// line, the type of a tablet, did not fit a tile of two or three
/// columns, and most rows would have lost their count.
(String, String) packLineParts(String line) {
  final at = line.indexOf('·');
  if (at < 0) return (line, '');
  return (line.substring(0, at).trimRight(), line.substring(at + 1).trim());
}

/// The name of the tab that holds the lessons.
String get lessonsLabel => words.lessonsLabel;

/// The three-dots menu (2026-12-01).
String get menuLabel => words.menuLabel;
String get headsLabel => words.headsLabel;
String get lettersLabel => words.lettersLabel;
String modeLabel(Mode mode) => words.modeLabel(mode);

/// The glossary's page and its cards of objects (2026-12-01).
String get glossaryLabel => words.glossaryLabel;
String get objectsHeading => words.objectsHeading;
String objectSits(String object, {Mode mode = Mode.detective}) =>
    words.objectSits(object, mode: mode);
String objectBlocks(
  String object, {
  int squares = 1,
  int? most,
  Mode mode = Mode.detective,
}) => words.objectBlocks(object, squares: squares, most: most, mode: mode);
String objectCovers(
  String object,
  int squares, {
  int? most,
  bool sit = true,
  Mode mode = Mode.detective,
}) => words.objectCovers(object, squares, most: most, sit: sit, mode: mode);

/// The button under every list of cases, and what it says while a case is
/// being made.
String get randomLabel => words.randomLabel;
String get randomMaking => words.randomMaking;
String get randomMakingLong => words.randomMakingLong;
String get randomCancel => words.randomCancel;

/// The case rules that go beyond the base rules, as sentences.
List<String> describeRules(CaseDef c, [Mode mode = Mode.detective]) =>
    words.rules(c, mode);

/// One sentence saying what a solver step shows, for a hint.
///
/// [lie] is [LogicResult.lie]: a step that rests on that statement rests
/// on it being false, and says so.
String describeStep(
  CaseDef c,
  LogicStep s, {
  Mode mode = Mode.detective,
  int? lie,
}) => stripLinks(words.step(c, s, mode, lie));

/// [describeStep] with the links to the glossary its words carry: what a
/// hint walk shows, where "area" opens its card (owner, 2026-12-02).
String markedStep(
  CaseDef c,
  LogicStep s, {
  Mode mode = Mode.detective,
  int? lie,
}) => words.step(c, s, mode, lie);

/// What the card of area [area] of [c] says of the people a rule keeps out
/// of it (GEN-071): "No reindeer can be here.", "Frosty cannot be here.";
/// empty when no rule keeps anybody out.
List<String> barredHereLines(
  CaseDef c,
  int area, [
  Mode mode = Mode.detective,
]) => <String>[
  for (final b in c.barred)
    if (b.areas.contains(area)) words.barredHere(c, b, mode),
];
