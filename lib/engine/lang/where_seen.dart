/// WHERE A PLAYER READS EACH THING THE GAME SAYS, AND HOW MUCH FITS THERE.
///
/// The context of every entry of the catalogue ([catalogue]), of every
/// kind of name ([NameKind]) and of every line of a lesson, for the review
/// prompts (docs/features/Translation.md, "The review prompts", owner,
/// 2026-12-04): a reviewer, a person or an AI chatbot, cannot judge a
/// word without knowing whether it is a button, a tab or a sentence on a
/// card. Plain data: a screen, a spot on it, and a limit.
///
/// The limits are for the narrowest phone the game supports, 360 dp wide
/// (test/screens/narrow_test.dart draws the hint bar and the walkthrough
/// at 320 and the longest title at 360): a number of characters that fits
/// in the game's fonts, or "wraps freely" for running text. They are
/// measured by eye from the layouts of lib/screens and lib/widgets
/// (2026-12-04), not by a machine: a word at its limit is to be looked at
/// on a phone.
library;

import 'catalogue.dart';
import 'words.dart';

/// Where a player reads a string: [screen] > [spot], and its [limit].
class Where {
  const Where(this.screen, this.spot, {this.chars, this.fit = _wraps});

  /// "Case screen", "Main page", "Three-dots menu".
  final String screen;

  /// "hint strip > text of a hint step".
  final String spot;

  /// The most characters that fit, or null for running text.
  final int? chars;

  /// What happens to more: "wraps freely", "one line, shrinks beyond".
  final String fit;

  /// "Case screen > hint strip > text of a hint step".
  String get place => '$screen > $spot';

  /// "about 16 characters (one line, shrinks beyond)", or "wraps freely".
  String get limit => chars == null ? fit : 'about $chars characters ($fit)';
}

const String _wraps = 'wraps freely';
const String _oneLine = 'one line';
const String _shrinks = 'one line, drawn smaller beyond';
const String _twoLines = 'per line, two lines at most';
const String _tooltip = 'shown on a long press and read aloud; wraps';
const String _spoken = 'never shown: read aloud by a screen reader';
const String _notShown = 'kept in the wording for later';

// ---------------------------------------------------------------------
// The words of the screens, by their getter
// ---------------------------------------------------------------------

