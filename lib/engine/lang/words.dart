/// Everything the game says, as one interface. A language is one class
/// that implements it (docs/process/AddingALanguage.md).
///
/// A wording is given STRUCTURE, never English: the clue object, the case,
/// the story, the solver's step. It answers with a finished sentence in
/// its language, with its own word order, agreement and contractions.
/// English (en/en_gb.dart) is the reference: read it beside this file.
///
/// Marks in what a wording returns (marks.dart):
///
/// - `**bold**` round the key words, everywhere;
/// - `[[term|words]]` round the words of a glossary term, and
///   `[[obj:sit:chair|chaise]]` round an object's name, in [Wording.clue]
///   only.
///
/// What a wording never changes: the people's names (but see
/// [Wording.personName]), the numbers of rows and columns, and the
/// meaning: `Clue.holds` decides what is true.
library;

import '../clue.dart';
import '../logic_solver.dart';
import '../model.dart';
import '../story.dart';
import '../tier.dart';
import '../wrong_square.dart';
import 'language.dart';

/// The kinds of name a case stores in English and a language says its own
/// way. The English name is the key.
enum NameKind {
  /// "chair", "long table": [ObjectKind.name].
  object,

  /// "Kitchen", "Living Room": [AreaDef.name]. Written on a narrow tab on
  /// the wall: keep it short. The one kind of name that is asked for with
  /// its place ([Wording.name]): a "Cabin" is a hut in the forest and a
  /// room on the ship.
  area,

  /// "home", "beach": the id of a setting, as a case header stores it.
  place,

  /// "Upstairs", "Upper Deck": [GridDef.label], shown above a grid when a
  /// case has two.
  grid,

  /// "hat", "glasses", "scarf": what a statement can count people by.
  trait,

  /// "ruby", "wallet", "pocket_watch", "mouse", "wool", "treat_bag":
  /// [Find.key] of the everyday stories (`detectiveFinds`, `catFinds`).
  find,

  /// "star", "candy_cane": [CaseDef.lost], one of `lostThings`.
  lost,

  /// "door", "window".
  opening,
}

/// The headings and row labels of the tables on the book icon's card
/// (owner, 2026-12-13; APP-UX-036): [Wording.bookFact]. The table "Book"
/// has [title], [volume], [edition], [caseNumber] and [appCode]; the table
/// "App" has [mode], [difficulty] and [caseNumber]. No page: the app does
/// not know it (each language's book lays out its own pages).
enum BookFact {
  /// The heading of the first table: "Book".
  book,
  title,
  volume,
  edition,

  /// "Case", in both tables: its number in the book, its number in the
  /// app's list.
  caseNumber,
  appCode,

  /// The heading of the second table: "App".
  app,
  mode,
  difficulty,
}

/// The fixed lines of the printed books (docs/features/Books.md), the same
/// in every story. Until 2026-12-08 they were English written in
/// tool/make_book.py; since then every language says them (owner,
/// 2026-12-08: "the tooling to produce the books in all supported
/// languages"; APP-L10N-004). English: [Wording.bookLine] in
/// en/en_book.dart.
enum BookLine {
  /// The heading of the contents page: "Contents".
  contents,

  /// The heading of the rules page and its line in the contents.
  howToPlay,

  /// "When you are stuck", over the tips on the rules page.
  stuck,

  /// The six tips under [stuck], in order; the story's own last tip is
  /// [BookModeLine.lastTip].
  tip1,
  tip2,
  tip3,
  tip4,
  tip5,
  tip6,

  /// The heading of the pages of pictures of the words, its line in the
  /// contents and the link under every grid: "What the words mean".
  wordsTitle,

  /// The line under [wordsTitle]: what the marks of a picture mean.
  wordsNote,

  /// The heading of a chapter's second page: "What you will see on the
  /// grid".
  seeTitle,

  /// Over the objects one can be on, and the line under it.
  canBeOnTitle,
  canBeOnNote,

  /// Over the objects that fill their square, and the line under it.
  nobodyOnTitle,
  nobodyOnNote,

  /// Over the doors and windows of a chapter, as the board draws them in
  /// its walls, and the line under it (owner, 2026-12-19, approved copy:
  /// "Doors and windows" and its line).
  doorsTitle,
  doorsNote,

  /// Over the names of a chapter's areas, and the line under them.
  areasTitle,
  areasNote,

  /// Over the practice grid of a case: "Try ideas here".
  practice,

  /// The link to a case's solution under its grid: "Solution".
  solution,

  /// The heading of the solutions pages and its line in the contents.
  solutions,

  /// The heading of a ruled page: "Notes".
  notes,

  /// The square pictures for a shop's listing: a title and the line under
  /// it, picture by picture.
  promoSpread,
  promoSpreadSub,
  promoLearn,
  promoLearnSub,
  promoWords,
  promoWordsSub,
  promoLevelsSub,
  promoSolutions,
  promoSolutionsSub,
  promoGet,
  promoGetSub,

  /// Three lines of the list of what a download holds.
  promoFormats,
  promoHowTo,
  promoAtBack,

  /// The pages of a case on two pages, in the chapter lists of the HTML
  /// books: "pages {from}–{to}" (the renderer fills {from} and {to}).
  /// Owner, 2026-12-08.
  pagesRange,

  /// The case's code, on the heading line of its page and with its
  /// solution: "App code {code}" (the book maker puts "482-913" in place of
  /// {code}). Owner, 2026-12-09 (docs/features/BookCodes.md).
  appCode,

  /// The last tip of "When you are stuck" (owner, 2026-12-10, TODO 296,
  /// ruled "Short"): "In the app, a hint walks you through the case on the
  /// grid, one step at a time, with the reason for each step. This book
  /// shows only the solved grids, from page {page}. Find out more on
  /// jini.solutions/ruby." The book maker puts the first page of the
  /// solutions in place of {page} and makes the address a link. From
  /// 2026-12-09 to 2026-12-10 the tip was `stuckCode`, "Stuck? In the game,
  /// open the Book door (or Book code in the menu) and type the case's
  /// code. ..." (docs/History.md).
  stuckApp,

  /// The heading over the three worked examples of the rules page
  /// (owner, 2026-12-10, TODO 295): "Examples".
  examples,

