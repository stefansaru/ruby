/// Romanian: the titles and explanations of the glossary. `**` marks
/// bold. The placeholders are filled by [RoGlossary.termText] for the
/// story in use:
///
/// - `{V}`: the silent piece, "ce a fost furat", "ce a fost ascuns", "ce s-a
///   pierdut";
/// - `{one}`: "o singură persoană", "o singură pisică", "un singur
///   prieten";
/// - `{each}`: "câte o persoană", "câte o pisică", "câte un prieten".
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
    'O cameră sau o zonă a hărții, între pereți groși, cu numele ei pe o '
        'etichetă. Toți cei din aceeași zonă o împart.',
  ),
  'grid': (
    'Grilă',
    'Toată tabla de căsuțe. Nu sunt niciodată {two} pe același rând sau pe '
        'aceeași coloană. Unele cazuri au două grile, fiecare cu rândurile și '
        'coloanele ei.',
  ),
  'rowcol': (
    'Rând și coloană',
    'Coloanele și rândurile au **numere**, scrise în jurul grilei: '
        'coloanele de la stânga, rândurile de sus. O căsuță se numește după '
        'amândouă: **coloana 3, rândul 2**. Pe un rând este mereu {one}, și '
        'pe o coloană la fel.',
  ),
  'in': (
    'În',
    '**În** bucătărie înseamnă pe oricare căsuță a zonei cu acest nume. '
        'Pereții groși arată unde se termină o zonă, iar numele ei este '
        'scris pe perete. La '
        'unele zone se spune **pe**, **la** sau **printre**: pe punte, la '
        'bar, printre pini. Înțelesul este același.',
  ),
  'on': (
    'Pe',
    '**Pe** un obiect înseamnă pe căsuța lui. Pe unele obiecte se poate '
        'sta: un scaun, un pat, un covor. Altele, cum este o masă, ocupă '
        'toată căsuța și nimeni nu poate sta acolo.',
  ),
  'beside': (
    'Lângă',
    '**Lângă** înseamnă pe căsuța de chiar deasupra, de dedesubt, din '
        'stânga sau din dreapta obiectului, în aceeași zonă. O căsuță pe '
        'diagonală nu se pune. Nici o căsuță de după un perete nu se pune. '
        'Cine este **pe** un obiect lung este pe el, nu lângă el.',
  ),
  'sides': (
    'Pe exact N laturi',
    'Numără căsuțele de chiar deasupra, de dedesubt, din stânga și din '
        'dreapta, din aceeași zonă, pe care se află obiectul. **Exact 2 '
        'laturi** înseamnă două dintre ele: nici mai multe, nici mai puține.',
  ),
  'front': (
    'În fața',
    'O ușă sau o fereastră se află pe o latură a unei căsuțe. Cine stă pe '
        'acea căsuță este **în fața** ei. O ușă dintre două zone are câte o '
        'căsuță în fața ei de fiecare parte.',
  ),
  'edge': (
    'Margine',
    '**Marginea** înseamnă toate căsuțele care au o latură pe conturul '
        'grilei.',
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
    'Pe rând, pe coloană',
    'Un obiect **pe rândul** cuiva se află pe o altă căsuță a aceluiași '
        'rând. Pereții și distanța nu contează. La fel este și pentru o '
        'coloană.',
  ),
  'see': (
    'A vedea',
    'Privește drept în sus, în jos, la stânga și la dreapta. **Vezi** '
        'primul obiect din fiecare direcție. Orice obiect ascunde ce este '
        'în spatele lui. Un perete oprește privirea, dacă nu are chiar '
        'acolo o ușă sau o fereastră.',
  ),
  // "Mai sus decât", with no "pe un rând" (owner, 2026-12-03, problem
  // 59: "pe un rând mai sus" read as "exactly one row up").
  'above': (
    'Mai sus, mai jos',
    '**Mai sus** decât cineva înseamnă pe oricare rând aflat mai sus pe '
        'grilă, pe orice coloană. Nu trebuie să fie rândul imediat următor. '
        'La fel este și pentru **mai jos**.',
  ),
  'left': (
    'Mai la stânga, mai la dreapta',
    '**Mai la stânga** decât cineva înseamnă pe oricare coloană aflată mai '
        'la stânga, pe orice rând. Nu trebuie să fie coloana imediat '
        'următoare. La fel este și pentru **mai la dreapta**.',
  ),
  'both': (
    'Mai sus și mai la dreapta',
    'Amândouă deodată: mai sus **și** mai la dreapta. La orice distanță '
        'în fiecare direcție, nu doar pe diagonală. La fel este și pentru '
        'celelalte trei perechi.',
  ),
  'exactly': (
    'Exact N rânduri sau coloane',
    '**Cu exact 2 rânduri mai sus** stabilește distanța în rânduri și lasă '
        'coloana liberă. Cu coloanele este invers.',
  ),
  'diagonal': (
    'Diagonală',
    'Pe aceeași **diagonală**: la tot atâtea rânduri distanță câte '
        'coloane.',
  ),
  'steps': (
    'Pași',
    '**Pașii** numără rândurile plus coloanele care îi despart pe cei doi. '
        'Două rânduri mai jos și o coloană într-o parte fac 3 pași.',
  ),
  'samearea': (
    'Aceeași zonă',
    'O **zonă** este tot ce se află între aceiași pereți groși; numele ei '
        'este scris pe ea. În **aceeași zonă** înseamnă între aceiași '
        'pereți, oricât de departe unul de altul.',
  ),
  'alone': (
    'Singur',
    '**Singur** sau **singură** înseamnă că nimeni altcineva nu este în '
        'zonă, nici măcar {V}.',
  ),
  'alonewith': (
    'Singur cu',
    '**Singur cu** cineva înseamnă că în zonă sunt doar cel care vorbește '
        'și cei numiți, și nimeni altcineva.',
  ),
  'others': (
    'Cine mai era în zonă',
    // DRAFT 2026-12-02 (TODO 142): {V} counts only when everyone is
    // counted, never by he or she or by a look (GEN-059).
    'Numără pe toată lumea din zona celui care vorbește, în afară de el, '
        'inclusiv {V}, dar numai când afirmația îi numără pe toți: niciodată '
        'când numără după el sau ea, ori după ce poartă cineva. **Mai era '
        'exact 1** înseamnă unul, nu doi și nu niciunul.',
  ),
  'only': (
    'Doar el, doar ea',
    'Este adevărat despre cel care vorbește și despre **nimeni '
        'altcineva**: nici {V} nu face excepție.',
  ),
  'twogrids': (
    'Două grile',
    'Unele cazuri au două grile. Fiecare are rândurile și coloanele ei, '
        'iar în fiecare grilă este {each} pe rând și pe coloană. Pe '
        '**aceeași grilă** înseamnă că amândoi sunt pe una dintre ele.',
  ),
  'position': (
    'Aceeași poziție',
    '**Aceeași poziție** pe altă grilă: același număr de coloană și '
        'același număr de rând, pe cealaltă grilă.',
  ),
  'except': (
    'Toți în afară de',
    'Este adevărat despre toți ceilalți, inclusiv {V}, și **nu** este '
        'adevărat despre cel care vorbește.',
  ),
  'general': (
    'Afirmații despre toți',
    'O afirmație pe care nu o spune nimeni este despre toți și este mereu '
        'adevărată. Se numără și {V}, la fel ca oricine altcineva.',
  ),
  'notouch': (
    'Fără vecini',
    'O regulă pe care o au unele cazuri: nimeni nu este pe o căsuță vecină '
        'cu altcineva, **nici măcar pe diagonală**.',
  ),
  'liar': (
    'Un mincinos',
    'O regulă pe care o au unele cazuri: exact **o** afirmație este falsă, '
        'iar toate celelalte sunt adevărate. Afirmațiile pe care nu le spune '
        'nimeni sunt mereu adevărate.',
  ),
};

