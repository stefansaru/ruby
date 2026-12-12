/// Italian: the titles and explanations of the glossary. `**` marks bold;
/// `{V}` is the silent piece of the story ("ciò che è stato perso", "il
/// topo"), and `{un}` one of those who make statements ("una persona", "un
/// gatto", "un personaggio"; owner, 2026-12-08: characters, friends until
/// then); all filled by [ItGlossary.termText]. Agent draft of
/// 2026-12-07 (TODO 142), with the ChatGPT review of the same day
/// (`output/translation/ai/it_part3_chatgpt.md`).
library;

import '../../story.dart';
import '../base.dart';

const Map<String, (String title, String text)>
itGlossary = <String, (String, String)>{
  'rowcol': (
    'Riga e colonna',
    'Le colonne e le righe hanno dei **numeri**, scritti intorno alla '
        "griglia: le colonne da sinistra, le righe dall'alto. Per indicare "
        'una casella servono entrambi i numeri: **colonna 3, riga 2**. In '
        "una riga non c'è mai più di {un}, e nemmeno in una colonna.",
  ),
  'in': (
    // "In / a" (2026-12-12, after the owner's English "In / at"): "al
    // Binario 2" opens this card; "In (nel, nella)" until then. "In / su /
    // a" (after the owner's English "In / on / at"; the gameplay audit's
    // C-49: the text teaches "su" too).
    'In / su / a',
    '**In** una zona vuol dire in una qualsiasi casella di quella zona. I '
        'muri spessi mostrano dove finisce la zona. Il nome è scritto su '
        "un'etichetta. Per alcune zone si dice **a** o **su**: al Binario 2, "
        'sul Ponte. Il senso è lo stesso.',
  ),
  'on': (
    'Su (sul, sulla)',
    '**Su** un oggetto vuol dire nella sua casella. Si può stare, per '
        'esempio, su uno sgabello, su un letto o su un tappeto. Altri oggetti, '
        'come un tavolo, occupano la loro casella e lì non può stare nessuno.',
  ),
  // A counter where staff stand (GEN-099; owner, 2026-12-11: agent draft, TODO 142).
  'behind': (
    'Dietro',
    'Alcuni banconi, come quello di un negozio, di un bar o di una '
        'banca, hanno posto dietro per chi serve. Chi sta sulla casella '
        'di uno di essi è **dietro** al bancone. Le caselle davanti non '
        'contano, e chi sta dietro a un bancone lungo non è **accanto** a '
        'esso.',
  ),
  'beside': (
    'Accanto a',
    '**Accanto a** un oggetto vuol dire in una casella subito sopra, sotto, '
        "a sinistra o a destra dell'oggetto, nella stessa zona. Una casella "
        "in diagonale non conta. Una casella dall'altra parte di un muro "
        'nemmeno. Chi è **su** una delle caselle di un oggetto lungo è su '
        "quell'oggetto, non accanto.",
  ),
  'sides': (
    'Su esattamente N lati',
    'Guarda le caselle subito sopra, sotto, a sinistra e a destra. Conta '
        "solo quelle che hanno quell'oggetto e sono nella stessa zona. "
        '**Esattamente 2 lati** vuol dire che si contano due caselle: né di '
        'più né di meno.',
  ),
  'front': (
    'Davanti a',
    'Una porta o una finestra si trova su un lato di una casella. Chi è in '
        'quella casella è **davanti a** quella porta o finestra. Se una porta '
        "separa due zone, c'è una casella davanti alla porta da ciascuna "
        'parte.',
  ),
  'edge': (
    'Bordo',
    'Il **bordo** è formato da tutte le caselle che hanno almeno un lato '
        'sul contorno della griglia.',
  ),
  'corner': (
    'Angolo della griglia',
    'Un **angolo** della griglia ha il contorno sopra o sotto, e anche a '
        'sinistra o a destra. Una griglia a cui manca un pezzo ha più di '
        'quattro angoli.',
  ),
  'areacorner': (
    'Angolo di una zona',
    'Un **angolo** di una zona ha un muro sopra o sotto e un muro a sinistra '
        'o a destra. Il contorno della griglia conta come muro.',
  ),
  'line': (
    'In riga o in colonna',
    "Un oggetto **nella riga** è in un'altra casella della stessa riga. I "
        'muri e la distanza non contano. Per una colonna è lo stesso.',
  ),
  'see': (
    'Vedere',
    'Guarda in linea retta in alto, in basso, a sinistra e a destra. **Vedi** '
        "il primo oggetto che c'è in ogni direzione. Ogni oggetto nasconde "
        // "una finestra o una porta aperta" (GEN-097, 2026-12-11).
        'quello che ha dietro. Un muro blocca la vista, a meno che lì ci sia '
        'una finestra o una porta aperta.',
  ),
  'above': (
    'Più in alto o in basso',
    '**In una riga più in alto** vuol dire in qualsiasi riga più in alto '
        'nella griglia, in qualsiasi colonna. Non per forza nella riga '
        'subito sopra. **Più in basso** funziona allo stesso modo.',
  ),
  'left': (
    'Sinistra e destra',
    '**In una colonna più a sinistra** vuol dire in qualsiasi colonna più a '
        'sinistra, in qualsiasi riga. Non per forza nella colonna subito a '
        'sinistra. **Più a destra** funziona allo stesso modo.',
  ),
  'both': (
    'Più in alto e a destra',
    'Le due cose insieme: una riga più in alto **e** una colonna più a '
        'destra. Le due distanze possono essere qualsiasi, anche diverse: non '
        'serve stare sulla stessa diagonale. Le altre tre coppie funzionano '
        'allo stesso modo.',
  ),
  'exactly': (
    'Distanza esatta',
    '**Esattamente 2 righe più in alto** vuol dire che la distanza è di 2 '
        'righe, in qualsiasi colonna. Se la distanza è in colonne, invece, si '
        'può stare in qualsiasi riga.',
  ),
  'diagonal': (
    'Diagonale',
    'Due caselle sono sulla stessa **diagonale** se per andare '
        "dall'una all'altra ti sposti dello stesso numero di righe e di "
        'colonne.',
  ),
  'steps': (
    'Passi',
    'Per contare i **passi** tra due caselle, somma le righe di distanza e '
        'le colonne di distanza. Due righe più in basso e una colonna più a '
        'destra fanno 3 passi.',
  ),
  'samearea': (
    'Stessa zona',
    "Una **zona** è l'insieme delle caselle racchiuse dagli stessi muri "
        "spessi. Il suo nome è scritto su un'etichetta. Essere nella **stessa zona** "
        'vuol dire stare dentro gli stessi muri, anche se si è lontani.',
  ),
  'alone': (
    'Da solo, da sola',
    "**Da solo** o **da sola** vuol dire che nella zona non c'è nessun "
        'altro, nemmeno {V}.',
  ),
  'alonewith': (
    'Da solo con',
    '**Da solo con** o **da sola con** vuol dire che nella zona ci sono '
        'solo chi parla e chi viene nominato.',
  ),
  'others': (
    'Altri nella zona',
    'Conta tutti gli altri che sono nella zona di chi parla. Conta anche '
        '{V}, ma solo quando la dichiarazione conta tutti: non quando conta '
        'solo {sessi} o un gruppo riconoscibile da quello che porta, per '
        'esempio chi porta il cappello o chi non lo porta. **Esattamente 1 '
        'altro** vuol dire uno: né di più né di meno.',
  ),
  'only': (
    "L'unico, l'unica",
    'È vero per chi parla e per **nessun altro**: nemmeno per {V}.',
  ),
  'area': (
    'Zona',
    // The last sentence dropped, as the English (owner, 2026-12-08).
    // "Una zona è una parte della griglia" as the English of 2026-12-08
    // (owner, input/6); "una stanza o uno spazio della griglia" until then.
    'Una zona è una parte della griglia delimitata da muri spessi. Il suo '
        "nome è su un'etichetta.",
  ),
  'grid': (
    'Griglia',
    // "{thing}": item 310, 2026-12-11 (agent draft, TODO 142).
    "Tutto l'insieme delle caselle. Mai due {unos} nella stessa riga o "
        'nella stessa colonna, e {thing} ha una riga e una colonna tutte '
        'sue. Alcuni casi hanno due griglie, ognuna con le sue righe e '
        'colonne.',
  ),
  'twogrids': (
    'Due griglie',
    'Alcuni casi hanno due griglie. Ognuna ha le sue righe e colonne, e '
        "dentro ognuna non c'è mai più di {un} per riga o per colonna. "
        'Nella **stessa griglia** vuol dire che tutti e due sono in una sola '
        'griglia, non uno per griglia.',
  ),
  'position': (
    'Stessa posizione',
    "La **stessa posizione** in un'altra griglia: stesso numero di colonna, "
        'stesso numero di riga.',
  ),
  'except': (
    'Tutti tranne',
    'È vero per tutti gli altri, anche per {V}, e **non** per chi parla.',
  ),
  'general': (
    'Dichiarazione generale',
    'Una dichiarazione generale parla di tutti. Non la dice nessuno ed è '
        'sempre vera. Quando conta tutti, conta anche {V}.',
  ),
  'notouch': (
    'Mai adiacenti',
    "In alcuni casi c'è questa regola: nessuno è in una casella adiacente a "
        'quella di un altro, **nemmeno in diagonale**.',
  ),
  'liar': (
    'Una dichiarazione falsa', // owner, 2026-12-08: a statement, not a person
    "In alcuni casi c'è questa regola: esattamente **una** dichiarazione è "
        'falsa e tutte le altre sono vere. Le dichiarazioni generali sono '
        'sempre vere.',
  ),
  // Door and window cards (2026-12-11, GEN-097): agent draft.
  'opendoor': (
    'Porta aperta',
    'Una porta si trova su un lato di una casella, in un muro. Chi è in '
        'quella casella è davanti alla porta. È aperta: ci si vede attraverso.',
  ),
  'closeddoor': (
    'Porta chiusa',
    'Una porta si trova su un lato di una casella, in un muro. Chi è in '
        'quella casella è davanti alla porta. È chiusa: blocca la vista come '
        'il muro.',
  ),
  'window': (
    'Finestra',
    'Una finestra si trova su un lato di una casella, in un muro. Chi è in '
        'quella casella è davanti alla finestra. Ci si vede attraverso.',
  ),
  // The ways of thinking a hint step can be. Agent draft (2026-12-12),
  // batch 9/10 of 2026-12-11; no native speaker has read it. Said with
  // {un} and {unos}, so no word has to agree with "persona" or "gatto".
  'tech_clue': (
    'Dichiarazione',
    'Una dichiarazione su {un} esclude ogni casella in cui sarebbe falsa. '
        '**Anna era su una sedia** e ci sono due sedie: Anna è in una di '
        'quelle due caselle.',
  ),
  'tech_single': (
    'Resta una casella',
    'Quando a {un} resta una sola casella, il suo posto è lì. Allora nessun '
        'altro può essere nella sua riga o nella sua colonna.',
  ),
  'tech_lastInLine': (
    'Ultimo possibile',
    'Una riga o una colonna che deve avere qualcuno ha bisogno di {un}. '
        'Quando resta solo {un} che può starci, il suo posto è lì, e le sue '
        'caselle altrove sono escluse.',
  ),
  'tech_oneFreeSquare': (
    'Una casella libera',
    'Una riga o una colonna che deve avere qualcuno ha una sola casella '
        "libera. Lì c'è qualcuno, anche prima di sapere chi: quindi nessun "
        'altro può essere nella riga o nella colonna che la incrocia in quella '
        'casella.',
  ),
  'tech_intersection': (
    'Tutto allineato',
    'Guarda le caselle che restano a {un}. Se sono tutte in una colonna, '
        'quella colonna è sua e nessun altro può starci. Se si incrociano '
        'soltanto, una casella allineata con ognuna di esse è esclusa per '
        'tutti gli altri.',
  ),
  'tech_pair': (
    'Due persone legate',
    "Una dichiarazione può legare due {unos}: uno sopra l'altro, nella "
        'stessa zona, a pochi passi. Una casella è esclusa per uno dei due se '
        "non lascia all'altro nessuna casella adatta.",
  ),
  'tech_subset': (
    'Righe condivise',
    'Due o tre {unos} le cui caselle rimaste stanno tutte in altrettante '
        'righe si dividono quelle righe. Nessun altro può starci. Lo stesso '
        'vale per le colonne.',
  ),
  'tech_counting': (
    'Contare',
    'Alcune dichiarazioni contano: da solo, con esattamente altri due, '
        'esattamente uno su una sedia. Quando ci sono già di sicuro '
        'abbastanza {unos}, nessun altro può esserci; quando ne restano '
        'appena abbastanza che possono esserci, non può mancare nessuno. '
        "L'indizio mostra il conto sull'etichetta della zona: **2 di 2**.",
  ),
  'tech_whatIf': (
    'Prova e vedi',
    'Supponi che {un} sia in una delle sue ultime caselle e segui che cosa '
        'ne viene. Se qualcuno resta senza casella, una riga resta vuota o un '
        'conto non torna, quella casella è esclusa.',
  ),
  'tech_liarSplit': (
    'Una dichiarazione è falsa',
    'In un caso in cui esattamente una dichiarazione è falsa, prova ogni '
        'dichiarazione a turno come quella falsa, con tutte le altre vere. '
        'Ogni prova tranne una porta a qualcosa di impossibile; quella che '
        'resta è la falsa.',
  ),
};