/// The context of each word of the screens, under the name of its getter
/// ([screenWords] keys, before any space or comma: "tierLabel easy" is
/// `tierLabel`).
const Map<String, Where> screenWordWhere = <String, Where>{
  'appTitle': Where(
    'Main page',
    'top bar > the name of the game',
    chars: 20,
    fit: _twoLines,
  ),
  'loadingArt': Where(
    'Main page',
    'over the whole page on a first start, while the drawings load',
    chars: 20,
    fit: _twoLines,
  ),
  'christmasTitleBar': Where(
    'Not shown at present',
    _notShown,
    fit: 'none yet',
  ),
  'lessonsLabel': Where(
    'Case list',
    'tab row under the top bar > first tab (the lessons)',
    chars: 12,
    fit: '7 tabs, the row scrolls',
  ),
  'tierLabel': Where(
    'Case list',
    'tab row under the top bar > a level tab ("Very easy" ... "Very hard")',
    chars: 12,
    fit: '7 tabs, the row scrolls',
  ),
  'modeLabel': Where(
    'Main page',
    "a door: its label (also the top bar of that mode's case list)",
    chars: 16,
    fit: _shrinks,
  ),
  'rulesMenuLabel': Where(
    'Three-dots menu',
    'item: opens the card of the rules of a mode',
    chars: 20,
    fit: _oneLine,
  ),
  'modeRules': Where(
    'Main page, the doors',
    'one line per door since 2026-12-10 (doorRule: the first for the '
        'detectives, the water line for the cats, the Frosty line), beside '
        'the head of whom it is about; every line from 2026-12-08, a card '
        'from the three-dots menu before; the other lines are shown nowhere',
  ),
  'catsClimbRule': Where(
    'Case screen',
    'the rule lines behind the lightbulb of a Cats case where a cat may sit '
        'on furniture; also a line of the cat rules card',
  ),
  'packLine': Where(
    'Case list',
    'a row > the grey line under the case title (place, grid size, how '
        'many speak)',
    chars: 40,
    fit: 'one line looks best; wraps',
  ),
  'solvedMark': Where(
    'Case list',
    'a row > the seal of a solved case',
    fit: _spoken,
  ),
  'menuLabel': Where(
    'Every screen',
    'top bar > the three-dots button',
    fit: _tooltip,
  ),
  'headsLabel': Where(
    'Three-dots menu',
    'item: show people as heads',
    chars: 18,
    fit: _oneLine,
  ),
  'lettersLabel': Where(
    'Three-dots menu',
    'item: show people as letters',
    chars: 18,
    fit: _oneLine,
  ),
  'languageLabel': Where(
    'Three-dots menu',
    'item, and the title of the list of languages',
    chars: 18,
    fit: _oneLine,
  ),
  'gridNumbersLabel': Where(
    'Three-dots menu',
    'item: numbers round the grid on or off',
    chars: 18,
    fit: _oneLine,
  ),
  'soundLabel': Where(
    'Three-dots menu',
    'item: sound on or off',
    chars: 18,
    fit: _oneLine,
  ),
  'vibrationLabel': Where(
    'Three-dots menu',
    'item: vibration on or off',
    chars: 18,
    fit: _oneLine,
  ),
  'licensesLabel': Where(
    'Three-dots menu',
    'item: the licences of fonts and code',
    chars: 18,
    fit: _oneLine,
  ),
  'aboutLabel': Where(
    'Three-dots menu',
    'item, and the heading of the About card',
    chars: 18,
    fit: _oneLine,
  ),
  'aboutVersion': Where(
    'About card',
    'the version and build under the name of the game',
    chars: 30,
    fit: _wraps,
  ),
  'aboutStudio': Where('About card', 'the line on the studio that made it'),
  'aboutSprites': Where('About card', 'the line on the sprite pack for sale'),
  'exampleLabel': Where(
    'Glossary and books',
    'the word before an example sentence',
  ),
  'quoteExample': Where(
    'Glossary and books',
    'an example sentence in quote marks',
  ),
  'feedbackLabel': Where(
    'Three-dots menu',
    'item, and the heading of the Rating and feedback page',
    chars: 24,
  ),
  'feedbackAsk': Where(
    'Rating and feedback page',
    "the words above the studio's email address",
  ),
  'feedbackInclude': Where(
    'Rating and feedback page',
    'the heading of the three ticks',
  ),
  'feedbackAppVersion': Where(
    'Rating and feedback page',
    "tick: put the app's version in the email; begins its line there",
    chars: 26,
  ),
  'feedbackPhoneModel': Where(
    'Rating and feedback page',
    "tick: put the phone's model in the email; begins its line there",
    chars: 26,
  ),
  'feedbackLanguage': Where(
    'Rating and feedback page',
    "tick: put the game's language in the email; begins its line there",
    chars: 26,
  ),
  'feedbackWrite': Where(
    'Rating and feedback page',
    'button: opens the email app',
    chars: 24,
    fit: _oneLine,
  ),
  'feedbackSubject': Where(
    'Email app',
    'the subject of the email the page opens',
  ),
  'feedbackCopy': Where(
    'Rating and feedback page',
    'button beside the address: copies it',
    chars: 24,
  ),
  'feedbackCopied': Where(
    'Rating and feedback page',
    'the note at the foot once the address is copied',
  ),
  'feedbackNoEmail': Where(
    'Rating and feedback page',
    'the note at the foot when no email app opened',
  ),
  'rateLabel': Where(
    'Rating and feedback page',
    "button: opens the game's page on the Play Store",
    chars: 24,
    fit: _oneLine,
  ),
  'shareLabel': Where(
    'Three-dots menu',
    "item: opens the phone's share sheet",
    chars: 24,
  ),
  'shareMessage': Where(
    'Share sheet',
    "the sentence shared before the store's link",
  ),
  'licencesThanks': Where('Licences page', 'the thanks at the top'),
  'licencesSearchHint': Where(
    'Licences page',
    'the hint inside the empty search box',
    chars: 26,
    fit: _oneLine,
  ),
  'licencesTitleTick': Where(
    'Licences page',
    'a tick under the search box: search the package names',
    chars: 14,
    fit: 'three ticks share a row at 360 dp; wraps',
  ),
  'licencesContentTick': Where(
    'Licences page',
    'a tick under the search box: search the licence texts',
    chars: 14,
    fit: 'three ticks share a row at 360 dp; wraps',
  ),
  'licencesCaseTick': Where(
    'Licences page',
    'a tick under the search box: tell capitals from small letters',
    chars: 22,
    fit: 'three ticks share a row at 360 dp; wraps',
  ),
  'licencesNothing': Where(
    'Licences page',
    'said in place of the list when nothing matches the search; the '
        'glossary says it too when nothing matches its search (2026-12-09)',
  ),
  'glossarySearchHint': Where(
    'Glossary',
    'the hint inside the empty search box at the top of the glossary',
    chars: 26,
    fit: _oneLine,
  ),
  'caseLine': Where(
    'Case screen',
    'under the top bar when it is tapped: the case number and its level',
    chars: 24,
    fit: _twoLines,
  ),
  'glossaryLabel': Where(
    'Three-dots menu',
    'item, and the top bar of the glossary',
    chars: 18,
    fit: _oneLine,
  ),
  'hintLastButton': Where(
    'Case screen',
    'hint strip > button that jumps to the last step',
    chars: 24,
    fit: 'a text link on its own line under the buttons',
  ),
  'hintPreviousButton': Where(
    'Case screen',
    'hint strip and lesson strip > button one step back',
    chars: 12,
    fit: 'a button beside "Next" at 320 dp',
  ),
  'hintStepOf': Where(
    'Case screen',
    'hint strip > the count of the steps',
    chars: 20,
    fit: 'at the top of the strip, beside the X',
  ),
  'randomLabel': Where(
    'Case list',
    'wooden bar at the bottom > the full-width button with a die',
    chars: 26,
    fit: _oneLine,
  ),
  'randomMaking': Where(
    'Case list',
    'bottom button while a case is being made (also on the solved card)',
    chars: 22,
    fit: 'one line, beside "Cancel"',
  ),
  'randomMakingLong': Where(
    'Case list',
    'bottom button while a very hard case is being made',
    chars: 44,
    fit: 'two lines, beside "Cancel"',
  ),
  'randomCancel': Where(
    'Case list',
    'small text button beside the bottom button while a case is made',
    chars: 10,
    fit: _oneLine,
  ),
  'randomAnother': Where(
    'Case screen',
    'solved card > full-width button under a case made on request',
    chars: 26,
    fit: _oneLine,
  ),
  'noticeBlocked': Where(
    'Case screen',
    'notice card under the grid, after a tap on a blocked square',
  ),
  'noticeNoCat': Where(
    'Case screen',
    'notice card under the grid, after a tap on a blocked square of a Cats '
        'case',
  ),
  'catsWaterRule': Where(
    'Case screen',
    'the rule line of a Cats case with water; the notice after a tap on '
        'the water; a line of the cat rules card',
  ),
  'catsWaterFloatRule': Where(
    'Case screen',
    'the rule line of a Cats case whose water holds a boat or a raft a cat '
        'may sit on, in place of the water line',
  ),
  'noticeMisfit': Where(
    'Case screen',
    'notice card under the grid, when everyone is placed but wrong',
  ),
  'noticeSolved': Where('Case screen', 'notice card under the grid'),
  'noticeNoRandomCase': Where(
    'Case list',
    'message at the bottom of the screen (snack bar)',
  ),
  'hintButton': Where(
    'Case screen',
    'top bar > the lightbulb button',
    fit: _tooltip,
  ),
  'restartButton': Where(
    'Case screen',
    'top bar > the start-again button',
    fit: _tooltip,
  ),
  'undoButton': Where('Case screen', 'top bar > the undo arrow', fit: _tooltip),
  'xModeButton': Where(
    'Case screen',
    'top bar > the X button (a pencil drawing an X), left of the undo arrow',
    fit: _tooltip,
  ),
  'closeButton': Where(
    'Case screen',
    'hint strip and lesson strip > the X',
    fit: _tooltip,
  ),
  'zoomResetButton': Where(
    'Case screen',
    'button over a zoomed grid',
    fit: _tooltip,
  ),
  'moreButton': Where(
    'Case screen',
    "a person's card > the lightbulb that shows one more statement",
    fit: _tooltip,
  ),
  'fitsMark': Where(
    'Case screen',
    'a statement > its green tick',
    fit: _spoken,
  ),
  'doesNotFitMark': Where(
    'Case screen',
    'a statement > its red cross',
    fit: _spoken,
  ),
  'caseSolved': Where(
    'Case screen',
    'solved card > the stamp at its top',
    chars: 14,
    fit: _shrinks,
  ),
  'nextCase': Where(
    'Case screen',
    'solved card > full-width button',
    chars: 26,
    fit: _oneLine,
  ),
  'nextLesson': Where(
    'Lesson',
    'solved card > full-width button',
    chars: 26,
    fit: _oneLine,
  ),
  'backToList': Where('Not shown at present', _notShown, fit: 'none yet'),
  'walkNext': Where(
    'Lesson',
    'walkthrough strip under the top bar > button to the next step (also '
        'in the hint strip)',
    chars: 12,
    fit: 'a button beside "Previous" and the X at 320 dp',
  ),
  'walkDone': Where(
    'Lesson',
    'walkthrough strip > button on the last step',
    chars: 12,
    fit: 'a button beside "Previous" and the X at 320 dp',
  ),
  'walkYourMove': Where(
    'Lesson',
    'walkthrough strip > label where "Next" stands while the player must '
        'move',
    chars: 12,
    fit: 'a button beside "Previous" and the X at 320 dp',
  ),
  'walkStart': Where(
    'Lesson',
    'full-width button under a lesson whose walkthrough is closed',
    chars: 26,
    fit: _oneLine,
  ),
  'walkResume': Where(
    'Lesson',
    'full-width button under a lesson whose walkthrough was closed midway',
    chars: 26,
    fit: _oneLine,
  ),
  'lastLessonLine': Where(
    'Lesson',
    'solved card of the last lesson > a bold line above the button',
  ),
  'backToCases': Where(
    'Lesson',
    'solved card of the last lesson > full-width button',
    chars: 26,
    fit: _oneLine,
  ),
  'replayLesson': Where(
    'Lesson',
    'full-width button under a lesson whose walkthrough ran to its end',
    chars: 26,
    fit: _oneLine,
  ),
  'lessonLeaveAsk': Where(
    'Lesson',
    'question in a small dialog when the player goes back',
  ),
  'lessonLeave': Where(
    'Lesson',
    'leave dialog > button',
    chars: 12,
    fit: _oneLine,
  ),
  'lessonStay': Where(
    'Lesson',
    'leave dialog > button',
    chars: 12,
    fit: _oneLine,
  ),
  // The Book door and its codes (APP-UX-035, 2026-12-09).
  'bookDoorLabel': Where(
    'Main page',
    'the fourth door, last: its name on the wooden bar',
    chars: 14,
    fit: _shrinks,
  ),
  'bookDoorLine': Where(
    'Main page',
    'the Book door > the line under its pictures',
  ),
  'bookPageTitle': Where(
    'Book page',
    'the title in the top bar',
    chars: 22,
    fit: _shrinks,
  ),
  'bookCodePrompt': Where(
    'Book page',
    'the line above the box the code is typed in',
  ),
  'bookRecentHeading': Where(
    'Book page',
    'heading over the last three book cases opened',
    chars: 24,
    fit: _oneLine,
  ),
  'bookCodeTypo': Where(
    'Book page',
    'the line under the box when six digits are near a code',
  ),
  'bookCodeUnknown': Where(
    'Book page',
    'the line under the box when six digits are no code the game knows',
  ),
  'bookCodeNotDigit': Where(
    'Book page',
    'the line under the box when a character is not a digit',
  ),
  'bookCodeMenu': Where(
    'Three-dots menu',
    'an entry, beside a small picture',
    chars: 18,
    fit: _oneLine,
  ),
  'bookBack': Where(
    'Case screen',
    'solved card of a book case > full-width button',
    chars: 26,
    fit: _oneLine,
  ),
  'bookCardLine': Where(
    'Book page',
    'a card of a book case, under its title: volume, story and case',
    chars: 34,
    fit: _shrinks,
  ),
  'bookBarLine': Where(
    'Case screen',
    'the line under the bar when a book case opens or its top is tapped',
    chars: 30,
    fit: _oneLine,
  ),
  // The book icon on a case of a printed book (TODO 285; APP-UX-036).
  'bookMarkButton': Where(
    'Case screen',
    "the small book icon on the bar's drawn top > its tooltip and its name "
        'for a screen reader',
    chars: 24,
    fit: _oneLine,
  ),
  'bookFact': Where(
    'Case screen',
    'the card the book icon opens > its two tables: a heading ("Book", '
        '"App") or a row label at the left of a value ("Title", "Volume", '
        '"Edition", "Case", "App code", "Mode", "Difficulty")',
    chars: 14,
    fit: _shrinks,
  ),
  'bookMoreOnSite': Where(
    'Case screen',
    'the card the book icon opens > the line under the tables, over the '
        'address of the website',
  ),
  // The menu's "Book code" during a case (2026-12-11; APP-UX-039).
  'appCodeLine': Where(
    'Case screen, Book page, case lists',
    'the card of the book icon and of "Book code" > under the title; a book '
        'card; the line under the bar; a row of a level list',
    chars: 30,
    fit: _shrinks,
  ),
  'bookNotInBook': Where(
    'Case screen',
    'the card "Book code" in the menu opens on a case of no printed book > '
        'its sentence',
  ),
  'bookPlayFromBook': Where(
    'Case screen',
    'the card of the book icon and of "Book code" > full-width button',
    chars: 34,
    fit: _shrinks,
  ),
  'bookQuitAsk': Where(
    'Case screen',
    'question in a small dialog when "Play a grid from a book" would leave '
        'the case',
  ),
  'yesButton': Where(
    'Case screen',
    'the answers of a small question > a button',
    chars: 10,
    fit: _oneLine,
  ),
  'noButton': Where(
    'Case screen',
    'the answers of a small question > a button',
    chars: 10,
    fit: _oneLine,
  ),
  // The lists' filter, "Hide grids" and the Recent door (2026-12-12).
  'filterButton': Where(
    'Case list',
    'the filter icon on the top bar (tooltip) and the heading of its sheet',
    chars: 16,
    fit: _oneLine,
  ),
  'filterLocation': Where(
    'Case list',
    'the filter sheet > the heading over a row of chips (Location)',
    chars: 22,
    fit: _oneLine,
  ),
  'filterSize': Where(
    'Case list',
    'the filter sheet > the heading over a row of chips (Size)',
    chars: 22,
    fit: _oneLine,
  ),
  'filterBook': Where(
    'Case list',
    'the filter sheet > the heading over a row of chips (Book)',
    chars: 22,
    fit: _oneLine,
  ),
  'filterEdition': Where(
    'Case list',
    'the filter sheet > the heading over a row of chips (Edition)',
    chars: 22,
    fit: _oneLine,
  ),
  'filterDifficulty': Where(
    'Case list',
    'the filter sheet > the heading over a row of chips (Difficulty)',
    chars: 22,
    fit: _oneLine,
  ),
  'filterClear': Where(
    'Case list',
    'the filter sheet > a button; also under a list the filter left empty',
    chars: 14,
    fit: _oneLine,
  ),
  'filterNoMatch': Where(
    'Case list',
    'the line in a list the filter left empty',
  ),
  'hideGrids': Where(
    'Case list',
    'the filter sheet > a switch: no board picture in the rows',
    chars: 26,
    fit: _oneLine,
  ),
  'filterFromBook': Where(
    'Case list',
    'the filter sheet > a chip of the Book field: printed cases only',
    chars: 22,
    fit: _oneLine,
  ),
  'filterNotFromBook': Where(
    'Case list',
    'the filter sheet > a chip of the Book field: cases not printed',
    chars: 22,
    fit: _oneLine,
  ),
  'filterAnyBook': Where(
    'Case list',
    'the filter sheet > a chip of the Book field: every case (default)',
    chars: 22,
    fit: _oneLine,
  ),
  'recentDoorLabel': Where(
    'Main page',
    'the first door: its name on the wooden bar',
    chars: 14,
    fit: _shrinks,
  ),
  'recentDoorLine': Where(
    'Main page',
    'the Recent door > the line under its name',
  ),
  'recentEmpty': Where(
    'Recent page',
    'the line shown before any case was played',
  ),
  'bookFilterName': Where(
    'Book page',
    'the filter sheet > a chip of the Book row: volume and story',
    chars: 28,
    fit: _shrinks,
  ),
  'recentLine': Where(
    'Recent page',
    'a row > the line under its name: mode and place',
    chars: 34,
    fit: _shrinks,
  ),
  'objectsHeading': Where(
    'Glossary',
    'heading above the cards of the objects',
    chars: 20,
    fit: _oneLine,
  ),
  'hintCount': Where(
    'Case screen',
    "grid > during a hint's counting step, on the tag of the area it counts",
    chars: 8,
    fit: 'one line beside the area name, on the grid',
  ),
  'rulesHeading': Where(
    'Case screen',
    'small capital heading above the rule lines of a case',
    chars: 24,
    fit: _oneLine,
  ),
  'statementsHeading': Where(
    'Case screen',
    "small capital heading above the people's cards, under the rules",
    chars: 24,
    fit: _oneLine,
  ),
  'objectSits': Where(
    'Glossary',
    'card of an object (also opened from the grid) > its line',
  ),
  'objectBlocks': Where(
    'Glossary',
    'card of an object (also opened from the grid) > its line',
  ),
  'objectCovers': Where(
    'Glossary',
    'card of a long object one can be on > the line on its size',
  ),
};

