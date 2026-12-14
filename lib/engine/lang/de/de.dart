/// German (docs/process/AddingALanguage.md). Agent draft of 2026-12-07:
/// the owner brought German back that day ("please translate to German and
/// Italian"); no native speaker has read it (TODO 142). Reviewed by
/// ChatGPT only (owner, 2026-12-07: Gemini "too expensive").
///
/// The sentences are in the mixins, as English has them:
///
///   de_names.dart       the noun types, the tables of names, the pieces
///   de_statements.dart  statements, case rules
///   de_story.dart       the card of the silent piece, the solved line,
///                       hints, "How to play"
///   de_ui.dart          menus, buttons, notices, lesson placeholders
///   de_glossary.dart    the glossary's titles and explanations
///   de_lessons.dart     the fifteen lessons
///
/// THE TERMINOLOGY (one German word per term, everywhere: statements,
/// hints, glossary, lessons):
///
///   square            Feld (das)
///   row               Zeile
///   column            Spalte
///   grid              Raster (das)
///   area              Bereich (der)
///   object            Gegenstand
///   in (an area)      in; the area's own preposition where German has
///                     one: "auf der Terrasse", "am Ufer", "im Garten"
///   on (an object)    auf ("in" a tree, a box, a vehicle)
///   beside            neben
///   in front of       vor
///   on exactly N sides  auf genau N Seiten
///   edge              Rand ("am Rand des Rasters")
///   corner            Ecke ("in einer Ecke des Rasters", "... seines
///                     Bereichs")
///   in the row        in seiner/ihrer Zeile
///   in the column     in seiner/ihrer Spalte
///   see               sehen ("Er konnte einen Brunnen sehen"); of a
///                     square "von diesem Feld aus sieht man ..."
///   above, below      weiter oben, weiter unten (als ...): any row
///   left, right       weiter links, weiter rechts (als ...): any column
///   exactly           genau
///   diagonal          Diagonale
///   step (distance)   Schritt, Schritte
///   step (of a hint)  Schritt ("Schritt 2 von 5"), as English
///   same area         im selben Bereich
///   same grid         auf demselben Raster
///   same position     an der gleichen Stelle
///   alone             allein
///   alone with        allein mit
///   other(s)          andere ("mit genau 2 anderen")
///   the only one      der/die einzige ... ("die einzige Person, die")
///   everyone except   alle außer (denied: "niemand außer")
///   everyone          alle (denied: "niemand", "kein Mann")
///   more              mehr
///   statement         Aussage
///   hint              Tipp
///   case              Fall
///   rule              Regel
///   what was lost     das Verlorene ("der verlorene Rubin"); never a theft
///                     word (GEN-060; owner, 2026-12-07)
///   found (it)        hat ... gefunden
///   person, people    Person, Personen
///   man, woman        Mann, Frau
///   cat(s)            Katze(n); a tom "Kater", a she-cat "Katzendame"
///                     (the soft words, owner, 2026-12-03)
///   character(s)      Figur(en), feminine for boys and girls alike
///                     (owner, 2026-12-08; "Freund(e)" until then);
///                     boy "Junge", girl "Mädchen"
///   next to (the no-touch rule)  auf benachbarten Feldern, Nachbarfeld;
///                     never "neben"
///   card, tick, cross Karte, Haken, Kreuz
///   to tap            tippen
///
/// The player is addressed with "du", as German games for children do.
library;

import '../base.dart';
import '../language.dart';
import 'de_book.dart';
import 'de_cat_names.dart';
import 'de_glossary.dart';
import 'de_names.dart';
import 'de_statements.dart';
import 'de_story.dart';
import 'de_ui.dart';

class WordingDe extends WordingBase
    with
        DeCommon,
        DeNames,
        DeStatements,
        DeStory,
        DeHints,
        DeUi,
        DeGlossary,
        DeBook {
  const WordingDe();

  @override
  Language get language => Language.de;

  @override
  Map<String, String> get catNames => deCatNames;

  /// On the menu as a draft (owner's ruling of 2026-12-01 for every
  /// unreviewed language; TODO 142).
  @override
  bool get ready => true;
}
