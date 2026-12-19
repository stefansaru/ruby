// A language that is English with a mark in front of everything it says.
//
// It is how the tests prove that every word on a screen comes from the
// wording (APP-L10N-002): with this language in use, a text on screen
// that does not start with the mark was written somewhere else.
//
// The getters below are every `String get` of lib/engine/lang/words.dart;
// test/lang/layer_test.dart fails when one is missing here.
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/lang/en/en_gb.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wrong_square.dart';

/// What every string of [MarkedWording] starts with.
const String mark = '\u00A4';

String _m(String s) => '$mark$s';

/// The getters this file marks, by name: for the test that keeps it whole.
const List<String> markedGetters = <String>[
  'hintLastButton',
  'hintPreviousButton',
  'glossaryLabel',
  'objectsHeading',
  'rulesHeading',
  'statementsHeading',
  'appTitle',
  'loadingArt',
  'christmasTitleBar',
  'lessonsLabel',
  'solvedMark',
  'menuLabel',
  'headsLabel',
  'lettersLabel',
  'languageLabel',
  'gridNumbersLabel',
  'soundLabel',
  'vibrationLabel',
  'licensesLabel',
  'aboutLabel',
  'aboutStudio',
  'aboutSprites',
  'exampleLabel',
  'feedbackLabel',
  'feedbackAsk',
  'feedbackInclude',
  'feedbackAppVersion',
  'feedbackPhoneModel',
  'feedbackLanguage',
  'feedbackWrite',
  'feedbackSubject',
  'feedbackCopy',
  'feedbackCopied',
  'feedbackNoEmail',
  'rateLabel',
  'shareLabel',
  'shareMessage',
  'licencesThanks',
  'licencesSearchHint',
  'licencesTitleTick',
  'licencesContentTick',
  'licencesCaseTick',
  'licencesNothing',
  'glossarySearchHint',
  'randomLabel',
  'randomMaking',
  'randomMakingLong',
  'randomCancel',
  'randomAnother',
  'noticeBlocked',
  'noticeNoCat',
  'catsWaterRule',
  'noticeMisfit',
  'noticeSolved',
  'noticeNoRandomCase',
  'hintButton',
  'restartButton',
  'undoButton',
  'xModeButton',
  'closeButton',
  'zoomResetButton',
  'moreButton',
  'fitsMark',
  'doesNotFitMark',
  'caseSolved',
  'nextCase',
  'nextLesson',
  'backToList',
  'walkNext',
  'walkDone',
  'walkYourMove',
  'walkStart',
  'walkResume',
  'lastLessonLine',
  'backToCases',
  'replayLesson',
  'lessonLeaveAsk',
  'lessonLeave',
  'lessonStay',
  'bookDoorLabel',
  'bookDoorLine',
  'bookPageTitle',
  'bookCodePrompt',
  'bookRecentHeading',
  'bookCodeTypo',
  'bookCodeUnknown',
  'bookCodeNotDigit',
  'bookCodeMenu',
  'bookBack',
  'bookMarkButton',
  'bookMoreOnSite',
  'bookNotInBook',
  'bookPlayFromBook',
  'bookQuitAsk',
  'yesButton',
  'noButton',
  'filterButton',
  'filterLocation',
  'filterSize',
  'filterBook',
  'filterEdition',
  'filterDifficulty',
  'filterClear',
  'filterNoMatch',
  'hideGrids',
  'filterFromBook',
  'filterNotFromBook',
  'filterAnyBook',
  'recentDoorLabel',
  'recentDoorLine',
  'recentEmpty',
];

class MarkedWording extends WordingEnGb {
  const MarkedWording();

  /// It takes the place of a language that is not written yet, so that no
  /// real one is hidden while it is in use.
  @override
  Language get language => Language.ro;

  @override
  bool get ready => true;

  @override
  String get glossaryLabel => _m(super.glossaryLabel);
  @override
  String get objectsHeading => _m(super.objectsHeading);
  @override
  String get rulesHeading => _m(super.rulesHeading);
  @override
  String get statementsHeading => _m(super.statementsHeading);
  @override
  String get appTitle => _m(super.appTitle);
  @override
  String get loadingArt => _m(super.loadingArt);
  @override
  String get christmasTitleBar => _m(super.christmasTitleBar);
  @override
  String get lessonsLabel => _m(super.lessonsLabel);
  @override
  String get solvedMark => _m(super.solvedMark);
  @override
  String get menuLabel => _m(super.menuLabel);
  @override
  String get headsLabel => _m(super.headsLabel);
  @override
  String get lettersLabel => _m(super.lettersLabel);
  @override
  String get languageLabel => _m(super.languageLabel);
  @override
  String get gridNumbersLabel => _m(super.gridNumbersLabel);
  @override
  String get soundLabel => _m(super.soundLabel);
  @override
  String get vibrationLabel => _m(super.vibrationLabel);
  @override
  String get hintLastButton => _m(super.hintLastButton);
  @override
  String get hintPreviousButton => _m(super.hintPreviousButton);
  @override
  String get licensesLabel => _m(super.licensesLabel);
  @override
  String get aboutLabel => _m(super.aboutLabel);
  @override
  String get aboutStudio => _m(super.aboutStudio);
  @override
  String get aboutSprites => _m(super.aboutSprites);
  @override
  String get exampleLabel => _m(super.exampleLabel);

