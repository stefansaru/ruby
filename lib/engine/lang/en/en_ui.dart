/// English: every word of the screens that is not about one case, and the
/// words a lesson's placeholders stand for.
library;

import '../../model.dart';
import '../../objects.dart';
import '../../story.dart';
import '../../tier.dart';
import '../base.dart';
import '../words.dart';
import 'en_statements.dart';

mixin EnUi on WordingBase, EnCommon {
  /// A working name (owner, 2026-12-02; the store and trademark check of
  /// TODO 49 still runs before release). "Detective Sudoku" until then.
  @override
  String get appTitle => 'Ruby Detective Sudoku';

  /// Over the main page while the drawings load (owner, 2026-12-13).
  @override
  String get loadingArt => 'Loading…';

  /// The title of the case list in Christmas mode.
  @override
  String get christmasTitleBar => 'Christmas cases';

  /// The name of the tab that holds the lessons.
  @override
  String get lessonsLabel => 'Tutorial';

  /// What a tier is called on its tab. The easiest tier was "Tutorial"
  /// until 2026-11-26, when the lessons took that name; its id is
  /// unchanged, so the packs and the saved ticks are too.
  @override
  String tierLabel(Tier tier) => switch (tier) {
    Tier.tutorial => 'Very easy',
    Tier.huge => 'Very hard',
    _ => capital(tier.name),
  };

  /// The three doors of the main page (owner, 2026-12-02: "Detective /
  /// Cats / Christmas"); until then "Detective mode", "Cat mode" and
  /// "Christmas mode" on the menu's switch.
  @override
  String modeLabel(Mode mode) => switch (mode) {
    Mode.detective => 'Detective',
    Mode.cat => 'Cats',
    Mode.christmas => 'Christmas',
  };

  /// The menu's rules entries and their cards (owner, 2026-12-05, problem
  /// 87, approved; APP-UX-028).
  @override
  String rulesMenuLabel(Mode mode) => switch (mode) {
    Mode.detective => 'Detective rules',
    Mode.cat => 'Cat rules',
    Mode.christmas => 'Christmas rules',
  };

  @override
  // "Never two ..." (owner, 2026-12-06 (review walkthrough)): a grid may
  // have an empty column; until then "One person in each row and column."
  List<(String, String)> modeRules(Mode mode) => switch (mode) {
    Mode.detective => <(String, String)>[
      ('Never two people in one row or one column.', 'person'),
      ('Nobody stands on furniture that fills a square.', 'person'),
      // Owner, 2026-12-07 (problems 109 and 110); "The thief was the only
      // person in an area with the ruby." until then.
      // Owner, 2026-12-08: one pattern in every mode, "The only ... in the
      // same area as ... found it." (ChatGPT's wording, owner's ruling).
      ('The only person in the same area as the ruby found it.', 'thing'),
      // On all three doors (owner, 2026-12-09, R18): a case of any mode
      // may have its own rule (lessons 12 and 13).
      (caseRuleLine, 'person'),
    ],
    Mode.cat => <(String, String)>[
      ('Never two cats in one row or one column.', 'cat'),
      (catsClimbRule(), 'cat'),
      (catsWaterRule, 'cat'),
      ('The only cat in the same area as the mouse found it.', 'mouse'),
      (caseRuleLine, 'cat'),
    ],
    Mode.christmas => <(String, String)>[
      ('Never two characters in one row or one column.', 'friend'),
      ('Reindeer stay out of houses, shops, halls and vehicles.', 'reindeer'),
      ('Frosty never goes indoors or into vehicles.', 'frosty'),
      (
        'The only character in the same area as the lost thing found it.',
        'thing',
      ),
      // Owner, 2026-12-08: a case's own rule (who is kept out of which
      // area, GEN-071) is told with the case, not here.
      (caseRuleLine, 'friend'),
    ],
  };

  /// The last rule on every door (owner, 2026-12-09, R18: "shown above
  /// the statements", where a case's rules stand in portrait and in
  /// landscape; "Each case may add its own rule, shown under the grid.",
  /// on the Christmas door only, until then).
  static const String caseRuleLine =
      'Each case may add its own rule, shown above the statements.';

  /// The lines of an object's card, in one story (owner, 2026-12-05,
  /// "This mode only", approved; GEN-078). "Cats can sit on it." and "No
  /// cat can be here." follow the approved pattern for the objects the
  /// owner's copy did not name.
  @override
  String objectUse(ObjectUse use, Mode mode, String object) {
    final who = mode == Mode.christmas ? 'Characters' : 'People';
    // "on them" for a plural name (the gameplay audit of 2026-12-12, C-13:
    // "mail sacks: People can stand on it."; "be on" since the owner's
    // answers of the same day).
    final it = _them(object);
    return switch (use) {
      ObjectUse.inside1 => '$who can be inside $it.',
      ObjectUse.inside2 => '$who can be inside $it, in the front or the back.',
      ObjectUse.inside3 =>
        '$who can be inside $it, in the front, the middle or the back.',
      ObjectUse.tractorSeat => '$who can only be on the seat at the back.',
      ObjectUse.getIn => '$who can be in $it.',
      // "can be on it", not "stand" (owner, 2026-12-12, the gameplay audit A-06).
      ObjectUse.standOn => '$who can be on $it.',
      ObjectUse.nobody => 'Nobody was there.',
      // A kind a cat is in says so (owner, 2026-12-08, the walkthrough of
      // the open decisions: "Cats can be in it." for the cardboard box, the
      // basket, the tree, the cat bed..., [enInKinds]; "Cats can sit on top
      // of it." until then).
      ObjectUse.catsOnTop =>
        enInKinds.contains(object)
            ? 'Cats can be in $it.'
            : 'Cats can sit on top of $it.',
      ObjectUse.catsOn =>
        enInKinds.contains(object)
            ? 'Cats can be in $it.'
            : 'Cats can sit on $it.',
      ObjectUse.noCat => 'No cat can be here.',
      // Owner, 2026-12-12, input/8 (GEN-101). Proposed English.
      ObjectUse.catsWater => "Cats don't get in: it holds water.",
      ObjectUse.reindeerFrosty => "Reindeer and Frosty can't be here.",
    };
  }

  /// Whether the object [object] (its name in the game) has a plural
  /// name in English: "the steps", "the mail bags" ([enPlurals]).
  bool _plural(String object) =>
      enPlurals.contains(object) ||
      enPlurals.contains(name(NameKind.object, object));

  /// "them" for an object with a plural name ([_plural]), else "it".
  String _them(String object) => _plural(object) ? 'them' : 'it';

  /// Approved by the owner on 2026-12-05 (GEN-073).
  @override
  String catsClimbRule() =>
      'Cats can also sit on tables, shelves and other furniture.';

  @override
  String packLine(String place, String size, int people, Mode mode) {
    // The silent piece is on the grid and in [people]; it is no cat, no
    // character, and not one of the people who speak (2026-12-02).
    final who = switch (mode) {
      Mode.detective => '${people - 1} ${people == 2 ? 'person' : 'people'}',
      Mode.cat => '${people - 1} ${people == 2 ? 'cat' : 'cats'}',
      Mode.christmas =>
        '${people - 1} ${people == 2 ? 'character' : 'characters'}',
    };
    return '${name(NameKind.place, place)}  ·  $size  ·  $who';
  }

  @override
  String get solvedMark => 'Solved';

  /// The three-dots menu (2026-12-01).
  @override
  String get menuLabel => 'Menu';
  @override
  String get headsLabel => 'Heads';
  @override
  String get lettersLabel => 'Letters';
  @override
  String get languageLabel => 'Language';
  @override
  String get gridNumbersLabel => 'Grid numbers';
  @override
  String get soundLabel => 'Sound';
  @override
  String get vibrationLabel => 'Vibration';
  @override
  String get licensesLabel => 'Licences';

  /// The About card (owner, 2026-12-05, approved copy; APP-UX-023).
  @override
  String get aboutLabel => 'About';
  @override
  String aboutVersion(String version, String build) =>
      'Version $version (build $build)';
  @override
  String get aboutStudio =>
      'Jini Solutions is a small independent app studio in Bucharest, '
      'Romania.';

  @override
  String get aboutSprites =>
      'All the sprites used by the app are available for sale.';

  @override
  String get exampleLabel => 'Example:';

  /// Rating, feedback and sharing (owner, 2026-12-19, on the testers'
  /// report; APP-UX-083, APP-UX-084). The share sentence is the owner's,
  /// approved 2026-12-19; the rest proposed.
  @override
  String get feedbackLabel => 'Rating and feedback';
  @override
  String get feedbackAsk =>
      'Did you find a problem? Do you have a suggestion or feedback for us? '
      'Please send us an email at:';
  @override
  String get feedbackInclude => 'Include in the email:';
  @override
  String get feedbackAppVersion => 'App version';
  @override
  String get feedbackPhoneModel => 'Phone model';
  @override
  String get feedbackLanguage => 'Language used';
  @override
  String get feedbackWrite => 'Write an email';
  @override
  String get feedbackSubject => 'Ruby Detective Sudoku feedback';
  @override
  String get feedbackCopy => 'Copy the address';
  @override
  String get feedbackCopied => 'Address copied.';
  @override
  String get feedbackNoEmail =>
      'No email app opened. You can copy the address above.';
  @override
  String get rateLabel => 'Rate the game';
  @override
  String get shareLabel => 'Share the game';
  @override
  String get shareMessage =>
      'Ruby Detective Sudoku, a logic puzzle with a small mystery inside.';

  /// The licences page (owner, 2026-12-05, approved copy; APP-UX-024).
  @override
  String get licencesThanks =>
      'This game stands on the shoulders of open-source software. We thank '
      'everyone who builds and maintains it.';
  @override
  String get licencesSearchHint => 'Search licences';
  @override
  String get glossarySearchHint => 'Search the glossary';
  @override
  String get licencesTitleTick => 'Title';
  @override
  String get licencesContentTick => 'Content';
  @override
  String get licencesCaseTick => 'Case sensitive';
  @override
  String get licencesNothing => 'Nothing found.';

  /// Where the title was (owner, 2026-12-05: "Case 12 · Easy").
  @override
  String caseLine(int? number, Tier tier) =>
      number == null ? tierLabel(tier) : 'Case $number · ${tierLabel(tier)}';

  /// The button under every list of cases, and what it says while a case
  /// is being made. A very hard one can take minutes, so that wait says so.
  @override
  String get randomLabel => 'Generate a random case';
  @override
  String get randomMaking => 'Making a case…';
  @override
  String get randomMakingLong => 'Making a case… this can take a few minutes';
  @override
  String get randomCancel => 'Cancel';
  @override
  String get randomAnother => 'Generate another';

  /// Short notices of the case screen.
  @override
  // "Nobody was there." on the tap and the card alike, in the statements'
  // past tense (owner, 2026-12-15: "What about 'nobody was there'?");
  // "Nobody can stand there." until then.
  String get noticeBlocked => 'Nobody was there.';
  // A tap on a blocked square of a Cats case (owner, 2026-12-05,
  // problem 97: "instead of 'Nobody can stand there' perhaps we should
  // say something like 'No cats are there'"). Approved (owner, 2026-12-05, problem 97).
  @override
  String get noticeNoCat => 'No cat can go there.';
  // The water rule of a Cats case (GEN-070), also what a tap on the
  // water says (owner, 2026-12-05, problem 97, "Say the rule").
  @override
  String get catsWaterRule => "Cats don't go in the water.";

  /// With a boat, a raft or a canoe a cat may sit on (owner, 2026-12-09,
  /// R16; GEN-070; the canoe approved that afternoon: "the canoe wording is
  /// fine").
  @override
  String catsWaterFloatRule(List<CatFloat> floats) {
    final where = orList(<String>[
      for (final f in floats)
        switch (f) {
          CatFloat.boat => 'in a boat',
          CatFloat.raft => 'on a raft',
          CatFloat.canoe => 'in a canoe',
        },
    ], 'or');
    return "Cats don't go in the water, but they can sit $where.";
  }

  // The word the rule line links to the case's water (problem 111).
  @override
  String get catsWaterWord => 'water';
  // The words the float line links to the floats' cards (TODO 313).
  @override
  String catsFloatWord(CatFloat f) => switch (f) {
    CatFloat.boat => 'boat',
    CatFloat.raft => 'raft',
    CatFloat.canoe => 'canoe',
  };
  @override
  String get noticeMisfit =>
      'Everyone is placed, but something does not fit yet.';
  @override
  String get noticeSolved => 'This case is solved.';
  @override
  String get noticeNoRandomCase => 'No case could be made. Please try again.';

  @override
  String get hintButton => 'Hint';
  @override
  String get restartButton => 'Start again';
  @override
  String get undoButton => 'Undo';
  @override
  String get xModeButton => 'X mode';
  @override
  String get closeButton => 'Close';
  @override
  String get zoomResetButton => 'Show the whole grid';
  @override
  String get moreButton => 'One more statement';
  @override
  String get fitsMark => 'Fits';
  @override
  String get doesNotFitMark => 'Does not fit';
  @override
  String get caseSolved => 'Case solved';
  @override
  String get nextCase => 'Next case';
  @override
  String get nextLesson => 'Next lesson';
  @override
  String get backToList => 'Back to the list';

  @override
  String get walkStart => 'Start tutorial';
  @override
  String get walkResume => 'Resume tutorial';
  @override
  String get lastLessonLine => 'That was the last lesson.';
  @override
  String get backToCases => 'Back to the cases';
  @override
  String get replayLesson => 'Replay the lesson';
  @override
  String get walkNext => 'Next';
  @override
  String get walkDone => 'Done';
  @override
  String get walkYourMove => 'Your turn';
  @override
  String get lessonLeaveAsk =>
      'Leave the lesson? You will start it again from the beginning.';
  @override
  String get lessonLeave => 'Leave';
  @override
  String get lessonStay => 'Stay';

  // Book codes (docs/features/BookCodes.md; APP-UX-035, 2026-12-09).
  // English approved by the owner; this language an agent draft,
  // checked by ChatGPT (output/translation/ai/book_codes_copy_chatgpt.md).
  @override
  String get bookDoorLabel => 'Book';
  @override
  String get bookDoorLine => 'Play a case from the printed books.';
  @override
  String get bookPageTitle => 'Cases from the books';
  @override
  String get bookCodePrompt =>
      'Type the 6-digit code in the case heading in the book.';
  @override
  String get bookRecentHeading => 'Opened before';
  @override
  String get bookCodeTypo =>
      'There might be a typo in that code. Check each digit.';
  @override
  String get bookCodeUnknown =>
      "The game doesn't recognise this book code. Check the code or update "
      'the game.';
  @override
  String get bookCodeNotDigit => 'A book code has only digits.';
  @override
  String get bookCodeMenu => 'Book code';
  @override
  String get bookBack => 'Back';

  // The book icon on a case of a printed book (owner, 2026-12-09, TODO 285;
  // APP-UX-036). PROPOSED COPY: awaits the owner's approval. The owner's
  // words: "this level is available in the book ... volume/edition/case ...
  // Find out more on our website".
  @override
  String get bookMarkButton => 'In the printed book';
  // The card's two tables (owner, 2026-12-13); PROPOSED COPY but the
  // headings and labels the owner named, and "Find out more on our
  // website", which are the owner's words.
  @override
  String bookFact(BookFact fact) => switch (fact) {
    BookFact.book => 'Book',
    BookFact.title => 'Title',
    BookFact.volume => 'Volume',
    BookFact.edition => 'Edition',
    BookFact.caseNumber => 'Case',
    BookFact.appCode => 'App code',
    BookFact.app => 'App',
    BookFact.mode => 'Mode',
    BookFact.difficulty => 'Difficulty',
  };
  @override
  String get bookMoreOnSite => 'Find out more on our website.';

  // The menu's "Book code" during a case (owner, 2026-12-11; APP-UX-039).
  // "Play a grid from a book" is the owner's; the rest PROPOSED COPY.
  @override
  String get bookNotInBook => 'This case is not in a printed book.';
  @override
  String get bookPlayFromBook => 'Play a grid from a book';
  @override
  String get bookQuitAsk => 'Quit the current case?';
  @override
  String get yesButton => 'Yes';
  @override
  String get noButton => 'No';

  // The lists' filter, "Hide grids" and the Recent door (2026-12-12;
  // APP-UX-040 to APP-UX-042). PROPOSED COPY.
  @override
  String get filterButton => 'Filter';
  @override
  String get filterLocation => 'Location';
  @override
  String get filterSize => 'Size';
  @override
  String get filterBook => 'Book';
  @override
  String get filterEdition => 'Edition';
  @override
  String get filterDifficulty => 'Difficulty';
  @override
  String get filterClear => 'Clear';
  @override
  String get filterNoMatch => 'No case matches this filter.';
  @override
  String get hideGrids => 'Hide grids';
  @override
  String get filterFromBook => 'From the book';
  @override
  String get filterNotFromBook => 'Not from the book';
  @override
  String get filterAnyBook => 'Any';
  @override
  String get recentDoorLabel => 'Recent';
  @override
  String get recentDoorLine => 'The cases you played last, in every mode.';
  @override
  String get recentEmpty => 'No case played yet.';

  /// The glossary's cards of objects (2026-12-01).
  @override
  String get glossaryLabel => 'Glossary';
  @override
  String get objectsHeading => 'Objects';

  // The owner's headings (2026-12-11, batch 10, item 157, mockup
  // output/scratch/more37/rules_group.png).
  @override
  String get rulesHeading => 'Case rules';
  @override
  String get statementsHeading => 'Statements';
  @override
  String objectSits(String object, {Mode mode = Mode.detective}) =>
      // The cats' card (owner, 2026-12-04, "Approve all"): "in" for the
      // kinds a cat is in (GEN-070, [enInKinds]).
      // A person is in a vehicle (owner, 2026-12-09, R08: "Someone can be
      // in it.", as the statements say "in the car"); a cat keeps "on".
      mode == Mode.cat
      ? 'A cat can be ${enInKinds.contains(object) ? 'in' : 'on'} '
            '${_them(object)}.'
      : 'Someone can be '
            '${enInKinds.contains(object) || vehicleKinds.contains(object) ? 'in' : 'on'} '
            '${_them(object)}.';
  @override
  String objectBlocks(
    String object, {
    int squares = 1,
    int? most,
    Mode mode = Mode.detective,
  }) {
    // One sentence, the size in it (owner, 2026-12-04, problem 76). "They
    // fill their square" for a plural name (the gameplay audit of
    // 2026-12-12, C-18: "reeds: It fills its square").
    final many = _plural(object);
    final its = many ? 'their' : 'its';
    final fills = most != null && most != squares
        ? 'all $its squares ($squares or $most)'
        : switch (squares) {
            1 => '$its square',
            2 => 'both $its squares',
            _ => 'all $squares of $its squares',
          };
    final nobody = mode == Mode.cat ? 'no cat' : 'nobody';
    return '${many ? 'They fill' : 'It fills'} $fills: $nobody can be there.';
  }

  @override
  String objectCovers(
    String object,
    int squares, {
    int? most,
    bool sit = true,
    Mode mode = Mode.detective,
  }) {
    final many = most == null || most == squares
        ? '$squares'
        : '$squares or $most';
    final it = name(NameKind.object, object);
    // "They cover", "beside them" for a plural name (the gameplay audit of
    // 2026-12-12, C-12: the steps).
    final plural = _plural(object);
    final covers = plural ? 'They cover' : 'It covers';
    // People are in a vehicle, not on it: its card says only its size
    // (GEN-078; the lines of `objectUseLines` say where they sit).
    if (!sit || (mode != Mode.cat && vehicleKinds.contains(object))) {
      return '$covers $many squares.';
    }
    if (mode == Mode.cat) {
      // The owner's wording for the cats (2026-12-04, "Approve all").
      final on = enInKinds.contains(object) ? 'in' : 'on';
      final other = squares == 2 && (most == null || most == 2)
          ? 'other square'
          : 'other squares';
      // "the reeds' other square": the possessive of a plural name
      // (owner, 2026-12-06 (review walkthrough); "the reeds's" until then).
      final its = plural ? "$it'" : "$it's";
      return '$covers $many squares. If a cat is on one of the squares, it '
          'is "$on" the $it, not "beside" the $its $other.';
    }
    // The owner's wording of 2026-12-01 for the bed, with each object's
    // own name; "in" the bathtub (owner, 2026-12-07, problem 118). Shorter
    // since 2026-12-09 (owner, R41; "If someone is standing on one of the
    // squares, it is considered "on" the bed, not "beside" the adjacent
    // bed square." until then).
    final on = enInKinds.contains(object) ? 'in' : 'on';
    return '$covers $many squares. Someone $on one of '
        '${plural ? 'their' : 'its'} squares is "$on" the $it, not "beside" '
        '${plural ? 'them' : 'it'}.';
  }

  // ---- lessons ------------------------------------------------------

  /// The lessons are written in English: the source is the text.
  @override
  String lessonString(String english, [String? lessonId]) => english;

  @override
  Iterable<String> get lessonSources => const <String>[];

  /// English has no forms: `{V}` and `{V:anything}` read the same.
  @override
  String? lessonWord(String key, String? form, CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    final christmas = c.lost != null;
    // The thing or the animal by its name: "the ruby", "the mouse".
    final silent = findName(find);
    switch (key) {
      case 'sq':
        return lessonSquareWord(c, form);
      case 'V':
        return 'the $silent';
      case 'TheV':
        return 'The $silent';
      case 'culprit':
        // Who the case looks for (the key keeps its name): "the one who
        // found the ruby" since 2026-12-07 (owner, problems 109 and 110),
        // "the thief" from 2026-12-02, "the murderer" until then.
        return mode == Mode.cat && !christmas
            ? 'the cat that found the ${findName(find)}'
            : 'the one who found the ${findName(find)}';
      case 'one':
        return one(c, mode);
      case 'ones':
        return ones(c, mode);
      case 'Ones':
        return capital(ones(c, mode));
      case 'man':
        return man(c, mode);
      case 'men':
        return man(c, mode, plural: true);
      case 'Men':
        return capital(man(c, mode, plural: true));
      case 'women':
        return woman(c, mode, plural: true);
    }
    final person = lessonPersonOf(c, key);
    if (person == null) return null;
    // "lift her off", "lift him off", "lift it off" for the silent piece
    // (owner, 2026-12-03: "lift her/him off", not "lift them off").
    if (form == 'him') {
      if (person.isSilent) return 'it';
      return person.gender == Gender.male ? 'him' : 'her';
    }
    return personForm(person, form);
  }
}
