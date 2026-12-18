/// German: the titles and explanations of the glossary. Agent draft of
/// 2026-12-07 (TODO 142). `**` marks bold; `{V}` is what the case is about
/// in the story, `{ones}` its people, cats or characters (filled by
/// [DeGlossary.termText]).
library;

import '../../story.dart';
import '../base.dart';

const Map<String, (String title, String text)>
deGlossary = <String, (String, String)>{
  'area': (
    'Bereich',
    // "Raster", never "Karte" (the owner's "grid, never map"; ChatGPT
    // review and agent, 2026-12-07, second round).
    // The last sentence dropped, as the English (owner, 2026-12-08).
    // "Ein Bereich ist ..." as the English of 2026-12-08 (owner, input/6),
    // in ChatGPT's two sentences of the same day; "Ein Raum oder Teil des
    // Rasters, umgeben von dicken Wänden, mit seinem Namen auf einem
    // Schild." until then.
    'Ein Bereich ist ein von dicken Wänden umgebener Teil des Rasters. Sein '
        'Name steht auf einem Schild.',
  ),
  'grid': (
    'Raster',
    // "{thing}": item 310, 2026-12-11 (agent draft, TODO 142).
    'Das ganze Spielbrett aus Feldern. Keine zwei {ones} teilen sich eine '
        'Zeile oder eine Spalte, und {thing} hat eine eigene Zeile und eine '
        'eigene Spalte. Manche Fälle haben zwei Raster, jedes mit eigenen '
        'Zeilen und Spalten.',
  ),
  'rowcol': (
    'Zeile und Spalte',
    'Unter dem Raster und links davon stehen **Nummern**: '
        'Die Spalten sind von links nach rechts '
        'nummeriert, die Zeilen von oben nach unten. Beide zusammen benennen '
        'ein Feld: **Spalte 3, Zeile 2**. In einer Zeile sind nie zwei {ones}, '
        'und in einer Spalte auch nicht.',
  ),
  'in': (
    // "In / auf / an" (2026-12-12, after the owner's English "In / on /
    // at"; the gameplay audit C-44; "In / an" earlier that day).
    'In / auf / an',
    '**In** einem Bereich heißt: auf einem beliebigen Feld dieses Bereichs. '
        'Die dicken Wände zeigen, wo der Bereich endet. Sein Name steht auf '
        'einem Schild. Bei manchen Bereichen sagt man „auf“ oder „an“: auf der '
        'Terrasse, am Ufer.',
  ),
  'on': (
    'Auf',
    '**Auf** einem Gegenstand heißt: auf seinem Feld. Auf manchen '
        'Gegenständen kann jemand sein, zum Beispiel auf einem Hocker, einem '
        'Bett oder einem Teppich. Andere, wie ein Tisch, füllen ihr Feld, und niemand kann '
        'dort sein.',
  ),
  'beside': (
    'Neben',
    '**Neben** heißt: auf einem Feld direkt über, unter, links oder rechts '
        'vom Gegenstand, im selben Bereich; über die Grenze eines Bereichs '
        'hinweg zählt es nicht. Ein Feld schräg dazu zählt auch '
        'nicht. Wer **auf** '
        'einem langen Gegenstand ist, ist auf ihm, nicht neben ihm.',
  ),
  'sides': (
    'Auf genau N Seiten',
    'Schau vom Feld aus direkt nach oben, unten, links und rechts. Zähle '
        'die Felder dort, die im selben Bereich liegen und auf denen der '
        'Gegenstand steht. **Auf genau 2 '
        'Seiten** heißt: zwei davon, nicht mehr und nicht weniger.',
  ),
  'front': (
    'Vor',
    'Eine Tür oder ein Fenster liegt an einer Seite eines Feldes. Wer auf '
        'diesem Feld ist, ist **vor** der Tür oder dem Fenster. Liegt eine '
        'Tür zwischen zwei Bereichen, ist auf jeder Seite ein Feld vor ihr.',
  ),
  'edge': (
    'Rand',
    'Zum **Rand** gehören alle Felder, die mit mindestens einer Seite am '
        'Umriss des Rasters liegen.',
  ),
  'corner': (
    'Ecke des Rasters',
    'Eine **Ecke** des Rasters hat den Umriss über oder unter sich und '
        'auch links oder rechts von sich. Ein Raster mit einem '
        'ausgeschnittenen Stück hat mehr als vier Ecken.',
  ),
  'areacorner': (
    'Ecke eines Bereichs',
    'Eine **Ecke** eines Bereichs hat eine Wand über oder unter sich und '
        'eine Wand links oder rechts von sich. Der Umriss des Rasters zählt '
        'als Wand.',
  ),
  'line': (
    'In Zeile und Spalte',
    'Ein Gegenstand **in der Zeile** steht auf einem anderen Feld derselben '
        'Zeile. Wände und Abstand spielen keine Rolle. Bei einer Spalte ist '
        'es genauso.',
  ),
  'see': (
    'Sehen',
    'Schau gerade nach oben, unten, links und rechts. Du **siehst** den '
        'ersten Gegenstand in jeder Richtung. Jeder Gegenstand verdeckt, was '
        // "ein Fenster oder eine offene Tür" (GEN-097, 2026-12-11).
        'hinter ihm ist. Eine Wand versperrt die Sicht, außer sie hat genau '
        'dort ein Fenster oder eine offene Tür.',
  ),
  'above': (
    'Weiter oben/unten',
    '**In einer Zeile weiter oben** heißt: in einer beliebigen höheren '
        'Zeile des Rasters. Die Spalte ist egal. Es muss nicht die nächste '
        'Zeile sein. **Weiter unten** geht genauso.',
  ),
  'left': (
    'Weiter links/rechts',
    '**In einer Spalte weiter links** heißt: in einer beliebigen Spalte '
        'weiter links. Die Zeile ist egal. Es muss nicht die nächste Spalte sein. '
        '**Weiter rechts** geht genauso.',
  ),
  'both': (
    'Weiter oben und rechts',
    'Beides zugleich: weiter oben **und** weiter rechts. Der Abstand in '
        'Zeilen und der in Spalten können verschieden sein: nicht nur '
        'entlang der Diagonale. Die anderen drei Paare gehen genauso.',
  ),
  'exactly': (
    'Genauer Abstand',
    '**Genau 2 Zeilen weiter oben** legt den Abstand in Zeilen fest und '
        'lässt die Spalte offen. Bei Spalten ist es umgekehrt.',
  ),
  'diagonal': (
    'Diagonale',
    'Auf derselben **Diagonale** heißt: Zwischen den beiden Feldern ist der '
        'Abstand in Zeilen genauso groß wie der in Spalten.',
  ),
  'steps': (
    'Schritte',
    'So zählst du die **Schritte** zwischen zwei Feldern: die Zeilen nach '
        'oben oder unten plus die Spalten nach links oder rechts. '
        'Zwei Zeilen nach unten und eine Spalte zur Seite sind 3 Schritte.',
  ),
  'samearea': (
    'Selber Bereich',
    'Zu einem **Bereich** gehören alle Felder innerhalb seiner dicken '
        'Wände. Sein Name steht auf einem Schild. Im **selben Bereich** heißt: '
        'Beide sind innerhalb derselben Wände, egal wie weit sie voneinander '
        'entfernt sind.',
  ),
  'alone': (
    'Allein',
    '**Allein** heißt: Niemand sonst ist im Bereich, nicht einmal {V}.',
  ),
  'alonewith': (
    'Allein mit',
    '**Allein mit** jemandem heißt: Im Bereich sind nur der Sprecher '
        'und die Genannten, sonst niemand.',
  ),
  'others': (
    'Andere im Bereich',
    // "nach er oder sie zählen" was no German (ChatGPT review and agent,
    // 2026-12-07, second round): the kinds counted are named.
    'Zähle alle anderen im Bereich des Sprechers. Mitgezählt wird {V} '
        'nur, wenn die Aussage alle zählt, nie wenn sie nur {sexes} oder nur '
        'ein Aussehen zählt. **Genau 1 anderer** heißt: einer, nicht '
        'mehr und nicht weniger.',
  ),
  'only': (
    'Der oder die Einzige',
    'Wahr für den Sprecher und für **niemanden sonst**, auch '
        'nicht für {V}.',
  ),
  'twogrids': (
    'Zwei Raster',
    'Manche Fälle haben zwei Raster. Jedes hat eigene Zeilen und Spalten, '
        'und in ihm sind nie zwei {ones} in einer Zeile oder einer Spalte. '
        'Auf **demselben Raster** heißt: Beide sind zusammen auf einem der '
        'beiden Raster.',
  ),
  'position': (
    'Gleiche Stelle',
    'Die **gleiche Stelle** auf einem anderen Raster heißt: dieselbe '
        'Spaltennummer und dieselbe Zeilennummer.',
  ),
  'except': (
    'Alle außer',
    'Wahr für alle anderen, auch für {V}, und **nicht** für den Sprecher.',
  ),
  'general': (
    'Aussagen über alle',
    'Eine Aussage ohne Sprecher handelt von allen und ist immer wahr. Wenn sie '
        'alle zählt, zählt {V} mit.',
  ),
  'notouch': (
    'Nicht benachbart',
    'In manchen Fällen gilt: Niemand ist auf einem Nachbarfeld von jemand '
        'anderem, **auch nicht diagonal**.',
  ),
  'liar': (
    'Eine falsche Aussage',
    'In manchen Fällen gilt: Genau **eine** Aussage ist falsch, und alle '
        'anderen sind wahr. Aussagen ohne Sprecher sind immer wahr.',
  ),
  // Door and window cards (2026-12-11, GEN-097): agent draft.
  'opendoor': (
    'Offene Tür',
    'Eine Tür liegt an einer Seite eines Feldes, in einer Wand. Wer auf '
        'diesem Feld steht, ist vor ihr. Sie ist offen: Man kann durch sie '
        'hindurchsehen.',
  ),
  'closeddoor': (
    'Geschlossene Tür',
    'Eine Tür liegt an einer Seite eines Feldes, in einer Wand. Wer auf '
        'diesem Feld steht, ist vor ihr. Sie ist geschlossen: Sie versperrt '
        'die Sicht wie die Wand.',
  ),
  'window': (
    'Fenster',
    'Ein Fenster liegt an einer Seite eines Feldes, in einer Wand. Wer auf '
        'diesem Feld steht, ist vor ihm. Man kann durch es hindurchsehen.',
  ),
  // The card the word "door" of "in front of a door" opens (owner,
  // 2026-12-18: the door and the window of the statement tappable like
  // "in front of"; every door counts, open or closed, GEN-097).
  // Proposed copy, agent draft.
  'door': (
    'Tür',
    'Eine Tür liegt an einer Seite eines Feldes, in einer Wand. Wer '
        'auf diesem Feld steht, ist vor ihr. Ob offen oder geschlossen, sie '
        'zählt.',
  ),
  // The ways of thinking a hint step can be. Agent draft (2026-12-12),
  // batch 9/10 of 2026-12-11; no native speaker has read it. "eine der
  // {ones}": Person, Katze and Figur are all feminine, so "sie" and "ihr".
  'tech_clue': (
    'Aussage',
    'Eine Aussage über eine der {ones} schließt jedes Feld aus, auf dem sie '
        'falsch wäre. **Anna war auf einem Stuhl**, und es gibt zwei Stühle: '
        'Anna ist auf einem dieser beiden Felder.',
  ),
  'tech_single': (
    'Ein Feld übrig',
    'Bleibt einer der {ones} nur ein Feld, dann ist sie dort. Niemand sonst '
        'kann dann in ihrer Zeile oder ihrer Spalte sein.',
  ),
  'tech_lastInLine': (
    'Die Letzte in der Linie',
    'In einer Zeile oder Spalte, in der jemand sein muss, braucht es eine '
        'der {ones}. Kann nur noch eine von ihnen dort sein, dann ist sie in '
        'dieser Linie, und ihre Felder anderswo fallen weg.',
  ),
  'tech_oneFreeSquare': (
    'Ein freies Feld',
    'Eine Zeile oder Spalte, in der jemand sein muss, hat nur noch ein '
        'freies Feld. Dort steht jemand, auch bevor du weißt, wer. Darum '
        'kann niemand sonst in der Linie quer dazu durch dieses Feld sein.',
  ),
  'tech_intersection': (
    'Alles in einer Linie',
    'Sieh dir die Felder an, die einer der {ones} bleiben. Liegen sie alle '
        'in einer Spalte, gehört diese Spalte ihr, und niemand sonst kann '
        'darin sein. Kreuzen sie sich nur, fällt ein Feld, das mit jedem von '
        'ihnen in einer Linie liegt, für alle anderen weg.',
  ),
  'tech_pair': (
    'Zwei Personen zusammen',
    'Eine Aussage kann zwei der {ones} verbinden: eine über der anderen, im '
        'selben Bereich, ein paar Schritte auseinander. Ein Feld fällt für die '
        'eine weg, wenn es der anderen kein Feld lässt, das dazu passt.',
  ),
  'tech_subset': (
    'Geteilte Zeilen',
    'Zwei oder drei der {ones}, deren übrige Felder alle in ebenso vielen '
        'Zeilen liegen, füllen diese Zeilen unter sich auf. Niemand sonst kann '
        'in diesen Zeilen sein. Dasselbe gilt für Spalten.',
  ),
  'tech_counting': (
    'Zählen',
    'Manche Aussagen zählen: allein, mit genau zwei anderen, genau eine auf '
        'einem Stuhl. Sind sicher genug der {ones} dort, kann niemand sonst '
        'dort sein; können nur noch gerade genug dort sein, müssen alle dort '
        'sein. Der Tipp zeigt die Zahl auf dem Schild des Bereichs: '
        '**2 von 2**.',
  ),
  'tech_whatIf': (
    'Ausprobieren',
    'Nimm an, eine der {ones} ist auf einem ihrer letzten Felder, und '
        'verfolge, was daraus folgt. Bleibt jemandem kein Feld, bleibt eine '
        'Zeile leer oder geht eine Zählung nicht auf, fällt dieses Feld weg.',
  ),
  'tech_liarSplit': (
    'Eine Aussage ist falsch',
    'In einem Fall, in dem genau eine Aussage falsch ist, nimm jede Aussage '
        'der Reihe nach als die falsche und alle anderen als wahr. Jeder '
        'Versuch bis auf einen führt zu etwas Unmöglichem; der übrige zeigt '
        'die falsche Aussage.',
  ),
};

