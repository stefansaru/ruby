/// THE LIST OF EVERYTHING A WORDING MUST BE ABLE TO SAY.
///
/// One enumeration, used three ways (docs/features/Translation.md):
///
/// - the tests run every entry through every language (nothing throws,
///   nothing is left unfilled, the marks are right);
/// - the review prompt prints every entry beside its English;
/// - a translator reads it to know when they are done.
///
/// An entry is a [Saying]: a kind ("statement: beside an object"), a form
/// within that kind ("she, denied") and a function that says it in a given
/// wording. The statements are every clue type in every shape the grammar
/// can care about (he and she, denied, one, a few and many, with somebody
/// or a thing in the silent place, on one grid and on two), told in each
/// story. They are made on small fixed cases, not found in the packs, so
/// the list does not change when the packs are made again.
///
/// [kindOf] and [formOf] give the same labels to any clue of any case:
/// that is how the review prompt finds real sentences of each kind in the
/// shipped cases.
library;

import '../atoms.dart';
import '../case_text.dart';
import '../clue.dart';
import '../glossary.dart';
import '../logic_solver.dart';
import '../model.dart';
import '../story.dart';
import '../tier.dart';
import '../wrong_square.dart';
import 'words.dart';

class Saying {
  const Saying(
    this.group,
    this.kind,
    this.form,
    this.say, {
    this.c,
    this.clue,
    this.on,
    this.wants,
  });

  /// For a statement: the case and the clue it is the sentence of.
  final CaseDef? c;
  final Clue? clue;

  /// "statement", "case", "hint", "screen", "glossary", "lesson".
  final String group;

  /// What is said, whatever its grammar: "beside an object".
  final String kind;

  /// Which shape of it: "she, denied; detective".
  final String form;

  /// The words, in [Wording] w. A statement keeps its link marks.
  final String Function(Wording w) say;

  /// The same words said about a real case (one the review prompts take
  /// from the shipped packs, as [wants] asks), for an entry that names
  /// only people and the case's thing: its filled example, as a player
  /// sees it (docs/features/Translation.md, 2026-12-04). Null for an entry
  /// whose words depend on the fixed case's squares and objects.
  final String Function(Wording w, CaseDef real)? on;

  /// The real case [on] is to be said about.
  final Wants? wants;
}

/// The real case an entry's example is to be told about: a case of the
/// story [mode], about the thing [find] (a find's key or a lost thing),
/// with [grids] grids, when they are given.
class Wants {
  const Wants(this.mode, {this.find, this.grids});
  final Mode mode;
  final String? find;
  final int? grids;
}

// ---------------------------------------------------------------------
// The fixed cases
// ---------------------------------------------------------------------

/// Every non-empty set of [CatFloat], each in the order of the enum: the
/// water lines a Cats case can say (R16; the canoe since 2026-12-09).
final List<List<CatFloat>> _floatSets = <List<CatFloat>>[
  for (var mask = 1; mask < 1 << CatFloat.values.length; mask++)
    <CatFloat>[
      for (var i = 0; i < CatFloat.values.length; i++)
        if (mask & (1 << i) != 0) CatFloat.values[i],
    ],
];

const String _everydayPeople = '''
person A Anna f hat
person B Ben m glasses
person C Cora f
person D Dan m hat,glasses
person E Eva f
silent V Vera f''';

const String _christmasPeople = '''
person S Santa m
person M Mrs_Claus f glasses
person F Frosty m scarf
person J Juniper f
person T Tinsel m
silent ? Star m''';

const String _kinds = '''
kind c sit stool
kind a sit armchair
kind t block small table
kind l block long table''';

const String _first = '''
K.. Kc. K.. G..
K.. K.. Kt. G..
L.. La. G.. G..
L.. L.. Gl1 Gl1''';

/// The same rooms on one grid large enough for everybody.
const String _alone = '''
K.. Kc. K.. G.. G.. G..
K.. K.. Kt. G.. G.. G..
L.. La. G.. G.. G.. G..
L.. L.. Gl1 Gl1 G.. G..
L.. L.. L.. G.. G.. G..
L.. L.. L.. G.. G.. G..''';

const String _second = '''
B.. B.. B.. B..
B.. Bc. B.. B..
B.. B.. Bt. B..
B.. B.. B.. B..''';

CaseDef _case(String id, {required bool two, String? lost}) => parseCase(
  'case $id\ntitle The Curious Armchair\nsetting home\n'
  '${lost == null ? '' : 'lost $lost\n'}'
  'area K Kitchen\narea G Garden\narea L Living Room\n'
  '${two ? 'area B Bedroom\n' : ''}'
  '$_kinds\n'
  '${two ? 'grid Downstairs 4 4\n$_first' : 'grid Home 6 6\n$_alone'}\n'
  '${two ? 'grid Upstairs 4 4\n$_second\n' : ''}'
  '${lost == null ? _everydayPeople : _christmasPeople}',
);

/// The catalogue's case about find number [turn] of its story (0 is the
/// ruby or the mouse), with [two] grids or one; at Christmas, about
/// [lost].
CaseDef catalogueCase({int turn = 0, bool two = true, String? lost}) =>
    _case('catalogue-${turn + 1}', two: two, lost: lost);

// ---------------------------------------------------------------------
// Labels for any clue
// ---------------------------------------------------------------------

String _testKind(CellTest t) => switch (t) {
  Not(:final CellTest inner) => 'not ${_testKind(inner)}',
  InArea(:final Set<int> areas) =>
    areas.length == 1 ? 'in an area' : 'in one of several areas',
  OnKind() => 'on an object',
  BesideKind(:final int? exactly) =>
    exactly == null ? 'beside an object' : 'an object on exactly N sides',
  FrontOf(:final bool door) =>
    door ? 'in front of a door' : 'in front of a window',
  InRow() => 'in a row',
  InCol() => 'in a column',
  InGrid() => 'on a grid',
  OnBorder() => 'on the edge',
  GridCorner() => 'in a corner of the grid',
  AreaCorner() => 'in a corner of the area',
  Sees() => 'sees an object',
  LineHas(:final bool row) =>
    row ? 'an object in the row' : 'an object in the column',
};

String _selector(Selector s) {
  if (s.gender == Gender.male) return 'men';
  if (s.gender == Gender.female) return 'women';
  if (s.trait == null) return 'everyone';
  return '${s.negate ? 'without' : 'with'} ${s.trait}';
}

