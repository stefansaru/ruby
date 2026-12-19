/// The words of the printed books in Romanian (docs/features/Books.md;
/// APP-L10N-004, 2026-12-08). Agent draft of the English of
/// en/en_book.dart, read by ChatGPT only (owner, 2026-12-07: ChatGPT for
/// review), no native speaker (TODO 142). The words of the game are kept:
/// "căsuță", "grilă", "zonă", "afirmație", "Cazul".
library;

import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';
import 'ro_names.dart';
import 'ro_statements.dart';

mixin RoBook on WordingBase, RoNames, RoCommon {
  @override
  String bookLine(BookLine line) => switch (line) {
    BookLine.contents => 'Cuprins',
    BookLine.howToPlay => 'Cum se joacă',
    BookLine.stuck => 'Când te-ai blocat',
    BookLine.tip1 =>
      'Folosește un creion. Scrie o literă pe o căsuță când știi sigur '
          'cine stă acolo și pune un X mic pe o căsuță pe care nu poate sta '
          'nimeni.',
    BookLine.tip2 =>
      'Începe cu afirmațiile care lasă puține căsuțe: cele care indică '
          'un obiect, atât un rând, cât și o coloană, sau o zonă mică.',
    BookLine.tip3 =>
      'După ce așezi pe cineva, marchează cu X toate celelalte căsuțe '
          'de pe același rând și de pe aceeași coloană.',
    BookLine.tip4 =>
      'Dacă pe un rând sau pe o coloană a rămas o singură căsuță '
          'posibilă, în ea se află fie cineva, fie lucrul pierdut.',
    BookLine.tip5 =>
      'După ce așezi pe cineva, recitește o afirmație. Chiar dacă la '
          'început nu te ajuta prea mult, acum poate lăsa o singură căsuță '
          'posibilă.',
    BookLine.tip6 =>
      'Dacă o afirmație spune că cineva a fost singur, lucrul pierdut '
          'nu era în zona lui.',
    BookLine.wordsTitle => 'Ce înseamnă cuvintele',
    BookLine.wordsNote =>
      'O căsuță colorată, cu o bifă, este permisă de afirmație. Un X '
          'roșu marchează o căsuță care nu se ia în calcul. O literă '
          'într-un cerc arată că ai așezat deja pe cineva acolo.',
    BookLine.seeTitle => 'Ce vei vedea pe grilă',
    BookLine.canBeOnTitle => 'Obiecte pe care poți sta',
    BookLine.canBeOnNote =>
      'O afirmație poate spune că cineva a fost pe unul dintre ele.',
    BookLine.nobodyOnTitle => 'Obiecte pe care nu poate sta nimeni',
    BookLine.nobodyOnNote =>
      'Fiecare ocupă toată căsuța. Poți sta lângă oricare dintre ele.',
    BookLine.doorsTitle => 'Uși și ferestre',
    BookLine.doorsNote => 'Stau în pereți. Cine stă pe căsuța de lângă una dintre ele este în fața ei.',
    BookLine.areasTitle => 'Zonele',
    BookLine.areasNote =>
      'Nu toate zonele apar pe fiecare grilă. Fiecare zonă are numele '
          'scris pe o etichetă.',
    BookLine.practice => 'Încearcă-ți ideile aici',
    BookLine.solution => 'Soluția',
    BookLine.solutions => 'Soluții',
    BookLine.notes => 'Notițe',
    BookLine.promoSpread => 'Afirmațiile în stânga, grila în dreapta',
    BookLine.promoSpreadSub =>
      'Citește ce spune fiecare. Află unde a fost fiecare.',
    BookLine.promoLearn => 'Învață să joci în cinci minute',
    BookLine.promoLearnSub =>
      'Regulile pe o singură pagină, câte o imagine pentru fiecare '
          'cuvânt.',
    BookLine.promoWords => 'Fiecare cuvânt are un singur sens',
    BookLine.promoWordsSub =>
      '„Lângă”, „deasupra”, „singur”: câte o grilă mică îți arată ce '
          'înseamnă fiecare.',
    BookLine.promoLevelsSub =>
      'De la nivelul foarte ușor la cel mai greu, capitol cu capitol.',
    BookLine.promoSolutions => 'Cu soluții',
    BookLine.promoSolutionsSub =>
      'Fiecare caz are un singur răspuns, verificat de calculator.',
    BookLine.promoGet => 'Ce primești',
    BookLine.promoGetSub =>
      'Tipărește paginile pe care le vrei, de câte ori vrei.',
    BookLine.promoFormats => 'PDF în format A4 și PDF în format US Letter',
    BookLine.promoHowTo => 'Cum se joacă și un glosar cu imagini',
    BookLine.promoAtBack => 'Toate soluțiile la final',
    // Owner, 2026-12-08: the HTML books' page range and the links
    // between a spread's cards and its grids.
    BookLine.pagesRange => 'paginile {from}–{to}',
    // Book codes (owner, 2026-12-09; docs/features/BookCodes.md).
    BookLine.appCode => 'Cod pentru aplicație {code}',
    // Agent draft (2026-12-10, TODO 296), read by nobody fluent: the last
    // tip of the "stuck" heading; the tip of the book code until then.
    BookLine.stuckApp =>
      'În aplicație, un indiciu te poartă prin caz direct pe grilă, pas cu '
          'pas, și îți spune motivul fiecărui pas. Cartea aceasta arată doar '
          'grilele rezolvate, de la pagina {page}. Află mai multe pe '
          'jini.solutions/ruby.',
    // Agent draft (2026-12-10, TODO 295), read by nobody fluent.
    BookLine.examples => 'Exemple',
    // The copyright page (owner, 2026-12-10, TODO 298). Agent draft, read
    // by nobody fluent; the font and holder names stay as in English.
    BookLine.firstEdition => 'Prima ediție, {year}',
    // Agent draft (2026-12-12), read by nobody fluent.
    BookLine.appVersion =>
      'Cazurile corespund versiunii {version} a aplicației. Află mai multe '
          'despre aplicație pe site-ul nostru.',
    BookLine.rights => '© {year} Jini Solutions. Toate drepturile rezervate.',
    BookLine.noCopy =>
      'Cu excepția cazurilor permise de lege, nicio parte a acestei cărți nu '
          'poate fi reprodusă, stocată într-un sistem de regăsire a '
          'informațiilor sau transmisă, sub nicio formă și prin niciun '
          'mijloc, fără acordul prealabil scris al editorului.',
    BookLine.pdfLicence =>
      'Acest PDF îți este licențiat pentru uz personal, necomercial. Poți '
          'tipări câte exemplare vrei, pentru uzul tău. Nu ai voie să '
          'partajezi, să vinzi sau să distribui fișierul ori paginile lui, '
          'nici în format digital, nici tipărit.',
    // Agent draft (2026-12-09, TODO 281), read by nobody fluent: the worked
    // line under the books' picture of "O afirmație falsă".
    BookLine.liarExample =>
      'Ben a spus că era pe **rândul 4**. El este pe rândul 3, deci '
          'afirmația lui este cea **falsă**.',
  };

  @override
  String bookModeLine(BookModeLine line, Mode mode) => switch (line) {
    BookModeLine.sub => switch (mode) {
      Mode.detective => 'Enigme de logică despre comori pierdute',
      // The owner's own words (2026-12-10, TODO 315).
      Mode.cat => 'Enigme de logică cu pisici',
      Mode.christmas => 'Enigme de logică de Crăciun',
    },
    BookModeLine.story => switch (mode) {
      Mode.detective =>
        'Ceva s-a pierdut. Fiecare spune unde a fost. Unul dintre ei l-a '
            'găsit.',
      Mode.cat =>
        'Fiecare pisică spune unde a fost. Una dintre ele a găsit șoricelul.',
      Mode.christmas =>
        'Ceva s-a pierdut în Ajunul Crăciunului. Fiecare spune unde a fost. '
            'Cine l-a găsit?',
    },
    BookModeLine.lastTip => switch (mode) {
      Mode.detective =>
        'Unele afirmații te ajută să reduci numărul de căsuțe în care '
            's-ar putea afla lucrul pierdut. Le poți folosi înainte să îi '
            'așezi pe toți.',
      Mode.cat =>
        'Unele afirmații te ajută să reduci numărul de căsuțe în care '
            's-ar putea afla șoricelul sau orice altceva e ascuns. Le poți '
            'folosi înainte să așezi toate pisicile.',
      Mode.christmas =>
        'Unele afirmații te ajută să reduci numărul de căsuțe în care '
            's-ar putea afla lucrul pierdut. Le poți folosi înainte să '
            'așezi toate personajele.',
    },
    BookModeLine.step1 => switch (mode) {
      Mode.detective =>
        '**Citește.** Pe cartonașul fiecărei persoane sunt afirmațiile '
            'ei. Toate sunt adevărate, dacă nu se precizează în caz că exact '
            'una este falsă.',
      Mode.cat =>
        '**Citește.** Pe cartonașul fiecărei pisici sunt afirmațiile ei. '
            'Toate sunt adevărate, dacă nu se precizează în caz că exact una '
            'este falsă.',
      Mode.christmas =>
        '**Citește.** Pe cartonașul fiecărui personaj sunt afirmațiile '
            'lui. Toate sunt adevărate, dacă nu se precizează în caz că exact '
            'una este falsă.',
    },
    BookModeLine.step2 => switch (mode) {
      Mode.detective =>
        '**Pune pe grilă.** Așază fiecare persoană pe câte o căsuță. '
            '**Niciodată două persoane** pe același rând sau pe aceeași '
            'coloană. Uită-te la listele de obiecte ale cazului: pe unele se '
            'poate sta, iar altele își blochează căsuțele.',
      Mode.cat =>
        '**Pune pe grilă.** Așază fiecare pisică pe câte o căsuță. '
            '**Niciodată două pisici** pe același rând sau pe aceeași '
            'coloană. Uită-te la listele de obiecte ale cazului: o pisică '
            'poate sta pe unele, iar altele își blochează căsuțele. Pisicile '
            'nu intră în apă.',
      Mode.christmas =>
        '**Pune pe grilă.** Așază fiecare personaj pe câte o căsuță. '
            '**Niciodată două personaje** pe același rând sau pe aceeași '
            'coloană. Uită-te la listele de obiecte ale cazului: pe unele se '
            'poate sta, iar altele își blochează căsuțele.',
    },
    BookModeLine.step3 => switch (mode) {
      Mode.detective =>
        '**Găsește.** Lucrul **pierdut** nu are cartonaș propriu. După ce '
            'așezi toate persoanele, rămân un singur rând și o singură '
            'coloană fără nicio persoană. Lucrul pierdut se află în căsuța '
            'unde se întâlnesc. În aceeași zonă se află o singură persoană: '
            'ea l-a **găsit**.',
      Mode.cat =>
        '**Găsește.** **Șoricelul** (sau orice altceva e ascuns ori '
            'pierdut) nu are cartonaș propriu. După ce așezi toate pisicile, '
            'rămân un singur rând și o singură coloană fără nicio pisică. '
            'Acolo unde se întâlnesc e căsuța pe care o cauți. În zona acelei '
            'căsuțe se află o singură pisică: ea a **găsit** șoricelul sau '
            'lucrul ascuns ori pierdut.',
      Mode.christmas =>
        '**Găsește.** Lucrul **pierdut** nu are cartonaș propriu. După ce '
            'așezi toate personajele, rămân un singur rând și o singură '
            'coloană fără niciun personaj. Lucrul pierdut se află în căsuța '
            'unde se întâlnesc. În aceeași zonă se află un singur personaj: '
            'el l-a **găsit**.',
    },
    BookModeLine.example => switch (mode) {
      Mode.detective =>
        'Pe această grilă 3×3, Anna este pe rândul 1 și pe coloana 2, iar '
            'Ben pe rândul 3 și pe coloana 1. Pentru rubin rămân rândul 2 și '
            'coloana 3. Ben e în aceeași zonă cu rubinul, dar Anna nu. '
            'Așadar, Ben l-a găsit.',
      Mode.cat =>
        'Pe această grilă 3×3, Anna este pe rândul 1 și pe coloana 2, iar '
            'Ben pe rândul 3 și pe coloana 1. Pentru șoricel rămân rândul 2 '
            'și coloana 3. Ben e în aceeași zonă cu șoricelul, dar Anna nu. '
            'Așadar, Ben l-a găsit.',
      Mode.christmas =>
        'Pe această grilă 3×3, Juniper este pe rândul 1 și pe coloana 2, '
            'iar Tinsel pe rândul 3 și pe coloana 1. Pentru stea rămân rândul '
            '2 și coloana 3. Tinsel e în aceeași zonă cu steaua, dar Juniper '
            'nu. Așadar, Tinsel a găsit-o.',
    },
    // The first two of the three examples (owner, 2026-12-10, TODO 295: one
    // per step). Agent draft, read by nobody fluent; "bucătărie" in lower
    // case inside a sentence, as the lessons write it.
    BookModeLine.exampleRead => switch (mode) {
      Mode.detective || Mode.cat =>
        'Anna spune că era pe **coloana 2**. Afirmația ei permite cele trei '
            'căsuțe bifate și nicio alta. Citește așa fiecare cartonaș.',
      Mode.christmas =>
        'Juniper spune că era pe **coloana 2**. Afirmația ei permite cele '
            'trei căsuțe bifate și nicio alta. Citește așa fiecare cartonaș.',
    },
    BookModeLine.examplePlace => switch (mode) {
      Mode.detective =>
        'Anna mai spune că era în **bucătărie**, pe rândul de sus. O '
            'singură căsuță este și pe coloana 2, și în bucătărie, așa că o '
            'așezi acolo. Marchează cu X celelalte căsuțe de pe rândul și de '
            'pe coloana ei: nimeni altcineva nu poate fi acolo.',
      Mode.cat =>
        'Anna mai spune că era în **bucătărie**, pe rândul de sus. O '
            'singură căsuță este și pe coloana 2, și în bucătărie, așa că o '
            'așezi acolo. Marchează cu X celelalte căsuțe de pe rândul și de '
            'pe coloana ei: nicio altă pisică nu poate fi acolo.',
      Mode.christmas =>
        'Juniper mai spune că era în **bucătărie**, pe rândul de sus. O '
            'singură căsuță este și pe coloana 2, și în bucătărie, așa că o '
            'așezi acolo. Marchează cu X celelalte căsuțe de pe rândul și de '
            'pe coloana ei: niciun alt personaj nu poate fi acolo.',
    },
    BookModeLine.onePerLine => switch (mode) {
      Mode.detective =>
        'Cel mult o persoană pe fiecare rând și pe fiecare coloană.',
      Mode.cat => 'Cel mult o pisică pe fiecare rând și pe fiecare coloană.',
      Mode.christmas =>
        'Cel mult un personaj pe fiecare rând și pe fiecare coloană.',
    },
    // Per story (owner, 2026-12-09, B4). Agent draft.
    BookModeLine.canBeOnLead => switch (mode) {
      Mode.detective => 'Poți sta pe următoarele obiecte:',
      Mode.cat => 'Pisicile pot sta pe următoarele obiecte:',
      Mode.christmas => 'Personajele pot sta pe următoarele obiecte:',
    },
    BookModeLine.nobodyOnLead => switch (mode) {
      Mode.detective => 'Nimeni nu poate sta pe următoarele obiecte:',
      Mode.cat => 'Nicio pisică nu poate sta pe următoarele obiecte:',
      Mode.christmas => 'Niciun personaj nu poate sta pe următoarele obiecte:',
    },
  };

  @override
  String bookCase(int number) => 'Cazul $number';

  @override
  String bookChapter(int number) => 'Capitolul $number';

  @override
  String bookPage(String page) => 'pagina $page';

  @override
  String bookPageAfter(String page) => ': pagina $page.';

  @override
  String bookSquares(int squares, [int? most]) =>
      most == null || most == squares
      ? counted(squares, 'căsuță', 'căsuțe', bold: false)
      : '$squares sau ${counted(most, 'căsuță', 'căsuțe', bold: false)}';

  @override
  String bookTitleCounts(int cases, int places, String from, String to) =>
      '${counted(cases, 'caz', 'cazuri', bold: false)}  ·  '
      '${counted(places, 'loc', 'locuri', bold: false)}  ·  '
      'de la $from la $to';

  /// "Cine a găsit rubinul?"
  @override
  String bookAsk(CaseDef c, Mode mode) {
    final t = thingOf(findOf(c, mode));
    return 'Cine ${t.did} ${t.noun.def}?';
  }

  @override
  String bookVolume(int number) => 'Volumul $number';

  /// Agent draft (TODO 285, APP-UX-036; TODO 142).
  @override
  String bookEdition(int number) => 'Ediția $number';

  @override
  String bookLanguage() => 'Română';

  @override
  String bookPromoCover(int cases, int places) =>
      '${counted(cases, 'caz', 'cazuri', bold: false)}  ·  '
      '${counted(places, 'loc', 'locuri', bold: false)}  ·  '
      'A4 și Letter';

  @override
  String bookPromoPages(int pages) =>
      '${counted(pages, 'pagină', 'pagini', bold: false)}, color';

  @override
  String bookPromoCases(int cases, int chapters) =>
      '${counted(cases, 'caz', 'cazuri', bold: false)} în '
      '${counted(chapters, 'capitol', 'capitole', bold: false)}';

  @override
  String bookFromTo(String from, String to) => 'De la $from la $to';

  @override
  String? plainTermText(String id, Mode mode) => switch (id) {
    'rowcol' => switch (mode) {
      Mode.detective =>
        'Coloanele și rândurile au **numere** scrise sub grilă și în stânga ei. '
            'Numerotarea coloanelor începe din stânga, iar cea a rândurilor, '
            'de sus. Identifici o căsuță după coloană și rând: **coloana 3, '
            'rândul 2**. Pe fiecare rând și pe fiecare coloană poate fi cel '
            'mult o persoană.',
      Mode.cat =>
        'Coloanele și rândurile au **numere** scrise sub grilă și în stânga ei. '
            'Numerotarea coloanelor începe din stânga, iar cea a rândurilor, '
            'de sus. Identifici o căsuță după coloană și rând: **coloana 3, '
            'rândul 2**. Pe fiecare rând și pe fiecare coloană poate fi cel '
            'mult o pisică.',
      Mode.christmas =>
        'Coloanele și rândurile au **numere** scrise sub grilă și în stânga ei. '
            'Numerotarea coloanelor începe din stânga, iar cea a rândurilor, '
            'de sus. Identifici o căsuță după coloană și rând: **coloana 3, '
            'rândul 2**. Pe fiecare rând și pe fiecare coloană poate fi cel '
            'mult un personaj.',
    },
    'others' => switch (mode) {
      Mode.detective =>
        'Nu îl număra pe cel care vorbește. Dacă afirmația spune că '
            'rubinul intră în numărătoare, numără-l și pe el, pe lângă '
            'celelalte persoane din zonă. Dacă numește un grup, de exemplu '
            'persoanele cu pălărie, numără doar grupul acela. **Mai era exact '
            '1** înseamnă că, fără cel care vorbește, numeri un singur '
            'element, nici mai mult, nici mai puțin.',
      Mode.cat =>
        'Nu număra pisica ce vorbește. Dacă afirmația spune că șoricelul '
            'intră în numărătoare, numără-l și pe el, pe lângă celelalte '
            'pisici din zonă. Dacă numește un grup, de exemplu pisicile cu '
            'pălărie, numără doar grupul acela. **Mai era exact 1** înseamnă '
            'că, fără pisica ce vorbește, numeri un singur element, nici mai '
            'mult, nici mai puțin.',
      Mode.christmas =>
        'Nu îl număra pe cel care vorbește. Dacă afirmația spune că '
            'steaua intră în numărătoare, număr-o și pe ea, pe lângă '
            'celelalte personaje din zonă. Dacă numește un grup, de exemplu '
            'personajele cu pălărie, numără doar grupul acela. **Mai era '
            'exact 1** înseamnă '
            'că, fără cel care vorbește, numeri un singur element, nici mai '
            'mult, nici mai puțin.',
    },
    'only' => switch (mode) {
      Mode.detective =>
        'Singura persoană care se potrivește cu descrierea din afirmație '
            'este cea care vorbește. Dacă afirmația spune și că lucrul '
            'pierdut nu se potrivește cu descrierea, ține cont și de asta.',
      Mode.cat =>
        'Singura pisică ce se potrivește cu descrierea din afirmație este '
            'cea care vorbește. Dacă afirmația spune și că șoricelul nu se '
            'potrivește cu descrierea, ține cont și de asta.',
      Mode.christmas =>
        'Singurul personaj care se potrivește cu descrierea din afirmație '
            'este cel care vorbește. Dacă afirmația spune și că lucrul '
            'pierdut nu se potrivește cu descrierea, ține cont și de asta.',
    },
    'general' => switch (mode) {
      Mode.detective =>
        'O afirmație din caseta de deasupra cartonașelor este despre toți '
            'și este mereu adevărată. Citește-o ca să vezi pe cine sau ce '
            'numără.',
      Mode.cat =>
        'O afirmație din caseta de deasupra cartonașelor este despre toți '
            'și este mereu adevărată. Citește-o ca să vezi pe cine sau ce '
            'numără.',
      Mode.christmas =>
        'O afirmație din caseta de deasupra cartonașelor este despre toți '
            'și este mereu adevărată. Citește-o ca să vezi pe cine sau ce '
            'numără.',
    },
    _ => null,
  };
}