/// "On" told of the cats (owner, 2026-12-04, "Approve all"; GEN-070).
/// Agent draft (TODO 142).
const String roOnCats =
    '**Pe** un obiect înseamnă pe căsuța lui. O pisică poate sta pe multe '
    'obiecte: un scaun, un dulap lat cu cărți, un copac. **În** copac, în '
    'cutie sau în coș se socotește tot „pe” obiect. Altele, cum este o masă, '
    'ocupă toată căsuța și nicio pisică nu poate sta acolo. Nicio pisică nu '
    'intră în apă.';

mixin RoGlossary on WordingBase {
  @override
  String termTitle(String id) => roGlossary[id]!.$1;

  @override
  String termText(String id, Mode mode) =>
      (id == 'on' && mode == Mode.cat ? roOnCats : roGlossary[id]!.$2)
      .replaceAll('{V}', switch (mode) {
        // "what was stolen" (owner, 2026-12-02; agent draft, TODO 142).
        Mode.detective => 'ce a fost furat',
        // "what was hidden" (owner, 2026-12-02; "șoricelul" until then).
        Mode.cat => 'ce a fost ascuns',
        Mode.christmas => 'ce s-a pierdut',
      })
      // The cats are "pisică" since 2026-12-03 ("animal" until then; the
      // tutorial audit found it where the English says "cat").
      .replaceAll('{one}', switch (mode) {
        Mode.detective => 'o singură persoană',
        Mode.cat => 'o singură pisică',
        Mode.christmas => 'un singur prieten',
      })
      .replaceAll('{each}', switch (mode) {
        Mode.detective => 'câte o persoană',
        Mode.cat => 'câte o pisică',
        Mode.christmas => 'câte un prieten',
      })
      .replaceAll('{two}', switch (mode) {
        Mode.detective => 'două persoane',
        Mode.cat => 'două pisici',
        Mode.christmas => 'doi prieteni',
      });
}