/// The kind of sentence [clue] is, whatever its numbers, names and
/// genders: what a reviewer checks as one pattern.
String kindOf(Clue clue) => switch (clue) {
  Is(:final CellTest test) => _testKind(test),
  Rel(:final RelKind kind, :final int? a, :final int? b) => switch (kind) {
    RelKind.direction =>
      b == 0
          ? 'in a row above or below someone'
          : a == 0
          ? 'in a column left or right of someone'
          : 'above or below and left or right of someone',
    RelKind.offset =>
      b == null
          ? 'exactly N rows from someone'
          : a == null
          ? 'exactly N columns from someone'
          : 'exactly N rows and N columns from someone',
    RelKind.diagonal => 'on the same diagonal',
    RelKind.sameArea => 'in the same area',
    RelKind.notSameArea => 'not in the same area',
    RelKind.sameGrid => 'on the same grid',
    RelKind.samePosition => 'in the same position on another grid',
    RelKind.distance => 'exactly N steps from someone',
  },
  Alone() => 'alone',
  AloneWith() => 'alone with someone',
  Others(:final Selector who) => 'others in the area: ${_selector(who)}',
  OnlyOne() => 'the only one who ...',
  AllOthers() => 'everyone except the speaker ...',
  Count() => 'exactly N people ...',
  More() => 'more in one area than in another',
  Group(:final Selector who) => 'every one of a group: ${_selector(who)}',
  Negated(:final Clue inner) => 'this is false: ${kindOf(inner)}',
};

String _countClass(int n) => switch (n) {
  0 => 'none',
  1 => 'one',
  < 5 => 'a few',
  _ => 'five or more',
};

/// The shape of [clue] within its kind, in case [c]: whatever a grammar
/// may agree with. Two clues with the same kind and form read alike but
/// for their names.
String formOf(CaseDef c, Clue clue) {
  final parts = <String>[];
  final s = clue.subject;
  if (s != null) {
    parts.add(c.people[s].gender == Gender.male ? 'he' : 'she');
  }
  void test(CellTest t) {
    final inner = t is Not ? t.inner : t;
    if (inner is BesideKind && inner.exactly != null) {
      parts.add('${_countClass(inner.exactly!)} side');
    }
    if (inner is InArea && inner.areas.length > 1) {
      parts.add('${inner.areas.length} areas');
    }
  }

  switch (clue) {
    case Is(test: final CellTest t):
      test(t);
    case OnlyOne(test: final CellTest t) || AllOthers(test: final CellTest t):
      parts.add(_testKind(t));
      test(t);
    case Count(test: final CellTest t, :final int count):
      parts
        ..add(_countClass(count))
        ..add(_testKind(t));
      test(t);
    case Group(test: final CellTest t):
      parts.add(_testKind(t));
      test(t);
    case Rel(
      :final RelKind kind,
      :final int other,
      :final int? a,
      :final int? b,
    ):
      if (other == c.silent) parts.add('of the silent one');
      if (kind == RelKind.direction) {
        parts.add(
          '${a == -1
                      ? 'above'
                      : a == 1
                      ? 'below'
                      : ''} '
                  '${b == -1
                      ? 'left'
                      : b == 1
                      ? 'right'
                      : ''}'
              .trim(),
        );
      }
      if (kind == RelKind.offset) {
        if (a != null) {
          parts.add('${_countClass(a.abs())} ${a < 0 ? 'above' : 'below'}');
        }
        if (b != null) {
          parts.add('${_countClass(b.abs())} ${b < 0 ? 'left' : 'right'}');
        }
      }
      if (kind == RelKind.distance) parts.add(_countClass(a!));
    case AloneWith(:final List<int> others):
      parts.add('${others.length}');
      if (others.contains(c.silent)) parts.add('with the silent one');
    case Others(:final int count):
      parts.add(_countClass(count));
    case Negated(:final Clue inner):
      return formOf(c, inner);
    case Alone() || More():
      break;
  }
  if (c.grids.length > 1) parts.add('two grids');
  return parts.join(', ');
}

// ---------------------------------------------------------------------
// Every clue shape
// ---------------------------------------------------------------------

/// Every square test, on the kinds and areas of the catalogue's case:
/// stool (0) and armchair (1) can be stood on, small table (2) and long table
/// (3) block.
List<CellTest> catalogueTests({required bool two}) => <CellTest>[
  const InArea(<int>{0}),
  const InArea(<int>{1, 2}),
  const OnKind(0),
  const OnKind(1),
  const BesideKind(2),
  const BesideKind(3),
  const BesideKind(2, exactly: 1),
  const BesideKind(2, exactly: 2),
  const FrontOf(door: true),
  const FrontOf(door: false),
  const InRow(2),
  const InCol(1),
  if (two) const InGrid(1),
  const OnBorder(),
  const GridCorner(),
  const AreaCorner(),
  const Sees(2),
  const Sees(1),
  const LineHas(2, row: true),
  const LineHas(0, row: false),
];

