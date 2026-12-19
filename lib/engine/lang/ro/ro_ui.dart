/// Romanian: every word of the screens that is not about one case, and
/// the words a lesson's placeholders stand for.
///
/// The player is addressed as "tu".
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

import '../../model.dart';
import '../../objects.dart';
import '../../story.dart';
import '../../tier.dart';
import '../base.dart';
import '../words.dart';
import 'ro_lessons.dart';
import 'ro_names.dart';
import 'ro_statements.dart';

/// The forms of a lesson's `{one}`, `{ones}` and `{Ones}` in the three
/// stories: people (feminine "persoană"), the cats (feminine "pisică";
/// "animal" until 2026-12-03, when the tutorial audit found it where the
/// English says "cat") and the characters at Christmas (neuter
/// "personaj"; owner, 2026-12-08: personaj; prieten until then). The key
/// is what follows the colon in the placeholder; the empty key is the
/// bare word.
const Map<String, (String people, String cats, String characters)> _one =
    <String, (String, String, String)>{
  '': ('persoană', 'pisică', 'personaj'),
  'o': ('o persoană', 'o pisică', 'un personaj'),
  'osingura': ('o singură persoană', 'o singură pisică', 'un singur personaj'),
  'acea': ('acea persoană', 'acea pisică', 'acel personaj'),
  'urm': ('următoarea persoană', 'următoarea pisică', 'următorul personaj'),
  'singura': ('singura persoană', 'singura pisică', 'singurul personaj'),
  // After "nu": "Acolo nu poate fi nicio pisică." (2026-12-03.)
  'nicio': ('nicio persoană', 'nicio pisică', 'niciun personaj'),
  'alta': ('alta', 'alta', 'altul'),
  // Whom a statement counts by "he": "{man}" is the bare word.
  'barbat': ('bărbat', 'motan', 'băiat'),
  'barbatul': ('bărbatul', 'motanul', 'băiatul'),
};

const Map<String, (String people, String cats, String characters)> _ones =
    <String, (String, String, String)>{
  '': ('persoane', 'pisici', 'personaje'),
  'le': ('persoanele', 'pisicile', 'personajele'),
  'celelalte': ('celelalte persoane', 'celelalte pisici', 'celelalte personaje'),
  'unele': ('unele persoane', 'unele pisici', 'unele personaje'),
  'barbatii': ('bărbații', 'motanii', 'băieții'),
  // "{men}" and "{women}": "bărbați și femei"; "motani și pisici" of the
  // cats (owner, 2026-12-03: softer than "masculi și femele", which they
  // were from 2026-12-01); "băieți și fete" at Christmas (owner,
  // 2026-12-01). "pisici femele" where only the females count: owner,
  // 2026-12-06 (review walkthrough).
  'barbati': ('bărbați', 'motani', 'băieți'),
  'femei': ('femei', 'pisici femele', 'fete'),
};