/// The getter a key of [screenWords] is under: "tierLabel easy" and
/// "packLine 2, cat" are `tierLabel` and `packLine`.
String screenWordGetter(String key) => key.split(RegExp('[ ,]')).first;

// ---------------------------------------------------------------------
// The other groups of the catalogue
// ---------------------------------------------------------------------

const Where _statement = Where(
  'Case screen',
  "a person's card > their statement (one line of the checklist); also "
      'under a picture of the glossary and quoted in hints',
);

const Where _hint = Where(
  'Case screen',
  'hint strip under the top bar > text of a hint step (the grid shows the '
      'squares it speaks of)',
);

const Where _wrongHint = Where(
  'Case screen',
  'hint strip > explanation of a piece on a wrong square, step by step',
);

/// The lines of a case, by the start of their kind.
const Map<String, Where> _caseWhere = <String, Where>{
  'the card of the silent one': Where(
    'Case screen',
    'the card of the hidden or lost thing > its line',
  ),
  'the solved line': Where(
    'Case screen',
    'solved card > the line that names who it was',
  ),
  'the name on the card of the silent one': Where(
    'Case screen',
    'the card of the hidden or lost thing > its name, on top',
    chars: 22,
    fit: 'one line, with the square after it',
  ),
  'on a wrong square': Where(
    'Case screen',
    "a person's card > red line under the statements when the piece "
        'stands on a wrong square',
  ),
  'the rules of a case': Where(
    'Case screen',
    'rules card above the statements, one rule a line',
  ),
  // GEN-071 (2026-12-05): not drawn yet (TODO 243); where it will be.
  "an area's card": Where(
    'Case screen',
    "an area's card, under its name (to come: TODO 243)",
  ),
  'what someone wears': Where(
    'Case screen',
    "a person's card > after the name, on top",
    chars: 20,
    fit: 'one line, with the name and the square',
  ),
  'how to play': Where(
    'Printed book',
    'the "How to play" page (the books are not for sale yet)',
  ),
};