/// Every statement shape for case [c] (one of [catalogueCase]): each clue
/// type with each square test, plain and denied, said by a woman and by a
/// man, with one, a few and many.
List<Clue> catalogueClues(CaseDef c) {
  final two = c.grids.length > 1;
  final christmas = c.lost != null;
  final v = c.silent;
  final tests = catalogueTests(two: two);
  final both = <CellTest>[...tests, for (final t in tests) Not(t)];
  // Men and women (boys and girls) at Christmas too: the Christmas cases
  // count them since the evening of 2026-12-01 (lib/gen/gen_clues.dart).
  final selectors = <Selector>[
    const Selector.any(),
    const Selector.gender(Gender.male),
    const Selector.gender(Gender.female),
    if (!christmas) ...<Selector>[
      const Selector.trait('hat'),
      const Selector.trait('hat', negate: true),
    ],
    const Selector.trait('glasses'),
    const Selector.trait('glasses', negate: true),
    if (christmas) ...<Selector>[
      const Selector.trait('scarf'),
      const Selector.trait('scarf', negate: true),
    ],
  ];
  final out = <Clue>[];
  // A statement about the speaker's own square: she (0) and he (1).
  for (final t in both) {
    out
      ..add(Is(0, t))
      ..add(Is(1, t));
  }
  // Two people. The other is somebody (2) or the silent one.
  for (final subject in <int>[0, 1]) {
    for (final other in <int>[2, v]) {
      for (final (int a, int b) in const <(int, int)>[
        (-1, 0),
        (1, 0),
        (0, -1),
        (0, 1),
        (-1, -1),
        (-1, 1),
        (1, -1),
        (1, 1),
      ]) {
        out.add(Rel(subject, other, RelKind.direction, a: a, b: b));
      }
      for (final (int? a, int? b) in const <(int?, int?)>[
        (-1, null),
        (1, null),
        (-2, null),
        (5, null),
        (null, -1),
        (null, 1),
        (null, 2),
        (null, -5),
        (-1, 1),
        (2, -2),
        (5, 1),
      ]) {
        out.add(Rel(subject, other, RelKind.offset, a: a, b: b));
      }
      out
        ..add(Rel(subject, other, RelKind.diagonal))
        ..add(Rel(subject, other, RelKind.sameArea))
        ..add(Rel(subject, other, RelKind.notSameArea));
      if (two) {
        out
          ..add(Rel(subject, other, RelKind.sameGrid))
          ..add(Rel(subject, other, RelKind.samePosition));
      }
      for (final n in <int>[1, 2, 5]) {
        out.add(Rel(subject, other, RelKind.distance, a: n));
      }
    }
    // Company.
    out
      ..add(Alone(subject))
      ..add(AloneWith(subject, <int>[2]))
      ..add(AloneWith(subject, <int>[2, 3]))
      ..add(AloneWith(subject, <int>[v]))
      ..add(AloneWith(subject, <int>[2, v]));
    for (final sel in selectors) {
      for (final n in <int>[0, 1, 2, 5]) {
        out.add(Others(subject, sel, n));
      }
    }
  }
  // The only one, everyone except, exactly N, every one of a group.
  for (var i = 0; i < both.length; i++) {
    out
      ..add(OnlyOne(i.isEven ? 0 : 1, both[i]))
      ..add(AllOthers(i.isEven ? 1 : 0, both[i]));
  }
  for (final t in tests) {
    for (final n in <int>[1, 2, 5]) {
      out.add(Count(t, n));
    }
    out.add(Count(Not(t), 2));
  }
  out.add(const More(0, 1));
  for (final sel in selectors) {
    for (final t in tests) {
      out.add(Group(sel, t));
    }
    out.add(Group(sel, const Not(InArea(<int>{0}))));
  }
  // A statement known to be false (a case with a liar, once the lie is
  // found): only clues that are not about one square are denied this way.
  out
    ..add(const Negated(Alone(0)))
    ..add(const Negated(Alone(1)))
    ..add(const Negated(AloneWith(0, <int>[2])))
    ..add(const Negated(Others(1, Selector.any(), 2)))
    ..add(const Negated(Rel(0, 2, RelKind.sameArea)))
    ..add(const Negated(Rel(1, 2, RelKind.direction, a: -1, b: 0)))
    ..add(const Negated(Rel(0, 2, RelKind.offset, a: 2)))
    ..add(const Negated(Rel(1, 2, RelKind.distance, a: 3)))
    ..add(const Negated(OnlyOne(0, OnKind(0))));
  return out;
}

/// A story the catalogue tells its statements in.
class Telling {
  const Telling(this.label, this.c, this.mode);
  final String label;
  final CaseDef c;
  final Mode mode;
}

/// The stories: a lost thing for the detective (two, of two genders in
/// most languages), somebody and a thing for the cats, a lost thing at
/// Christmas; two grids, and one (where a row needs no "of her grid").
List<Telling> catalogueTellings() => <Telling>[
  Telling('detective, a ruby', catalogueCase(), Mode.detective),
  Telling('detective, a crown', catalogueCase(turn: 3), Mode.detective),
  Telling('cats, a mouse', catalogueCase(), Mode.cat),
  Telling('cats, a ball of wool', catalogueCase(turn: 3), Mode.cat),
  Telling('Christmas, a star', catalogueCase(lost: 'star'), Mode.christmas),
  Telling('detective, one grid', catalogueCase(two: false), Mode.detective),
];

// ---------------------------------------------------------------------
// The catalogue
// ---------------------------------------------------------------------