mixin RoUi on WordingBase, RoNames, RoCommon {
  /// The working name, kept as it is (owner, 2026-12-02; TODO 49).
  @override
  String get appTitle => 'Ruby Detective Sudoku';

  /// Over the main page while the drawings load (owner, 2026-12-13).
  @override
  String get loadingArt => 'Se încarcă…';

  @override
  String get christmasTitleBar => 'Cazuri de Crăciun';

  @override
  String get lessonsLabel => 'Lecții';

  @override
  String tierLabel(Tier tier) => switch (tier) {
    Tier.tutorial => 'Foarte ușor',
    Tier.easy => 'Ușor',
    Tier.normal => 'Mediu',
    Tier.hard => 'Greu',
    Tier.expert => 'Expert',
    Tier.huge => 'Foarte greu',
  };

  @override
  String modeLabel(Mode mode) => switch (mode) {
    // The three doors of the main page (owner, 2026-12-02).
    Mode.detective => 'Detectiv',
    Mode.cat => 'Pisici',
    Mode.christmas => 'Crăciun',
  };

  /// The menu's rules entries (owner, 2026-12-05, approved; APP-UX-028).
  @override
  String rulesMenuLabel(Mode mode) => switch (mode) {
    Mode.detective => 'Reguli: detectiv',
    Mode.cat => 'Reguli: pisici',
    Mode.christmas => 'Reguli: Crăciun',
  };

  /// The rules cards (APP-UX-028). The climbing rule, the water and the
  /// reindeer lines are the case's own; the others are an agent draft of
  /// the approved English (2026-12-05; TODO 142).
  @override
  List<(String, String)> modeRules(Mode mode) => switch (mode) {
    Mode.detective => <(String, String)>[
      // owner, 2026-12-06 (review walkthrough): never two, as a grid may have an empty column.
      ('Niciodată două persoane pe același rând sau pe aceeași coloană.', 'person'),
      // ChatGPT + Gemini review, 2026-12-06: "ocupă toată căsuța" and
      // "din aceeași zonă" (was "umple o căsuță", "dintr-o zonă").
      ('Nimeni nu stă pe mobila care ocupă toată căsuța.', 'person'),
      // Owner, 2026-12-07 (problems 109 and 110; "Hoțul era singura
      // persoană din aceeași zonă cu rubinul." until then). Agent draft,
      // TODO 142.
      (
        // Owner, 2026-12-08: one pattern in every mode, as the cats' and
        // Christmas lines already said.
        'Singura persoană din aceeași zonă cu rubinul l-a găsit.',
        'thing',
      ),
      (caseRuleLine, 'person'),
    ],
    Mode.cat => <(String, String)>[
      // owner, 2026-12-06 (review walkthrough): never two, as a grid may have an empty column.
      ('Niciodată două pisici pe același rând sau pe aceeași coloană.', 'cat'),
      (catsClimbRule(), 'cat'),
      (catsWaterRule, 'cat'),
      // ChatGPT + Gemini review, 2026-12-06.
      ('Singura pisică din aceeași zonă cu șoricelul l-a găsit.', 'mouse'),
      (caseRuleLine, 'cat'),
    ],
    Mode.christmas => <(String, String)>[
      // owner, 2026-12-06 (review walkthrough): never two, as a grid may have an empty column.
      ('Niciodată două personaje pe același rând sau pe aceeași coloană.', 'friend'),
      ('Renii nu intră în case, magazine, săli sau vehicule.', 'reindeer'),
      // owner, 2026-12-06 (review walkthrough): "în clădiri" (was "înăuntru").
      ('Frosty nu intră niciodată în clădiri sau în vehicule.', 'frosty'),
      // ChatGPT + Gemini review, 2026-12-06.
      ('Singurul personaj din aceeași zonă cu lucrul pierdut l-a găsit.', 'thing'),
      (caseRuleLine, 'friend'),
    ],
  };

  /// The English "Each case may add its own rule, shown above the
  /// statements." on all three doors (owner, 2026-12-09, R18; "...,
  /// scrisă sub grilă.", Christmas only, until then). Agent draft (TODO
  /// 142).
  static const String caseRuleLine =
      'Fiecare caz poate avea și o regulă a lui, scrisă deasupra '
      'afirmațiilor.';

  /// The lines of an object's card, in one story (GEN-078). The owner's
  /// approved Romanian of 2026-12-05 for the car, the cats and the
  /// reindeer; the others an agent draft in the same pattern (TODO 142).
  /// "în ea" for a feminine noun ("mașină"), "în el" for the others.
  @override
  String objectUse(ObjectUse use, Mode mode, String object) {
    final who = mode == Mode.christmas ? 'Personajele' : 'Oamenii';
    final it = roObjects[object]?.it ?? 'el';
    // "pe ea" on a sledge ([roOnVehicles]; owner, 2026-12-07, problem 119).
    final inIt = roOnVehicles.contains(object) ? 'pe' : 'în';
    return switch (use) {
      ObjectUse.inside1 => '$who pot fi $inIt $it.',
      ObjectUse.inside2 => '$who pot fi $inIt $it, în față sau în spate.',
      ObjectUse.inside3 =>
        '$who pot fi $inIt $it, în față, la mijloc sau în spate.',
      ObjectUse.tractorSeat => '$who pot sta doar pe scaunul din spate.',
      ObjectUse.getIn => '$who pot fi în $it.',
      ObjectUse.standOn => '$who pot sta pe $it.',
      ObjectUse.nobody => 'Nu era nimeni acolo.',
      // A kind a cat is in: "Pisicile pot fi în el." (the English "Cats can
      // be in it.", owner, 2026-12-08); "Pisicile pot sta deasupra." until
      // then.
      ObjectUse.catsOnTop => roInKinds.contains(object)
          ? 'Pisicile pot fi în $it.'
          : 'Pisicile pot sta deasupra.',
      // "în el" for the kinds a cat is in, the apple tree among them, as
      // its statements say "în măr" ([roInKinds]; ChatGPT review + agent,
      // 2026-12-07; "pe el" until then).
      // "pot fi în" since 2026-12-08, as the English "can be in it".
      ObjectUse.catsOn => roInKinds.contains(object)
          ? 'Pisicile pot fi în $it.'
          : 'Pisicile pot sta pe $it.',
      ObjectUse.noCat => 'Nicio pisică nu poate fi aici.',
      // Owner, 2026-12-12, input/8 (GEN-101). Agent draft (TODO 142).
      ObjectUse.catsWater => 'Pisicile nu intră: conține apă.',
      ObjectUse.reindeerFrosty => 'Renii și Frosty nu pot fi aici.',
    };
  }

  /// Approved by the owner on 2026-12-05 (GEN-073). "altă mobilă" (was
  /// "alte mobile"): ChatGPT + Gemini review, 2026-12-06.
  @override
  String catsClimbRule() =>
      'Pisicile pot sta și pe mese, rafturi și altă mobilă.';

  /// "5 persoane" for the detective ("personaje" until the owner, 2026-12-06
  /// (review walkthrough), after Gemini); "4 pisici" and "4 personaje" in
  /// the other stories (owner, 2026-12-01; "prieteni" until the owner,
  /// 2026-12-08). [people] counts the silent piece too, which is a mouse
  /// or a thing among the cats and a thing at Christmas: no cat and no
  /// character, so those two say one fewer.
  @override
  String packLine(String place, String size, int people, Mode mode) =>
      '${name(NameKind.place, place)}  ·  $size  ·  '
      '${switch (mode) {
        Mode.detective =>
          counted(people - 1, 'persoană', 'persoane', bold: false),
        Mode.cat => counted(people - 1, 'pisică', 'pisici', bold: false),
        Mode.christmas => counted(people - 1, 'personaj', 'personaje', bold: false),
      }}';

  @override
  String get solvedMark => 'Rezolvat';

  @override
  String get menuLabel => 'Meniu';
  @override
  String get headsLabel => 'Portrete';
  @override
  String get lettersLabel => 'Litere';
  @override
  String get languageLabel => 'Limbă';
  @override
  // owner, 2026-12-06 (review walkthrough): the numbers are round the grid.
  String get gridNumbersLabel => 'Numere pe margini';
  @override
  String get soundLabel => 'Sunet';
  @override
  String get vibrationLabel => 'Vibrații';
  @override
  String get licensesLabel => 'Licențe';

  /// The About card and the licences page (2026-12-05, agent drafts of the
  /// owner's English; APP-UX-023, APP-UX-024).
  @override
  String get aboutLabel => 'Despre';
  @override
  String aboutVersion(String version, String build) =>
      'Versiunea $version (compilarea $build)';
  @override
  String get aboutStudio =>
      'Jini Solutions este un mic studio independent de aplicații din '
      'București, România.';

  @override
  String get aboutSprites =>
      'Toate sprite-urile folosite de aplicație sunt de vânzare.';

  @override
  String get exampleLabel => 'Exemplu:';

  @override
  String quoteExample(String sentence) => '„$sentence”';

  /// Rating, feedback and sharing (2026-12-19, agent drafts; APP-UX-083,
  /// APP-UX-084).
  @override
  String get feedbackLabel => 'Evaluare și feedback';
  @override
  String get feedbackAsk =>
      'Ai găsit o problemă? Ai o sugestie sau o părere pentru noi? '
      'Trimite-ne un e-mail la:';
  @override
  String get feedbackInclude => 'Include în e-mail:';
  @override
  String get feedbackAppVersion => 'Versiunea aplicației';
  @override
  String get feedbackPhoneModel => 'Modelul telefonului';
  @override
  String get feedbackLanguage => 'Limba folosită';
  @override
  String get feedbackWrite => 'Scrie un e-mail';
  @override
  String get feedbackSubject => 'Părere despre Ruby Detective Sudoku';
  @override
  String get feedbackCopy => 'Copiază adresa';
  @override
  String get feedbackCopied => 'Adresă copiată.';
  @override
  String get feedbackNoEmail =>
      'Nu s-a deschis nicio aplicație de e-mail. Poți copia adresa de mai '
      'sus.';
  @override
  String get rateLabel => 'Evaluează jocul';
  @override
  String get shareLabel => 'Distribuie jocul';
  @override
  String get shareMessage =>
      'Ruby Detective Sudoku, un joc de logică cu un mic mister înăuntru.';
  @override
  // ChatGPT review + agent, 2026-12-06.
  String get licencesThanks =>
      'Jocul folosește programe cu sursă deschisă. Le mulțumim tuturor '
      'celor care le dezvoltă și le întrețin.';
  @override
  String get licencesSearchHint => 'Caută în licențe';
  @override
  String get glossarySearchHint => 'Caută în glosar';
  @override
  String get licencesTitleTick => 'Titlu';
  @override
  String get licencesContentTick => 'Conținut';
  @override
  // What the tick does (owner, 2026-12-08, row 5; "Majuscule și minuscule"
  // from 2026-12-06 until then).
  String get licencesCaseTick => 'Ține cont de majuscule';
  @override
  String get licencesNothing => 'Nu s-a găsit nimic.';
  @override
  String caseLine(int? number, Tier tier) =>
      number == null ? tierLabel(tier) : 'Cazul $number · ${tierLabel(tier)}';

  @override
  // owner, 2026-12-06 (review walkthrough).
  String get randomLabel => 'Creează un caz aleatoriu';
  @override
  String get randomMaking => 'Se creează un caz…';
  @override
  String get randomMakingLong => 'Se creează un caz… poate dura câteva minute';
  @override
  String get randomCancel => 'Renunță';
  @override
  String get randomAnother => 'Creează alt caz';

  @override
  String get noticeBlocked => 'Nu era nimeni acolo.';
  // A tap on a blocked square of a Cats case (owner, 2026-12-05,
  // problem 97: "instead of 'Nobody can stand there' perhaps we should
  // say something like 'No cats are there'"). Approved (owner, 2026-12-05, problem 97).
  @override
  String get noticeNoCat => 'Nicio pisică nu poate sta acolo.';
  // The water rule of a Cats case (GEN-070), also what a tap on the
  // water says (owner, 2026-12-05, problem 97, "Say the rule").
  @override
  String get catsWaterRule => 'Pisicile nu intră în apă.';

  /// A boat, a raft or a canoe on the water (owner, 2026-12-09, R16; the
  /// canoe that afternoon). Agent draft.
  @override
  String catsWaterFloatRule(List<CatFloat> floats) {
    final where = orList(<String>[
      for (final f in floats)
        switch (f) {
          CatFloat.boat => 'într-o barcă',
          CatFloat.raft => 'pe o plută',
          CatFloat.canoe => 'într-o canoe',
        },
    ], 'sau');
    return 'Pisicile nu intră în apă, dar pot sta $where.';
  }
  // The word the rule line links to the case's water (problem 111).
  @override
  String get catsWaterWord => 'apă';
  // The words the float line links to the floats' cards (TODO 313).
  @override
  String catsFloatWord(CatFloat f) => switch (f) {
    CatFloat.boat => 'barcă',
    CatFloat.raft => 'plută',
    CatFloat.canoe => 'canoe',
  };
  @override
  // ChatGPT review + agent, 2026-12-06 (was "Toți au un loc").
  String get noticeMisfit => 'Toți sunt pe grilă, dar ceva încă nu se potrivește.';
  @override
  String get noticeSolved => 'Acest caz este rezolvat.';
  @override
  String get noticeNoRandomCase =>
      'Nu s-a putut crea niciun caz. Te rog, încearcă din nou.';

  @override
  String get hintButton => 'Indiciu';
  @override
  String get restartButton => 'Ia-o de la capăt';
  @override
  String get undoButton => 'Anulează';
  @override
  String get xModeButton => 'Modul X';
  @override
  String get closeButton => 'Închide';
  @override
  String get zoomResetButton => 'Arată toată grila';
  @override
  String get moreButton => 'Încă o afirmație';
  @override
  String get fitsMark => 'Se potrivește';
  @override
  String get doesNotFitMark => 'Nu se potrivește';
  @override
  String get caseSolved => 'Caz rezolvat';
  @override
  String get nextCase => 'Cazul următor';
  @override
  String get nextLesson => 'Lecția următoare';
  @override
  String get backToList => 'Înapoi la listă';

  @override
  String get walkStart => 'Începe tutorialul';
  @override
  String get walkResume => 'Continuă tutorialul';
  @override
  String get lastLessonLine => 'Aceasta a fost ultima lecție.';
  @override
  String get backToCases => 'Înapoi la cazuri';
  @override
  String get replayLesson => 'Reia lecția';
  @override
  String get walkNext => 'Înainte';
  @override
  String get walkDone => 'Gata';
  @override
  String get walkYourMove => 'Acum tu';
  @override
  String get lessonLeaveAsk => 'Ieși din lecție? O vei lua de la capăt.';
  @override
  String get lessonLeave => 'Ieși';
  @override
  String get lessonStay => 'Rămâi';

  // Book codes (docs/features/BookCodes.md; APP-UX-035, 2026-12-09).
  // English approved by the owner; this language an agent draft,
  // checked by ChatGPT (output/translation/ai/book_codes_copy_chatgpt.md).
  @override
  String get bookDoorLabel => 'Carte';
  @override
  String get bookDoorLine => 'Rezolvă un caz din cărțile tipărite.';
  @override
  String get bookPageTitle => 'Cazuri din cărți';
  @override
  String get bookCodePrompt =>
      'Introdu codul de 6 cifre tipărit lângă titlul cazului din carte.';
  @override
  String get bookRecentHeading => 'Deschise recent';
  @override
  String get bookCodeTypo =>
      'E posibil să fi tastat greșit codul. Verifică fiecare cifră.';
  @override
  String get bookCodeUnknown =>
      'Jocul nu recunoaște acest cod de carte. Verifică codul sau '
      'actualizează jocul.';
  @override
  String get bookCodeNotDigit => 'Un cod de carte are doar cifre.';
  @override
  String get bookCodeMenu => 'Cod de carte';
  @override
  String get bookBack => 'Înapoi';

  // The book icon on a case of a printed book (TODO 285; APP-UX-036).
  // Agent draft of PROPOSED English, read by nobody (TODO 142).
  @override
  String get bookMarkButton => 'În cartea tipărită';
  // The card's two tables (owner, 2026-12-13): agent draft, read by
  // nobody fluent.
  @override
  String bookFact(BookFact fact) => switch (fact) {
    BookFact.book => 'Carte',
    BookFact.title => 'Titlu',
    BookFact.volume => 'Volum',
    BookFact.edition => 'Ediție',
    BookFact.caseNumber => 'Caz',
    BookFact.appCode => 'Cod pentru aplicație',
    BookFact.app => 'Aplicație',
    BookFact.mode => 'Mod',
    BookFact.difficulty => 'Dificultate',
  };
  @override
  String get bookMoreOnSite => 'Află mai multe pe site-ul nostru.';

  // The menu's "Book code" during a case (owner, 2026-12-11; APP-UX-039).
  // Agent draft, 2026-12-11, read by nobody (TODO 142).
  @override
  String get bookNotInBook => 'Acest caz nu se află în nicio carte tipărită.';
  @override
  String get bookPlayFromBook => 'Joacă o grilă dintr-o carte';
  @override
  String get bookQuitAsk => 'Ieși din cazul curent?';
  @override
  String get yesButton => 'Da';
  @override
  String get noButton => 'Nu';

  // The lists' filter, "Hide grids" and the Recent door (2026-12-12;
  // APP-UX-040 to APP-UX-042). PROPOSED COPY.
  @override
  String get filterButton => 'Filtrează';
  @override
  String get filterLocation => 'Loc';
  @override
  String get filterSize => 'Mărime';
  @override
  String get filterBook => 'Carte';
  @override
  String get filterEdition => 'Ediție';
  @override
  String get filterDifficulty => 'Dificultate';
  @override
  String get filterClear => 'Șterge';
  @override
  String get filterNoMatch => 'Niciun caz nu se potrivește acestui filtru.';
  @override
  String get hideGrids => 'Ascunde grilele';
  // The Book field's chips (2026-12-13): an agent draft, read by nobody.
  @override
  String get filterFromBook => 'Din carte';
  @override
  String get filterNotFromBook => 'Nu din carte';
  @override
  String get filterAnyBook => 'Toate';
  @override
  String get recentDoorLabel => 'Recente';
  @override
  String get recentDoorLine => 'Ultimele cazuri jucate, în toate modurile.';
  @override
  String get recentEmpty => 'Niciun caz jucat încă.';

  @override
  String get glossaryLabel => 'Glosar';
  @override
  String get objectsHeading => 'Obiecte';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it.
  @override
  String get rulesHeading => 'Regulile cazului';
  @override
  String get statementsHeading => 'Afirmații';

  /// "el" or "ea" for the object with the English name [object]: a neuter
  /// noun is "el" in the singular. Null for an object the table lacks.
  String? _it(String object) {
    final n = roObjects[object];
    return n?.it;
  }

  @override
  String objectSits(String object, {Mode mode = Mode.detective}) {
    final it = _it(object);
    if (mode == Mode.cat) {
      // The cats' card (owner, 2026-12-04, "Approve all"): "în" for the
      // kinds a cat is in ([roInKinds]). Agent draft (TODO 142).
      final on = roInKinds.contains(object) ? 'în' : 'pe';
      return it == null
          ? 'O pisică poate sta $on acest obiect.'
          : 'O pisică poate sta $on $it.';
    }
    // "în ea" for the bathtub, the one kind of [roInKinds] a person can be
    // in (owner, 2026-12-07, problem 118; ChatGPT review + agent,
    // 2026-12-07: the card said "pe ea" while the statements said "în cadă").
    // "Se poate sta în el." for a vehicle (owner, 2026-12-09, R08), but
    // the sledges one sits on ([roOnVehicles]).
    final on =
        roInKinds.contains(object) ||
            (vehicleKinds.contains(object) && !roOnVehicles.contains(object))
        ? 'în'
        : 'pe';
    return it == null
        ? '${on == 'în' ? 'În' : 'Pe'} acest obiect se poate sta.'
        : 'Se poate sta $on $it.';
  }

  @override
  String objectBlocks(
    String object, {
    int squares = 1,
    int? most,
    Mode mode = Mode.detective,
  }) {
    // One sentence, the size in it (owner, 2026-12-04, problem 76).
    final fills = most != null && most != squares
        ? 'toate căsuțele sale ($squares sau $most)'
        : switch (squares) {
            1 => 'toată căsuța',
            2 => 'ambele căsuțe',
            // An object covers at most 3 squares: never "20 de".
            _ => 'toate cele $squares căsuțe',
          };
    final nobody = mode == Mode.cat ? 'nicio pisică' : 'nimeni';
    return 'Ocupă $fills: $nobody nu poate sta acolo.';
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
        : '$squares sau $most';
    final other = squares == 2 && (most == null || most == 2)
        ? 'cealaltă căsuță a lui'
        : 'celelalte căsuțe ale lui';
    // People are in a vehicle, not on it: its card says only its size
    // (GEN-078; the lines of `objectUseLines` say where they sit).
    if (!sit || (mode != Mode.cat && vehicleKinds.contains(object))) return 'Acoperă $many căsuțe.';
    if (mode == Mode.cat) {
      // The owner's cat wording (2026-12-04, "Approve all"). Agent draft.
      // ChatGPT + Gemini review, 2026-12-06: „pe” obiect, not „pe ea”;
      // "a lui" agrees with "obiect", so it holds for every gender.
      final prep = roInKinds.contains(object) ? 'în' : 'pe';
      return 'Acoperă $many căsuțe. Dacă o pisică este pe una dintre căsuțe, '
          'este „$prep” obiect, nu „lângă” $other.';
    }
    // The meaning of the owner's English of 2026-12-01: on one of the
    // squares is "on" the object, not "beside" the square next to it.
    // ChatGPT + Gemini review, 2026-12-06 (was „pe ea”, „căsuța vecină”).
    // „în” the bathtub (owner, 2026-12-07, problem 118; ChatGPT review +
    // agent, 2026-12-07: it said „pe” obiect), as the English "in".
    // Shorter since 2026-12-09 (owner, R41: "Someone on one of its squares
    // is "on" the bed, not "beside" it.").
    final prep = roInKinds.contains(object) ? 'în' : 'pe';
    return 'Acoperă $many căsuțe. Cine este pe una dintre căsuțele sale este '
        '„$prep” obiect, nu „lângă” el.';
  }

  /// What reads as in English on purpose: the working title, and names
  /// that are the same word in Romanian.
  @override
  Set<String> get sameAsEnglish => const <String>{
    // The game's name is English in every language (owner, 2026-12-02).
    'Ruby Detective Sudoku',
    'Expert',
    'Bar',
    'Bistro',
    'Canal',
    'Pub',
    'Restaurant',
    'Hotel',
    'Festival',
    'Paris',
    'Cairo',
    'India',
    'server',
    'tractor',
    'cactus',
    'dune',
    'canoe',
  };

  /// ă after a, â after ă, î after i, ș after s, ț after t.
  @override
  Map<String, String> get sortLetters => const <String, String>{
    'ă': 'a~',
    'â': 'a~~',
    'î': 'i~',
    'ș': 's~',
    'ş': 's~',
    'ț': 't~',
    'ţ': 't~',
  };

  // ---- lessons ------------------------------------------------------

  @override
  String lessonString(String english, [String? lessonId]) =>
      lessonEntry(roLessons, english, lessonId) ?? english;

  @override
  Iterable<String> get lessonSources => roLessons.keys;

  /// The genitive of a name: "lui Ben", "Corei", "Beei", "lui Moș
  /// Crăciun", "Doamnei Crăciun". A woman's name that ends in "a" is
  /// declined; any other name takes "lui" in front.
  String ofName(Person p) {
    final n = personName(p);
    // Mrs Claus: the first word is declined (owner, 2026-12-03); "Doamna
    // Crăciun": owner, 2026-12-06 (review walkthrough).
    if (n == 'Doamna Crăciun') return 'Doamnei Crăciun';
    if (p.gender == Gender.male || !n.endsWith('a') || n.length < 3) {
      return 'lui $n';
    }
    final stem = n.substring(0, n.length - 1);
    // "Bea", "Andreea": "Beei", "Andreei" (tutorial audit, 2026-12-03:
    // "a lui Bea" stood out among "Annei", "Corei"; until then left
    // alone).
    // "Monica", "Olga": "Monicăi", "Olgăi".
    if (stem.endsWith('c') || stem.endsWith('g')) return '$stemăi';
    return '${stem}ei';
  }

  @override
  String personForm(Person person, String? form) {
    final male = person.gender == Gender.male;
    final n = personName(person);
    return switch (form) {
      null => n,
      // "cartonașul lui Ben", "cartonașul Corei".
      'gen' => ofName(person),
      // After an imperative in "-e": "Pune-l pe Ben", "Pune-o pe Cora".
      'lpe' => '-${male ? 'l' : 'o'} pe $n',
      // Before a verb: "ca să îl ridici", "ca să o ridici".
      'il' => male ? 'îl' : 'o',
      'singur' => male ? 'singur' : 'singură',
      _ => '{?$form}',
    };
  }

  /// The forms of the lesson placeholders (the part after the colon):
  ///
  /// - a person: `{A}` the name; `{A:gen}` "lui Ben" / "Corei";
  ///   `{A:lpe}` "-l pe Ben" / "-o pe Cora" (glued to an imperative);
  ///   `{A:il}` "îl" / "o"; `{A:singur}` "singur" / "singură";
  /// - `{V}` "rubinul", "șoricelul", "steaua"; `{V:gen}` "rubinului";
  /// - `{culprit}` agrees with who it is; `{culprit:cine}` does not say
  ///   (the goal of a case is told before the answer is known);
  /// - `{one}`, `{ones}`, `{Ones}`: see [_one] and [_ones].
  @override
  String? lessonWord(String key, String? form, CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    final xmas = christmas(c);
    final cat = cats(c, mode);
    String pick((String, String, String) forms) =>
        xmas ? forms.$3 : (cat ? forms.$2 : forms.$1);
    // The thing or the animal by its name: "rubinul", "șoricelul".
    final silent = thingOf(find);
    switch (key) {
      case 'sq':
        return lessonSquareWord(c, form);
      case 'V':
        return switch (form) {
          null => silent.noun.def,
          'gen' => silent.gen,
          _ => null,
        };
      case 'TheV':
        return form == null ? capital(silent.noun.def) : null;
      case 'culprit':
        if (form != null && form != 'cine') return null;
        // Who it is, when the sentence may say: null before the answer.
        final solution = c.solution;
        final who = form == null && solution != null
            ? c.people[c.answerIn(solution)].gender
            : null;
        final female = who == Gender.female;
        if (cat) {
          // A tomcat is a "motan"; "pisica care" (tutorial audit,
          // 2026-12-03: "pisica ce" until then).
          return who == Gender.male
              ? 'motanul care a găsit ${silent.noun.def}'
              : 'pisica care a găsit ${silent.noun.def}';
        }
        // "the one who found the ruby" (owner, 2026-12-07, problems 109
        // and 110; "hoțul" from 2026-12-02; agent draft, TODO 142).
        return '${female ? 'cea' : 'cel'} care a găsit ${silent.noun.def}';
      case 'man':
        return form == null ? pick(_one['barbat']!) : null;
      case 'men':
        return form == null ? pick(_ones['barbati']!) : null;
      case 'Men':
        return form == null ? capital(pick(_ones['barbati']!)) : null;
      case 'women':
        return form == null ? pick(_ones['femei']!) : null;
      case 'one':
        final forms = _one[form ?? ''];
        return forms == null ? null : pick(forms);
      case 'ones':
        final forms = _ones[form ?? ''];
        return forms == null ? null : pick(forms);
      case 'Ones':
        final forms = _ones[form ?? ''];
        return forms == null ? null : capital(pick(forms));
    }
    final person = lessonPersonOf(c, key);
    return person == null ? null : personForm(person, form);
  }
}