  /// The copyright page, the verso of the title page (owner, 2026-12-10,
  /// TODO 298; the holder "Jini Solutions" by the owner's ruling; the
  /// wording read by ChatGPT and Gemini the same day). The book maker puts
  /// the year in place of {year}. PROPOSED COPY until the owner approves.
  /// "First edition, {year}".
  firstEdition,

  /// The version of the app whose cases the book prints (owner,
  /// 2026-12-12: "the books must match the app ... and should reference the
  /// compatible app version at the time of their release"; docs/features/
  /// Books.md). The book maker puts pubspec.yaml's version in place of
  /// {version}. Since 2026-12-13 (owner, midday) it is printed right above
  /// the website's address and sends the reader there: "The cases match
  /// version {version} of the app. Find more about the app on our website."
  /// (the owner's words; the other languages agent drafts).
  appVersion,

  /// "© {year} Jini Solutions. All rights reserved."
  rights,

  /// "Except as permitted by law, no part of this book may be reproduced,
  /// ..."
  noCopy,

  /// On the PDF edition only: "This PDF is licensed for your personal,
  /// non-commercial use. ..."
  pdfLicence,

  // The page had three more lines on the morning of 2026-12-10: the
  // engine's note ("Every case in this book was generated and checked by
  // the game's own engine ..."), the credit of the four faces and
  // "Published by Jini Solutions, Bucharest, Romania."; the owner struck
  // all three the same day (TODO 301). The faces' licences are still
  // kept in docs/Licences.md and shown in the game's Licences page.

  /// Under the books' own picture of the word "One false statement"
  /// (owner, 2026-12-09, TODO 281: "add some examples for 'Statements
  /// about everyone', 'No touching', 'One false statement'"): the worked
  /// line of the picture, in which Ben, placed on row 3, said he was on row
  /// 4. The picture's cast is the glossary's, Anna and Ben, in every story.
  /// PROPOSED COPY (2026-12-09), not yet approved by the owner.
  liarExample,

  // "Grids" and "Statements", the links between the two pages of a
  // spread (gridsLink, statementsLink), left the books on 2026-12-08,
  // night (owner: no page arrows between the pages of a spread).
}

/// The lines of the printed books that each story says its own way.
enum BookModeLine {
  /// Under the name on the title page: "Lost treasure logic puzzles".
  sub,

  /// The story in a line, on the title page and the rules page:
  /// "Something is lost. Everyone says where they were. One of them found
  /// it."
  story,

  /// The last tip on the rules page: "Some statements narrow down where
  /// the lost thing can be. You can use them before everyone is placed."
  /// (owner, 2026-12-08, the review of the en-US book; "Nobody says where
  /// the lost thing was. It goes last, on the only square left." until
  /// then).
  lastTip,

  /// The three steps of the rules page, "**Read.** ...", "**Place.**
  /// ...", "**Find.** ..." (owner, 2026-12-08, the review of the en-US
  /// book: the books' own since then; the game's `howToPlay` until then).
  step1,
  step2,
  step3,

  /// The worked example beside the small 3×3 grid of the rules page: who
  /// stands where, what is left, who found it (owner, 2026-12-08). Since
  /// 2026-12-10 (owner, TODO 295: three examples, one per step) the third,
  /// after [exampleRead] and [examplePlace], on the same 3×3 grid of the
  /// Kitchen over the Hall.
  example,

  /// The first example, for "Read": Anna (Juniper at Christmas) says she
  /// was in column 2; the picture ticks the three squares her statement
  /// allows. PROPOSED COPY (2026-12-10).
  exampleRead,

  /// The second, for "Place": she also says she was in the Kitchen, the
  /// top row; one square is in both, she goes there, and the rest of her
  /// row and column is crossed out. PROPOSED COPY (2026-12-10).
  examplePlace,

  /// The start of the line of page numbers under a grid: "At most one
  /// person per row and column." (owner, 2026-12-08; "One per row and per
  /// column." until then).
  onePerLine,

  /// The lead of the line under a case's head that lists the objects one
  /// can be on, and of the line of those nobody can. The page puts a space
  /// and the names after it. Per story since 2026-12-09 (owner, B4): "You
  /// can be on:" / "Nobody can be on:" for the detective, "Cats can be
  /// on:" / "No cat can be on:", "Characters can be on:" / "No character
  /// can be on:"; [BookLine] lines until then, under the same names, so
  /// the key in `book.json` did not change.
  canBeOnLead,
  nobodyOnLead,
}

/// What floats on the water of a Cats case that a cat may sit on (GEN-070;
/// owner, 2026-12-09, R16): the water line then says so ("Cats don't go in
/// the water, but they can sit in a boat."; [Wording.catsWaterFloatRule]).
/// A case may hold several; the line names each, in this order. The canoe
/// since the afternoon of 2026-12-09 (owner, the cat table: "Cats go in boat
/// but not canoe which doesn't make sense"); until then a value `both` stood
/// for a boat and a raft.
enum CatFloat {
  /// A boat: a cat sits in it.
  boat,

  /// A raft: a cat sits on it.
  raft,

  /// A canoe: a cat sits in it.
  canoe,
}

abstract class Wording {
  const Wording();

  /// Which language this is.
  Language get language;

  /// True when the language is complete and may be offered in the menu.
  /// A language under way says false; its translator turns it to true as
  /// the last step, in their own file.
  bool get ready;

  // ------------------------------------------------------------------
  // Names
  // ------------------------------------------------------------------

  /// True when this language has its own entry for [key]. English knows
  /// every name: the key is the name.
  bool knows(NameKind kind, String key);

  /// [key] as it stands alone: on the area's tab, on a grid's tile, in a
  /// list. Objects, traits and finds in the case of running text
  /// ("chair"), areas, places and grids as a label ("Kitchen"). An unknown
  /// key comes back unchanged.
  ///
  /// [place] is the id of the setting the name is said in ("forest",
  /// "ship": [CaseDef.setting]), given with every area of a case (since
  /// 2026-12-01): the same key can be two things, a "Cabin" a hut in the
  /// forest and a room on the ship, a "Hall" the hall of a home, of a
  /// school and of a museum. A language answers with its word for that
  /// place when it has one and with its general word otherwise
  /// (`WordingBase.placed`). Without [place], and for every other kind,
  /// the general word. English says one word everywhere.
  String name(NameKind kind, String key, {String? place});