/// The fixed words of the screens, each under the name of its getter.
Map<String, String Function(Wording)> get screenWords =>
    <String, String Function(Wording)>{
      'appTitle': (Wording w) => w.appTitle,
      'loadingArt': (Wording w) => w.loadingArt,
      'christmasTitleBar': (Wording w) => w.christmasTitleBar,
      'lessonsLabel': (Wording w) => w.lessonsLabel,
      for (final tier in Tier.values)
        'tierLabel ${tier.name}': (Wording w) => w.tierLabel(tier),
      for (final mode in Mode.values)
        'modeLabel ${mode.name}': (Wording w) => w.modeLabel(mode),
      for (final mode in Mode.values)
        'rulesMenuLabel ${mode.name}': (Wording w) => w.rulesMenuLabel(mode),
      for (final mode in Mode.values)
        'modeRules ${mode.name}': (Wording w) =>
            w.modeRules(mode).map(((String, String) r) => r.$1).join('\n'),
      'catsClimbRule': (Wording w) => w.catsClimbRule(),
      for (final n in <int>[1, 2, 3, 5, 12])
        for (final mode in Mode.values)
          'packLine $n, ${mode.name}': (Wording w) =>
              w.packLine('home', '5x5', n, mode),
      'solvedMark': (Wording w) => w.solvedMark,
      'menuLabel': (Wording w) => w.menuLabel,
      'headsLabel': (Wording w) => w.headsLabel,
      'lettersLabel': (Wording w) => w.lettersLabel,
      'languageLabel': (Wording w) => w.languageLabel,
      'gridNumbersLabel': (Wording w) => w.gridNumbersLabel,
      'soundLabel': (Wording w) => w.soundLabel,
      'vibrationLabel': (Wording w) => w.vibrationLabel,
      'hintLastButton': (Wording w) => w.hintLastButton,
      'hintPreviousButton': (Wording w) => w.hintPreviousButton,
      'licensesLabel': (Wording w) => w.licensesLabel,
      'aboutLabel': (Wording w) => w.aboutLabel,
      'aboutVersion': (Wording w) => w.aboutVersion('1.0.0', '12'),
      'aboutStudio': (Wording w) => w.aboutStudio,
      'aboutSprites': (Wording w) => w.aboutSprites,
      'exampleLabel': (Wording w) => w.exampleLabel,
      'quoteExample': (Wording w) => w.quoteExample('She was on the stool.'),
      'feedbackLabel': (Wording w) => w.feedbackLabel,
      'feedbackAsk': (Wording w) => w.feedbackAsk,
      'feedbackInclude': (Wording w) => w.feedbackInclude,
      'feedbackAppVersion': (Wording w) => w.feedbackAppVersion,
      'feedbackPhoneModel': (Wording w) => w.feedbackPhoneModel,
      'feedbackLanguage': (Wording w) => w.feedbackLanguage,
      'feedbackWrite': (Wording w) => w.feedbackWrite,
      'feedbackSubject': (Wording w) => w.feedbackSubject,
      'feedbackCopy': (Wording w) => w.feedbackCopy,
      'feedbackCopied': (Wording w) => w.feedbackCopied,
      'feedbackNoEmail': (Wording w) => w.feedbackNoEmail,
      'rateLabel': (Wording w) => w.rateLabel,
      'shareLabel': (Wording w) => w.shareLabel,
      'shareMessage': (Wording w) => w.shareMessage,
      'licencesThanks': (Wording w) => w.licencesThanks,
      'licencesSearchHint': (Wording w) => w.licencesSearchHint,
      'licencesTitleTick': (Wording w) => w.licencesTitleTick,
      'licencesContentTick': (Wording w) => w.licencesContentTick,
      'licencesCaseTick': (Wording w) => w.licencesCaseTick,
      'licencesNothing': (Wording w) => w.licencesNothing,
      'glossarySearchHint': (Wording w) => w.glossarySearchHint,
      'caseLine 12, easy': (Wording w) => w.caseLine(12, Tier.easy),
      for (final tier in Tier.values)
        'caseLine ${tier.name}': (Wording w) => w.caseLine(null, tier),
      'glossaryLabel': (Wording w) => w.glossaryLabel,
      'randomLabel': (Wording w) => w.randomLabel,
      'randomMaking': (Wording w) => w.randomMaking,
      'randomMakingLong': (Wording w) => w.randomMakingLong,
      'randomCancel': (Wording w) => w.randomCancel,
      'randomAnother': (Wording w) => w.randomAnother,
      'noticeBlocked': (Wording w) => w.noticeBlocked,
      'noticeNoCat': (Wording w) => w.noticeNoCat,
      'catsWaterRule': (Wording w) => w.catsWaterRule,
      // Owner, 2026-12-09, R16: a boat or a raft on the water.
      // Every boat, raft and canoe together a case may hold (the canoe
      // since the afternoon of 2026-12-09).
      for (final floats in _floatSets)
        'catsWaterFloatRule ${floats.map((CatFloat f) => f.name).join('+')}': (
          Wording w,
        ) => w.catsWaterFloatRule(floats),
      'noticeMisfit': (Wording w) => w.noticeMisfit,
      'noticeSolved': (Wording w) => w.noticeSolved,
      'noticeNoRandomCase': (Wording w) => w.noticeNoRandomCase,
      'hintButton': (Wording w) => w.hintButton,
      'restartButton': (Wording w) => w.restartButton,
      'undoButton': (Wording w) => w.undoButton,
      'xModeButton': (Wording w) => w.xModeButton,
      'closeButton': (Wording w) => w.closeButton,
      'zoomResetButton': (Wording w) => w.zoomResetButton,
      'moreButton': (Wording w) => w.moreButton,
      'fitsMark': (Wording w) => w.fitsMark,
      'doesNotFitMark': (Wording w) => w.doesNotFitMark,
      'caseSolved': (Wording w) => w.caseSolved,
      'nextCase': (Wording w) => w.nextCase,
      'nextLesson': (Wording w) => w.nextLesson,
      'backToList': (Wording w) => w.backToList,
      'walkNext': (Wording w) => w.walkNext,
      'walkDone': (Wording w) => w.walkDone,
      'walkYourMove': (Wording w) => w.walkYourMove,
      'walkStart': (Wording w) => w.walkStart,
      'walkResume': (Wording w) => w.walkResume,
      'lastLessonLine': (Wording w) => w.lastLessonLine,
      'backToCases': (Wording w) => w.backToCases,
      'replayLesson': (Wording w) => w.replayLesson,
      'lessonLeaveAsk': (Wording w) => w.lessonLeaveAsk,
      'lessonLeave': (Wording w) => w.lessonLeave,
      'lessonStay': (Wording w) => w.lessonStay,
      // The Book door and its codes (APP-UX-035, 2026-12-09).
      'bookDoorLabel': (Wording w) => w.bookDoorLabel,
      'bookDoorLine': (Wording w) => w.bookDoorLine,
      'bookPageTitle': (Wording w) => w.bookPageTitle,
      'bookCodePrompt': (Wording w) => w.bookCodePrompt,
      'bookRecentHeading': (Wording w) => w.bookRecentHeading,
      'bookCodeTypo': (Wording w) => w.bookCodeTypo,
      'bookCodeUnknown': (Wording w) => w.bookCodeUnknown,
      'bookCodeNotDigit': (Wording w) => w.bookCodeNotDigit,
      'bookCodeMenu': (Wording w) => w.bookCodeMenu,
      'bookBack': (Wording w) => w.bookBack,
      for (final mode in Mode.values)
        'bookCardLine ${mode.name}': (Wording w) =>
            w.bookCardLine(mode.index + 1, mode, 48),
      'bookBarLine': (Wording w) => w.bookBarLine(1, 48),
      // The book icon on a case of a printed book (TODO 285; APP-UX-036).
      'bookMarkButton': (Wording w) => w.bookMarkButton,
      // Its card's two tables (owner, 2026-12-13).
      for (final fact in BookFact.values)
        'bookFact ${fact.name}': (Wording w) => w.bookFact(fact),
      'bookMoreOnSite': (Wording w) => w.bookMoreOnSite,
      // The menu's "Book code" during a case (2026-12-11; APP-UX-039).
      'appCodeLine': (Wording w) => w.appCodeLine('482-913'),
      'bookNotInBook': (Wording w) => w.bookNotInBook,
      'bookPlayFromBook': (Wording w) => w.bookPlayFromBook,
      'bookQuitAsk': (Wording w) => w.bookQuitAsk,
      'yesButton': (Wording w) => w.yesButton,
      'noButton': (Wording w) => w.noButton,
      // The lists' filter, "Hide grids" and the Recent door (2026-12-12;
      // APP-UX-040 to APP-UX-042).
      'filterButton': (Wording w) => w.filterButton,
      'filterLocation': (Wording w) => w.filterLocation,
      'filterSize': (Wording w) => w.filterSize,
      'filterBook': (Wording w) => w.filterBook,
      'filterEdition': (Wording w) => w.filterEdition,
      'filterDifficulty': (Wording w) => w.filterDifficulty,
      'filterClear': (Wording w) => w.filterClear,
      'filterNoMatch': (Wording w) => w.filterNoMatch,
      'hideGrids': (Wording w) => w.hideGrids,
      'filterFromBook': (Wording w) => w.filterFromBook,
      'filterNotFromBook': (Wording w) => w.filterNotFromBook,
      'filterAnyBook': (Wording w) => w.filterAnyBook,
      'recentDoorLabel': (Wording w) => w.recentDoorLabel,
      'recentDoorLine': (Wording w) => w.recentDoorLine,
      'recentEmpty': (Wording w) => w.recentEmpty,
      for (final mode in Mode.values)
        'bookFilterName ${mode.name}': (Wording w) =>
            w.bookFilterName(mode.index + 1, mode),
      'recentLine': (Wording w) => w.recentLine(Mode.christmas, 'workshop'),
      for (final (n, of) in <(int, int)>[(1, 1), (1, 2), (2, 5), (11, 12)])
        'hintStepOf $n of $of': (Wording w) => w.hintStepOf(n, of),
      'objectsHeading': (Wording w) => w.objectsHeading,
      // Batch 9 and 10 of 2026-12-11: the count on an area's tab in a
      // hint, and the headings of the statements list (item 157).
      for (final (have, need) in <(int, int)>[(1, 1), (2, 2), (3, 2)])
        'hintCount $have of $need': (Wording w) => w.hintCount(have, need),
      'rulesHeading': (Wording w) => w.rulesHeading,
      'statementsHeading': (Wording w) => w.statementsHeading,
      // The card of an object, for objects of every grammar: a short
      // noun, another gender in most languages, a name that is a plural in
      // English, and one that is a plural in Polish ("sanie").
      for (final o in catalogueObjects) ...<String, String Function(Wording)>{
        'objectSits, $o': (Wording w) => w.objectSits(o),
        'objectBlocks, $o': (Wording w) => w.objectBlocks(o),
        for (final n in <int>[2, 3])
          'objectCovers $n, $o': (Wording w) => w.objectCovers(o, n),
        'objectCovers 2 or 3, $o': (Wording w) => w.objectCovers(o, 2, most: 3),
        // One that blocks says its size in its one sentence (owner,
        // 2026-12-04, problem 76).
        for (final n in <int>[2, 3])
          'objectBlocks $n, $o': (Wording w) => w.objectBlocks(o, squares: n),
        'objectBlocks 2 or 3, $o': (Wording w) =>
            w.objectBlocks(o, squares: 2, most: 3),
      },
      // The cats' cards (owner, 2026-12-04, "Approve all"), with the kinds
      // a cat is "in" (GEN-070).
      for (final o in <String>[
        ...catalogueObjects,
        ...catalogueInObjects,
      ]) ...<String, String Function(Wording)>{
        'objectSits cat, $o': (Wording w) => w.objectSits(o, mode: Mode.cat),
        'objectBlocks cat, $o': (Wording w) =>
            w.objectBlocks(o, mode: Mode.cat),
        'objectBlocks 2 cat, $o': (Wording w) =>
            w.objectBlocks(o, squares: 2, mode: Mode.cat),
        'objectBlocks 2 or 3 cat, $o': (Wording w) =>
            w.objectBlocks(o, squares: 2, most: 3, mode: Mode.cat),
        'objectCovers 2 cat, $o': (Wording w) =>
            w.objectCovers(o, 2, mode: Mode.cat),
        'objectCovers 3 cat, $o': (Wording w) =>
            w.objectCovers(o, 3, mode: Mode.cat),
        'objectCovers 2 or 3 cat, $o': (Wording w) =>
            w.objectCovers(o, 2, most: 3, mode: Mode.cat),
      },
    };