  @override
  String quoteExample(String sentence) => _m(super.quoteExample(sentence));
  @override
  String get feedbackLabel => _m(super.feedbackLabel);
  @override
  String get feedbackAsk => _m(super.feedbackAsk);
  @override
  String get feedbackInclude => _m(super.feedbackInclude);
  @override
  String get feedbackAppVersion => _m(super.feedbackAppVersion);
  @override
  String get feedbackPhoneModel => _m(super.feedbackPhoneModel);
  @override
  String get feedbackLanguage => _m(super.feedbackLanguage);
  @override
  String get feedbackWrite => _m(super.feedbackWrite);
  @override
  String get feedbackSubject => _m(super.feedbackSubject);
  @override
  String get feedbackCopy => _m(super.feedbackCopy);
  @override
  String get feedbackCopied => _m(super.feedbackCopied);
  @override
  String get feedbackNoEmail => _m(super.feedbackNoEmail);
  @override
  String get rateLabel => _m(super.rateLabel);
  @override
  String get shareLabel => _m(super.shareLabel);
  @override
  String get shareMessage => _m(super.shareMessage);
  @override
  String get licencesThanks => _m(super.licencesThanks);
  @override
  String get licencesSearchHint => _m(super.licencesSearchHint);
  @override
  String get glossarySearchHint => _m(super.glossarySearchHint);
  @override
  String get licencesTitleTick => _m(super.licencesTitleTick);
  @override
  String get licencesContentTick => _m(super.licencesContentTick);
  @override
  String get licencesCaseTick => _m(super.licencesCaseTick);
  @override
  String get licencesNothing => _m(super.licencesNothing);
  @override
  String aboutVersion(String version, String build) =>
      _m(super.aboutVersion(version, build));
  @override
  String caseLine(int? number, Tier tier) => _m(super.caseLine(number, tier));
  @override
  String get randomLabel => _m(super.randomLabel);
  @override
  String get randomMaking => _m(super.randomMaking);
  @override
  String get randomMakingLong => _m(super.randomMakingLong);
  @override
  String get randomCancel => _m(super.randomCancel);
  @override
  String get randomAnother => _m(super.randomAnother);
  @override
  String get noticeBlocked => _m(super.noticeBlocked);
  @override
  String get noticeNoCat => _m(super.noticeNoCat);
  @override
  String get catsWaterRule => _m(super.catsWaterRule);
  @override
  String catsWaterFloatRule(List<CatFloat> floats) =>
      _m(super.catsWaterFloatRule(floats));
  @override
  String get noticeMisfit => _m(super.noticeMisfit);
  @override
  String get noticeSolved => _m(super.noticeSolved);
  @override
  String get noticeNoRandomCase => _m(super.noticeNoRandomCase);
  @override
  String get hintButton => _m(super.hintButton);
  @override
  String get restartButton => _m(super.restartButton);
  @override
  String get undoButton => _m(super.undoButton);
  @override
  String get xModeButton => _m(super.xModeButton);
  @override
  String get closeButton => _m(super.closeButton);
  @override
  String get zoomResetButton => _m(super.zoomResetButton);
  @override
  String get moreButton => _m(super.moreButton);
  @override
  String get fitsMark => _m(super.fitsMark);
  @override
  String get doesNotFitMark => _m(super.doesNotFitMark);
  @override
  String get caseSolved => _m(super.caseSolved);
  @override
  String get nextCase => _m(super.nextCase);
  @override
  String get nextLesson => _m(super.nextLesson);
  @override
  String get backToList => _m(super.backToList);
  @override
  String get walkNext => _m(super.walkNext);
  @override
  String get walkDone => _m(super.walkDone);
  @override
  String get walkYourMove => _m(super.walkYourMove);
  @override
  String get walkStart => _m(super.walkStart);
  @override
  String get walkResume => _m(super.walkResume);
  @override
  String get lastLessonLine => _m(super.lastLessonLine);
  @override
  String get backToCases => _m(super.backToCases);
  @override
  String get replayLesson => _m(super.replayLesson);
  @override
  String get lessonLeaveAsk => _m(super.lessonLeaveAsk);
  @override
  String get lessonLeave => _m(super.lessonLeave);
  @override
  String get lessonStay => _m(super.lessonStay);
  @override
  String get bookDoorLabel => _m(super.bookDoorLabel);
  @override
  String get bookDoorLine => _m(super.bookDoorLine);
  @override
  String get bookPageTitle => _m(super.bookPageTitle);
  @override
  String get bookCodePrompt => _m(super.bookCodePrompt);
  @override
  String get bookRecentHeading => _m(super.bookRecentHeading);
  @override
  String get bookCodeTypo => _m(super.bookCodeTypo);
  @override
  String get bookCodeUnknown => _m(super.bookCodeUnknown);
  @override
  String get bookCodeNotDigit => _m(super.bookCodeNotDigit);
  @override
  String get bookCodeMenu => _m(super.bookCodeMenu);
  @override
  String get bookBack => _m(super.bookBack);
  @override
  String bookCardLine(int volume, Mode mode, int number) =>
      _m(super.bookCardLine(volume, mode, number));
  @override
  String bookBarLine(int volume, int number) =>
      _m(super.bookBarLine(volume, number));
  @override
  String get bookMarkButton => _m(super.bookMarkButton);
  @override
  String bookFact(BookFact fact) => _m(super.bookFact(fact));
  @override
  String get bookMoreOnSite => _m(super.bookMoreOnSite);
  @override
  String appCodeLine(String code) => _m(super.appCodeLine(code));
  @override
  String get bookNotInBook => _m(super.bookNotInBook);
  @override
  String get bookPlayFromBook => _m(super.bookPlayFromBook);
  @override
  String get bookQuitAsk => _m(super.bookQuitAsk);
  @override
  String get yesButton => _m(super.yesButton);
  @override
  String get noButton => _m(super.noButton);
  @override
  String get filterButton => _m(super.filterButton);
  @override
  String get filterLocation => _m(super.filterLocation);
  @override
  String get filterSize => _m(super.filterSize);
  @override
  String get filterBook => _m(super.filterBook);
  @override
  String get filterEdition => _m(super.filterEdition);
  @override
  String get filterDifficulty => _m(super.filterDifficulty);
  @override
  String get filterClear => _m(super.filterClear);
  @override
  String get filterNoMatch => _m(super.filterNoMatch);
  @override
  String get hideGrids => _m(super.hideGrids);
  @override
  String get filterFromBook => _m(super.filterFromBook);
  @override
  String get filterNotFromBook => _m(super.filterNotFromBook);
  @override
  String get filterAnyBook => _m(super.filterAnyBook);
  @override
  String get recentDoorLabel => _m(super.recentDoorLabel);
  @override
  String get recentDoorLine => _m(super.recentDoorLine);
  @override
  String get recentEmpty => _m(super.recentEmpty);
  @override
  String bookFilterName(int volume, Mode mode) =>
      _m(super.bookFilterName(volume, mode));
  @override
  String recentLine(Mode mode, String place) =>
      _m(super.recentLine(mode, place));
  // ---- names ----
  @override
  String name(NameKind kind, String key, {String? place}) =>
      _m(super.name(kind, key, place: place));
  @override
  String personName(Person person) => person.name;
  @override
  String caseTitle(String caseId, String stored) =>
      _m(super.caseTitle(caseId, stored));