  /// Every form of [key] this language's sentences use, each under a short
  /// label ("a": "a chair"; "in": "in the Kitchen"). Read by the review
  /// prompt and by the tests; no sentence is built from it. [place] as in
  /// [name].
  Map<String, String> forms(NameKind kind, String key, {String? place});

  /// What a list of names in this language is sorted by: [name] in lower
  /// case with what the alphabet does not tell apart taken away ("árbol"
  /// sorts as "arbol"), and what it does tell apart kept in its place
  /// (Spanish "ñ" after "n", Polish "ł" after "l"). Two keys are compared
  /// as strings. The glossary's list of objects is in this order.
  String sortKey(String name);

  /// The name of [person] as shown. English: the name itself. A language
  /// may only change a name whose first letter stays: it is the letter on
  /// the grid.
  String personName(Person person);

  /// The title of a lesson in this language: [stored] is its hand-written
  /// English title ("The First Case"). Only a lesson has a title: the case
  /// titles were retired on 2026-12-11 (owner, batch 6: "retire the case
  /// titles"; GEN-033), after no screen had shown one since 2026-12-05. For
  /// any other case [stored] comes back as it is.
  String caseTitle(String caseId, String stored);

  /// The name of a square as a player reads it, by its column and its
  /// row, both numbers, as they would stand inside a sentence: English
  /// "column 2, row 3", and with two grids "column 2, row 3 (Upstairs)"
  /// with the grid in this language. The one place a square is named
  /// (APP-GAM-014): cards, hints and lessons all ask here.
  String square(CaseDef c, int cell);

  // ------------------------------------------------------------------
  // Statements and the lines of a case
  // ------------------------------------------------------------------

  /// The sentence of [clue] in case [c], told in [mode]; [about] tells it
  /// about that find whatever the case's turn is. With `**` and link
  /// marks. It must say exactly what `clue.holds` tests.
  String clue(CaseDef c, Clue clue, Mode mode, [Find? about]);

  /// The case rules that go beyond the base rules, as sentences, in the
  /// story of [mode]. The rule that no two were next to each other binds
  /// the silent piece too (the mouse, the lost star), so with the cats and
  /// at Christmas it names nobody: "No two were next to each other", not
  /// "no two cats". Each is a plain sentence, shown as it is behind the
  /// game's lightbulb: no "Rule:" before it (owner, 2026-12-05, problem 86:
  /// "instead of 'Regula: Nicio pisica nu intra in apa' we should have
  /// simply 'Pisicile nu intra in apa'"; APP-UX-027). Until that day a
  /// `ruleLine` put "Rule: " before each.
  List<String> rules(CaseDef c, Mode mode);

  /// The sentence of a rule that keeps some of the cast out of some areas
  /// (GEN-071), naming this case's own areas and the objects of the rule's
  /// kinds (the vehicles; for the reindeer every seat but the ground-like
  /// things since problem 106) since 2026-12-05 (owner, problem 102,
  /// "Shorter list"; `barredLine` in base.dart decides which): "Reindeer
  /// stay only in the Paddock, never on the sleigh.",
  /// "Reindeer don't go in the Saddlery or the Shed.", "Frosty doesn't go
  /// in the Hall." ([BarredRule.outdoors], one sentence per person it
  /// names). Empty when the rule bars nothing in [c]. [rules] gives it as
  /// a line of the case, and a hint step that rests on it says it.
  String barredRule(CaseDef c, Barred rule, Mode mode);

  /// What the card of an area [rule] keeps people out of says (GEN-071;
  /// owner, 2026-12-05, approved English): "No reindeer can be here." /
  /// "Frosty cannot be here."
  String barredHere(CaseDef c, Barred rule, Mode mode);

  /// The line on the card of the silent piece: "**The lost ruby.**
  /// Exactly one person is in its area." (owner, 2026-12-07; "The stolen
  /// ruby." from 2026-12-02).
  String silentLine(CaseDef c, Mode mode);

  /// The line shown when the case is solved; [pos] is the answer.
  String solvedLine(CaseDef c, List<int> pos, Mode mode);

  /// The name on the card of person [p]: the thing's own for a thing.
  String pieceTitle(CaseDef c, int p, Mode mode);

  /// What follows the name on a card for someone who wears [traits]:
  /// " (hat, glasses)". Empty for nobody.
  String traitsNote(Iterable<String> traits);

  /// The game in three steps, for the "How to play" sheet of the books.
  List<String> howToPlay(Mode mode);

  // ------------------------------------------------------------------
  // Hints
  // ------------------------------------------------------------------

  /// One sentence saying what a solver step shows. [lie] is the index of
  /// the false statement, when the hint rests on it.
  String step(CaseDef c, LogicStep s, Mode mode, int? lie);

  /// The step of a hint's walk that takes away the squares in the rows
  /// and columns of the people already placed: "**Bea** was not in a row or
  /// column that is already taken." (owner, 2026-12-04, problem 70: the name too) [person] is whose marks are on the grid.
  String hintTaken(CaseDef c, int person, Mode mode);

  /// Said with the step that leaves one mark, which turns green: "One
  /// square is left for **Cora**."
  String hintOneLeft(CaseDef c, int person, Mode mode);

  /// The last step of a walk the solver's steps did not finish (rare: a
  /// liar case from some boards): "Only this square is left for
  /// **Cora**."
  String hintOnlyLeft(CaseDef c, int person, Mode mode);

  /// Why [person] is on a wrong square: statement [clue] of theirs (an
  /// index into the case's clues) is not true there. The statement is
  /// quoted: "**Cora** said: She was beside a **boat**. This square does
  /// not fit that statement."
  String hintWrongStatement(CaseDef c, int person, int clue, Mode mode);

  /// Why [person] is on a wrong square: [other], who is placed right, is
  /// in the same row or column, or touches them in a no-touch case.
  String hintWrongClash(
    CaseDef c,
    int person,
    int other,
    Clash clash,
    Mode mode,
  );