/// Kinds a cat is "in" (GEN-070), whose cat cards the catalogue reads too.
const List<String> catalogueInObjects = <String>['tree', 'basket', 'cat bed'];

/// The objects whose cards the catalogue reads ([Wording.objectSits]):
/// chosen so that a language's "it" is asked for a masculine, a feminine
/// and a plural noun in most of them.
const List<String> catalogueObjects = <String>[
  'two-seat sofa',
  'small table',
  'hedge',
  'reeds',
  'sledge',
];

/// The placeholders a lesson step may use (lesson.dart).
const List<String> lessonKeys = <String>[
  'V', 'TheV', 'culprit', 'one', 'ones', 'Ones', 'A', 'B', //
  // Whom a statement counts by "he" and "she" (lesson 9): men and women,
  // males and females of the cats, boys and girls at Christmas.
  'man', 'men', 'Men', 'women',
];

/// The squares a lesson step may name, as `{sq:...}` holds them: the
/// first square, one further in, and one on a second grid.
const List<String> lessonSquareKeys = <String>['A1', 'C2', '2:B3'];

/// The cases the lines of a case and the hints are said about: one for
/// each thing a story can be about, with a few statements to speak of.
List<Telling> _caseTellings() {
  CaseDef told(CaseDef c) => c.copyWith(
    clues: <Clue>[
      const Is(0, InArea(<int>{0})),
      const Is(1, OnKind(0)),
      const Count(InArea(<int>{1}), 2),
    ],
    liar: true,
    noTouch: true,
  );
  return <Telling>[
    for (var i = 0; i < detectiveFinds.length; i++)
      Telling(
        'detective, ${detectiveFinds[i].key}',
        told(catalogueCase(turn: i)),
        Mode.detective,
      ),
    for (var i = 0; i < catFinds.length; i++)
      Telling(
        'cats, ${catFinds[i].key}',
        told(catalogueCase(turn: i)),
        Mode.cat,
      ),
    for (final lost in lostThings)
      Telling(
        'Christmas, $lost',
        told(catalogueCase(lost: lost)),
        Mode.christmas,
      ),
  ];
}

