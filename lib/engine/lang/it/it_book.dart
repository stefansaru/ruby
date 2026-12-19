/// The words of the printed books in Italian (docs/features/Books.md;
/// APP-L10N-004, 2026-12-08). Agent draft of the English of
/// en/en_book.dart, read by ChatGPT only (owner, 2026-12-07: ChatGPT for
/// review), no native speaker (TODO 142). The words of the game are kept:
/// "casella", "griglia", "zona", "dichiarazione", "caso", "segno verde",
/// "croce rossa", "barrare", and "tu".
library;

import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';
import 'it_names.dart';

mixin ItBook on WordingBase, ItNames {
  @override
  String bookLine(BookLine line) => switch (line) {
    BookLine.contents => 'Indice',
    BookLine.howToPlay => 'Come si gioca',
    BookLine.stuck => 'Se ti blocchi',
    BookLine.tip1 =>
      'Usa una matita. Quando sai con certezza dove va qualcuno, scrivi '
          'la sua lettera nella casella. Metti una piccola croce nelle '
          'caselle in cui non può stare nessuno.',
    BookLine.tip2 =>
      'Comincia dalle dichiarazioni che lasciano poche caselle '
          "possibili: su un oggetto, all'incrocio di una riga e una colonna "
          'o in una zona piccola.',
    BookLine.tip3 =>
      'Appena posizioni qualcuno, barra le altre caselle della sua riga '
          'e della sua colonna.',
    BookLine.tip4 =>
      'Se in una riga o in una colonna resta una sola casella '
          "possibile, lì c'è qualcuno oppure ciò che è stato perso.",
    BookLine.tip5 =>
      'Ogni volta che posizioni qualcuno, rileggi una dichiarazione. '
          "Anche se all'inizio ti diceva poco, ora potrebbe lasciare una "
          'sola casella possibile.',
    BookLine.tip6 =>
      'Se una dichiarazione dice che qualcuno era da solo, ciò che è '
          'stato perso non era nella sua zona.',
    BookLine.wordsTitle => 'Cosa vogliono dire le parole',
    BookLine.wordsNote =>
      'Una casella colorata con un segno verde è una delle caselle '
          'possibili secondo la dichiarazione. La croce rossa indica una '
          'casella da escludere. Una lettera in un cerchio indica che hai '
          'già posizionato qualcuno in quella casella.',
    BookLine.seeTitle => 'Cosa vedrai sulla griglia',
    BookLine.canBeOnTitle => 'Su questi puoi stare',
    BookLine.canBeOnNote =>
      'Una dichiarazione può dire che qualcuno era su uno di questi.',
    BookLine.nobodyOnTitle => 'Su questi non può stare nessuno',
    BookLine.nobodyOnNote =>
      'Occupano la loro casella, ma puoi stare accanto a uno di questi '
          'oggetti.',
    BookLine.doorsTitle => 'Porte e finestre',
    BookLine.doorsNote => 'Stanno nei muri. Chi sta sulla casella accanto a una di esse è davanti a lei.',
    BookLine.areasTitle => 'Le zone',
    BookLine.areasNote =>
      'Non tutte le zone compaiono in ogni griglia. Il nome di ogni zona è '
          "scritto su un'etichetta.",
    BookLine.practice => 'Fai qui le tue prove',
    BookLine.solution => 'Soluzione',
    BookLine.solutions => 'Soluzioni',
    BookLine.notes => 'Note',
    BookLine.promoSpread => 'Dichiarazioni a sinistra, griglia a destra',
    BookLine.promoSpreadSub =>
      'Leggi cosa dicono tutti. Scopri dove si trovava ognuno.',
    BookLine.promoLearn => 'Impara a giocare in cinque minuti',
    BookLine.promoLearnSub =>
      "Le regole in una pagina, ogni parola con un'immagine.",
    BookLine.promoWords => 'Ogni parola ha un solo significato',
    BookLine.promoWordsSub =>
      'Accanto, sopra, da solo: una piccola griglia illustra ogni '
          'espressione.',
    BookLine.promoLevelsSub =>
      'Dai casi molto facili a quelli più difficili, capitolo dopo '
          'capitolo.',
    BookLine.promoSolutions => 'Soluzioni incluse',
    BookLine.promoSolutionsSub =>
      'Ogni caso ha una sola risposta, verificata dal computer.',
    BookLine.promoGet => 'Cosa ricevi',
    BookLine.promoGetSub =>
      'Stampa le pagine che vuoi, tutte le volte che vuoi.',
    BookLine.promoFormats => 'PDF in A4 e PDF in US Letter',
    BookLine.promoHowTo => 'Come si gioca e un glossario illustrato',
    BookLine.promoAtBack => 'Tutte le soluzioni in fondo',
    // Owner, 2026-12-08: the HTML books' page range and the links
    // between a spread's cards and its grids.
    BookLine.pagesRange => 'pagine {from}–{to}',
    // Book codes (owner, 2026-12-09; docs/features/BookCodes.md).
    BookLine.appCode => 'Codice app {code}',
    // Agent draft (2026-12-10, TODO 296), read by nobody fluent: the last
    // tip of the "stuck" heading; the tip of the book code until then.
    BookLine.stuckApp =>
      'Nell’app un indizio ti guida nel caso direttamente sulla griglia, un '
          'passo alla volta, spiegandoti il motivo di ogni passo. Questo libro '
          'mostra solo le griglie risolte, a partire da pagina {page}. Scopri '
          'di più su jini.solutions/ruby.',
    // Agent draft (2026-12-10, TODO 295), read by nobody fluent.
    BookLine.examples => 'Esempi',
    // The copyright page (owner, 2026-12-10, TODO 298). Agent draft, read
    // by nobody fluent; the font and holder names stay as in English.
    BookLine.firstEdition => 'Prima edizione, {year}',
    // Agent draft (2026-12-12), read by nobody fluent.
    BookLine.appVersion =>
      'I casi corrispondono alla versione {version} dell’app. Scopri di più '
          'sull’app sul nostro sito.',
    BookLine.rights => '© {year} Jini Solutions. Tutti i diritti riservati.',
    BookLine.noCopy =>
      'Salvo quanto consentito dalla legge, nessuna parte di questo libro può '
          'essere riprodotta, memorizzata in sistemi di recupero o trasmessa '
          'in qualsiasi forma o con qualsiasi mezzo senza la previa '
          'autorizzazione scritta dell’editore.',
    BookLine.pdfLicence =>
      'Questo PDF è concesso in licenza per il tuo uso personale e non '
          'commerciale. Puoi stamparne tutte le copie che vuoi per uso '
          'personale. Non puoi condividere, vendere o distribuire il file o le '
          'sue pagine, né in formato digitale né su carta.',
    // Agent draft (2026-12-09, TODO 281), read by nobody fluent: the worked
    // line under the books' picture of "Una dichiarazione falsa".
    BookLine.liarExample =>
      'Ben ha detto di essere nella **riga 4**. È nella riga 3, quindi la '
          'sua dichiarazione è quella **falsa**.',
  };

  @override
  String bookModeLine(BookModeLine line, Mode mode) => switch (line) {
    BookModeLine.sub => switch (mode) {
      Mode.detective => 'Enigmi logici sul tesoro perduto',
      // Owner, 2026-12-10 (TODO 315): not only about the mouse.
      Mode.cat => 'Enigmi logici con gatti',
      Mode.christmas => 'Enigmi logici di Natale',
    },
    BookModeLine.story => switch (mode) {
      Mode.detective =>
        "Qualcosa è stato perso. Ognuno dice dove si trovava. Uno di loro l'ha "
            'trovato.',
      Mode.cat =>
        'Ogni gatto dice dove si trovava. Uno di loro ha trovato il topo.',
      Mode.christmas =>
        'La vigilia di Natale qualcosa è stato perso. Ognuno dice dove si '
            "trovava. Chi l'ha trovato?",
    },
    BookModeLine.lastTip => switch (mode) {
      Mode.detective =>
        'Alcune dichiarazioni ti aiutano a restringere la ricerca di ciò '
            'che è stato perso. Puoi usarle prima di aver posizionato tutti.',
      Mode.cat =>
        'Alcune dichiarazioni ti aiutano a restringere la ricerca del '
            'topo o di ciò che è nascosto. Puoi usarle prima di aver '
            'posizionato tutti i gatti.',
      Mode.christmas =>
        'Alcune dichiarazioni ti aiutano a restringere la ricerca di ciò '
            'che è stato perso. Puoi usarle prima di aver posizionato tutti '
            'i personaggi.',
    },
    BookModeLine.step1 => switch (mode) {
      Mode.detective =>
        '**Leggi.** La carta di ogni persona riporta le sue '
            'dichiarazioni. Sono tutte vere, a meno che il caso non dica che '
            'ce n’è una sola falsa.',
      Mode.cat =>
        '**Leggi.** La carta di ogni gatto riporta le sue dichiarazioni. '
            'Sono tutte vere, a meno che il caso non dica che ce n’è una sola '
            'falsa.',
      Mode.christmas =>
        '**Leggi.** La carta di ogni personaggio riporta le sue dichiarazioni. '
            'Sono tutte vere, a meno che il caso non dica che ce n’è una sola '
            'falsa.',
    },
    BookModeLine.step2 => switch (mode) {
      Mode.detective =>
        '**Posiziona.** Metti ogni persona in una casella. **Mai due** '
            'persone nella stessa riga o colonna. Guarda gli elenchi degli '
            'oggetti del caso: su alcuni oggetti si può stare; altri bloccano '
            'la casella in cui si trovano.',
      Mode.cat =>
        '**Posiziona.** Metti ogni gatto in una casella. **Mai due** '
            'gatti nella stessa riga o colonna. Guarda gli elenchi degli '
            'oggetti del caso: un gatto può stare su alcuni oggetti; altri '
            'bloccano la casella in cui si trovano. I gatti non entrano in '
            'acqua.',
      Mode.christmas =>
        '**Posiziona.** Metti ogni personaggio in una casella. **Mai due** '
            'personaggi nella stessa riga o colonna. Guarda gli elenchi degli '
            'oggetti del caso: su alcuni oggetti si può stare; altri bloccano '
            'la casella in cui si trovano.',
    },
    BookModeLine.step3 => switch (mode) {
      Mode.detective =>
        '**Trova.** **Ciò che è stato perso** non ha una carta propria. '
            'Dopo aver posizionato tutti, ti restano una riga e una colonna '
            'senza persone. Ciò che è stato perso si trova nella casella in '
            'cui si incrociano. In quella zona c’è una sola persona: è lei '
            'che l’ha **trovato**.',
      Mode.cat =>
        '**Trova.** Il **topo**, o quello che è stato nascosto o perso, '
            'non ha una carta propria. Dopo aver posizionato tutti i gatti, '
            'ti restano una riga e una colonna senza gatti. Cerca il topo, o '
            'quello che è stato nascosto o perso, nella casella in cui si '
            'incrociano. In quella zona c’è un solo gatto: è lui che l’ha '
            '**trovato**.',
      Mode.christmas =>
        '**Trova.** Ciò che è stato **perso** non ha una carta propria. '
            'Dopo aver posizionato tutti i personaggi, ti restano una riga e '
            'una colonna senza personaggi. Ciò che è stato perso si trova '
            'nella casella in cui si incrociano. In quella zona c’è un solo '
            'personaggio: '
            'è lui che l’ha **trovato**.',
    },
    BookModeLine.example => switch (mode) {
      Mode.detective =>
        'In questa griglia 3×3, Anna è nella riga 1 e nella colonna 2, '
            'Ben nella riga 3 e nella colonna 1. Restano la riga 2 e la '
            'colonna 3: il rubino è nella casella in cui si incrociano. Il '
            "rubino e Ben sono nella stessa zona, Anna no: l'ha trovato Ben.",
      Mode.cat =>
        'In questa griglia 3×3, Anna è nella riga 1 e nella colonna 2, '
            'Ben nella riga 3 e nella colonna 1. Restano la riga 2 e la '
            'colonna 3: il topo è nella casella in cui si incrociano. Il topo '
            "e Ben sono nella stessa zona, Anna no: l'ha trovato Ben.",
      Mode.christmas =>
        'In questa griglia 3×3, Juniper è nella riga 1 e nella colonna 2, '
            'Tinsel nella riga 3 e nella colonna 1. Restano la riga 2 e la '
            'colonna 3: la stella è nella casella in cui si incrociano. La '
            "stella e Tinsel sono nella stessa zona, Juniper no: l'ha trovata "
            'Tinsel.',
    },
    // The first two of the three examples (owner, 2026-12-10, TODO 295: one
    // per step). Agent draft, read by nobody fluent.
    BookModeLine.exampleRead => switch (mode) {
      Mode.detective || Mode.cat =>
        'Anna dice di essere stata nella **colonna 2**. La sua dichiarazione '
            'ammette le tre caselle con il segno verde e nessun’altra. Leggi '
            'ogni carta in questo modo.',
      Mode.christmas =>
        'Juniper dice di essere stata nella **colonna 2**. La sua '
            'dichiarazione ammette le tre caselle con il segno verde e '
            'nessun’altra. Leggi ogni carta in questo modo.',
    },
    BookModeLine.examplePlace => switch (mode) {
      Mode.detective =>
        'Anna dice anche di essere stata nella **Cucina**, la riga in alto. '
            'Solo una casella è sia nella colonna 2 sia nella Cucina, quindi '
            'Anna va lì. Barra le altre caselle della sua riga e della sua '
            'colonna: nessun altro può starci.',
      Mode.cat =>
        'Anna dice anche di essere stata nella **Cucina**, la riga in alto. '
            'Solo una casella è sia nella colonna 2 sia nella Cucina, quindi '
            'Anna va lì. Barra le altre caselle della sua riga e della sua '
            'colonna: nessun altro gatto può starci.',
      Mode.christmas =>
        'Juniper dice anche di essere stata nella **Cucina**, la riga in '
            'alto. Solo una casella è sia nella colonna 2 sia nella Cucina, '
            'quindi Juniper va lì. Barra le altre caselle della sua riga e '
            'della sua colonna: nessun altro personaggio può starci.',
    },
    BookModeLine.onePerLine => switch (mode) {
      Mode.detective => 'Al massimo una persona per riga e per colonna.',
      Mode.cat => 'Al massimo un gatto per riga e per colonna.',
      Mode.christmas => 'Al massimo un personaggio per riga e per colonna.',
    },
    // Per story (owner, 2026-12-09, B4). Agent draft.
    BookModeLine.canBeOnLead => switch (mode) {
      Mode.detective => 'Puoi stare su:',
      Mode.cat => 'I gatti possono stare su:',
      Mode.christmas => 'I personaggi possono stare su:',
    },
    BookModeLine.nobodyOnLead => switch (mode) {
      Mode.detective => 'Nessuno può stare su:',
      Mode.cat => 'Nessun gatto può stare su:',
      Mode.christmas => 'Nessun personaggio può stare su:',
    },
  };

  @override
  String bookCase(int number) => 'Caso $number';

  @override
  String bookChapter(int number) => 'Capitolo $number';

  @override
  String bookPage(String page) => 'pagina $page';

  @override
  String bookPageAfter(String page) => ': pagina $page.';

  @override
  String bookSquares(int squares, [int? most]) =>
      most == null || most == squares
      ? '$squares caselle'
      : '$squares o $most caselle';

  @override
  String bookTitleCounts(int cases, int places, String from, String to) =>
      '$cases ${cases == 1 ? 'caso' : 'casi'}  ·  '
      '$places ${places == 1 ? 'luogo' : 'luoghi'}  ·  da $from a $to';

  /// "Chi ha trovato il rubino?"
  @override
  String bookAsk(CaseDef c, Mode mode) =>
      'Chi ${findWords(findOf(c, mode)).didIt}?';

  @override
  String bookVolume(int number) => 'Volume $number';

  /// Agent draft (TODO 285, APP-UX-036; TODO 142, 265).
  @override
  String bookEdition(int number) => 'Edizione $number';

  @override
  String bookLanguage() => 'Italiano';

  @override
  String bookPromoCover(int cases, int places) =>
      '$cases ${cases == 1 ? 'caso' : 'casi'}  ·  '
      '$places ${places == 1 ? 'luogo' : 'luoghi'}  ·  A4 e Letter';

  @override
  String bookPromoPages(int pages) =>
      '$pages ${pages == 1 ? 'pagina' : 'pagine'}, tutte a colori';

  @override
  String bookPromoCases(int cases, int chapters) =>
      '$cases ${cases == 1 ? 'caso' : 'casi'} in $chapters '
      '${chapters == 1 ? 'capitolo' : 'capitoli'}';

  @override
  String bookFromTo(String from, String to) => 'Da $from a $to';

  @override
  String? plainTermText(String id, Mode mode) => switch (id) {
    'rowcol' => switch (mode) {
      Mode.detective =>
        'Le colonne e le righe hanno dei **numeri**, scritti sotto la '
            "griglia e alla sua sinistra: le colonne da sinistra, le righe dall'alto. Per "
            'indicare una casella servono entrambi i numeri: **colonna 3, '
            "riga 2**. In ogni riga e in ogni colonna c'è al massimo una "
            'persona.',
      Mode.cat =>
        'Le colonne e le righe hanno dei **numeri**, scritti sotto la '
            "griglia e alla sua sinistra: le colonne da sinistra, le righe dall'alto. Per "
            'indicare una casella servono entrambi i numeri: **colonna 3, '
            "riga 2**. In ogni riga e in ogni colonna c'è al massimo un "
            'gatto.',
      Mode.christmas =>
        'Le colonne e le righe hanno dei **numeri**, scritti sotto la '
            "griglia e alla sua sinistra: le colonne da sinistra, le righe dall'alto. Per "
            'indicare una casella servono entrambi i numeri: **colonna 3, '
            "riga 2**. In ogni riga e in ogni colonna c'è al massimo un "
            'personaggio.',
    },
    'others' => switch (mode) {
      Mode.detective =>
        'Non contare chi parla. Se la dichiarazione dice di contare anche '
            'il rubino, contalo insieme alle altre persone della zona. Se '
            'nomina un gruppo, come le persone con il cappello, conta solo '
            'quel gruppo. **Esattamente 1 altro** vuol dire uno oltre a chi '
            'parla, né di più né di meno.',
      Mode.cat =>
        'Non contare chi parla. Se la dichiarazione dice di contare anche '
            'il topo, contalo insieme agli altri gatti della zona. Se nomina '
            'un gruppo, come i gatti con il cappello, conta solo quel gruppo. '
            '**Esattamente 1 altro** vuol dire uno oltre a chi parla, né di '
            'più né di meno.',
      Mode.christmas =>
        'Non contare chi parla. Se la dichiarazione dice di contare anche '
            'la stella, contala insieme agli altri personaggi della zona. Se '
            'nomina un gruppo, come i personaggi con il cappello, conta solo '
            'quel gruppo. **Esattamente 1 altro** vuol dire uno oltre a chi '
            'parla, né di più né di meno.',
    },
    'only' => switch (mode) {
      Mode.detective =>
        'Chi parla è l’unica persona che corrisponde alla descrizione. Se '
            'la dichiarazione dice anche che ciò che è stato perso non '
            'corrisponde alla descrizione, tienine conto.',
      Mode.cat =>
        'Chi parla è l’unico gatto che corrisponde alla descrizione. Se '
            'la dichiarazione dice anche che il topo non corrisponde alla '
            'descrizione, tienine conto.',
      Mode.christmas =>
        'Chi parla è l’unico personaggio che corrisponde alla descrizione. Se '
            'la dichiarazione dice anche che ciò che è stato perso non '
            'corrisponde alla descrizione, tienine conto.',
    },
    'general' => switch (mode) {
      Mode.detective =>
        'Una dichiarazione nel riquadro sopra le schede riguarda tutti ed '
            'è sempre vera. Leggila per capire chi o che cosa devi contare.',
      Mode.cat =>
        'Una dichiarazione nel riquadro sopra le schede riguarda tutti ed '
            'è sempre vera. Leggila per capire chi o che cosa devi contare.',
      Mode.christmas =>
        'Una dichiarazione nel riquadro sopra le schede riguarda tutti ed '
            'è sempre vera. Leggila per capire chi o che cosa devi contare.',
    },
    _ => null,
  };
}