  /// A wrong placement that breaks none of the person's own statements
  /// and shares no line with anybody placed right: "This square doesn't
  /// fit: other statements rule it out." Nothing more: the steps that
  /// rule it out could give away the square of somebody not yet placed
  /// (owner, 2026-12-11, night, batch 1, TODO 130).
  String hintRuledOut(CaseDef c, int person, Mode mode);

  /// What a counting step rests on: "Only **Frosty** can still be on a
  /// **log**.", "Only **Ben** and **Cora** can still be on a **chair**."
  /// ([people] in the case's order; owner, 2026-12-09, R12 a).
  String hintOnlyCanBeOn(CaseDef c, List<int> people, int kind, Mode mode);

  /// Why a step that cites a statement about others takes square [cell]
  /// from [person] (GEN-068, 2026-12-04): what the square is by the
  /// statement's [test] ([holds]: whether it holds there), then that the
  /// person cannot be there. "**Column 6, row 2** is beside a **seat with
  /// a table**, so **Anna** cannot be there."
  String hintSquareOut(
    CaseDef c,
    int person,
    int cell,
    CellTest test,
    bool holds,
    Mode mode,
  );

  /// Square [cell] is on an object of [kind] and beside none: a statement
  /// about being beside one does not count it (GEN-047, GEN-068).
  /// "**Column 5, row 2** is on the **seat with a table**, and **on** is
  /// not **beside**."
  String hintOnNotBeside(CaseDef c, int cell, int kind, Mode mode);

  /// The squares of [area] are next to an object of [kind] across an
  /// area's border, so not beside it (GEN-106; owner, 2026-12-14): "The
  /// **Path** is another area, so its squares are not **beside** it."
  String hintOtherArea(CaseDef c, int area, int kind, Mode mode);

  /// What a statement about being beside [kind] adds where its area matters
  /// ([besideCrossesAreas], GEN-106; owner, 2026-12-14): ", in the same
  /// area as the plank bridge". [several]: said of all the objects of that
  /// kind ("not beside", "on exactly N sides" in a case with two of them):
  /// ", in the same area as the plank bridges".
  String besideSameArea(CaseDef c, int kind, {bool several = false});

  /// What ends every hint about a wrong placement: "Take **Cora** off
  /// this square and place her elsewhere."
  String hintTakeOff(CaseDef c, int person, Mode mode);

  /// "Step 2 of 5" in the bar of a hint.
  String hintStepOf(int number, int of);

  /// The button in the bar of a long hint that goes straight to its last
  /// step: "Last step".
  String get hintLastButton;

  /// The button in the bar of a hint that goes back one step: "Previous"
  /// (owner, 2026-12-01, problem 27).
  String get hintPreviousButton;

  /// The count a counting step of a hint shows on the tab of the area it
  /// counts: [have] people there for certain of the [need] its statement
  /// names, "2 of 2" (owner, 2026-12-11, batch 9).
  String hintCount(int have, int need);

  /// The bar a long press on a person's card opens over their marks:
  /// "**Cora** can still be on these squares." (owner, 2026-12-11, batch
  /// 9).
  String hintCanStillBe(CaseDef c, int person, Mode mode);

  // ------------------------------------------------------------------
  // The glossary
  // ------------------------------------------------------------------

  /// The word of term [id] as a heading: "Beside".
  String termTitle(String id);

  /// The explanation of term [id] in the story of [mode], with `**`.
  String termText(String id, Mode mode);

  /// The heading of the card of one area of a case, [area] its name as the
  /// grid's tag says it: "Area: House", «Zonă: Casă» (owner, 2026-12-08,
  /// input/6: the card was headed with the bare name, over the text of the
  /// word "area", and read as if it explained the House). The word is the
  /// glossary's ([termTitle] of "area").
  String areaCardTitle(String area);

  String get glossaryLabel;
  String get objectsHeading;

  /// The small heading over the rules of a case in the list of
  /// statements: "Case rules" (owner, 2026-12-11, batch 10, item 157).
  String get rulesHeading;

  /// The small heading over the people's cards under the case rules:
  /// "Statements" (owner, 2026-12-11, batch 10, item 157).
  String get statementsHeading;

  /// What the card of an object says under its name: "Someone can be on
  /// it." for one that can be stood on, "It fills its square: nobody can
  /// be there." for one that blocks. [object] is the object's key (its
  /// English name, as [name] takes it), so that "it" can agree with the
  /// noun: "il/elle", "él/ella", a plural-only noun. In [Mode.cat] the
  /// card speaks of a cat (owner, 2026-12-04, "Approve all"): "A cat can be
  /// on it.", "A cat can be in it." for the kinds said "in" (GEN-070).
  String objectSits(String object, {Mode mode = Mode.detective});

  /// The one sentence of the card of an object that blocks, its size
  /// included: [squares] is how many squares it covers, and [most] the
  /// larger number when it comes in two sizes. "It fills its square:
  /// nobody can be there." for one square, "It fills both its squares:
  /// ..." for two, "It fills all 3 of its squares: ..." for three, "It
  /// fills all its squares (2 or 3): ..." for two sizes (owner,
  /// 2026-12-04, problem 76: "should write there "occupies both" in case
  /// of two, no need to write twice"). Such a card says no
  /// [objectCovers]. In [Mode.cat]: "... no cat can be there." (owner,
  /// 2026-12-04, "Approve all").
  String objectBlocks(
    String object, {
    int squares = 1,
    int? most,
    Mode mode = Mode.detective,
  });

  /// What the card of an object that covers more than one square and that
  /// somebody can be on says, after [objectSits]. [object] is its key, as
  /// in [objectSits]. [squares] is how many, and [most] the larger number
  /// when the object comes in two sizes ("It covers 2 or 3 squares.").
  /// [sit] is whether somebody can be on it: only then does it add that
  /// someone on one of its squares is on it and not beside it. An object
  /// that blocks says its size in [objectBlocks] since 2026-12-04; `sit:
  /// false` gives the bare count. In [Mode.cat] the second sentence speaks
  /// of a cat: "If a cat is on one of the squares, it is "on" the sofa,
  /// not "beside" the sofa's other square." ("in" for the kinds said "in";
  /// owner, 2026-12-04, "Approve all").
  String objectCovers(
    String object,
    int squares, {
    int? most,
    bool sit = true,
    Mode mode = Mode.detective,
  });