/// Everything a wording must be able to say.
List<Saying> catalogue() {
  final out = <Saying>[];

  // Statements, in every story.
  for (final t in catalogueTellings()) {
    final one = t.c.grids.length == 1;
    for (final clue in catalogueClues(t.c)) {
      // On one grid only what reads differently there is said again.
      if (one && !_namesLine(clue)) continue;
      out.add(
        Saying(
          'statement',
          kindOf(clue),
          '${formOf(t.c, clue)}; ${t.label}',
          (Wording w) => w.clue(t.c, clue, t.mode),
          c: t.c,
          clue: clue,
        ),
      );
    }
  }

  // The lines of a case and its hints, for every find.
  for (final t in _caseTellings()) {
    final c = t.c;
    // The silent one shares the Kitchen with the first speaker; the
    // others stand in the bottom row, in other areas.
    final pos = <int>[
      for (var p = 0; p < c.people.length; p++)
        if (p == 0) 0 else if (p == c.silent) 1 else 11 + p,
    ];
    // Each line said again about a real case of the same story and thing
    // (the review prompts, 2026-12-04).
    final wants = Wants(t.mode, find: findOf(c, t.mode).key);
    void add(String kind, String Function(Wording, CaseDef, List<int>) say) =>
        out.add(
          Saying(
            'case',
            kind,
            t.label,
            (Wording w) => say(w, c, pos),
            on: (Wording w, CaseDef r) => say(w, r, r.solution!),
            wants: wants,
          ),
        );
    add('the card of the silent one', (w, x, _) => w.silentLine(x, t.mode));
    add('the solved line', (w, x, p) => w.solvedLine(x, p, t.mode));
    add(
      'the name on the card of the silent one',
      (w, x, _) => w.pieceTitle(x, x.silent, t.mode),
    );
    add(
      'on a wrong square, the silent one',
      (w, x, _) => w.wrongSquare(
        x,
        x.silent,
        const WrongWhy.clash(0, Clash.row, line: 1),
        t.mode,
      ),
    );
    void hint(String form, String Function(Wording, CaseDef) say) => out.add(
      Saying(
        'hint',
        form,
        t.label,
        (Wording w) => say(w, c),
        on: (Wording w, CaseDef r) => say(w, r),
        wants: wants,
      ),
    );
    hint(
      'a step that rests on the rule of the silent one',
      (w, x) =>
          w.step(x, LogicStep(Technique.clue, clue: silentRule), t.mode, null),
    );
    hint(
      'one square is left, for the silent one',
      (w, x) => w.hintOneLeft(x, x.silent, t.mode),
    );
    hint(
      'only this square is left, for the silent one',
      (w, x) => w.hintOnlyLeft(x, x.silent, t.mode),
    );
    hint(
      'can still be on these squares, for the silent one',
      (w, x) => w.hintCanStillBe(x, x.silent, t.mode),
    );
    hint(
      'a wrong placement of the silent one: somebody is in the row',
      (w, x) => w.hintWrongClash(x, x.silent, 0, Clash.row, t.mode),
    );
    hint(
      'a wrong placement: the silent one is in the column',
      (w, x) => w.hintWrongClash(x, 0, x.silent, Clash.column, t.mode),
    );
    hint(
      'a wrong placement of the silent one: other statements rule it out',
      (w, x) => w.hintRuledOut(x, x.silent, t.mode),
    );
    hint(
      'a wrong placement of the silent one: take it off',
      (w, x) => w.hintTakeOff(x, x.silent, t.mode),
    );
  }

  // Hints: every technique, on two grids and on one.
  for (final two in <bool>[false, true]) {
    final c = _caseTellings().first.c;
    final d = two ? c : catalogueCase(two: false).copyWith(clues: c.clues);
    final grids = two ? 'two grids' : 'one grid';
    const mode = Mode.detective;
    final wants = Wants(mode, grids: two ? 2 : 1);
    void hint(
      String kind,
      String Function(Wording) say, {
      String Function(Wording, CaseDef)? on,
    }) => out.add(
      Saying(
        'hint',
        kind,
        grids,
        say,
        on: on,
        wants: on == null ? null : wants,
      ),
    );
    hint(
      'a step that rests on a statement',
      (Wording w) => w.step(d, LogicStep(Technique.clue, clue: 0), mode, null),
    );
    hint(
      'a step that rests on a statement about everyone',
      (Wording w) => w.step(d, LogicStep(Technique.pair, clue: 2), mode, null),
    );
    hint(
      'a step that rests on the false statement',
      (Wording w) => w.step(d, LogicStep(Technique.clue, clue: 1), mode, 1),
    );
    hint(
      'a step that rests on the no-touch rule',
      (Wording w) => w.step(
        d,
        LogicStep(Technique.counting, clue: noTouchRule),
        mode,
        null,
      ),
    );
    hint(
      'someone is placed',
      (Wording w) => w.step(
        d,
        LogicStep(Technique.single, person: 1, placed: 6),
        mode,
        null,
      ),
    );
    for (final isRow in <bool>[true, false]) {
      hint(
        'a ${isRow ? 'row' : 'column'} that must hold someone',
        (Wording w) => w.step(
          d,
          LogicStep(
            Technique.lastInLine,
            person: 0,
            line: (two ? 1 : 0, isRow, 2),
          ),
          mode,
          null,
        ),
      );
    }
    // A line with one free square left (owner, 2026-12-02).
    for (final isRow in <bool>[true, false]) {
      final line = (two ? 1 : 0, isRow, 2);
      final free = d.cells.firstWhere(
        (Cell x) =>
            x.grid == line.$1 &&
            (isRow ? x.row : x.col) == 2 &&
            (isRow ? x.col : x.row) == 1,
      );
      hint(
        'a ${isRow ? 'row' : 'column'} with one free square left',
        (Wording w) => w.step(
          d,
          LogicStep(
            Technique.oneFreeSquare,
            line: line,
            square: free.index,
            lines: <(int, bool, int)>[
              if (isRow)
                (line.$1, false, free.col)
              else
                (line.$1, true, free.row),
            ],
          ),
          mode,
          null,
        ),
      );
    }
    // Every square left for someone in one line, or crossing one or two
    // squares (2026-12-01, problem 26).
    for (final isRow in <bool>[true, false]) {
      hint(
        'technique: intersection, in one ${isRow ? 'row' : 'column'}',
        (Wording w) => w.step(
          d,
          LogicStep(
            Technique.intersection,
            person: 1,
            line: (two ? 1 : 0, isRow, 2),
            removed: const <(int, int)>[(0, 7)],
          ),
          mode,
          null,
        ),
      );
    }
    for (final count in <int>[1, 2]) {
      hint(
        'technique: intersection, crossing $count square${count == 1 ? '' : 's'}',
        (Wording w) => w.step(
          d,
          LogicStep(
            Technique.intersection,
            person: 1,
            removed: <(int, int)>[(0, 7), if (count == 2) (2, 12)],
          ),
          mode,
          null,
        ),
      );
    }
    for (final technique in <Technique>[
      Technique.subset,
      Technique.whatIf,
      Technique.liarSplit,
    ]) {
      hint(
        'technique: ${technique.name}',
        (Wording w) => w.step(d, LogicStep(technique, person: 1), mode, null),
      );
    }
    for (final person in <int>[0, 1]) {
      final who = person == 0 ? 'she' : 'he';
      hint(
        'the rows and columns that are taken, $who',
        (Wording w) => w.hintTaken(d, person, mode),
        on: (Wording w, CaseDef r) => w.hintTaken(r, person, mode),
      );
      hint(
        'one square is left, $who',
        (Wording w) => w.hintOneLeft(d, person, mode),
        on: (Wording w, CaseDef r) => w.hintOneLeft(r, person, mode),
      );
      hint(
        'only this square is left, $who',
        (Wording w) => w.hintOnlyLeft(d, person, mode),
        on: (Wording w, CaseDef r) => w.hintOnlyLeft(r, person, mode),
      );
      hint(
        'can still be on these squares, $who',
        (Wording w) => w.hintCanStillBe(d, person, mode),
        on: (Wording w, CaseDef r) => w.hintCanStillBe(r, person, mode),
      );
      hint(
        'a wrong placement, $who: a statement does not fit the square',
        (Wording w) => w.hintWrongStatement(d, person, person, mode),
      );
      for (final clash in Clash.values) {
        hint(
          'a wrong placement, $who: ${clash.name}',
          (Wording w) => w.hintWrongClash(d, person, 1 - person, clash, mode),
          on: (Wording w, CaseDef r) =>
              w.hintWrongClash(r, person, 1 - person, clash, mode),
        );
      }
      hint(
        'a wrong placement, $who: other statements rule it out',
        (Wording w) => w.hintRuledOut(d, person, mode),
        on: (Wording w, CaseDef r) => w.hintRuledOut(r, person, mode),
      );
      // R12 a (2026-12-09): the premise of a counting step.
      for (final kind in <int>[0, 1]) {
        hint(
          'a counting step: only they can still be on kind $kind, $who',
          (Wording w) => w.hintOnlyCanBeOn(d, <int>[person], kind, mode),
        );
      }
      hint(
        'a counting step: only two can still be on kind 0, $who first',
        (Wording w) => w.hintOnlyCanBeOn(d, <int>[person, 1 - person], 0, mode),
      );
      hint(
        'a wrong placement, $who: take them off',
        (Wording w) => w.hintTakeOff(d, person, mode),
        on: (Wording w, CaseDef r) => w.hintTakeOff(r, person, mode),
      );
      // GEN-068 (2026-12-04): the square a statement about others takes.
      final tests = catalogueTests(two: two);
      for (var n = 0; n < tests.length; n++) {
        final test = tests[n];
        for (final holds in <bool>[true, false]) {
          hint(
            'a square taken by a statement about others, $who: '
            '${n + 1}, ${_testKind(test)}${holds ? '' : ', not so'}',
            (Wording w) => w.hintSquareOut(d, person, 7, test, holds, mode),
          );
        }
      }
    }
    for (final kind in <int>[0, 1]) {
      hint(
        'a square on an object is not beside it, kind $kind',
        (Wording w) => w.hintOnNotBeside(d, 7, kind, mode),
      );
    }
    // GEN-106 (2026-12-14): the squares of another area are not beside it.
    hint(
      'the squares of another area are not beside an object',
      (Wording w) => w.hintOtherArea(d, 1, 0, mode),
    );
    hint(
      'what a statement about being beside an object adds where its area '
      'matters',
      (Wording w) => w.besideSameArea(d, 0),
    );
  }

  // On a wrong square: the last line of a card, for her, for him, and in
  // each story (a cat is a cat of its own sex), with each kind of reason
  // (owner, 2026-12-02); a statement denied in every form, once.
  for (final (String label, CaseDef c, Mode mode) in <(String, CaseDef, Mode)>[
    ('detective', catalogueCase(), Mode.detective),
    ('cats', catalogueCase(), Mode.cat),
    ('Christmas', catalogueCase(lost: 'star'), Mode.christmas),
  ]) {
    for (final person in <int>[0, 1]) {
      final who = c.people[person].gender == Gender.male ? 'he' : 'she';
      for (final (String kind, WrongWhy why) in <(String, WrongWhy)>[
        ('shares a row', const WrongWhy.clash(2, Clash.row, line: 1)),
        ('shares a column', const WrongWhy.clash(2, Clash.column, line: 2)),
        ('touches', const WrongWhy.clash(2, Clash.touch)),
        ('touches the silent one', WrongWhy.clash(c.silent, Clash.touch)),
        ('no plain reason', const WrongWhy.unsaid()),
      ]) {
        out.add(
          Saying(
            'case',
            'on a wrong square: $kind',
            '$who; $label',
            (Wording w) => w.wrongSquare(c, person, why, mode),
            on: why.clash == null || why.other == c.silent
                ? null
                : (Wording w, CaseDef r) => w.wrongSquare(r, person, why, mode),
            wants: Wants(mode),
          ),
        );
      }
      if (mode != Mode.detective) continue;
      final tests = catalogueTests(two: true);
      for (final t in <CellTest>[...tests, for (final t in tests) Not(t)]) {
        final said = Is(person, t);
        out.add(
          Saying(
            'case',
            'on a wrong square: ${_testKind(t)}',
            '$who; $label',
            (Wording w) =>
                w.wrongSquare(c, person, WrongWhy.statement(-1, said), mode),
          ),
        );
      }
    }
  }

  // Case rules, in each story: the rule against touching names who.
  for (final two in <bool>[false, true]) {
    for (final mode in Mode.values) {
      final base = catalogueCase(
        two: two,
        lost: mode == Mode.christmas ? 'star' : null,
      );
      final c = base.copyWith(liar: true, noTouch: true);
      out.add(
        Saying(
          'case',
          'the rules of a case',
          '${two ? 'two grids' : 'one grid'}; ${mode.name}',
          (Wording w) => w.rules(c, mode).join('\n'),
        ),
      );
    }
  }
  // The closed water of a Cats case (GEN-070; owner, 2026-12-04).
  {
    final base = catalogueCase(two: false);
    final c = base.copyWith(
      areas: <AreaDef>[
        AreaDef(base.areas.first.code, base.areas.first.name, closed: true),
        ...base.areas.skip(1),
      ],
    );
    out.add(
      Saying(
        'case',
        'the rules of a case',
        'water closed to the cats; cat',
        (Wording w) => w.rules(c, Mode.cat).join('\n'),
      ),
    );
  }
  // The rules that keep the reindeer and Frosty out of rooms indoors
  // (GEN-071; owner, 2026-12-05), as rule lines and on an area's card.
  {
    final c = catalogueCase(two: false, lost: 'star').copyWith(
      barred: const <Barred>[
        Barred(BarredRule.animals, <int>[0], <int>[0]),
        Barred(BarredRule.outdoors, <int>[1], <int>[0]),
      ],
    );
    out
      ..add(
        Saying(
          'case',
          'the rules of a case',
          'reindeer and Frosty kept out; christmas',
          (Wording w) => w.rules(c, Mode.christmas).join('\n'),
        ),
      )
      ..add(
        Saying(
          'case',
          "an area's card",
          'reindeer and Frosty kept out; christmas',
          (Wording w) => <String>[
            for (final b in c.barred) w.barredHere(c, b, Mode.christmas),
          ].join('\n'),
        ),
      );
  }
  for (final text in <String>[_wideCase, _tallCase, _twoWideCase]) {
    final c = parseCase(text);
    out.add(
      Saying(
        'case',
        'the rules of a case',
        'empty rows or columns, ${c.id}',
        (Wording w) => w.rules(c, Mode.detective).join('\n'),
      ),
    );
  }
  out
    ..add(
      Saying(
        'case',
        'what someone wears, on their card',
        'one',
        (Wording w) => w.traitsNote(const <String>['hat']),
      ),
    )
    ..add(
      Saying(
        'case',
        'what someone wears, on their card',
        'two',
        (Wording w) => w.traitsNote(const <String>['glasses', 'scarf']),
      ),
    );
  for (final mode in Mode.values) {
    out.add(
      Saying(
        'case',
        'how to play (the books)',
        mode.name,
        (Wording w) => w.howToPlay(mode).join('\n'),
      ),
    );
  }

  // The screens.
  screenWords.forEach((String key, String Function(Wording) say) {
    out.add(Saying('screen', key, '', say));
  });

  // The glossary.
  for (final term in glossary) {
    final id = term.id;
    out.add(Saying('glossary', id, 'title', (Wording w) => w.termTitle(id)));
    for (final mode in Mode.values) {
      out.add(
        Saying('glossary', id, mode.name, (Wording w) => w.termText(id, mode)),
      );
    }
  }

  // What a lesson's placeholders stand for.
  for (final t in <Telling>[
    Telling('detective', _lessonCase(null), Mode.detective),
    Telling('cats', _lessonCase(null), Mode.cat),
    Telling('Christmas', _lessonCase('star'), Mode.christmas),
  ]) {
    for (final key in lessonKeys) {
      out.add(
        Saying(
          'lesson',
          '{$key}',
          t.label,
          (Wording w) => w.lessonWord(key, null, t.c, t.mode) ?? '{$key}',
        ),
      );
    }
  }
  out.addAll(bookSayings());

  // The name of a square, on one grid and on two.
  final twoGrids = _case('lesson-00', two: true);
  for (final key in lessonSquareKeys) {
    final c = key.contains(':') ? twoGrids : _lessonCase(null);
    out.add(
      Saying(
        'lesson',
        '{sq:$key}',
        c.grids.length > 1 ? 'two grids' : 'one grid',
        (Wording w) =>
            w.lessonWord('sq', key, c, Mode.detective) ?? '{sq:$key}',
      ),
    );
  }
  return out;
}