  // ---- a case ----
  @override
  String clue(CaseDef c, Clue clue, Mode mode, [Find? about]) =>
      _m(const WordingEnGb().clue(c, clue, mode, about));
  @override
  List<String> rules(CaseDef c, Mode mode) =>
      const WordingEnGb().rules(c, mode).map(_m).toList();
  @override
  String barredRule(CaseDef c, Barred rule, Mode mode) =>
      _m(const WordingEnGb().barredRule(c, rule, mode));
  @override
  String barredHere(CaseDef c, Barred rule, Mode mode) =>
      _m(const WordingEnGb().barredHere(c, rule, mode));
  @override
  String silentLine(CaseDef c, Mode mode) =>
      _m(const WordingEnGb().silentLine(c, mode));
  @override
  String solvedLine(CaseDef c, List<int> pos, Mode mode) =>
      _m(const WordingEnGb().solvedLine(c, pos, mode));
  @override
  String pieceTitle(CaseDef c, int p, Mode mode) =>
      _m(const WordingEnGb().pieceTitle(c, p, mode));
  @override
  String traitsNote(Iterable<String> traits) =>
      traits.isEmpty ? '' : _m(const WordingEnGb().traitsNote(traits));
  @override
  List<String> howToPlay(Mode mode) =>
      const WordingEnGb().howToPlay(mode).map(_m).toList();
  @override
  String square(CaseDef c, int cell) => const WordingEnGb().square(c, cell);