const Where _glossaryTitle = Where(
  'Glossary',
  'a card > its title (also the word a statement links to)',
  chars: 22,
  fit: _oneLine,
);

const Where _glossaryText = Where('Glossary', 'a card > its explanation');

const Where _lessonWord = Where(
  'Lesson',
  'a word the game puts into a lesson line in place of a {bracket}',
);

/// Where the player reads [s], or null when nothing here says so (a
/// test fails on that: every entry of the catalogue has its place).
Where? whereOf(Saying s) {
  switch (s.group) {
    case 'statement':
      return _statement;
    case 'hint':
      return s.kind.startsWith('a wrong placement') ? _wrongHint : _hint;
    case 'case':
      for (final e in _caseWhere.entries) {
        if (s.kind.startsWith(e.key)) return e.value;
      }
      return null;
    case 'screen':
      return screenWordWhere[screenWordGetter(s.kind)];
    case 'glossary':
      return s.form == 'title' ? _glossaryTitle : _glossaryText;
    case 'lesson':
      return _lessonWord;
    case 'book':
      return bookWhere[screenWordGetter(s.kind)];
  }
  return null;
}

/// Where a page of the printed books shows each of their own words
/// ([bookSayings]; APP-L10N-004, 2026-12-08), by the member's name. A page
/// is A4 or US Letter; the books are not for sale yet.
const Map<String, Where> bookWhere = <String, Where>{
  'bookLine': Where(
    'Printed book',
    'a heading, a line under one, a tip, or a line of the shop pictures',
  ),
  'bookModeLine': Where(
    'Printed book',
    'the title page and the "How to play" page',
  ),
  'bookCase': Where(
    'Printed book',
    "the head of a case's pages and of its solution",
    chars: 20,
    fit: _oneLine,
  ),
  'bookChapter': Where(
    'Printed book',
    "a chapter's first page, over its name",
    chars: 20,
    fit: _oneLine,
  ),
  'bookPage': Where(
    'Printed book',
    "a chapter's page > a line of its list of cases, first column",
    chars: 12,
    fit: 'one narrow column',
  ),
  'bookPageAfter': Where(
    'Printed book',
    'under a grid > after "What the words mean" and after "Solution"',
  ),
  'bookCast': Where(
    'Printed book',
    'the line under a case\'s head ("VERY EASY · 4×4 · 3 people")',
  ),
  'bookSquares': Where(
    'Printed book',
    "a chapter's page of objects > small line under an object",
    chars: 16,
    fit: 'one line under a small picture',
  ),
  'bookTitleCounts': Where('Printed book', 'the title page, under the grid'),
  'bookAsk': Where(
    'Printed book',
    'under the grid of a case: the question the answer is written after',
    chars: 34,
    fit: 'one line, with a dotted line after it',
  ),
  'bookVolume': Where('Printed book', "the title page > the book's name"),
  'bookEdition': Where(
    'Case screen',
    'the card the book icon opens > its title line (no book prints it yet)',
  ),
  'bookLanguage': Where('Printed book', "the title page > the book's name"),
  'bookLevel': Where(
    'Printed book',
    'the contents > a level in brackets after a chapter: "(very easy, easy)"',
  ),
  'bookPromoCover': Where('Shop picture', 'the line at the foot of the cover'),
  'bookPromoPages': Where('Shop picture', 'a line of "What you get"'),
  'bookPromoCases': Where('Shop picture', 'a line of "What you get"'),
  'bookFromTo': Where('Shop picture', 'the title of the picture of levels'),
};