/// The books' own words (docs/features/Books.md; APP-L10N-004,
/// 2026-12-08), group `book`; the kind is the member's name first, as
/// `bookWhere` (where_seen.dart) reads it. Counts are asked at the numbers whose plural a
/// language may treat apart (1, 2 to 4, 5 and more, 12, 22).
List<Saying> bookSayings() {
  final out = <Saying>[];
  void add(String kind, String form, String Function(Wording w) say) =>
      out.add(Saying('book', kind, form, say));
  for (final line in BookLine.values) {
    add('bookLine ${line.name}', '', (Wording w) => w.bookLine(line));
  }
  for (final line in BookModeLine.values) {
    for (final mode in Mode.values) {
      add(
        'bookModeLine ${line.name}',
        mode.name,
        (Wording w) => w.bookModeLine(line, mode),
      );
    }
  }
  const counts = <int>[1, 2, 3, 4, 5, 9, 12, 22];
  for (final n in <int>[1, 12, 60]) {
    add('bookCase $n', '', (Wording w) => w.bookCase(n));
  }
  for (final n in <int>[1, 12]) {
    add('bookChapter $n', '', (Wording w) => w.bookChapter(n));
  }
  add('bookPage', '', (Wording w) => w.bookPage('10'));
  add('bookPageAfter', '', (Wording w) => w.bookPageAfter('10'));
  for (final mode in Mode.values) {
    for (final n in counts) {
      add('bookCast $n', mode.name, (Wording w) => w.bookCast(n, mode));
    }
  }
  for (final (int squares, int? most) in <(int, int?)>[
    (2, null),
    (3, null),
    (5, null),
    (2, 3),
  ]) {
    add(
      'bookSquares $squares${most == null ? '' : ' or $most'}',
      '',
      (Wording w) => w.bookSquares(squares, most),
    );
  }
  for (final (int cases, int places) in <(int, int)>[
    (60, 12),
    (22, 4),
    (1, 1),
  ]) {
    add(
      'bookTitleCounts $cases, $places',
      '',
      (Wording w) => w.bookTitleCounts(cases, places, '4×4', '9×9'),
    );
    add(
      'bookPromoCover $cases, $places',
      '',
      (Wording w) => w.bookPromoCover(cases, places),
    );
    add(
      'bookPromoCases $cases, $places',
      '',
      (Wording w) => w.bookPromoCases(cases, places),
    );
  }
  for (final t in _caseTellings()) {
    add('bookAsk', t.label, (Wording w) => w.bookAsk(t.c, t.mode));
  }
  add('bookVolume 1', '', (Wording w) => w.bookVolume(1));
  add('bookEdition 1', '', (Wording w) => w.bookEdition(1));
  add('bookLanguage', '', (Wording w) => w.bookLanguage());
  for (final tier in Tier.values) {
    add('bookLevel ${tier.name}', '', (Wording w) => w.bookLevel(tier));
  }
  for (final n in <int>[1, 22, 142, 145]) {
    add('bookPromoPages $n', '', (Wording w) => w.bookPromoPages(n));
  }
  add('bookFromTo', '', (Wording w) => w.bookFromTo('4×4', '9×9'));
  return out;
}

