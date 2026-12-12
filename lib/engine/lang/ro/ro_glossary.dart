/// Romanian: the titles and explanations of the glossary. `**` marks
/// bold. The placeholders are filled by [RoGlossary.termText] for the
/// story in use:
///
/// - `{V}`: the silent piece, "ce a fost pierdut", "ce a fost ascuns", "ce s-a
///   pierdut";
/// - `{one}`: "o singură persoană", "o singură pisică", "un singur
///   personaj";
/// - `{each}`: "câte o persoană", "câte o pisică", "câte un personaj"
///   (owner, 2026-12-08: personaj; prieten until then).
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

import '../../story.dart';
import '../base.dart';

const Map<String, (String title, String text)>
roGlossary = <String, (String, String)>{
  // Agent draft of the owner's copy of 2026-12-02; no Romanian speaker has
  // read it (TODO 142).
  'area': (
    'Zonă',
    // ChatGPT's rewrite (owner, 2026-12-06 (review walkthrough)): no "zonă" inside "zonă".
    // ChatGPT's two sentences (owner, 2026-12-08, row 10: "numită pe o
    // etichetă" was stiff); the last sentence dropped as the English
    // "Everyone in the same area shares it." (owner, 2026-12-08).
    // «O zonă este o parte a grilei» (owner, 2026-12-08, input/6: the
    // card of an area, headed «Zonă: Casă»); «O parte a grilei» until
    // then.
    'O zonă este o parte a grilei, mărginită de pereți groși. Numele ei '
        'este scris pe o etichetă. Poate fi o cameră sau un loc de afară.',
  ),
  'grid': (
    'Grilă',
    // "{thing}": item 310, 2026-12-11 (agent draft, TODO 142).
    'Toată tabla de căsuțe. Nu sunt niciodată {two} pe același rând sau pe '
        'aceeași coloană, iar {thing} are un rând și o coloană doar ale lui. '
        'Unele cazuri au două grile, fiecare cu rândurile și coloanele ei.',
  ),
  'rowcol': (
    'Rând și coloană',
    // ChatGPT's rewrite (owner, 2026-12-06 (review walkthrough)); the last sentence
    // "never two", as the rules card, since a column can be empty.
    'Coloanele și rândurile au **numere** scrise pe marginea grilei. '
        'Numerotarea coloanelor începe din stânga, iar cea a rândurilor, de '
        // Gemini's line (owner, 2026-12-08, row 9; "le cuprinde pe
        // amândouă" until then).
        'sus. Numele unei căsuțe spune și coloana, și rândul: **coloana 3, '
        'rândul 2**. Pe un rând nu sunt niciodată {two}, și nici pe o coloană.',
  ),
  // "printre movile" (was "printre pini", an area Romanian lacks):
  // ChatGPT + Gemini review, 2026-12-06.
  'in': (
    // "În / pe / la" (2026-12-12, after the owner's English "In / on /
    // at"; the gameplay audit's C-35: the text teaches "pe" too).
    'În / pe / la',
    '**În** bucătărie înseamnă pe oricare căsuță a zonei cu acest nume. '
        'Pereții groși arată unde se termină o zonă, iar numele ei este '
        'scris pe o etichetă. La '
        'unele zone se spune **pe**, **la** sau **printre**: pe punte, la '
        'bar, printre movile. Înțelesul este același.',
  ),
  'on': (
    'Pe',
    // The list with its "pe" (ChatGPT review + agent, 2026-12-07; "Pe
    // unele obiecte se poate sta: un scaun, ..." until then).
    '**Pe** un obiect înseamnă pe căsuța lui. Se poate sta, de exemplu, pe '
        'un taburet, pe un pat sau pe un covor. Alte obiecte, cum ar fi o masă, '
        'ocupă toată căsuța și nimeni nu poate sta acolo.',
  ),
  // "aflată chiar deasupra, dedesubt, la stânga sau la dreapta" here and
  // in 'sides': Gemini review + agent, 2026-12-06.
  // A counter where staff stand (GEN-099; owner, 2026-12-11: agent draft, TODO 142).
  // "În spatele", not "după" (owner, 2026-12-11, night, batch 8).
  'behind': (
    'În spatele',
    'Unele tejghele, ca aceea dintr-un magazin, de la un bar sau '
        'dintr-o bancă, au loc în spate pentru cine servește. Cine stă în '
        'căsuța unei astfel de tejghele este **în spatele** ei. Căsuțele '
        'din fața ei nu contează, iar cine e în spatele unei tejghele lungi '
        'nu e **lângă** ea.',
  ),
  'beside': (
    'Lângă',
    '**Lângă** înseamnă pe căsuța aflată chiar deasupra, dedesubt, la '
        // "Nu se iau în calcul" (ChatGPT review + agent, 2026-12-07; "nu se
        // pune", twice, until then).
        'stânga sau la dreapta obiectului, în aceeași zonă. Nu se iau în '
        'calcul căsuțele de pe diagonală sau cele de cealaltă parte a unui '
        'perete. Cine este **pe** un obiect lung este pe el, nu lângă el.',
  ),
  'sides': (
    'Pe exact N laturi',
    'Numără căsuțele aflate chiar deasupra, dedesubt, la stânga și la '
        'dreapta, din aceeași zonă, pe care se află obiectul. **Exact 2 '
        'laturi** înseamnă două dintre ele: nici mai multe, nici mai puține.',
  ),
  'front': (
    // "În față", not "În fața" (owner, 2026-12-08: "because besides door
    // there can be also windows": the heading stands alone, with no noun
    // after it).
    'În față',
    'O ușă sau o fereastră se află pe o latură a unei căsuțe. Cine stă pe '
        'acea căsuță este **în fața** ei. O ușă dintre două zone are câte o '
        'căsuță în fața ei de fiecare parte.',
  ),
  'edge': (
    'Margine',
    // ChatGPT review + agent, 2026-12-07 (was "**Marginea** înseamnă toate
    // căsuțele ...").
    '**Marginea** grilei cuprinde toate căsuțele care au o latură pe '
        'conturul ei.',
  ),
  'corner': (
    'Colț al grilei',
    'Un **colț** al grilei are conturul grilei deasupra sau dedesubt și, '
        'de asemenea, la stânga sau la dreapta. O grilă din care lipsește o '
        'bucată are mai mult de patru colțuri.',
  ),
  'areacorner': (
    'Colț al unei zone',
    'Un **colț** al unei zone are un perete deasupra sau dedesubt și un '
        'perete la stânga sau la dreapta. Și conturul grilei este un perete.',
  ),
  'line': (
    // "Pe rând" alone reads as "in turn" (ChatGPT review + agent,
    // 2026-12-07; "Pe rând, pe coloană" until then).
    'Pe rândul/coloana sa',
    'Un obiect **pe rândul** cuiva se află pe o altă căsuță a aceluiași '
        'rând. Pereții și distanța nu contează. La fel este și pentru o '
        'coloană.',
  ),
  'see': (
    'A vedea',
    'Privește drept în sus, în jos, la stânga și la dreapta. **Vezi** '
        'primul obiect din fiecare direcție. Orice obiect ascunde ce este '
        // "o fereastră sau o ușă deschisă" (GEN-097, 2026-12-11).
        'în spatele lui. Un perete oprește privirea, dacă nu are chiar '
        'acolo o fereastră sau o ușă deschisă.',
  ),
  // "Mai sus decât", with no "pe un rând" (owner, 2026-12-03, problem
  // 59: "pe un rând mai sus" read as "exactly one row up").
  'above': (
    'Mai sus, mai jos',
    '**Mai sus** decât cineva înseamnă pe oricare rând aflat mai sus pe '
        'grilă, pe orice coloană. Nu trebuie să fie rândul alăturat. '
        'La fel este și pentru **mai jos**.',
  ),
  // "alăturat(ă)" here and in 'above': Gemini review + agent, 2026-12-06;
  // the title "La stânga, la dreapta": ChatGPT + Gemini review, 2026-12-06.
  'left': (
    'La stânga, la dreapta',
    '**Mai la stânga** decât cineva înseamnă pe oricare coloană aflată mai '
        'la stânga, pe orice rând. Nu trebuie să fie coloana alăturată. '
        'La fel este și pentru **mai la dreapta**.',
  ),
  'both': (
    // owner, 2026-12-06 (review walkthrough): the title fits.
    'Mai sus și la dreapta',
    'Amândouă deodată: mai sus **și** mai la dreapta. La orice distanță '
        'în fiecare direcție, nu doar pe diagonală. La fel este și pentru '
        'celelalte trei perechi.',
  ),
  'exactly': (
    // owner, 2026-12-06 (review walkthrough): the English changed.
    'Distanță exactă',
    // "iar coloana poate fi oricare" (owner, 2026-12-08, row 13: "lasă
    // coloana liberă" could read as an empty column).
    '**Cu exact 2 rânduri mai sus** stabilește distanța în rânduri, iar '
        'coloana poate fi oricare. Cu coloanele este invers.',
  ),
  'diagonal': (
    'Diagonală',
    'Pe aceeași **diagonală**: la tot atâtea rânduri distanță câte '
        'coloane.',
  ),
  'steps': (
    'Pași',
    // owner, 2026-12-06 (review walkthrough): the English changed.
    // ChatGPT's final line (owner, 2026-12-08, row 14: what to add, not a
    // definition).
    'Ca să afli câți **pași** sunt între două căsuțe, adună numărul de '
        'rânduri în sus sau în jos și numărul de coloane la stânga sau la '
        'dreapta. Două rânduri în jos și o coloană la stânga sau la dreapta '
        'înseamnă 3 pași.',
  ),
  'samearea': (
    'Aceeași zonă',
    // The last sentence with a subject (ChatGPT review + agent, 2026-12-07;
    // "În aceeași zonă înseamnă ..., oricât de departe unul de altul"
    // until then).
    'O **zonă** este tot ce se află între aceiași pereți groși; numele ei '
        'este scris pe o etichetă. Două căsuțe sunt în **aceeași zonă** dacă se află '
        'între aceiași pereți, oricât de departe ar fi una de alta.',
  ),
  'alone': (
    'Singur',
    '**Singur** sau **singură** înseamnă că nimeni altcineva nu este în '
        'zonă, nici măcar {V}.',
  ),
  'alonewith': (
    'Singur cu',
    // ChatGPT's rewrite (owner, 2026-12-06 (review walkthrough)).
    '**Singur cu** cineva înseamnă că în zonă se află doar cel care '
        'vorbește și cei pe care îi numește. Nimeni și nimic în plus.',
  ),
  'others': (
    'Cine mai era în zonă',
    // DRAFT 2026-12-02 (TODO 142): {V} counts only when everyone is
    // counted, never by he or she or by a look (GEN-059).
    // ChatGPT's rewrite (owner, 2026-12-06 (review walkthrough)), with the mode's
    // {men} and {women}.
    'Nu îl număra pe cel care vorbește. Numără-i pe ceilalți din zona lui. '
        'Dacă afirmația îi numără pe toți, numără și {V}. Dacă se referă doar '
        'la {men}, la {women} sau la cei care poartă ceva anume, nu număra '
        '{V}. **Mai era exact 1** înseamnă că numărul este 1, nici mai mare, '
        'nici mai mic.',
  ),
  'only': (
    'Doar el, doar ea',
    // ChatGPT's rewrite (owner, 2026-12-06 (review walkthrough)): "nimănui
    // altcuiva, nici lucrului pierdut" ("furat" until 2026-12-07).
    'Afirmația se potrivește celui care vorbește. Nu se potrivește '
        '**nimănui altcuiva**, nici {Vdat}.',
  ),
  'twogrids': (
    'Două grile',
    // ChatGPT's rewrite, no masculine "amândoi" (owner, 2026-12-06 (review walkthrough)).
    // "nu sunt pe grile diferite" (owner, 2026-12-08, ChatGPT's shorter
    // line; "sunt pe una și aceeași grilă" until then).
    'Unele cazuri au două grile, fiecare cu rândurile și coloanele ei. Pe '
        'fiecare grilă nu sunt niciodată {two} pe același rând sau pe aceeași coloană. Pe '
        '**aceeași grilă** înseamnă că {theTwo} nu sunt pe grile diferite.',
  ),
  'position': (
    'Aceeași poziție',
    // No "pe cealaltă grilă" twice (ChatGPT review + agent, 2026-12-07).
    '**Aceeași poziție** pe altă grilă înseamnă o căsuță cu același număr '
        'de coloană și același număr de rând.',
  ),
  'except': (
    'Toți în afară de',
    'Este adevărat despre toți ceilalți, inclusiv {V}, și **nu** este '
        'adevărat despre cel care vorbește.',
  ),
  'general': (
    'Afirmații despre toți',
    'O afirmație pe care nu o spune nimeni este despre toți și este mereu '
        // owner, 2026-12-06 (review walkthrough): the English changed.
        'adevărată. Când îi numără pe toți, se numără și {V}.',
  ),
  'notouch': (
    'Fără vecini',
    // "cu cea a altcuiva": ChatGPT review + agent, 2026-12-07.
    'O regulă pe care o au unele cazuri: nimeni nu este pe o căsuță vecină '
        'cu cea a altcuiva, **nici măcar pe diagonală**.',
  ),
  'liar': (
    'O afirmație falsă',  // owner, 2026-12-08: a statement, not a person
    'O regulă pe care o au unele cazuri: exact **o** afirmație este falsă, '
        'iar toate celelalte sunt adevărate. Afirmațiile pe care nu le spune '
        'nimeni sunt mereu adevărate.',
  ),
  // Door and window cards (2026-12-11, GEN-097): agent draft.
  'opendoor': (
    'Ușă deschisă',
    'O ușă se află pe o latură a unei căsuțe, într-un perete. Cine stă pe '
        'acea căsuță este în fața ei. Este deschisă: poți vedea prin ea.',
  ),
  'closeddoor': (
    'Ușă închisă',
    'O ușă se află pe o latură a unei căsuțe, într-un perete. Cine stă pe '
        'acea căsuță este în fața ei. Este închisă: oprește privirea ca '
        'peretele.',
  ),
  'window': (
    'Fereastră',
    'O fereastră se află pe o latură a unei căsuțe, într-un perete. Cine stă '
        'pe acea căsuță este în fața ei. Poți vedea prin ea.',
  ),
  // The ways of thinking a hint step can be. Agent draft (2026-12-12),
  // batch 9/10 of 2026-12-11; no native speaker has read it. `{oneOf}` is
  // "una dintre persoane", "unul dintre personaje"; `{oneX}` and
  // `{otherX}` "una ... celeilalte", "unul ... celuilalt".
  'tech_clue': (
    'Afirmație',
    'O afirmație despre {oneOf} exclude fiecare căsuță unde ar fi falsă. '
        '**Anna era pe un scaun** și sunt două scaune: Anna este pe una '
        'dintre aceste două căsuțe.',
  ),
  'tech_single': (
    'A rămas o căsuță',
    'Când pentru {oneOf} a rămas o singură căsuță, acolo este. Atunci '
        'nimeni altcineva nu poate fi pe rândul sau pe coloana acelei căsuțe.',
  ),
  'tech_lastInLine': (
    'Ultimul din linie',
    'Un rând sau o coloană unde trebuie să fie cineva are nevoie de '
        '{oneOf}. Când doar {oneOf} mai poate fi acolo, stă în acea linie, '
        'iar căsuțele sale din alte locuri sunt excluse.',
  ),
  'tech_oneFreeSquare': (
    'O căsuță liberă',
    'Un rând sau o coloană unde trebuie să fie cineva mai are o singură '
        'căsuță liberă. Cineva stă pe ea, chiar înainte să știi cine, deci '
        'nimeni altcineva nu poate fi pe linia care trece de-a curmezișul '
        'prin acea căsuță.',
  ),
  'tech_intersection': (
    'Totul pe o linie',
    'Uită-te la căsuțele rămase pentru {oneOf}. Dacă sunt toate pe o '
        'coloană, coloana aceea este ocupată și nimeni altcineva nu poate fi '
        'pe ea. Dacă doar se încrucișează, o căsuță aliniată cu fiecare '
        'dintre ele este exclusă pentru toți ceilalți.',
  ),
  'tech_pair': (
    'Două persoane împreună',
    'O afirmație poate lega {two}: {oneX} deasupra {otherX}, în aceeași '
        'zonă, la câțiva pași. O căsuță este exclusă pentru {oneX} dintre ele '
        'dacă nu-i lasă {otherX} nicio căsuță potrivită.',
  ),
  'tech_subset': (
    'Rânduri comune',
    'Când {two} sau trei au toate căsuțele rămase pe tot atâtea rânduri, '
        'umplu acele rânduri între ele. Nimeni altcineva nu poate fi pe acele '
        'rânduri. La fel și cu coloanele.',
  ),
  'tech_counting': (
    'Numărare',
    'Unele afirmații numără: singur, cu exact alți doi, exact unul pe un '
        'scaun. Când numărul este sigur atins, nimeni altcineva nu mai poate '
        'fi acolo; când mai pot fi acolo doar exact câți trebuie, nu poate '
        'lipsi nimeni. Indiciul arată numărul pe eticheta zonei: **2 din 2**.',
  ),
  'tech_whatIf': (
    'Încearcă și vezi',
    'Presupune că {oneOf} stă pe una dintre ultimele sale căsuțe și '
        'urmărește ce rezultă. Dacă cineva rămâne fără căsuță, un rând rămâne '
        'gol sau o numărătoare nu mai iese, acea căsuță este exclusă.',
  ),
  'tech_liarSplit': (
    'Care afirmație e falsă?',
    'Într-un caz în care exact o afirmație este falsă, încearcă pe rând '
        'fiecare afirmație ca fiind cea falsă, cu toate celelalte adevărate. '
        'Toate încercările în afară de una duc la ceva imposibil; cea care '
        'rămâne arată afirmația falsă.',
  ),
};