// ---------------------------------------------------------------------
// Names, case titles and lesson lines
// ---------------------------------------------------------------------

/// Where a name of a [NameKind] stands on its own (in a sentence it
/// wraps with the sentence).
const Map<NameKind, Where> nameWhere = <NameKind, Where>{
  NameKind.object: Where(
    'Case screen',
    'inside statements and hints; the title of its card in the glossary '
        '(the grid shows its picture, not its name)',
    chars: 22,
    fit: 'as a card title; wraps in sentences',
  ),
  NameKind.area: Where(
    'Case screen',
    'grid > a tab on the wall of the area, in small letters; also in '
        'statements',
    chars: 12,
    fit: 'on a small area a long name is squeezed, then cut with …',
  ),
  NameKind.place: Where(
    'Case list',
    'a row > the grey line under the title ("Museum · 6×6 · 5 people")',
    chars: 16,
    fit: 'with the size and count on one line',
  ),
  NameKind.grid: Where(
    'Case screen',
    'a label above each grid when a case has two',
    chars: 20,
    fit: _oneLine,
  ),
  NameKind.trait: Where(
    'Case screen',
    "a person's card > after the name, and in statements",
    chars: 10,
    fit: 'with the name on one line',
  ),
  NameKind.find: Where(
    'Case screen',
    'what a case is about: the card of the thing, statements, the solved '
        'line',
  ),
  NameKind.lost: Where(
    'Case screen',
    'what a Christmas case is about: the card of the thing, statements, '
        'the solved line',
  ),
  NameKind.opening: Where(
    'Case screen',
    'inside statements ("in front of a door") and the glossary',
  ),
};

/// Where a line of a lesson is read; [what] is `LessonLine.what`: "title",
/// "teaches", "step 3 title", "step 3 text".
Where lessonLineWhere(String what) {
  if (what == 'title') {
    return const Where(
      'Case list',
      'Tutorial tab > a row > the lesson title; and the top bar of the lesson',
      chars: 20,
      fit: _twoLines,
    );
  }
  if (what == 'teaches') {
    return const Where(
      'Case list',
      'Tutorial tab > a row > the grey line under the lesson title',
      // Two lines of about 30 (owner, 2026-12-04: the en-US review held
      // lesson 2's 57 characters to a guessed 40; "Keep, fix the limit").
      chars: 60,
      fit: 'two lines',
    );
  }
  if (what.endsWith('title')) {
    return const Where(
      'Lesson',
      'walkthrough strip under the top bar > the bold title of a step',
      chars: 30,
      fit: 'one line looks best; wraps',
    );
  }
  return const Where(
    'Lesson',
    'walkthrough strip under the top bar > the text of a step (the grid '
        'lights what it speaks of)',
  );
}
