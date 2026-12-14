/// Romanian (docs/process/AddingALanguage.md).
///
/// This file belongs to the translator of Romanian. Nothing outside this
/// folder changes for the language: lang.dart already lists [WordingRo],
/// and offers it once [WordingRo.ready] says true.
///
///   ro_names.dart       objects, areas, grids, places, finds, lost things
///   ro_statements.dart  statements, case rules
///   ro_story.dart       the card of the silent piece, the solved line,
///                       hints, "How to play"
///   ro_ui.dart          menus, buttons, notices, lesson placeholders
///   ro_glossary.dart    the glossary's titles and explanations
///   ro_lessons.dart     the thirteen lessons
///
/// THE TERMINOLOGY. One Romanian word per term, everywhere: statements,
/// hints, glossary, lessons.
///
/// | English | Romanian | Note |
/// |---|---|---|
/// | square | căsuță (căsuța, căsuțe) | what Romanian Sudoku and crossword players call a cell; "pătrat" is the shape, "pătrățel" is a notebook's |
/// | row | rând (rândul 3) | "pe rândul 3" |
/// | column | coloană (coloana 2) | "pe coloana 2"; a square is "coloana 2, rândul 3" |
/// | grid | grilă | "la **etaj**" (2026-12-12) |
/// | area | zonă | not "cameră": the Sea and the Street are areas too |
/// | object | obiect | |
/// | in (an area) | în; pe, la, printre for some areas | each area keeps its preposition |
/// | on (an object) | pe | |
/// | beside | lângă | never said of anything else: two pieces that touch are "pe căsuțe vecine" |
/// | in front of | în fața (unei uși, unei ferestre) | |
/// | on exactly N sides | pe exact N laturi | "avea câte un copac pe exact 2 laturi" |
/// | edge | margine (marginea grilei) | |
/// | corner | colț (al grilei, al zonei) | |
/// | in the row / column | pe rândul său / pe coloana sa | |
/// | see | a vedea ("putea vedea") | |
/// | above, below | mai sus, mai jos (decât) | a comparison: no genitive of a name is needed; never "pe un rând mai sus" (owner, 2026-12-03, problem 59) |
/// | left, right | mai la stânga, mai la dreapta (decât) | |
/// | exactly | exact | |
/// | diagonal | diagonală | |
/// | step | pas, pași | |
/// | same area | aceeași zonă | |
/// | alone | singur, singură | |
/// | alone with | singur cu, singură cu | |
/// | other(s) | "mai era", "mai erau" | "În zona sa mai erau exact 2 persoane." |
/// | the only one | doar el, doar ea | "singurul" would be too close to "singur" |
/// | everyone except | toți în afară de | |
/// | more | mai mulți, mai multe | |
/// | statement | afirmație | the word of school logic: an "afirmație" is true or false |
/// | hint | indiciu | |
/// | case | caz | |
/// | rule | regulă | |
/// | the silent piece (what was lost) | ce a fost pierdut; "rubinul pierdut" | since 2026-12-07 (owner, problems 109 and 110; "ce a fost furat" from 2026-12-02, GEN-059); agent draft, TODO 142 |
/// | the one who found it | cel care a găsit rubinul, cea care a găsit rubinul | "a găsit" for what they did ("hoțul", "a luat" from 2026-12-02 until 2026-12-07) |
/// | person, people | persoană, persoane; bărbat, femeie | |
/// | cat(s) | by sex: motan, motani (tom) and pisică, pisici (she-cat); counted by a look: pisică, pisici ("exact **1** pisică cu **pălărie**", "Toate pisicile cu **pălărie**"), which may mean any cat | owner, 2026-12-03: "Pisici plural is acceptable to sometimes mean any cat" ("mascul, femelă" from 2026-12-01 until then); the mouse is a thing the sentence names ("Dacă numărăm și **șoricelul**, ...", owner 2026-12-08), not an "animal" counted with the cats (owner, 2026-12-03, "Cat cards say it") |
/// | (Christmas) | personaj, personaje (neuter); băiat, fată | owner, 2026-12-08: personaj ("caractere" means letters or traits); prieten until then |
/// | to place | a pune ("pune-l", "pune-o") | |
/// | to tap | a atinge | |
/// | card, tab, token, tick, mark | cartonaș, etichetă, pion, bifă, semn | |
/// | taken (a row) | ocupat | |
/// | next to (the no-touch rule) | pe o căsuță vecină cu | |
library;

import '../base.dart';
import '../language.dart';
import 'ro_book.dart';
import 'ro_cat_names.dart';
import 'ro_glossary.dart';
import 'ro_names.dart';
import 'ro_statements.dart';
import 'ro_story.dart';
import 'ro_ui.dart';

class WordingRo extends WordingBase
    with
        RoNames,
        RoCommon,
        RoStatements,
        RoStory,
        RoHints,
        RoUi,
        RoGlossary,
        RoBook {
  const WordingRo();

  @override
  Language get language => Language.ro;

  @override
  Map<String, String> get catNames => roCatNames;

  @override
  bool get ready => true;
}
