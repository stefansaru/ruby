/// English: every word of the screens that is not about one case, and the
/// words a lesson's placeholders stand for.
library;

import '../../model.dart';
import '../../story.dart';
import '../../tier.dart';
import '../base.dart';
import '../words.dart';
import 'en_statements.dart';

mixin EnUi on WordingBase, EnCommon {
  @override
  String get appTitle => 'Detective Sudoku';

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

  @override
  String modeLabel(Mode mode) => switch (mode) {
    Mode.detective => 'Detective mode',
    Mode.cat => 'Cat mode',
    Mode.christmas => 'Christmas mode',
  };

  @override
  String packLine(String place, String size, int people, Mode mode) {
    // The silent piece is on the grid and in [people]; it is no cat and
    // no friend.
    final who = switch (mode) {
      Mode.detective => '$people people',
      Mode.cat => '${people - 1} ${people == 2 ? 'cat' : 'cats'}',
      Mode.christmas => '${people - 1} ${people == 2 ? 'friend' : 'friends'}',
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
  String get licensesLabel => 'Licences';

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
  String get noticeBlocked => 'Nobody can stand there.';
  @override
  String get noticeMisfit =>
      'Everyone is placed, but something does not fit yet.';
  @override
  String get noticeSolved => 'This case is solved.';
  @override
  String get noticeNoRandomCase => 'No case could be made. Please try again.';

  /// The last line of the card of someone who is placed on a wrong square
  /// (owner, 2026-12-01), and what is added when every statement of theirs
  /// has its tick all the same (owner's words, "tile" made "square" as
  /// everywhere else).
  @override
  String noticeMisplaced(CaseDef c, int person, Mode mode) =>
      'Incorrectly placed.';
  @override
  String noticeFitsButWrong(CaseDef c, int person, Mode mode) =>
      'Place on a different square that meets these criteria.';

  @override
  String get hintButton => 'Hint';
  @override
  String get restartButton => 'Start again';
  @override
  String get restartAsk => 'Clear the board?';
  @override
  String get restartClear => 'Clear';
  @override
  String get restartCancel => 'Cancel';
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
  String get walkSkip => 'Skip';
  @override
  String get walkNext => 'Next';
  @override
  String get walkDone => 'Done';
  @override
  String get walkYourMove => 'Your move';

  /// The glossary's cards of objects (2026-12-01).
  @override
  String get glossaryLabel => 'Glossary';
  @override
  String get objectsHeading => 'Objects';
  @override
  String objectSits(String object) => 'Someone can be on it.';
  @override
  String objectBlocks(String object) =>
      'It fills its square: nobody can be there.';
  @override
  String objectCovers(
    String object,
    int squares, {
    int? most,
    bool sit = true,
  }) {
    final many = most == null || most == squares
        ? '$squares'
        : '$squares or $most';
    // The owner's wording of 2026-12-01 for the bed, with each object's
    // own name.
    final it = name(NameKind.object, object);
    return 'It covers $many squares.'
        '${sit ? ' If someone is standing on one of the squares, it is '
                  'considered "on" the $it, not "beside" the adjacent $it '
                  'square.' : ''}';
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
    // "the victim" in the detective's story; the thing or the animal by
    // its name in the others.
    final victim = find.named && !christmas && mode != Mode.cat
        ? 'victim'
        : findName(find);
    switch (key) {
      case 'sq':
        return lessonSquareWord(c, form);
      case 'V':
        return 'the $victim';
      case 'TheV':
        return 'The $victim';
      case 'culprit':
        if (christmas) return 'the one who found the ${findName(find)}';
        return mode == Mode.cat
            ? 'the cat that found the ${findName(find)}'
            : 'the murderer';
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
    return person == null ? null : personForm(person, form);
  }
}