/// True when [clue] names a row or a column by its number or letter:
/// that is said differently on two grids ("of her grid").
bool _namesLine(Clue clue) {
  bool rows(CellTest t) => switch (t) {
    Not(:final CellTest inner) => rows(inner),
    InRow() || InCol() => true,
    _ => false,
  };
  return switch (clue) {
    Is(:final CellTest test) ||
    OnlyOne(:final CellTest test) ||
    AllOthers(:final CellTest test) ||
    Count(:final CellTest test) ||
    Group(:final CellTest test) => rows(test),
    _ => false,
  };
}

CaseDef _lessonCase(String? lost) => _case('lesson-00', two: false, lost: lost);

/// Cases whose people fill the grids, so that rows or columns stay empty.
const String _wideCase = '''
case catalogue-wide
title The Curious Armchair
setting home
area K Kitchen
grid Home 2 4
K.. K.. K.. K..
K.. K.. K.. K..
person A Anna f
silent V Vera f''';

const String _tallCase = '''
case catalogue-tall
title The Curious Armchair
setting home
area K Kitchen
grid Home 3 2
K.. K..
K.. K..
K.. K..
person A Anna f
silent V Vera f''';

const String _twoWideCase = '''
case catalogue-two
title The Curious Armchair
setting home
area K Kitchen
area B Bedroom
grid Downstairs 1 3
K.. K.. K..
grid Upstairs 3 1
B..
B..
B..
person A Anna f
silent V Vera f''';
