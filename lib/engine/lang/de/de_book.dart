/// The words of the printed books in German (docs/features/Books.md;
/// APP-L10N-004, 2026-12-08). Agent draft of the English of
/// en/en_book.dart, read by ChatGPT only (owner, 2026-12-07: ChatGPT for
/// review), no native speaker (TODO 142). The words of the game are kept:
/// "Feld", "Raster", "Bereich", "Aussage", "Fall", "Haken", "Kreuz", and
/// "du".
library;

import '../../model.dart';
import '../../story.dart';
import '../../tier.dart';
import '../base.dart';
import '../words.dart';
import 'de_names.dart';

mixin DeBook on WordingBase, DeCommon {
  @override
  String bookLine(BookLine line) => switch (line) {
    BookLine.contents => 'Inhalt',
    BookLine.howToPlay => 'So wird gespielt',
    BookLine.stuck => 'Wenn du nicht weiterkommst',
    BookLine.tip1 =>
      'Nimm einen Bleistift. Schreib einen Buchstaben auf ein Feld, wenn du '
          'sicher bist, und ein kleines Kreuz auf ein Feld, auf dem niemand '
          'sein kann.',
    BookLine.tip2 =>
      'Fang mit Aussagen an, die nur wenige Felder übrig lassen: etwa '
          'wenn jemand auf einem Gegenstand, in einer bestimmten Zeile und '
          'Spalte oder in einem kleinen Bereich war.',
    BookLine.tip3 =>
      'Sobald du jemanden gesetzt hast, streiche die anderen Felder in '
          'seiner Zeile und Spalte durch.',
    BookLine.tip4 =>
      'Bleibt in einer Zeile oder Spalte nur noch ein mögliches Feld, '
          'steht dort entweder jemand, oder dort liegt das Verlorene.',
    BookLine.tip5 =>
      'Lies nach jedem Setzen noch einmal eine Aussage. Auch eine '
          'Aussage, die dir anfangs kaum weiterhalf, lässt jetzt vielleicht '
          'nur noch ein Feld übrig.',
    BookLine.tip6 =>
      'Sagt eine Aussage, dass jemand allein war, war das Verlorene '
          'nicht in seinem Bereich.',
    BookLine.wordsTitle => 'Was die Wörter bedeuten',
    BookLine.wordsNote =>
      'Ein farbig hinterlegtes Feld mit Haken kommt nach der Aussage '
          'infrage. Ein rotes Kreuz markiert ein Feld, das nicht infrage '
          'kommt. Ein Buchstabe im Kreis steht für jemanden, den du schon '
          'gesetzt hast.',
    BookLine.seeTitle => 'Was du auf dem Raster siehst',
    BookLine.canBeOnTitle => 'Darauf kannst du stehen',
    BookLine.canBeOnNote =>
      'In einer Aussage kann stehen, dass jemand auf einem dieser '
          'Gegenstände war.',
    BookLine.nobodyOnTitle => 'Darauf kann niemand stehen',
    BookLine.nobodyOnNote =>
      'Sie füllen ihr Feld. Du kannst neben einem solchen Gegenstand '
          'stehen.',
    BookLine.doorsTitle => 'Türen und Fenster',
    BookLine.doorsNote =>
      'Sie sitzen in den Wänden. Wer auf dem Feld daneben steht, steht davor.',
    BookLine.areasTitle => 'Die Bereiche',
    BookLine.areasNote =>
      'Nicht jedes Raster zeigt alle Bereiche. Der Name eines Bereichs steht '
          'auf einem Schild.',
    BookLine.practice => 'Probier hier deine Ideen aus',
    BookLine.solution => 'Lösung',
    BookLine.solutions => 'Lösungen',
    BookLine.notes => 'Notizen',
    BookLine.promoSpread => 'Links die Aussagen, rechts das Raster',
    BookLine.promoSpreadSub =>
      'Lies, was alle sagen. Finde heraus, wo alle waren.',
    BookLine.promoLearn => 'In fünf Minuten gelernt',
    BookLine.promoLearnSub =>
      'Die Regeln auf einer Seite, jedes Wort mit einem Bild.',
    BookLine.promoWords => 'Jedes Wort hat genau eine Bedeutung',
    BookLine.promoWordsSub =>
      'Neben, über, allein: Zu jedem dieser Wörter gibt es ein kleines '
          'Raster.',
    BookLine.promoLevelsSub =>
      'Von sehr leichten bis zu den schwersten Fällen, Kapitel für '
          'Kapitel.',
    BookLine.promoSolutions => 'Mit allen Lösungen',
    BookLine.promoSolutionsSub =>
      'Jeder Fall hat genau eine Lösung, vom Computer geprüft.',
    BookLine.promoGet => 'Das bekommst du',
    BookLine.promoGetSub =>
      'Druck die gewünschten Seiten so oft aus, wie du magst.',
    BookLine.promoFormats => 'PDF in A4 und PDF in US Letter',
    BookLine.promoHowTo => 'Spielanleitung und Bilderglossar',
    BookLine.promoAtBack => 'Alle Lösungen am Ende',
    // Owner, 2026-12-08: the HTML books' page range and the links
    // between a spread's cards and its grids.
    BookLine.pagesRange => 'Seiten {from}–{to}',
    // Book codes (owner, 2026-12-09; docs/features/BookCodes.md).
    BookLine.appCode => 'App-Code {code}',
    // Agent draft (2026-12-10, TODO 296), read by nobody fluent: the last
    // tip of "Wenn du nicht weiterkommst"; the tip of the book code until
    // then.
    BookLine.stuckApp =>
      'In der App führt dich ein Tipp Schritt für Schritt durch den Fall, '
          'direkt auf dem Raster, und nennt zu jedem Schritt den Grund. '
          'Dieses Buch zeigt nur die gelösten Raster, ab Seite {page}. Mehr '
          'dazu auf jini.solutions/ruby.',
    // Agent draft (2026-12-10, TODO 295), read by nobody fluent.
    BookLine.examples => 'Beispiele',
    // The copyright page (owner, 2026-12-10, TODO 298). Agent draft, read
    // by nobody fluent; the font and holder names stay as in English.
    BookLine.firstEdition => 'Erste Auflage, {year}',
    // Agent draft (2026-12-12), read by nobody fluent.
    BookLine.appVersion =>
      'Die Fälle entsprechen Version {version} der App. Mehr über die App '
          'auf unserer Website.',
    BookLine.rights => '© {year} Jini Solutions. Alle Rechte vorbehalten.',
    BookLine.noCopy =>
      'Soweit gesetzlich nicht anders erlaubt, darf kein Teil dieses Buches '
          'ohne vorherige schriftliche Genehmigung des Verlags in irgendeiner '
          'Form oder mit irgendwelchen Mitteln vervielfältigt, in einem '
          'Datenabrufsystem gespeichert oder übertragen werden.',
    BookLine.pdfLicence =>
      'Diese PDF-Datei ist für deinen persönlichen, nicht kommerziellen '
          'Gebrauch lizenziert. Du darfst für deinen eigenen Gebrauch so '
          'viele Exemplare ausdrucken, wie du möchtest. Du darfst die Datei '
          'oder ihre Seiten weder digital noch gedruckt weitergeben, '
          'verkaufen oder verbreiten.',
    // Agent draft (2026-12-09, TODO 281), read by nobody fluent: the worked
    // line under the books' picture of "Eine falsche Aussage".
    BookLine.liarExample =>
      'Ben sagte, er sei in **Zeile 4**. Er ist in Zeile 3, also ist seine '
          'Aussage die **falsche**.',
  };

  @override
  String bookModeLine(BookModeLine line, Mode mode) => switch (line) {
    BookModeLine.sub => switch (mode) {
      Mode.detective => 'Logikrätsel um verlorene Schätze',
      // Owner, 2026-12-10 (TODO 315): not only about the mouse.
      Mode.cat => 'Logikrätsel mit Katzen',
      Mode.christmas => 'Logikrätsel zu Weihnachten',
    },
    BookModeLine.story => switch (mode) {
      Mode.detective =>
        'Etwas ist verloren gegangen. Alle sagen, wo sie waren. Einer von '
            'ihnen hat es gefunden.',
      Mode.cat =>
        'Jede Katze sagt, wo sie war. Eine von ihnen hat die Maus gefunden.',
      Mode.christmas =>
        'An Heiligabend geht etwas verloren. Alle sagen, wo sie waren. '
            'Wer hat es gefunden?',
    },
    BookModeLine.lastTip => switch (mode) {
      Mode.detective =>
        'Manche Aussagen grenzen ein, wo der verlorene Gegenstand sein '
            'kann. Du kannst sie nutzen, bevor alle gesetzt sind.',
      Mode.cat =>
        'Manche Aussagen helfen dir, die Suche nach der Maus oder nach '
            'dem, was sonst versteckt ist, einzugrenzen. Du kannst sie '
            'nutzen, bevor alle Katzen gesetzt sind.',
      Mode.christmas =>
        'Manche Aussagen grenzen ein, wo das Verlorene sein kann. Du '
            'kannst sie nutzen, bevor alle Figuren gesetzt sind.',
    },
    BookModeLine.step1 => switch (mode) {
      Mode.detective =>
        '**Lesen.** Auf der Karte jeder Person stehen ihre Aussagen. Alle '
            'sind wahr, außer wenn der Fall sagt, dass genau eine falsch ist.',
      Mode.cat =>
        '**Lesen.** Auf der Karte jeder Katze stehen ihre Aussagen. Alle '
            'sind wahr, außer wenn der Fall sagt, dass genau eine falsch ist.',
      Mode.christmas =>
        '**Lesen.** Auf der Karte jeder Figur stehen ihre Aussagen. Alle '
            'sind wahr, außer wenn der Fall sagt, dass genau eine falsch ist.',
    },
    BookModeLine.step2 => switch (mode) {
      Mode.detective =>
        '**Setzen.** Setze jede Person auf ein Feld. **Nie zwei** '
            'Personen in einer Zeile oder einer Spalte. Sieh dir die Listen '
            'der Gegenstände im Fall an: Auf manchen kann man stehen, andere '
            'blockieren ihr Feld.',
      Mode.cat =>
        '**Setzen.** Setze jede Katze auf ein Feld. **Nie zwei** Katzen '
            'in einer Zeile oder einer Spalte. Sieh dir die Listen der '
            'Gegenstände im Fall an: Auf manche kannst du eine Katze setzen, '
            'andere blockieren ihr Feld. Katzen gehen nicht ins Wasser.',
      Mode.christmas =>
        '**Setzen.** Setze jede Figur auf ein Feld. **Nie zwei** '
            'Figuren in einer Zeile oder einer Spalte. Sieh dir die Listen '
            'der Gegenstände im Fall an: Auf manchen kann man stehen, andere '
            'blockieren ihr Feld.',
    },
    BookModeLine.step3 => switch (mode) {
      Mode.detective =>
        '**Finden.** **Was verloren ist**, hat keine eigene Karte. Sind '
            'alle gesetzt, bleiben eine Zeile und eine Spalte ohne Person. Wo '
            'sie sich kreuzen, liegt das Verlorene. Im selben Bereich ist '
            'genau eine Person. Sie hat es **gefunden**.',
      Mode.cat =>
        '**Finden.** Die **Maus** hat keine eigene Karte. Das gilt auch, '
            'wenn etwas anderes versteckt oder verloren ist. Sind alle Katzen '
            'gesetzt, bleiben eine Zeile und eine Spalte ohne Katze. Wo sie '
            'sich kreuzen, ist das, was du suchst. Im selben Bereich ist '
            'genau eine Katze. Sie hat es **gefunden**.',
      Mode.christmas =>
        '**Finden.** Was **verloren** ist, hat keine eigene Karte. Sind '
            'alle Figuren gesetzt, bleiben eine Zeile und eine Spalte ohne '
            'Figur. Wo sie sich kreuzen, liegt das Verlorene. Im selben '
            'Bereich ist genau eine Figur. Sie hat es **gefunden**.',
    },
    BookModeLine.example => switch (mode) {
      Mode.detective =>
        'Auf diesem 3×3-Raster ist Anna in Zeile 1 und Spalte 2, Ben in '
            'Zeile 3 und Spalte 1. Für den Rubin bleiben Zeile 2 und Spalte '
            '3. Der Rubin und Ben sind im selben Bereich, Anna nicht: Ben hat '
            'ihn gefunden.',
      Mode.cat =>
        'Auf diesem 3×3-Raster ist Anna in Zeile 1 und Spalte 2, Ben in '
            'Zeile 3 und Spalte 1. Für die Maus bleiben Zeile 2 und Spalte 3. '
            'Die Maus und Ben sind im selben Bereich, Anna nicht: Ben hat sie '
            'gefunden.',
      Mode.christmas =>
        'Auf diesem 3×3-Raster ist Juniper in Zeile 1 und Spalte 2, '
            'Tinsel in Zeile 3 und Spalte 1. Für den Stern bleiben Zeile 2 '
            'und Spalte 3. Der Stern und Tinsel sind im selben Bereich, '
            'Juniper nicht: Tinsel hat ihn gefunden.',
    },
    // The first two of the three examples (owner, 2026-12-10, TODO 295: one
    // per step). Agent draft, read by nobody fluent.
    BookModeLine.exampleRead => switch (mode) {
      Mode.detective || Mode.cat =>
        'Anna sagt, sie sei in **Spalte 2** gewesen. Ihre Aussage lässt die '
            'drei Felder mit Haken zu und kein anderes. Lies jede Karte so.',
      Mode.christmas =>
        'Juniper sagt, sie sei in **Spalte 2** gewesen. Ihre Aussage lässt '
            'die drei Felder mit Haken zu und kein anderes. Lies jede Karte '
            'so.',
    },
    BookModeLine.examplePlace => switch (mode) {
      Mode.detective =>
        'Anna sagt auch, sie sei in der **Küche** gewesen, der obersten '
            'Zeile. Nur ein Feld liegt sowohl in Spalte 2 als auch in der '
            'Küche, also kommt sie dorthin. Streiche die anderen Felder ihrer '
            'Zeile und Spalte durch: Dort kann sonst niemand sein.',
      Mode.cat =>
        'Anna sagt auch, sie sei in der **Küche** gewesen, der obersten '
            'Zeile. Nur ein Feld liegt sowohl in Spalte 2 als auch in der '
            'Küche, also kommt sie dorthin. Streiche die anderen Felder ihrer '
            'Zeile und Spalte durch: Dort kann keine andere Katze sein.',
      Mode.christmas =>
        'Juniper sagt auch, sie sei in der **Küche** gewesen, der obersten '
            'Zeile. Nur ein Feld liegt sowohl in Spalte 2 als auch in der '
            'Küche, also kommt sie dorthin. Streiche die anderen Felder ihrer '
            'Zeile und Spalte durch: Dort kann keine andere Figur sein.',
    },
    BookModeLine.onePerLine => switch (mode) {
      Mode.detective => 'Höchstens eine Person pro Zeile und Spalte.',
      Mode.cat => 'Höchstens eine Katze pro Zeile und Spalte.',
      Mode.christmas => 'Höchstens eine Figur pro Zeile und Spalte.',
    },
    // Per story (owner, 2026-12-09, B4). Agent draft.
    BookModeLine.canBeOnLead => switch (mode) {
      Mode.detective => 'Darauf kannst du stehen:',
      Mode.cat => 'Darauf können Katzen sein:',
      Mode.christmas => 'Darauf können Figuren sein:',
    },
    BookModeLine.nobodyOnLead => switch (mode) {
      Mode.detective => 'Darauf kann niemand stehen:',
      Mode.cat => 'Darauf kann keine Katze sein:',
      Mode.christmas => 'Darauf kann keine Figur sein:',
    },
  };

  @override
  String bookCase(int number) => 'Fall $number';

  @override
  String bookChapter(int number) => 'Kapitel $number';

  @override
  String bookPage(String page) => 'Seite $page';

  @override
  String bookPageAfter(String page) => ': Seite $page.';

  @override
  String bookSquares(int squares, [int? most]) =>
      most == null || most == squares
      ? '$squares Felder'
      : '$squares oder $most Felder';

  @override
  String bookTitleCounts(int cases, int places, String from, String to) =>
      '$cases ${cases == 1 ? 'Fall' : 'Fälle'}  ·  '
      '$places ${places == 1 ? 'Ort' : 'Orte'}  ·  von $from bis $to';

  /// "Wer hat den Rubin gefunden?"
  @override
  String bookAsk(CaseDef c, Mode mode) =>
      'Wer hat ${findEntry(findOf(c, mode)).noun.said(DeCase.acc, DeDet.def)} '
      'gefunden?';

  @override
  String bookVolume(int number) => 'Band $number';

  /// Agent draft (TODO 285, APP-UX-036; TODO 142).
  @override
  String bookEdition(int number) => 'Auflage $number';

  @override
  String bookLanguage() => 'Deutsch';

  /// "Experte" is a noun and keeps its capital: "(schwer, Experte)".
  @override
  String bookLevel(Tier tier) =>
      tier == Tier.expert ? tierLabel(tier) : tierLabel(tier).toLowerCase();

  @override
  String bookPromoCover(int cases, int places) =>
      '$cases ${cases == 1 ? 'Fall' : 'Fälle'}  ·  '
      '$places ${places == 1 ? 'Ort' : 'Orte'}  ·  A4 und Letter';

  @override
  String bookPromoPages(int pages) =>
      '$pages ${pages == 1 ? 'Seite' : 'Seiten'}, durchgehend farbig';

  @override
  String bookPromoCases(int cases, int chapters) =>
      '$cases ${cases == 1 ? 'Fall' : 'Fälle'} in $chapters '
      '${chapters == 1 ? 'Kapitel' : 'Kapiteln'}';

  @override
  String bookFromTo(String from, String to) => 'Von $from bis $to';

  @override
  String? plainTermText(String id, Mode mode) => switch (id) {
    'rowcol' => switch (mode) {
      Mode.detective =>
        'Unter dem Raster und links davon stehen **Nummern**: '
            'Die Spalten sind von links nach '
            'rechts nummeriert, die Zeilen von oben nach unten. Ein Feld '
            'gibst du mit beiden Nummern an: **Spalte 3, Zeile 2**. In jeder '
            'Zeile und jeder Spalte ist höchstens eine Person.',
      Mode.cat =>
        'Unter dem Raster und links davon stehen **Nummern**: '
            'Die Spalten sind von links nach '
            'rechts nummeriert, die Zeilen von oben nach unten. Ein Feld '
            'gibst du mit beiden Nummern an: **Spalte 3, Zeile 2**. In jeder '
            'Zeile und jeder Spalte ist höchstens eine Katze.',
      Mode.christmas =>
        'Unter dem Raster und links davon stehen **Nummern**: '
            'Die Spalten sind von links nach '
            'rechts nummeriert, die Zeilen von oben nach unten. Ein Feld '
            'gibst du mit beiden Nummern an: **Spalte 3, Zeile 2**. In jeder '
            'Zeile und jeder Spalte ist höchstens eine Figur.',
    },
    'others' => switch (mode) {
      Mode.detective =>
        'Zähl die Person, die spricht, nicht mit. Steht in der Aussage, '
            'dass der Rubin mitzählt, zähl ihn zusätzlich zu den anderen '
            'Personen im Bereich. Nennt die Aussage eine Gruppe, etwa '
            'Personen mit Hut, zähl nur die Personen in dieser Gruppe. '
            '**Genau 1 anderer** heißt: Du zählst genau 1, nicht mehr und '
            'nicht weniger.',
      Mode.cat =>
        'Zähl die Katze, die spricht, nicht mit. Steht in der Aussage, '
            'dass die Maus mitzählt, zähl sie zusätzlich zu den anderen '
            'Katzen im Bereich. Nennt die Aussage eine Gruppe, etwa Katzen '
            'mit Hut, zähl nur die Katzen in dieser Gruppe. **Genau 1 '
            'anderer** heißt: Du zählst genau 1, nicht mehr und nicht '
            'weniger.',
      Mode.christmas =>
        'Zähl die Figur, die spricht, nicht mit. Steht in der Aussage, '
            'dass der Stern mitzählt, zähl ihn zusätzlich zu den anderen '
            'Figuren im Bereich. Nennt die Aussage eine Gruppe, etwa Figuren '
            'mit Hut, zähl nur die Figuren in dieser Gruppe. **Genau 1 '
            'anderer** heißt: Du zählst genau 1, nicht mehr und nicht '
            'weniger.',
    },
    'only' => switch (mode) {
      Mode.detective =>
        'Von allen Personen passt nur die Person, die spricht, zur '
            'Aussage. Steht darin auch, dass der verlorene Gegenstand nicht '
            'passt, beachte das ebenfalls.',
      Mode.cat =>
        'Von allen Katzen passt nur die Katze, die spricht, zur Aussage. '
            'Steht darin auch, dass die Maus nicht passt, beachte das '
            'ebenfalls.',
      Mode.christmas =>
        'Von allen Figuren passt nur die Figur, die spricht, zur '
            'Aussage. Steht darin auch, dass das Verlorene nicht passt, '
            'beachte das ebenfalls.',
    },
    'general' => switch (mode) {
      Mode.detective =>
        'Eine Aussage im Kasten über den Karten handelt von allen und ist '
            'immer wahr. Lies sie genau: Dort steht, wer oder was mitzählt.',
      Mode.cat =>
        'Eine Aussage im Kasten über den Karten handelt von allen und ist '
            'immer wahr. Lies sie genau: Dort steht, wer oder was mitzählt.',
      Mode.christmas =>
        'Eine Aussage im Kasten über den Karten handelt von allen und ist '
            'immer wahr. Lies sie genau: Dort steht, wer oder was mitzählt.',
    },
    _ => null,
  };
}
