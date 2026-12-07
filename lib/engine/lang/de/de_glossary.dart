/// German: the titles and explanations of the glossary. Agent draft of
/// 2026-12-07 (TODO 142). `**` marks bold; `{V}` is what the case is about
/// in the story, `{ones}` its people, cats or friends (filled by
/// [DeGlossary.termText]).
library;

import '../../story.dart';
import '../base.dart';

const Map<String, (String title, String text)>
deGlossary = <String, (String, String)>{
  'area': (
    'Bereich',
    'Ein Raum oder Teil der Karte, umgeben von dicken Wänden, mit seinem '
        'Namen auf einem Schild. Alle im selben Bereich teilen ihn.',
  ),
  'grid': (
    'Raster',
    'Das ganze Spielbrett aus Feldern. Keine zwei {ones} teilen sich eine '
        'Zeile oder eine Spalte. Manche Fälle haben zwei Raster, jedes mit '
        'eigenen Zeilen und Spalten.',
  ),
  'rowcol': (
    'Zeile und Spalte',
    'Am Raster stehen **Nummern**: Die Spalten sind von links nach rechts '
        'nummeriert, die Zeilen von oben nach unten. Beide zusammen benennen '
        'ein Feld: **Spalte 3, Zeile 2**. In einer Zeile sind nie zwei {ones}, '
        'und in einer Spalte auch nicht.',
  ),
  'in': (
    'In',
    '**In** einem Bereich heißt: auf einem beliebigen Feld dieses Bereichs. '
        'Die dicken Wände zeigen, wo der Bereich endet. An einer Wand steht '
        'sein Name. Bei manchen Bereichen sagt man „auf“ oder „an“: auf der '
        'Terrasse, am Ufer.',
  ),
  'on': (
    'Auf',
    '**Auf** einem Gegenstand heißt: auf seinem Feld. Auf manchen '
        'Gegenständen kann jemand sein: einem Stuhl, einem Bett, einem '
        'Teppich. Andere, wie ein Tisch, füllen ihr Feld, und niemand kann '
        'dort sein.',
  ),
  'beside': (
    'Neben',
    '**Neben** heißt: auf einem Feld direkt über, unter, links oder rechts '
        'vom Gegenstand, im selben Bereich. Ein Feld schräg dazu zählt '
        'nicht. Ein Feld auf der anderen Seite einer Wand zählt auch nicht. Wer **auf** '
        'einem langen Gegenstand ist, ist auf ihm, nicht neben ihm.',
  ),
  'sides': (
    'Auf genau N Seiten',
    'Zähle die Felder direkt darüber, darunter, links und rechts, im '
        'selben Bereich, auf denen der Gegenstand steht. **Auf genau 2 '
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
        'hinter ihm ist. Eine Wand versperrt die Sicht, außer sie hat genau '
        'dort eine Tür oder ein Fenster.',
  ),
  'above': (
    'Weiter oben/unten',
    '**In einer Zeile weiter oben** heißt: irgendeine Zeile höher im '
        'Raster, in irgendeiner Spalte. Es muss nicht die nächste Zeile '
        'sein. **Weiter unten** geht genauso.',
  ),
  'left': (
    'Weiter links/rechts',
    '**In einer Spalte weiter links** heißt: irgendeine Spalte weiter '
        'links, in irgendeiner Zeile. Es muss nicht die nächste Spalte sein. '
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
    'Auf derselben **Diagonale**: so viele Zeilen auseinander wie Spalten '
        'auseinander.',
  ),
  'steps': (
    'Schritte',
    'So zählst du die **Schritte** zwischen zwei Feldern: die Zeilen nach '
        'oben oder unten plus die Spalten nach links oder rechts. '
        'Zwei Zeilen nach unten und eine Spalte zur Seite sind 3 Schritte.',
  ),
  'samearea': (
    'Selber Bereich',
    'Ein **Bereich** sind die Felder innerhalb seiner dicken Wände; sein '
        'Name steht an einer Wand. Im **selben Bereich** heißt: innerhalb '
        'derselben Wände, egal wie weit auseinander.',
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
    'Zähle alle anderen im Bereich des Sprechers. Mitgezählt wird {V} '
        'nur, wenn die Aussage alle zählt, nie wenn sie nach er oder sie oder '
        'nach dem Aussehen zählt. **Genau 1 anderer** heißt: einer, nicht '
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
        'Auf **demselben Raster** heißt: Beide sind auf einem davon.',
  ),
  'position': (
    'Gleiche Stelle',
    'Die **gleiche Stelle** auf einem anderen Raster: dieselbe '
        'Spaltennummer und dieselbe Zeilennummer, auf dem anderen Raster.',
  ),
  'except': (
    'Alle außer',
    'Wahr für alle anderen, auch für {V}, und **nicht** für den Sprecher.',
  ),
  'general': (
    'Aussagen über alle',
    'Eine Aussage ohne Sprecher gilt für alle und ist immer wahr. Wenn sie '
        'alle zählt, zählt {V} mit.',
  ),
  'notouch': (
    'Nicht benachbart',
    'Eine Regel mancher Fälle: Niemand ist auf einem Nachbarfeld eines '
        'anderen, **auch nicht diagonal**.',
  ),
  'liar': (
    'Eine falsche Aussage',
    'Eine Regel mancher Fälle: Genau **eine** Aussage ist falsch, und alle '
        'anderen sind wahr. Aussagen ohne Sprecher sind immer wahr.',
  ),
};

/// "On" told of the cats (owner, 2026-12-04, "Approve all"; GEN-070).
const String deOnCats =
    '**Auf** einem Gegenstand heißt: auf seinem Feld. Eine Katze kann auf '
    'vielen Gegenständen sein: einem Stuhl, einem Bücherregal, einem Baum. '
    'Ist sie **in** einem Baum, einem Karton oder einem Korb, zählt das '
    'genauso. Andere, wie ein Kamin, füllen ihr Feld, und keine Katze kann '
    'dort sein. '
    'Katzen gehen nicht ins Wasser.';

mixin DeGlossary on WordingBase {
  @override
  String termTitle(String id) => deGlossary[id]!.$1;

  @override
  String termText(String id, Mode mode) =>
      (id == 'on' && mode == Mode.cat ? deOnCats : deGlossary[id]!.$2)
          .replaceAll('{V}', switch (mode) {
            // Owner, 2026-12-07 (problems 109 and 110): lost, not stolen.
            Mode.detective => 'das Verlorene',
            Mode.cat => 'das Versteckte oder Verlorene',
            Mode.christmas => 'das Verlorene',
          })
          .replaceAll('{ones}', switch (mode) {
            Mode.detective => 'Personen',
            Mode.cat => 'Katzen',
            Mode.christmas => 'Freunde',
          });
}