/// "On" told of the cats (owner, 2026-12-04, "Approve all"; GEN-070); the
/// tree named, "su un albero" (ChatGPT review, 2026-12-07).
const String itOnCats =
    '**Su** un oggetto vuol dire nella sua casella. Un gatto può stare su '
    'molti oggetti: uno sgabello, una libreria alta, un albero. Stare **su** un '
    'albero, **in** una scatola o **in** un cestino conta come stare su '
    "quell'oggetto. Altri oggetti, come un camino, occupano la loro casella "
    "e lì non può stare nessun gatto. I gatti non entrano nell'acqua.";

mixin ItGlossary on WordingBase {
  @override
  String termTitle(String id) => itGlossary[id]!.$1;

  @override
  String termText(String id, Mode mode) {
    // The plainer four of 2026-12-08, in the game and the books alike.
    final plain = plainTermText(id, mode);
    if (plain != null) return plain;
    if (id == 'on' && mode == Mode.cat) return itOnCats;
    final v = switch (mode) {
      // "what was lost" (owner, 2026-12-07, problems 109 and 110).
      Mode.detective => 'ciò che è stato perso',
      // "or lost": owner, 2026-12-06 (review walkthrough).
      Mode.cat => 'ciò che è nascosto o perso',
      Mode.christmas => 'ciò che è stato perso',
    };
    final un = switch (mode) {
      Mode.detective => 'una persona',
      Mode.cat => 'un gatto',
      Mode.christmas => 'un personaggio',
    };
    return itGlossary[id]!.$2
        // The find as a thing (the Grid card, item 310, 2026-12-11).
        .replaceAll('{thing}', switch (mode) {
          Mode.detective => 'ciò che è stato perso',
          Mode.cat => 'ciò che è nascosto',
          Mode.christmas => 'ciò che è stato perso',
        })
        .replaceAll('{V}', v)
        .replaceAll('{TheV}', capital(v))
        .replaceAll('{un}', un)
        .replaceAll('{sessi}', switch (mode) {
          Mode.detective => 'gli uomini, solo le donne',
          Mode.cat => 'i gatti maschi, solo le gatte',
          Mode.christmas => 'i ragazzi, solo le ragazze',
        })
        .replaceAll('{unos}', switch (mode) {
          Mode.detective => 'persone',
          Mode.cat => 'gatti',
          Mode.christmas => 'personaggi',
        });
  }
}