  /// The lines of the card of object [kind] of case [c] (its long press)
  /// for the story [mode] only (owner, 2026-12-05, ruling "This mode
  /// only", approved copy; GEN-078): who can be on it or in it, and where.
  /// Detective: "People can be inside it, in the front or the back." (a
  /// vehicle of two squares; "the front, the middle or the back" of three),
  /// "People can only be on the seat at the back." (the tractor), "People
  /// can be on it." (one sits on it), "Nobody can be here." (it
  /// blocks). Cats: "Cats can sit on top of it." for a vehicle and a kind
  /// of [CaseDef.climb]. Christmas: as the detective's with "Characters", and
  /// "Reindeer and Frosty can't be here." on a vehicle a rule of the case
  /// keeps them off ([Barred.kinds]).
  List<String> objectUseLines(CaseDef c, int kind, Mode mode);

  // ------------------------------------------------------------------
  // The lessons
  // ------------------------------------------------------------------

  /// A lesson's words in this language: a step's title or text, a lesson's
  /// "teaches" line or its title. All but the title have their
  /// placeholders filled afterwards ([lessonWord]); the "teaches" line too
  /// since 2026-12-01, so a translation of it may use `{ones}` where the
  /// English has no placeholder. [english] is the source, as
  /// tool/write_lessons.py holds it, placeholders included; [lessonId] is
  /// "lesson-03". English returns [english].
  String lessonString(String english, [String? lessonId]);

  /// What a placeholder of a lesson step stands for: `{V}`, `{TheV}`,
  /// `{culprit}`, `{one}`, `{ones}`, `{Ones}`, `{man}`, `{men}`, `{Men}`,
  /// `{women}` (whom a statement counts by "he" and "she": men and women,
  /// males and females of the cats, boys and girls at Christmas; owner,
  /// 2026-12-01), a person's letter (`{A}`),
  /// each optionally with a form this language defines (`{V:acc}`,
  /// `{A:gen}`); and `{sq:D3}`, a square of the lesson's case, where
  /// [form] is the square's key in the lesson's data ("D3", or "2:C2" on
  /// the second grid; `lessonSquare` reads it) and the answer is its name
  /// as [square] says it. Null for one that means nothing: it is left as
  /// written, and a test finds it.
  String? lessonWord(String key, String? form, CaseDef c, Mode mode);

  /// The English lines this language has its own text for: the keys of its
  /// lesson table. A test fails when one of them is no longer a line of
  /// the lessons (the English changed: the translation is stale), and when
  /// a line of the lessons is missing.
  Iterable<String> get lessonSources;

  // ------------------------------------------------------------------
  // For the checks
  // ------------------------------------------------------------------

  /// What this language says exactly as English does, on purpose: "Menu"
  /// in French, a place name that is not translated. The checks that look
  /// for English left in a translation pass these by. Whole strings, as
  /// the screen shows them; and any English name of an object or an area
  /// that is also a word of this language with another meaning (the
  /// French "car"), so that it is not taken for a name left untranslated.
  Set<String> get sameAsEnglish;

  // ------------------------------------------------------------------
  // Screens
  // ------------------------------------------------------------------

  String get appTitle;

  /// Over the main page on a first start while the drawings load (owner,
  /// 2026-12-13 evening: "the first-time start shows a Loading… text while
  /// the art loads").
  String get loadingArt;
  String get christmasTitleBar;
  String get lessonsLabel;
  String tierLabel(Tier tier);
  String modeLabel(Mode mode);

  /// The menu entry that opens the rules of [mode] (owner, 2026-12-05,
  /// problem 87, "Three menu entries"; APP-UX-028): "Detective rules",
  /// "Cat rules", "Christmas rules"; Romanian "Reguli: detectiv".
  String rulesMenuLabel(Mode mode);

  /// The rules of [mode] as the card of [rulesMenuLabel] shows them, one
  /// line per rule, each with whom it is about: 'person', 'cat', 'mouse',
  /// 'reindeer', 'frosty', 'friend' or 'thing' (the view draws that head
  /// beside the line). Approved English of 2026-12-05 (APP-UX-028):
  /// "One person in each row and column.", "Nobody stands on furniture
  /// that fills a square.", "The one who found the ruby was the only person
  /// in its area." (owner, 2026-12-07; "The thief was ..." until then); the
  /// cats' and Christmas lines likewise.
  List<(String, String)> modeRules(Mode mode);

  /// The one rule a mode's door shows (APP-UX-028; owner, 2026-12-10:
  /// "reduce the text on the main window, in each door we should leave
  /// only one bullet, for perspective only"): the first line for the
  /// detectives ("Never two people in one row or one column."), the water
  /// line for the cats ("Cats don't go in the water."), the line about
  /// Frosty at Christmas. One row of [modeRules], at the same place in
  /// every language (`test/lang/` checks the row is the right one). The
  /// other rules are shown nowhere (the owner's ruling): the lessons and a
  /// case's own rule lines teach them.
  (String, String) doorRule(Mode mode) =>
      modeRules(mode)[switch (mode) {
        Mode.detective => 0,
        Mode.cat => 2,
        Mode.christmas => 2,
      }];

  /// The general line of the cats' climbing rule (GEN-073; owner,
  /// 2026-12-05, approved): "Cats can also sit on tables, shelves and other
  /// furniture." [modeRules] gives it for the cats; a case's own line is
  /// [catsClimbLine] since the night of 2026-12-05 (problem 102), until
  /// then [rules] gave this one.
  String catsClimbRule();

  /// The cats' sitting line of case [c] (GEN-102; owner, 2026-12-12,
  /// input/10): "Cats can sit on every object except the planter and the
  /// bicycle.", naming every object on the board no cat can be on that the
  /// water line does not cover (`catsNoSitKinds` in base.dart), joined
  /// with the language's own "and". Empty when every object allows a cat.
  /// [rules] gives it in a Cats case; the Cats door keeps [catsClimbRule].
  /// From 2026-12-05 (problem 102) until 2026-12-12 it listed the furniture
  /// tops or said "every object" (GEN-073).
  String catsClimbLine(CaseDef c);

