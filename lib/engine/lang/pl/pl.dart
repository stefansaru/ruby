/// Polish (docs/process/AddingALanguage.md).
///
/// This file belongs to the translator of Polish. Nothing outside this
/// folder changes for the language: lang.dart already lists [WordingPl],
/// and offers it once [WordingPl.ready] says true.
///
/// The parts:
///
///   pl_grammar.dart     agreement of the past tense, the three shapes a
///                       noun takes after a number, the noun types
///   pl_people.dart      the names of the people, declined
///   pl_objects.dart     objects, door and window, looks, finds, lost things
///   pl_plurals.dart     the objects' plurals for the rule lines
///   pl_areas.dart       areas (each with its preposition), places, grids
///   pl_names.dart       `knows`, `name`, `forms`, the small pieces
///   pl_statements.dart  statements, case rules
///   pl_story.dart       the card of the silent piece, the solved line,
///                       hints, "How to play"
///   pl_ui.dart          menus, buttons, notices, lesson placeholders
///   pl_glossary.dart    the glossary's titles and explanations
///   pl_lessons.dart     the thirteen lessons
///
/// THE TERMINOLOGY. One Polish word per term, in every statement, hint,
/// glossary text and lesson:
///
///   square            pole (pola, pól). The usual word of Polish puzzles
///                     and board games; "kratka" is a square of paper and
///                     "kwadrat" a shape.
///   row               rząd (w rzędzie 3). Not "wiersz": people stand "w
///                     rzędzie", and to a child "wiersz" is a poem.
///   column            kolumna (w kolumnie 2)
///   a square's name   kolumna 2, rząd 3 (after "na polu": nominative)
///   line              linia: a row or a column, in the hints only
///   grid              plansza (na planszy)
///   area              obszar (w obszarze)
///   object            obiekt ("przedmiot" does not fit a tree or a cow)
///   in (an area)      w / na / przy / wśród / u / za, as the area asks:
///                     w kuchni, na pokładzie, przy wejściu
///   on (an object)    na; w for what one sits inside: w aucie, w łódce
///   beside            obok (+ genitive)
///   in front of       przed (+ instrumental): przed drzwiami, przed oknem
///   on exactly N sides   z dokładnie N stron (z 1 strony)
///   side of a square  bok (in explanations: a door is "na boku pola")
///   edge              krawędź (na krawędzi planszy). Not "brzeg": that is
///                     a shore, and the game has shores as areas.
///   corner            róg (w rogu planszy, w rogu swojego obszaru)
///   outline, wall     obrys planszy, ściana
///   in the row / in the column   w swoim rzędzie / w swojej kolumnie
///   see               widzieć (widział stół, nie widział stołu)
///   above, below      w wyższym / niższym rzędzie niż Anna (2026-12-03;
///                     "w rzędzie wyżej" read as one row up); wyżej,
///                     niżej when no row is said
///   left, right       na lewo, na prawo (w kolumnie na lewo od Anny)
///   exactly           dokładnie
///   diagonal          przekątna (na tej samej przekątnej); diagonally:
///                     na ukos
///   step              krok (3 kroki od Anny); also a step of a hint
///   same area         ten sam obszar (w tym samym obszarze co Anna)
///   same grid         ta sama plansza
///   same position     to samo miejsce (..., ale na innej planszy)
///   alone             sam / sama
///   alone with        sam z / sama z (+ instrumental)
///   other(s)          inny, inna, inne, innych
///   the only one      tylko on / tylko ona
///   everyone          wszyscy; nobody: nikt; every: każdy; none: żaden
///   everyone except   wszyscy oprócz (nikt oprócz)
///   more              więcej
///   next to (no-touch rule)   sąsiadować; squares "stykają się"
///   statement         wypowiedź (f.; "zeznanie", testimony to the police,
///                     until the open rows of 2026-12-07)
///   hint              podpowiedź
///   case              sprawa
///   rule              zasada
///   false, a lie      fałszywe (To fałsz: ...), kłamstwo
///   lost, found       zagubiony, znalazł / znalazła (Detective since
///                     2026-12-07, owner, problems 109 and 110; "złodziej,
///                     skradziony" from 2026-12-02; agent's draft, TODO 142)
///   person, people    osoba, osoby, osób
///   man, woman        mężczyzna, kobieta
///   cat(s)            kot, koty, kotów; male and female: kocur, kotka
///                     (owner, 2026-12-03; samiec, samica from 2026-12-01
///                     to 2026-12-03); with the mouse in
///                     the silent place, those counted: zwierzak, and
///                     the statement says so: "Licząc też myszkę, ..."
///                     (2026-12-03); the mouse is "myszka", never named
///   Santa, Mrs Claus  Mikołaj, Pani Mikołajowa (owner, 2026-12-03)
///   the cast of Christmas   postać, postacie; pan, pani
///   to tap, to place, to lift off   dotknij (+ genitive), postaw, zdejmij
///   card, token       karta, pionek
///   tick, cross       ptaszek, krzyżyk
///
/// The player is addressed in the second person singular, as a friend:
/// "Dotknij", "Postaw", "Znajdź".
library;

import '../base.dart';
import '../language.dart';
import 'pl_book.dart';
import 'pl_cat_names.dart';
import 'pl_glossary.dart';
import 'pl_names.dart';
import 'pl_statements.dart';
import 'pl_story.dart';
import 'pl_ui.dart';

class WordingPl extends WordingBase
    with PlNames, PlStatements, PlStory, PlHints, PlUi, PlGlossary, PlBook {
  const WordingPl();

  @override
  Language get language => Language.pl;

  @override
  Map<String, String> get catNames => plCatNames;

  @override
  bool get ready => true;
}