/// "On" told of the cats (owner, 2026-12-04, "Approve all"; GEN-070).
const String deOnCats =
    '**Auf** einem Gegenstand heißt: auf seinem Feld. Eine Katze kann auf '
    'vielen Gegenständen sein, zum Beispiel auf einem Hocker, einem großen '
    'Bücherregal oder einem Baum. Ist sie **in** einem Baum, einem Karton '
    'oder einem Korb, zählt das ebenfalls als „auf“. Andere, wie ein Kamin, '
    'füllen ihr Feld, und keine Katze kann '
    'dort sein. '
    'Katzen gehen nicht ins Wasser.';

mixin DeGlossary on WordingBase {
  @override
  String termTitle(String id) => deGlossary[id]!.$1;

  @override
  String termText(String id, Mode mode) =>
      // The plainer four of 2026-12-08, in the game and the books alike.
      plainTermText(id, mode) ??
      (id == 'on' && mode == Mode.cat ? deOnCats : deGlossary[id]!.$2)
          // The find as a thing (the Grid card, item 310, 2026-12-11).
          .replaceAll('{thing}', switch (mode) {
            Mode.detective => 'das verlorene Ding',
            Mode.cat => 'das versteckte Ding',
            Mode.christmas => 'das verlorene Ding',
          })
          .replaceAll('{V}', switch (mode) {
            // Owner, 2026-12-07 (problems 109 and 110): lost, not stolen.
            Mode.detective => 'das Verlorene',
            Mode.cat => 'das Versteckte oder Verlorene',
            Mode.christmas => 'das Verlorene',
          })
          .replaceAll('{sexes}', switch (mode) {
            Mode.detective => 'Männer, nur Frauen',
            Mode.cat => 'Kater, nur Katzendamen',
            Mode.christmas => 'Jungen, nur Mädchen',
          })
          .replaceAll('{ones}', switch (mode) {
            Mode.detective => 'Personen',
            Mode.cat => 'Katzen',
            Mode.christmas => 'Figuren',
          });
}