/// "On" told of the cats (owner, 2026-12-04, "Approve all"; GEN-070).
/// Agent draft (TODO 142).
const String roOnCats =
    '**Pe** un obiect înseamnă pe căsuța lui. O pisică poate sta pe multe '
    // "Dacă o pisică este în ..., se socotește că este pe" follows the
    // English "Being in ... counts as being on it" (owner, 2026-12-08).
    'obiecte: un taburet, o bibliotecă înaltă, un copac. Dacă o pisică este '
    // owner, 2026-12-06 (review walkthrough): a fireplace, not a table.
    '**în** copac, în cutie sau în coș, se socotește că este „pe” obiect. '
    'Altele, cum este un '
    'șemineu, '
    'ocupă toată căsuța și nicio pisică nu poate sta acolo. Pisicile nu '
    'intră în apă.';

mixin RoGlossary on WordingBase {
  @override
  String termTitle(String id) => roGlossary[id]!.$1;

  @override
  String termText(String id, Mode mode) =>
      // The plainer four of 2026-12-08, in the game and the books alike.
      plainTermText(id, mode) ??
      (id == 'on' && mode == Mode.cat ? roOnCats : roGlossary[id]!.$2)
      // The thing after "nici" in the dative (owner, 2026-12-06 (review walkthrough)).
      // The find as a thing (the Grid card, item 310, 2026-12-11).
      .replaceAll('{thing}', switch (mode) {
        Mode.detective => 'lucrul pierdut',
        Mode.cat => 'lucrul ascuns',
        Mode.christmas => 'lucrul pierdut',
      })
      .replaceAll('{Vdat}', switch (mode) {
        Mode.detective => 'lucrului pierdut',
        Mode.cat => 'lucrului ascuns sau pierdut',
        Mode.christmas => 'lucrului pierdut',
      })
      .replaceAll('{V}', switch (mode) {
        // "what was lost" (owner, 2026-12-07, problems 109 and 110; "ce a
        // fost furat" from 2026-12-02; agent draft, TODO 142).
        Mode.detective => 'ce a fost pierdut',
        // "what was hidden" (owner, 2026-12-02; "șoricelul" until then).
        // "or lost": owner, 2026-12-06 (review walkthrough).
        Mode.cat => 'ce a fost ascuns sau pierdut',
        Mode.christmas => 'ce s-a pierdut',
      })
      // The cats are "pisică" since 2026-12-03 ("animal" until then; the
      // tutorial audit found it where the English says "cat").
      .replaceAll('{one}', switch (mode) {
        Mode.detective => 'o singură persoană',
        Mode.cat => 'o singură pisică',
        Mode.christmas => 'un singur personaj',
      })
      // The cards of the hint steps (agent draft, 2026-12-12, batch 9/10 of
      // 2026-12-11; no native speaker has read it).
      .replaceAll('{oneOf}', switch (mode) {
        Mode.detective => 'una dintre persoane',
        Mode.cat => 'una dintre pisici',
        Mode.christmas => 'unul dintre personaje',
      })
      .replaceAll('{oneX}', mode == Mode.christmas ? 'unul' : 'una')
      .replaceAll(
        '{otherX}',
        mode == Mode.christmas ? 'celuilalt' : 'celeilalte',
      )
      .replaceAll('{each}', switch (mode) {
        Mode.detective => 'câte o persoană',
        Mode.cat => 'câte o pisică',
        Mode.christmas => 'câte un personaj',
      })
      .replaceAll('{theTwo}', switch (mode) {
        Mode.detective => 'cele două persoane',
        Mode.cat => 'cele două pisici',
        Mode.christmas => 'cele două personaje',
      })
      // owner, 2026-12-06 (review walkthrough): who "{men}" and "{women}" are.
      .replaceAll('{men}', switch (mode) {
        Mode.detective => 'bărbați',
        Mode.cat => 'motani',
        Mode.christmas => 'băieți',
      })
      .replaceAll('{women}', switch (mode) {
        Mode.detective => 'femei',
        Mode.cat => 'pisici femele',
        Mode.christmas => 'fete',
      })
      .replaceAll('{two}', switch (mode) {
        Mode.detective => 'două persoane',
        Mode.cat => 'două pisici',
        Mode.christmas => 'două personaje',
      });
}