  /// The line under a case in the list: "Home  ·  5x5  ·  5 people".
  /// [place] is the setting's id, [size] is "5x5" or "4x4 + 4x4". [people]
  /// is everyone on the grid, THE SILENT PIECE INCLUDED (it is what the
  /// header of a case counts). [mode] is the story the list is shown in:
  /// the cats' list counts cats and the Christmas list characters (owner,
  /// 2026-12-01), and the silent piece is neither, so both say one fewer:
  /// "Home  ·  5x5  ·  4 cats", "Cabin  ·  5x5  ·  4 characters". The people
  /// of a detective case are counted the same way since 2026-12-02, those
  /// who make a statement ("4 people"): the list said "4 people" where the
  /// cats' said "3 cats" for one case, and counted a wallet as a person
  /// (owner, 2026-12-02: "make the counts consistent").
  String packLine(String place, String size, int people, Mode mode);

  /// What a screen reader says for the tick of a solved case in the list.
  String get solvedMark;

  String get menuLabel;
  String get headsLabel;
  String get lettersLabel;
  String get languageLabel;

  /// The checked menu entry that shows or hides the numbers round the
  /// grid, and the entry that opens the page of licences.
  String get gridNumbersLabel;

  /// The checked menu entry that turns the sound effects on and off.
  String get soundLabel;

  /// The checked menu entry, next to [soundLabel], that turns the phone's
  /// buzz on taps and placements on and off (owner, 2026-12-03; APP-UX-018).
  String get vibrationLabel;
  String get licensesLabel;

  /// The menu entry that opens the About card, and the card's heading
  /// (owner, 2026-12-05; APP-UX-023).
  String get aboutLabel;

  /// The About card's line on the version: "Version 1.0.0 (build 12)".
  /// [version] and [build] are read from the app as they are.
  String aboutVersion(String version, String build);

  /// The About card's line on the studio (owner, 2026-12-05, exactly):
  /// "Jini Solutions is a small independent app studio in Bucharest,
  /// Romania." The company and the place names stay as they are.
  String get aboutStudio;

  /// The About card's line on the Sapphire sprite pack (owner, 2026-12-19,
  /// "All the sprites used by the app are available for sale."; approved
  /// in ten languages the same day). The link under it, "Sapphire sprite
  /// pack", is the pack's name and reads the same in every language.
  String get aboutSprites;

  /// The word before an example sentence of a glossary word, in the app's
  /// glossary and in the books' words (owner, 2026-12-19: "Example:
  /// (lightbulb) "She was on the stool"" in place of the bare sentence;
  /// the ten label words approved the same day). The lightbulb and the
  /// quoted sentence follow it.
  String get exampleLabel;

  /// [sentence] in the quote marks of the language, as its books print
  /// them (owner, 2026-12-19, "Each language's own"): “…” in English and
  /// Brazilian Portuguese, „…“ in German, „…” in Polish and Romanian,
  /// « … » in French, «…» in Spanish, Italian and European Portuguese.
  String quoteExample(String sentence);

  /// The menu entry that opens the page of ratings and feedback, and the
  /// page's heading (owner, 2026-12-19, on the testers' report:
  /// "Rating and feedback"; APP-UX-083).
  String get feedbackLabel;

  /// The page's words above the studio's address, the owner's example
  /// put plainly: "Did you find a problem? Do you have a suggestion or
  /// feedback for us? Please send us an email at:". The address stands on
  /// its own line under it; it is an address, not a word.
  String get feedbackAsk;

  /// The heading of the three ticks, "Include in the email:", and the
  /// ticks: what the email may say about the phone and the game. Each
  /// tick's label also begins its line in the email ("App version: ...").
  String get feedbackInclude;
  String get feedbackAppVersion;
  String get feedbackPhoneModel;
  String get feedbackLanguage;

  /// The button that opens the phone's email app, "Write an email"; the
  /// subject the email gets, "Ruby Detective Sudoku feedback".
  String get feedbackWrite;
  String get feedbackSubject;

  /// The button that copies the address, what the page says once it is
  /// copied, and what it says when no email app opened.
  String get feedbackCopy;
  String get feedbackCopied;
  String get feedbackNoEmail;

  /// The page's button that opens the game's page on the Play Store,
  /// "Rate the game".
  String get rateLabel;

  /// The menu entry that opens the phone's share sheet, "Share the game"
  /// (owner, 2026-12-19; APP-UX-084), and the one sentence it shares
  /// before the store's link (owner, 2026-12-19, approved: "Ruby
  /// Detective Sudoku, a logic puzzle with a small mystery inside.").
  String get shareLabel;
  String get shareMessage;

  /// The licences page (owner, 2026-12-05; APP-UX-024): the thanks at its
  /// top, the hint of its search box, its three ticks and what it says
  /// when nothing matches.
  String get licencesThanks;
  String get licencesSearchHint;
  String get licencesTitleTick;
  String get licencesContentTick;
  String get licencesCaseTick;
  String get licencesNothing;

  /// The hint inside the glossary's empty search box (owner, 2026-12-09,
  /// N4; APP-UX-004): "Search the glossary". When nothing matches, the
  /// glossary says [licencesNothing] ("Nothing found."), as the licences
  /// page does.
  String get glossarySearchHint;

  /// Under the case bar when its top is tapped, where the title was until
  /// 2026-12-05 (owner: "please remove the level titles"; APP-UX-022): the
  /// case's [number] in its list and the name of its level, "Case 12 ·
  /// Easy"; a case made on request has no number, and says its level
  /// alone ("Easy").
  String caseLine(int? number, Tier tier);

  String get randomLabel;
  String get randomMaking;
  String get randomMakingLong;
  String get randomCancel;

  /// The button beside "Back to the list" on the solved card of a case
  /// made on request: makes another of the same level and story (owner,
  /// 2026-12-01; GEN-037).
  String get randomAnother;

  String get noticeBlocked;

  /// [noticeBlocked] in a Cats case: "No cat can go there." (owner,
  /// 2026-12-05, problem 97, approved; Detective and Christmas keep
  /// [noticeBlocked]).
  String get noticeNoCat;

  /// The water rule of a Cats case (GEN-070): "Cats don't go in the
  /// water.", a rule line, a line of the cat rules card and what a tap on
  /// the water says (owner, 2026-12-05, problem 97, "Say the rule").
  String get catsWaterRule;

