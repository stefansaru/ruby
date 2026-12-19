/// German: every word of the screens that is not about one case, the
/// lines of an object's card, and the words a lesson's placeholders stand
/// for. Agent draft of 2026-12-07 (TODO 142). The player is "du".
library;

import '../../model.dart';
import '../../objects.dart';
import '../../story.dart';
import '../../tier.dart';
import '../base.dart';
import '../words.dart';
import 'de_lessons.dart';
import 'de_names.dart';
import 'de_statements.dart';

mixin DeUi on WordingBase, DeCommon, DeStatements {
  /// The working name stays English everywhere (owner, 2026-12-02; TODO 49).
  @override
  String get appTitle => 'Ruby Detective Sudoku';

  /// Over the main page while the drawings load (owner, 2026-12-13).
  @override
  String get loadingArt => 'Wird geladen…';

  @override
  String get christmasTitleBar => 'Weihnachtsfälle';

  @override
  // "Lektionen", the tab holds fifteen lessons (the coordinator under the
  // owner's permission, 2026-12-08, a tester's question; "Anleitung", a
  // manual, until then).
  String get lessonsLabel => 'Lektionen';

  @override
  String tierLabel(Tier tier) => switch (tier) {
    Tier.tutorial => 'Sehr leicht',
    Tier.easy => 'Leicht',
    Tier.normal => 'Normal',
    Tier.hard => 'Schwer',
    Tier.expert => 'Experte',
    Tier.huge => 'Sehr schwer',
  };

  @override
  String modeLabel(Mode mode) => switch (mode) {
    Mode.detective => 'Detektiv',
    Mode.cat => 'Katzen',
    Mode.christmas => 'Weihnachten',
  };

  @override
  String rulesMenuLabel(Mode mode) => switch (mode) {
    // One spelling for the three (exploratory test, 2026-12-07): closed
    // compounds, as "Weihnachtsregeln"; "Detektiv-Regeln" and
    // "Katzen-Regeln" until then.
    Mode.detective => 'Detektivregeln',
    Mode.cat => 'Katzenregeln',
    Mode.christmas => 'Weihnachtsregeln',
  };

  @override
  List<(String, String)> modeRules(Mode mode) => switch (mode) {
    Mode.detective => <(String, String)>[
      ('Nie zwei Personen in einer Zeile oder einer Spalte.', 'person'),
      ('Niemand steht auf Möbeln, die ein Feld füllen.', 'person'),
      // Owner, 2026-12-07 (problems 109 and 110): found, not stolen.
      (
        // Owner, 2026-12-08: one pattern in every mode.
        'Die einzige Person im selben Bereich wie der Rubin hat ihn '
            'gefunden.',
        'thing',
      ),
      (caseRuleLine, 'person'),
    ],
    Mode.cat => <(String, String)>[
      ('Nie zwei Katzen in einer Zeile oder einer Spalte.', 'cat'),
      (catsClimbRule(), 'cat'),
      (catsWaterRule, 'cat'),
      (
        'Die einzige Katze im selben Bereich wie die Maus hat sie gefunden.',
        'mouse',
      ),
      (caseRuleLine, 'cat'),
    ],
    Mode.christmas => <(String, String)>[
      ('Nie zwei Figuren in einer Zeile oder einer Spalte.', 'friend'),
      (
        'Rentiere sind nie in Häusern, Läden, Hallen oder Fahrzeugen.',
        'reindeer',
      ),
      ('Frosty ist nie drinnen und nie in Fahrzeugen.', 'frosty'),
      // "der verlorene Gegenstand" (owner, 2026-12-08, taking ChatGPT's
      // check of the rule lines: "das Verlorene" is abstract for a
      // children's rule card); "wie das Verlorene hat es gefunden" until
      // then.
      (
        'Die einzige Figur im selben Bereich wie der verlorene Gegenstand '
            'hat ihn gefunden.',
        'thing',
      ),
      (caseRuleLine, 'friend'),
    ],
  };

  /// The English "Each case may add its own rule, shown above the
  /// statements." on all three doors (owner, 2026-12-09, R18; "...; sie
  /// steht unter dem Raster.", Christmas only, until then). Agent draft
  /// (TODO 142).
  static const String caseRuleLine =
      'Jeder Fall kann eine eigene Regel haben; sie steht über den Aussagen.';

  /// The lines of an object's card, in one story (GEN-078).
  @override
  String objectUse(ObjectUse use, Mode mode, String object) {
    final who = mode == Mode.christmas ? 'Figuren' : 'Personen';
    return switch (use) {
      ObjectUse.inside1 => '$who können darin sein.',
      ObjectUse.inside2 => '$who können darin sein, vorne oder hinten.',
      ObjectUse.inside3 =>
        '$who können darin sein, vorne, in der Mitte oder hinten.',
      ObjectUse.tractorSeat => '$who können nur auf dem hinteren Sitz sein.',
      ObjectUse.getIn => '$who können darin sein.',
      // "darauf sein": one sits on a chair, not stands (the coordinator
      // under the owner's permission, 2026-12-08, a tester's question;
      // "darauf stehen" until then), as the English "be" of the others.
      ObjectUse.standOn => '$who können darauf sein.',
      ObjectUse.nobody => 'Dort war niemand.',
      // A kind a cat is in says so (the English "Cats can be in it.",
      // owner, 2026-12-08; [deInKinds]).
      ObjectUse.catsOnTop =>
        deInKinds.contains(object)
            ? 'Katzen können darin sein.'
            : 'Katzen können oben darauf sitzen.',
      ObjectUse.catsOn =>
        deInKinds.contains(object)
            ? 'Katzen können darin sein.'
            : 'Katzen können darauf sitzen.',
      ObjectUse.noCat => 'Hier kann keine Katze sein.',
      // Owner, 2026-12-12, input/8 (GEN-101). Agent draft (TODO 142).
      ObjectUse.catsWater => 'Katzen gehen nicht hinein: Darin ist Wasser.',
      ObjectUse.reindeerFrosty => 'Rentiere und Frosty dürfen hier nicht sein.',
    };
  }

  @override
  String catsClimbRule() =>
      'Katzen können auch auf Tischen, Regalen und anderen Möbeln sitzen.';

  @override
  String packLine(String place, String size, int people, Mode mode) {
    // The silent piece is on the grid and in [people]; it is no cat, no
    // character, and not one of the people who speak (2026-12-02).
    final n = people - 1;
    final who = switch (mode) {
      Mode.detective => n == 1 ? 'Person' : 'Personen',
      Mode.cat => n == 1 ? 'Katze' : 'Katzen',
      Mode.christmas => n == 1 ? 'Figur' : 'Figuren',
    };
    return '${name(NameKind.place, place)}  ·  $size  ·  $n $who';
  }

  @override
  String get solvedMark => 'Gelöst';
  @override
  String get menuLabel => 'Menü';
  @override
  String get headsLabel => 'Köpfe';
  @override
  String get lettersLabel => 'Buchstaben';
  @override
  String get languageLabel => 'Sprache';
  @override
  String get gridNumbersLabel => 'Rasterzahlen';
  @override
  String get soundLabel => 'Ton';
  @override
  String get vibrationLabel => 'Vibration';
  @override
  String get licensesLabel => 'Lizenzen';

  @override
  String get aboutLabel => 'Über das Spiel';
  @override
  String aboutVersion(String version, String build) =>
      'Version $version (Build $build)';
  @override
  String get aboutStudio =>
      'Jini Solutions ist ein kleines unabhängiges App-Studio in Bukarest, '
      'Rumänien.';

  @override
  String get aboutSprites =>
      'Alle Sprites, die die App verwendet, sind käuflich erhältlich.';

  @override
  String get exampleLabel => 'Beispiel:';

  @override
  String quoteExample(String sentence) => '„$sentence“';

  /// Rating, feedback and sharing (2026-12-19, agent drafts read by
  /// nobody fluent; APP-UX-083, APP-UX-084).
  @override
  String get feedbackLabel => 'Bewertung und Feedback';
  @override
  String get feedbackAsk =>
      'Hast du einen Fehler gefunden? Hast du einen Vorschlag oder Feedback '
      'für uns? Schreib uns bitte eine E-Mail an:';
  @override
  String get feedbackInclude => 'In die E-Mail aufnehmen:';
  @override
  String get feedbackAppVersion => 'App-Version';
  @override
  String get feedbackPhoneModel => 'Handymodell';
  @override
  String get feedbackLanguage => 'Verwendete Sprache';
  @override
  String get feedbackWrite => 'E-Mail schreiben';
  @override
  String get feedbackSubject => 'Feedback zu Ruby Detective Sudoku';
  @override
  String get feedbackCopy => 'Adresse kopieren';
  @override
  String get feedbackCopied => 'Adresse kopiert.';
  @override
  String get feedbackNoEmail =>
      'Es hat sich keine E-Mail-App geöffnet. Du kannst die Adresse oben '
      'kopieren.';
  @override
  String get rateLabel => 'Spiel bewerten';
  @override
  String get shareLabel => 'Spiel teilen';
  @override
  String get shareMessage =>
      'Ruby Detective Sudoku, ein Logikrätsel mit einem kleinen Geheimnis '
      'darin.';

  @override
  String get licencesThanks =>
      'Dieses Spiel nutzt Open-Source-Software. Danke an alle, die sie '
      'entwickeln und pflegen.';
  @override
  String get licencesSearchHint => 'Lizenzen suchen';
  @override
  String get glossarySearchHint => 'Glossar durchsuchen';
  @override
  String get licencesTitleTick => 'Titel';
  @override
  String get licencesContentTick => 'Inhalt';
  @override
  String get licencesCaseTick => 'Groß/klein beachten';
  @override
  String get licencesNothing => 'Nichts gefunden.';

  @override
  String caseLine(int? number, Tier tier) =>
      number == null ? tierLabel(tier) : 'Fall $number · ${tierLabel(tier)}';

  @override
  String get randomLabel => 'Zufälligen Fall erstellen';
  @override
  String get randomMaking => 'Fall wird erstellt…';
  @override
  String get randomMakingLong => 'Neuer Fall… das kann ein paar Minuten dauern';
  @override
  String get randomCancel => 'Abbrechen';
  @override
  String get randomAnother => 'Noch einen erstellen';

  @override
  String get noticeBlocked => 'Dort war niemand.';
  @override
  String get noticeNoCat => 'Dort kann keine Katze hin.';
  @override
  String get catsWaterRule => 'Katzen gehen nicht ins Wasser.';

  /// A boat, a raft or a canoe on the water (owner, 2026-12-09, R16; the
  /// canoe that afternoon). Agent draft.
  @override
  String catsWaterFloatRule(List<CatFloat> floats) {
    final where = orList(<String>[
      for (final f in floats)
        switch (f) {
          CatFloat.boat => 'in einem Boot',
          CatFloat.raft => 'auf einem Floß',
          CatFloat.canoe => 'in einem Kanu',
        },
    ], 'oder');
    return 'Katzen gehen nicht ins Wasser, aber sie können $where sitzen.';
  }

  @override
  String get catsWaterWord => 'Wasser';
  // The words the float line links to the floats' cards (TODO 313).
  @override
  String catsFloatWord(CatFloat f) => switch (f) {
    CatFloat.boat => 'Boot',
    CatFloat.raft => 'Floß',
    CatFloat.canoe => 'Kanu',
  };
  @override
  String get noticeMisfit => 'Alle sind gesetzt, aber etwas passt noch nicht.';
  @override
  String get noticeSolved => 'Dieser Fall ist gelöst.';
  @override
  String get noticeNoRandomCase =>
      'Es konnte kein Fall erstellt werden. Bitte versuch es noch einmal.';

  @override
  String get hintButton => 'Tipp';
  @override
  String get restartButton => 'Neu anfangen';
  @override
  String get undoButton => 'Rückgängig';
  @override
  String get xModeButton => 'X-Modus';
  @override
  String get closeButton => 'Schließen';
  @override
  String get zoomResetButton => 'Ganzes Raster zeigen';
  @override
  String get moreButton => 'Noch eine Aussage';
  @override
  String get fitsMark => 'Passt';
  @override
  String get doesNotFitMark => 'Passt nicht';
  @override
  String get caseSolved => 'Fall gelöst';
  @override
  String get nextCase => 'Nächster Fall';
  @override
  String get nextLesson => 'Nächste Lektion';
  @override
  String get backToList => 'Zurück zur Liste';

  @override
  String get walkStart => 'Anleitung starten';
  @override
  String get walkResume => 'Anleitung fortsetzen';
  @override
  String get lastLessonLine => 'Das war die letzte Lektion.';
  @override
  String get backToCases => 'Zurück zu den Fällen';
  @override
  String get replayLesson => 'Lektion wiederholen';
  @override
  String get walkNext => 'Weiter';
  @override
  String get walkDone => 'Fertig';
  @override
  String get walkYourMove => 'Du bist dran';
  @override
  String get lessonLeaveAsk =>
      'Lektion verlassen? Du fängst sie dann wieder von vorne an.';
  @override
  String get lessonLeave => 'Verlassen';
  @override
  String get lessonStay => 'Bleiben';

  // Book codes (docs/features/BookCodes.md; APP-UX-035, 2026-12-09).
  // English approved by the owner; this language an agent draft,
  // checked by ChatGPT (output/translation/ai/book_codes_copy_chatgpt.md).
  @override
  String get bookDoorLabel => 'Buch';
  @override
  String get bookDoorLine => 'Spiele einen Fall aus den gedruckten Büchern.';
  @override
  String get bookPageTitle => 'Fälle aus den Büchern';
  @override
  String get bookCodePrompt =>
      'Gib den 6-stelligen Code ein, der im Buch in der Fallüberschrift steht.';
  @override
  String get bookRecentHeading => 'Zuletzt geöffnet';
  @override
  String get bookCodeTypo =>
      'Der Code enthält vielleicht einen Tippfehler. Prüfe jede Ziffer.';
  @override
  String get bookCodeUnknown =>
      'Das Spiel erkennt diesen Buchcode nicht. Prüfe den Code oder '
      'aktualisiere das Spiel.';
  @override
  String get bookCodeNotDigit => 'Ein Buchcode besteht nur aus Ziffern.';
  @override
  String get bookCodeMenu => 'Buchcode';
  @override
  String get bookBack => 'Zurück';

  // The book icon on a case of a printed book (TODO 285; APP-UX-036).
  // Agent draft of PROPOSED English, read by nobody (TODO 142).
  @override
  String get bookMarkButton => 'Im gedruckten Buch';
  // The card's two tables (owner, 2026-12-13): agent draft, read by
  // nobody fluent.
  @override
  String bookFact(BookFact fact) => switch (fact) {
    BookFact.book => 'Buch',
    BookFact.title => 'Titel',
    BookFact.volume => 'Band',
    BookFact.edition => 'Auflage',
    BookFact.caseNumber => 'Fall',
    BookFact.appCode => 'App-Code',
    BookFact.app => 'App',
    BookFact.mode => 'Modus',
    BookFact.difficulty => 'Schwierigkeit',
  };
  @override
  String get bookMoreOnSite => 'Mehr dazu auf unserer Website.';

  // The menu's "Book code" during a case (owner, 2026-12-11; APP-UX-039).
  // Agent draft, 2026-12-11, read by nobody (TODO 142).
  @override
  String get bookNotInBook => 'Dieser Fall steht in keinem gedruckten Buch.';
  @override
  String get bookPlayFromBook => 'Ein Raster aus einem Buch spielen';
  @override
  String get bookQuitAsk => 'Den aktuellen Fall beenden?';
  @override
  String get yesButton => 'Ja';
  @override
  String get noButton => 'Nein';

  // The lists' filter, "Hide grids" and the Recent door (2026-12-12;
  // APP-UX-040 to APP-UX-042). PROPOSED COPY.
  @override
  String get filterButton => 'Filter';
  @override
  String get filterLocation => 'Ort';
  @override
  String get filterSize => 'Größe';
  @override
  String get filterBook => 'Buch';
  @override
  String get filterEdition => 'Auflage';
  @override
  String get filterDifficulty => 'Schwierigkeit';
  @override
  String get filterClear => 'Zurücksetzen';
  @override
  String get filterNoMatch => 'Kein Fall passt zu diesem Filter.';
  @override
  String get hideGrids => 'Raster ausblenden';
  // The Book field's chips (2026-12-13): an agent draft, read by nobody.
  @override
  String get filterFromBook => 'Aus dem Buch';
  @override
  String get filterNotFromBook => 'Nicht aus dem Buch';
  @override
  String get filterAnyBook => 'Alle';
  @override
  String get recentDoorLabel => 'Zuletzt';
  @override
  String get recentDoorLine =>
      'Deine zuletzt gespielten Fälle, aus allen Modi.';
  @override
  String get recentEmpty => 'Noch kein Fall gespielt.';

  @override
  String get glossaryLabel => 'Glossar';
  @override
  String get objectsHeading => 'Gegenstände';

  // Agent draft (2026-12-12), batch 9/10 of 2026-12-11; no native speaker
  // has read it.
  @override
  String get rulesHeading => 'Regeln des Falls';
  @override
  String get statementsHeading => 'Aussagen';

  /// "Jemand kann darauf sein."; for the cats "Eine Katze kann darauf
  /// sein." ("darin" for the kinds a cat is in, GEN-070).
  @override
  String objectSits(String object, {Mode mode = Mode.detective}) =>
      mode == Mode.cat
      ? 'Eine Katze kann ${deInKinds.contains(object) ? 'darin' : 'darauf'} '
            'sein.'
      // "darin" for the bathtub too, as English (owner, 2026-12-07,
      // problem 118; ChatGPT review and agent, second round), and for a
      // vehicle (owner, 2026-12-09, R08).
      : 'Jemand kann '
            '${deInKinds.contains(object) || vehicleKinds.contains(object) ? 'darin' : 'darauf'} '
            'sein.';

  /// One sentence, the size in it (owner, 2026-12-04, problem 76): "Er
  /// füllt seine beiden Felder: Niemand kann dort sein."
  @override
  String objectBlocks(
    String object, {
    int squares = 1,
    int? most,
    Mode mode = Mode.detective,
  }) {
    final n = deObjects[object] ?? DeNoun(object, 'm');
    final it = capital(n.er);
    final fills = n.plural ? 'füllen' : 'füllt';
    final what = most != null && most != squares
        ? 'alle ${dePoss(n.g, 'e')} Felder ($squares oder $most)'
        : switch (squares) {
            1 => '${dePoss(n.g, '')} Feld',
            2 => '${dePoss(n.g, 'e')} beiden Felder',
            _ => 'alle $squares Felder',
          };
    final nobody = mode == Mode.cat ? 'Keine Katze' : 'Niemand';
    return '$it $fills $what: $nobody kann dort sein.';
  }

  @override
  String objectCovers(
    String object,
    int squares, {
    int? most,
    bool sit = true,
    Mode mode = Mode.detective,
  }) {
    final n = deObjects[object] ?? DeNoun(object, 'm');
    final many = most == null || most == squares
        ? '$squares'
        : '$squares oder $most';
    final covers =
        '${capital(n.er)} ${n.plural ? 'bedecken' : 'bedeckt'} '
        '$many Felder.';
    // People are in a vehicle, not on it: its card says only its size
    // (GEN-078).
    if (!sit || (mode != Mode.cat && vehicleKinds.contains(object))) {
      return covers;
    }
    final other = squares == 2 && (most == null || most == 2)
        ? '${dePoss(n.g, 'em')} anderen Feld'
        : '${dePoss(n.g, 'en')} anderen Feldern';
    final the = n.said(DeCase.dat, DeDet.def);
    if (mode == Mode.cat) {
      final on = deInKinds.contains(object) ? 'in' : 'auf';
      return '$covers Ist eine Katze auf einem der Felder, ist sie „$on“ '
          '$the, nicht „neben“ $other.';
    }
    // The owner's wording of 2026-12-01 for the bed, with each object's
    // own name; "in" the bathtub (owner, 2026-12-07, problem 118). Shorter
    // since 2026-12-09 (owner, R41): "Wer auf einem seiner Felder steht,
    // ist „auf“ dem Bett, nicht „neben“ ihm."
    final its = dePoss(n.g, 'er');
    final him = switch (n.g) {
      'f' => 'ihr',
      'p' => 'ihnen',
      _ => 'ihm',
    };
    if (deInKinds.contains(object)) {
      // "auf einem ihrer Felder": one is on a square (ChatGPT, 2026-12-09).
      return '$covers Wer auf einem $its Felder ist, ist „in“ $the, '
          'nicht „neben“ $him.';
    }
    return '$covers Wer auf einem $its Felder steht, ist „auf“ $the, '
        'nicht „neben“ $him.';
  }

  // ---- lessons ------------------------------------------------------

  @override
  String lessonString(String english, [String? lessonId]) =>
      lessonEntry(deLessons, english, lessonId) ?? english;

  @override
  Iterable<String> get lessonSources => deLessons.keys;

  /// The placeholders and their forms (de_lessons.dart lists them).
  @override
  String? lessonWord(String key, String? form, CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    final christmas = c.lost != null;
    final cat = mode == Mode.cat && !christmas;
    final v = findEntry(find).noun;
    // (detective, cats, Christmas)
    String pick(String person, String kitty, String character) =>
        christmas ? character : (cat ? kitty : person);
    switch (key) {
      case 'sq':
        return lessonSquareWord(c, form);
      case 'V':
        return switch (form) {
          null => v.said(DeCase.nom, DeDet.def),
          'acc' => v.said(DeCase.acc, DeDet.def),
          'dat' => v.said(DeCase.dat, DeDet.def),
          _ => null,
        };
      case 'TheV':
        return capital(v.said(DeCase.nom, DeDet.def));
      case 'culprit':
        // Who the case looks for: "die Person, die den Rubin gefunden hat"
        // (owner, 2026-12-07: found, not stolen).
        final found = '${v.said(DeCase.acc, DeDet.def)} gefunden hat';
        final f = christmas ? deCharacter : (cat ? deCat : dePerson);
        if (form != null) return null;
        return '${deArticle(DeDet.def, DeCase.nom, f.g)} ${f.one}, die $found';
      case 'one':
        return switch (form) {
          null => pick('Person', 'Katze', 'Figur'),
          'eine' => pick('eine Person', 'eine Katze', 'eine Figur'),
          'einer' => pick('einer Person', 'einer Katze', 'einer Figur'),
          'die' => pick('die Person', 'die Katze', 'die Figur'),
          'keine' => pick('keine Person', 'keine Katze', 'keine Figur'),
          _ => null,
        };
      case 'ones':
        return form == null ? pick('Personen', 'Katzen', 'Figuren') : null;
      case 'Ones':
        return pick('Personen', 'Katzen', 'Figuren');
      // Whom a statement counts by "er" and "sie" (lesson 9; owner,
      // 2026-12-01): men and women, toms and she-cats, boys and girls.
      case 'man':
        return pick('Mann', 'Kater', 'Junge');
      case 'men':
      case 'Men':
        return pick('Männer', 'Kater', 'Jungen');
      case 'women':
        return pick('Frauen', 'Katzendamen', 'Mädchen');
    }
    final person = lessonPersonOf(c, key);
    if (person == null) return null;
    final who = personName(person);
    final male = person.gender == Gender.male;
    return switch (form) {
      null => '${deNameArticle(who, DeCase.nom)}$who',
      'Nom' => '${deNameArticle(who, DeCase.nom, first: true)}$who',
      'acc' => '${deNameArticle(who, DeCase.acc)}$who',
      'dat' => '${deNameArticle(who, DeCase.dat)}$who',
      'von' => who == 'Weihnachtsmann' ? 'vom $who' : 'von $who',
      'ihn' => male ? 'ihn' : 'sie',
      'sein' => male ? 'sein' : 'ihr',
      _ => null,
    };
  }

  // ---- for the checks -------------------------------------------------

  /// "ß" sorts as "ss"; "ä", "ö", "ü" as "a", "o", "u" (the dictionary
  /// order, DIN 5007-1).
  @override
  Map<String, String> get sortLetters => const <String, String>{'ß': 'ss'};

  /// What German says as English does: words of both languages.
  @override
  Set<String> get sameAsEnglish => const <String>{
    'Ruby Detective Sudoku',
    // The place, the same name (owner, 2026-12-08: simply "Paris").
    'Paris',
    'Normal',
    'Vibration',
    'Version',
    'Titel',
    // Objects and areas that are German words too.
    // The ski resort's run (GEN-103, 2026-12-13).
    'Piste',
    'Bus',
    'Sofa',
    'Statue',
    'Vase',
    'Sack',
    'Kiosk',
    'Server',
    'Garage',
    'Sand',
    'Park',
    'Deck',
    'Lobby',
    'Suite',
    'Bar',
    'Pool',
    'Bistro',
    'Boulevard',
    'Chalet',
    'Pub',
    'Lounge',
    'Backstage',
    'Ghat',
    'Restaurant',
    'Hotel',
    'Museum',
    'London',
    'Winterpark',
    'Stall',
    'Hall',
    'Laden',
    'Rasen',
    'Bad',
  };
}