  // ---- hints ----
  @override
  String step(CaseDef c, LogicStep s, Mode mode, int? lie) =>
      _m(const WordingEnGb().step(c, s, mode, lie));
  @override
  String hintTaken(CaseDef c, int person, Mode mode) =>
      _m(const WordingEnGb().hintTaken(c, person, mode));
  @override
  String hintOneLeft(CaseDef c, int person, Mode mode) =>
      _m(const WordingEnGb().hintOneLeft(c, person, mode));
  @override
  String hintCanStillBe(CaseDef c, int person, Mode mode) =>
      _m(const WordingEnGb().hintCanStillBe(c, person, mode));
  @override
  String hintCount(int have, int need) => _m(super.hintCount(have, need));
  @override
  String hintOnlyLeft(CaseDef c, int person, Mode mode) =>
      _m(const WordingEnGb().hintOnlyLeft(c, person, mode));
  @override
  String hintWrongStatement(CaseDef c, int person, int clue, Mode mode) =>
      _m(const WordingEnGb().hintWrongStatement(c, person, clue, mode));
  @override
  String hintWrongClash(
    CaseDef c,
    int person,
    int other,
    Clash clash,
    Mode mode,
  ) => _m(const WordingEnGb().hintWrongClash(c, person, other, clash, mode));
  @override
  String hintRuledOut(CaseDef c, int person, Mode mode) =>
      _m(const WordingEnGb().hintRuledOut(c, person, mode));
  @override
  String hintOnlyCanBeOn(CaseDef c, List<int> people, int kind, Mode mode) =>
      _m(const WordingEnGb().hintOnlyCanBeOn(c, people, kind, mode));
  @override
  String hintSquareOut(
    CaseDef c,
    int person,
    int cell,
    CellTest test,
    bool holds,
    Mode mode,
  ) =>
      _m(const WordingEnGb().hintSquareOut(c, person, cell, test, holds, mode));
  @override
  String hintOnNotBeside(CaseDef c, int cell, int kind, Mode mode) =>
      _m(const WordingEnGb().hintOnNotBeside(c, cell, kind, mode));

  @override
  String hintOtherArea(CaseDef c, int area, int kind, Mode mode) =>
      _m(const WordingEnGb().hintOtherArea(c, area, kind, mode));

  @override
  String besideSameArea(CaseDef c, int kind, {bool several = false}) =>
      _m(const WordingEnGb().besideSameArea(c, kind, several: several));
  @override
  String hintTakeOff(CaseDef c, int person, Mode mode) =>
      _m(const WordingEnGb().hintTakeOff(c, person, mode));
  @override
  String hintStepOf(int number, int of) => _m(super.hintStepOf(number, of));

  // ---- the glossary ----
  @override
  String termTitle(String id) => _m(super.termTitle(id));
  @override
  String termText(String id, Mode mode) => _m(super.termText(id, mode));
  @override
  String objectSits(String object, {Mode mode = Mode.detective}) =>
      _m(super.objectSits(object, mode: mode));
  @override
  String objectBlocks(
    String object, {
    int squares = 1,
    int? most,
    Mode mode = Mode.detective,
  }) =>
      _m(super.objectBlocks(object, squares: squares, most: most, mode: mode));
  @override
  String objectCovers(
    String object,
    int squares, {
    int? most,
    bool sit = true,
    Mode mode = Mode.detective,
  }) =>
      _m(super.objectCovers(object, squares, most: most, sit: sit, mode: mode));

  // ---- the lessons ----
  @override
  String lessonString(String english, [String? lessonId]) => _m(english);
  @override
  String? lessonWord(String key, String? form, CaseDef c, Mode mode) =>
      const WordingEnGb().lessonWord(key, form, c, mode);

  // ---- screens ----
  @override
  String tierLabel(Tier tier) => _m(super.tierLabel(tier));
  @override
  String modeLabel(Mode mode) => _m(super.modeLabel(mode));
  @override
  String rulesMenuLabel(Mode mode) => _m(super.rulesMenuLabel(mode));
  @override
  List<(String, String)> modeRules(Mode mode) => <(String, String)>[
    for (final (line, about) in const WordingEnGb().modeRules(mode))
      (_m(line), about),
  ];
  @override
  String catsClimbRule() => _m(super.catsClimbRule());
  @override
  String packLine(String place, String size, int people, Mode mode) =>
      _m(const WordingEnGb().packLine(place, size, people, mode));
  @override
  String wrongSquare(CaseDef c, int person, WrongWhy why, Mode mode) =>
      _m(super.wrongSquare(c, person, why, mode));
}