  /// [catsWaterRule] for a Cats case whose water holds a boat, a raft or a
  /// canoe a cat may sit on: "Cats don't go in the water, but they can sit
  /// in a boat." (owner, 2026-12-09, R16; GEN-070), "... sit on a raft.",
  /// "... sit in a boat, on a raft or in a canoe.". [floats] is not empty,
  /// each once, in the order of [CatFloat].
  String catsWaterFloatRule(List<CatFloat> floats);
  String get noticeMisfit;
  String get noticeSolved;
  String get noticeNoRandomCase;

  /// The last line of the card of [person] of case [c] when they stand on
  /// a wrong square, in one line in every story (owner, 2026-12-02;
  /// APP-GAM-015): "Wrong square: " and the first reason a hint would
  /// give, [why]. A statement of theirs that is not true there is said
  /// of that square ("Wrong square: this square is not in row 3."), but
  /// only a statement about their own square (`Is`); a clash names who is
  /// in the way ("Wrong square: Beth shares row 2 with Anna."); without a plain reason, "Wrong square." The person can
  /// be the silent piece (a lost thing, a mouse, what is lost).
  String wrongSquare(CaseDef c, int person, WrongWhy why, Mode mode);

  /// The buttons and marks of the case screen.
  String get hintButton;
  String get restartButton;

  /// The undo arrow of the case bar (owner, 2026-12-02; APP-GAM-005).
  String get undoButton;

  /// The X button of the case bar, left of the undo arrow: on, a tap puts
  /// or takes away the player's cross (owner, 2026-12-04; APP-GAM-017).
  String get xModeButton;

  String get closeButton;

  /// The button over a zoomed grid that brings all of it back into view.
  String get zoomResetButton;
  String get moreButton;
  String get fitsMark;
  String get doesNotFitMark;
  String get caseSolved;
  String get nextCase;
  String get nextLesson;
  String get backToList;

  /// The buttons of a lesson's walkthrough (since 2026-12-03 a strip under
  /// the top bar, with Previous, Next and an X; APP-GAM-008). Next reads
  /// [walkYourMove], off, while the step waits for a move.
  String get walkNext;
  String get walkDone;
  String get walkYourMove;

  /// The full-width button under a lesson whose walkthrough was closed:
  /// [walkResume] when it was closed after its first step (it reopens
  /// there), else [walkStart] (owner, 2026-12-03; APP-GAM-008).
  String get walkStart;
  String get walkResume;

  /// The end of the tutorial (owner, 2026-12-03; tutorial audit B7, A7;
  /// APP-GAM-008): the line on the last lesson's solved card, "That was
  /// the last lesson.", and its button, "Back to the cases"; and the
  /// label of the lesson button once the lesson is finished, "Replay the
  /// lesson" (it clears the board, so it is not "Start tutorial").
  String get lastLessonLine;
  String get backToCases;
  String get replayLesson;

  /// Back in a lesson asks first (owner, 2026-12-02; APP-GAM-008): "Leave
  /// the lesson? You will start it again from the beginning.", and its
  /// two answers, "Leave" and "Stay".
  String get lessonLeaveAsk;
  String get lessonLeave;
  String get lessonStay;

  // ------------------------------------------------------------------
  // Book codes (docs/features/BookCodes.md; APP-UX-035). English approved
  // by the owner on 2026-12-09.
  // ------------------------------------------------------------------

  /// The fourth door of the main page, last: "Book".
  String get bookDoorLabel;

  /// The line on the Book door: "Play a case from the printed books."
  String get bookDoorLine;

  /// The bar of the Book door's page: "Cases from the books".
  String get bookPageTitle;

  /// The line above the box: "Type the 6-digit code in the case heading
  /// in the book." (owner, 2026-12-18)
  String get bookCodePrompt;

  /// Over the last three book cases opened: "Opened before".
  String get bookRecentHeading;

  /// Six digits within two of a known code: "There might be a typo in
  /// that code. Check each digit." (owner, 2026-12-18)
  String get bookCodeTypo;

  /// Six digits far from every known code, or more than six: "The game
  /// doesn't recognise this book code. Check the code or update the game."
  /// (owner, 2026-12-18)
  String get bookCodeUnknown;

  /// A character that is not a digit: "A book code has only digits."
  String get bookCodeNotDigit;

  /// The menu entry that leads to the Book door's page: "Book code".
  String get bookCodeMenu;

  /// The one button of a solved book case: "Back".
  String get bookBack;

  /// The card of a book case: "Volume 1 · Detective · Case 48", made of
  /// [bookVolume], [modeLabel] and [bookCase].
  String bookCardLine(int volume, Mode mode, int number) =>
      '${bookVolume(volume)} · ${modeLabel(mode)} · ${bookCase(number)}';

  /// The line of a book case's bar: "Volume 1 · Case 48".
  String bookBarLine(int volume, int number) =>
      '${bookVolume(volume)} · ${bookCase(number)}';

  // The book icon on a case of a printed book (owner, 2026-12-09, TODO 285;
  // APP-UX-036). PROPOSED COPY: the English awaits the owner's approval.

  /// What the small book icon on the case bar says to a screen reader and
  /// in its tooltip: "In the printed book".
  String get bookMarkButton;

  /// A heading or a row label of the two tables of the card the icon opens
  /// (owner, 2026-12-13: "present the information in tabular form with
  /// rows for table Book: Title, volume, edition, case, page, app code. and
  /// a table App mode, difficulty, case"): "Book", "Title", "Volume",
  /// "Edition", "Case", "App code"; "App", "Mode", "Difficulty". PROPOSED
  /// COPY (2026-12-13). Until 2026-12-13 a title line "Volume 1 · Edition
  /// 1 · Case 48" and a sentence that said it again (`bookMarkTitle`,
  /// `bookMarkBody`).
  String bookFact(BookFact fact);

  /// The line under the tables, over the address of the website: "Find out
  /// more on our website." (the owner's words, 2026-12-09 and 2026-12-13).
  String get bookMoreOnSite;

  // The menu's "Book code" during a case (owner, 2026-12-11: "When clicking
  // book code from the menu, during a game, we should show the same window
  // as when you click the book icon. In that window we should show the App
  // code too. We should have a button 'Play a grid from a book' which would
  // ask you if you want to quit the current game"). APP-UX-039.

  /// The line of that card under its title: "App code 482-913", the books'
  /// own [BookLine.appCode] with [code] put in, so that the app and the book
  /// say it in the same words. [code] is formatted, `482-913`.
  String appCodeLine(String code) =>
      bookLine(BookLine.appCode).replaceAll('{code}', code);

  /// The card's sentence on a case of no printed book: "This case is not in
  /// a printed book." PROPOSED COPY (2026-12-11).
  String get bookNotInBook;

  /// The card's button that leads to the Book door's page: "Play a grid
  /// from a book" (the owner's words, 2026-12-11).
  String get bookPlayFromBook;

  /// Asked before that button leaves an unsolved case: "Quit the current
  /// case?" PROPOSED COPY (2026-12-11). Its answers are [yesButton] and
  /// [noButton].
  String get bookQuitAsk;

  /// "Yes" and "No", the answers of [bookQuitAsk].
  String get yesButton;
  String get noButton;

  // ------------------------------------------------------------------
  // The lists' filter, "Hide grids" and the Recent door (owner,
  // 2026-12-12; APP-UX-040 to APP-UX-042). PROPOSED COPY: the English
  // awaits the owner's approval; the other languages are agent drafts.
  // ------------------------------------------------------------------

  /// The filter icon on a list's bar (its tooltip) and the heading of its
  /// sheet: "Filter".
  String get filterButton;

  /// The fields of the sheet: "Location", "Size", "Book", "Edition",
  /// "Difficulty".
  String get filterLocation;
  String get filterSize;
  String get filterBook;
  String get filterEdition;
  String get filterDifficulty;

  /// The sheet's button and the empty list's: "Clear".
  String get filterClear;

  /// A list the filter leaves empty: "No case matches this filter."
  String get filterNoMatch;

  /// The switch of the sheet: "Hide grids" (on by default).
  String get hideGrids;

  /// The three chips of a mode list's Book field, one chosen (owner,
  /// 2026-12-13: "From the book", "Not from the book", "Any", the
  /// default): the cases printed in the books, the others, or all.
  String get filterFromBook;
  String get filterNotFromBook;
  String get filterAnyBook;

  /// The first door of the main page: "Recent".
  String get recentDoorLabel;

  /// The line on it: "The cases you played last, in every mode."
  String get recentDoorLine;

  /// The Recent page before any case was played: "No case played yet."
  String get recentEmpty;

  /// A chip of the Book page's filter: "Volume 1 · Detective".
  String bookFilterName(int volume, Mode mode) =>
      '${bookVolume(volume)} · ${modeLabel(mode)}';

  /// The second line of a Recent row: "Detective · Winter Town", the mode
  /// and the place ([place] a setting id).
  String recentLine(Mode mode, String place) =>
      '${modeLabel(mode)} · ${name(NameKind.place, place)}';

  // ------------------------------------------------------------------
  // The printed books (docs/features/Books.md; APP-L10N-004, 2026-12-08)
  // ------------------------------------------------------------------
  //
  // The books' own words: everything a page prints that is not a sentence
  // of the game. Methods, not getters, so that the marked wording of the
  // screen tests need not list them. Every number is given, never left as
  // a placeholder: a language puts it where its grammar wants it, with
  // the plural it asks for.

  /// A fixed line of the books.
  String bookLine(BookLine line);

  /// A line of the books in the story of [mode].
  String bookModeLine(BookModeLine line, Mode mode);

  /// The plainer explanation of glossary term [id] of 2026-12-08, or null:
  /// "Row and column", "Others in the area", "The only one" and
  /// "Statements about everyone", in the story of [mode] (owner, the review
  /// of the en-US book; then "Yes, game too, every language", the same
  /// day). Each language's [termText] answers with it first, so the game's
  /// cards and the books say one text. Kept in the `<code>_book.dart` files,
  /// where they were written for the books.
  String? plainTermText(String id, Mode mode);

  /// The head of a case's pages and of its solution: "Case 12".
  String bookCase(int number);

  /// Over a chapter's name: "Chapter 1".
  String bookChapter(int number);

  /// The page a line of a chapter points to: "page 10". [page] is the
  /// number as the page prints it (the book maker gives a mark it puts a
  /// page field in place of).
  String bookPage(String page);

  /// What follows a link under a grid, before the next: ": page 10.".
  /// [page] as in [bookPage].
  String bookPageAfter(String page);

  /// Who the line under a case's head counts: "3 people", "4 cats", "5
  /// characters". [n] is already the count (the kitten counted with the
  /// cats).
  String bookCast(int n, Mode mode);

  /// Under an object on a chapter's page that covers more than one
  /// square: "2 squares", "2 or 3 squares" ([most] the larger size when it
  /// comes in two).
  String bookSquares(int squares, [int? most]);

  /// The line of the title page: "60 cases · 12 places · from 4×4 to
  /// 9×9". [from] and [to] are sizes as the books print them ("4×4").
  String bookTitleCounts(int cases, int places, String from, String to);

  /// The question the answer is written under, a case of [c] told in
  /// [mode]: "Who found the ruby?".
  String bookAsk(CaseDef c, Mode mode);

  /// "Volume 1", in the book's name.
  String bookVolume(int number);

  /// "Edition 1": the printing of a volume, on the card of the book icon
  /// (2026-12-09, TODO 285; APP-UX-036). No book prints it yet.
  String bookEdition(int number);

  /// The language as a book's name says it: "English", "English (US)",
  /// "Română" (owner, 2026-12-08: the book is "Volume 1", its language and
  /// its mode).
  String bookLanguage();

  /// A level in the line of the contents: "very easy" (the list is "(very
  /// easy, easy)").
  String bookLevel(Tier tier);

  /// The line at the foot of the shop's first picture: "60 cases · 12
  /// places · A4 and Letter".
  String bookPromoCover(int cases, int places);

  /// The first line of the list of what a download holds: "142 pages, full
  /// colour".
  String bookPromoPages(int pages);

  /// A line of the same list: "60 cases in 12 chapters".
  String bookPromoCases(int cases, int chapters);

  /// The title of the shop's picture of the levels: "From 4×4 to 9×9".
  String bookFromTo(String from, String to);
}
