/// Polish: the titles and explanations of the glossary. `**` marks bold.
/// What changes with the story is filled by [PlGlossary.termText]:
/// `{V}` the silent piece in the nominative ("to, co zostało zgubione",
/// "to, co zostało ukryte", "zguba"), `{Vgen}`, `{Vacc}`, `{Vloc}` its other cases; `{jeden}` one
/// of those who speak ("jedna osoba", "jeden kot", "jedna postać"),
/// `{inny}` one other of them, `{raz}` and `{dwa}` the bare numbers in
/// their gender.
library;

import '../../story.dart';
import '../base.dart';

const Map<String, (String title, String text)>
plGlossary = <String, (String, String)>{
  // Draft of the owner's copy of 2026-12-02 (agent; no native reader).
  // Without "strefa mapy", "otoczona" and the calque "dzielą go ze sobą"
  // (ChatGPT + Gemini (second opinion), 2026-12-06).
  'area': (
    'Obszar',
    // The last sentence dropped, as the English (owner, 2026-12-08).
    // "Obszar to część planszy" as the English of 2026-12-08 (owner,
    // input/6); "Obszar to pokój albo inna część planszy" until then.
    'Obszar to część planszy. Otaczają go grube ściany, a jego nazwa jest '
        'na tabliczce.',
  ),
  'grid': (
    'Plansza',
    // "{thing}": item 310, 2026-12-11 (agent draft, TODO 142).
    'Cała plansza z polami. W żadnym rzędzie ani w żadnej kolumnie nie ma '
        '{dwoch}, a {thing} ma własny rząd i własną kolumnę. W niektórych '
        'sprawach są dwie plansze, każda z własnymi rzędami i kolumnami.',
  ),
  // "Nazwa pola składa się z", no comma before a single "i" (ChatGPT +
  // Gemini review, 2026-12-06; the words: Gemini).
  'rowcol': (
    'Rząd i kolumna',
    'Kolumny i rzędy mają **numery**, wypisane pod planszą i po jej '
        'lewej stronie: kolumny od '
        'lewej, rzędy od góry. Nazwa pola składa się z obu numerów: '
        // "Never more than one", as the English "Only one ... is ever in a
        // row": a grid may have a row with nobody (exploratory play,
        // 2026-12-07; "W każdym rzędzie jest zawsze tylko {jeden}" said
        // every row holds one).
        '**kolumna 3, rząd 2**. W żadnym rzędzie nie ma więcej niż {jeden}, '
        'w żadnej kolumnie też.',
  ),
  // The prepositions shown on names, not "(albo na nim, przy nim)": "przy
  // nim" read as a square outside the area (ChatGPT review + agent,
  // 2026-12-07).
  'in': (
    // "W / na" (2026-12-12, after the owner's English "In / at").
    'W / na',
    'Być **w** obszarze znaczy być na dowolnym jego polu. W wypowiedziach '
        'przyimek zależy od nazwy: w kuchni, **na** pokładzie, **przy** '
        'wejściu. Grube ściany pokazują, gdzie obszar się kończy, a jego '
        'nazwa jest na tabliczce.',
  ),
  // "zajmują całe pole", the cards' words since 2026-12-07.
  'on': (
    'Na obiekcie',
    '**Na** obiekcie (albo **w** nim: w aucie, w łódce) znaczy: na jego '
        'polu. Na niektórych obiektach ktoś może być: na stołku, łóżku, '
        'dywanie. Inne, jak stół, zajmują całe pole i nikt nie może tam '
        'być.',
  ),
  'beside': (
    'Obok',
    '**Obok** znaczy: na polu tuż nad obiektem, tuż pod nim, tuż z jego '
        'lewej albo prawej strony, w tym samym obszarze; za granicą obszaru '
        'się nie liczy. Pole na ukos też się nie liczy. Kto jest **na** długim '
        'obiekcie, jest na nim, a nie obok niego.',
  ),
  'sides': (
    'Z dokładnie N stron',
    // "nad" and "pod" given a square (ChatGPT + Gemini (second opinion),
    // 2026-12-06; the words: Gemini).
    'Sprawdź cztery pola: tuż nad polem, tuż pod nim, tuż z lewej i tuż z '
        'prawej. Policz tylko te, które są w tym samym obszarze i na których '
        'jest ten obiekt. **Z dokładnie 2 stron** znaczy: na dwóch z tych '
        'pól. Ani więcej, ani mniej.',
  ),
  'front': (
    'Przed',
    // "przed drzwiami albo oknem": "nimi" did not fit "okno" (ChatGPT
    // review + agent, 2026-12-07).
    'Drzwi albo okno są na jednym z boków pola. Kto jest na tym polu, jest '
        '**przed** drzwiami albo oknem. Drzwi między dwoma obszarami mają pole przed sobą '
        'z każdej strony.',
  ),
  'edge': (
    'Krawędź',
    '**Krawędź** to każde pole, którego bok leży na obrysie planszy.',
  ),
  'corner': (
    'Róg planszy',
    '**Róg** planszy ma obrys planszy nad sobą albo pod sobą, a do tego z '
        'lewej albo z prawej strony. Plansza z wyciętym kawałkiem ma więcej '
        'niż cztery rogi.',
  ),
  'areacorner': (
    'Róg obszaru',
    '**Róg** obszaru ma ścianę nad sobą albo pod sobą, a do tego ścianę z '
        'lewej albo z prawej strony. Obrys planszy też jest ścianą.',
  ),
  'line': (
    'W rzędzie, w kolumnie',
    'Obiekt **w rzędzie** jest na innym polu tego samego rzędu. Ściany i '
        'odległość nie mają znaczenia. Z kolumną jest tak samo.',
  ),
  'see': (
    'Widzieć',
    'Popatrz prosto w górę, w dół, w lewo i w prawo. **Widzisz** pierwszy '
        'obiekt w każdym kierunku. Każdy obiekt zasłania to, co jest za nim. '
        // "okno albo otwarte drzwi" (GEN-097, 2026-12-11).
        'Ściana zatrzymuje wzrok, chyba że właśnie tam ma okno albo otwarte '
        'drzwi.',
  ),
  'above': (
    'Wyżej, niżej',
    // "W wyższym rzędzie" since 2026-12-03: "w rzędzie wyżej" read as
    // exactly one row up (Polish reader).
    '**W wyższym rzędzie** znaczy: w dowolnym rzędzie położonym wyżej na '
        'planszy, w dowolnej kolumnie. To nie musi być sąsiedni rząd. Z '
        '**niższym rzędem** jest tak samo.',
  ),
  'left': (
    'Na lewo, na prawo',
    '**W kolumnie na lewo** znaczy: w dowolnej kolumnie położonej bardziej '
        'w lewo, w dowolnym rzędzie. To nie musi być sąsiednia kolumna. Z '
        'kolumną **na prawo** jest tak samo.',
    // Not "Z **na prawo**" (ChatGPT + Gemini review, 2026-12-06; the
    // words: Gemini).
  ),
  'both': (
    'Wyżej i na prawo',
    'Jedno i drugie naraz: rząd położony wyżej **i** kolumna położona '
        'bardziej w prawo. Odległość w każdą stronę jest dowolna, nie tylko '
        'po przekątnej. Pozostałe trzy pary działają tak samo.',
  ),
  // The title within its 22 letters (ChatGPT + Gemini review,
  // 2026-12-06; the words: ChatGPT; "Dokładnie N rzędów lub kolumn" until
  // then).
  'exactly': (
    // owner, 2026-12-06 (review walkthrough): the English changed.
    'Dokładna odległość',
    // The columns spelled out, not "Z kolumnami jest odwrotnie" (ChatGPT +
    // Gemini (second opinion), 2026-12-06).
    // Not "rząd jest o 2 wyżej" (ChatGPT review + agent, 2026-12-07).
    '**Dokładnie 2 rzędy wyżej** znaczy: dwa rzędy wyżej, w dowolnej '
        'kolumnie. Gdy wypowiedź podaje odległość w kolumnach, rząd może być '
        'dowolny.',
  ),
  'diagonal': (
    'Przekątna',
    // Not "o tyle samo rzędów dalej, o ile kolumn dalej" (ChatGPT + Gemini
    // (second opinion), 2026-12-06; the words: Gemini).
    // No comma before "co" of "tyle samo ... co" (ChatGPT review + agent,
    // 2026-12-07).
    'Na tej samej **przekątnej**: tyle samo rzędów w górę lub w dół co '
        'kolumn w lewo lub w prawo. Takie pola leżą na ukos od siebie.',
  ),
  'steps': (
    'Kroki',
    // owner, 2026-12-06 (review walkthrough): the English changed.
    '**Kroki** to liczba rzędów w górę lub w dół plus liczba kolumn w lewo '
        'lub w prawo, które trzeba przejść, żeby dojść z jednego pola na '
        'drugie. Dwa rzędy w dół i jedna kolumna w bok to 3 kroki.',
  ),
  'samearea': (
    'Ten sam obszar',
    '**Obszar** to wszystko wewnątrz tych samych grubych ścian; jego nazwa '
        'jest na tabliczce. W **tym samym obszarze** znaczy: wewnątrz '
        'tych samych ścian, nawet daleko od siebie.',
  ),
  'alone': (
    'Sam',
    // Two checks, two sentences: "nikogo" was said of a thing too; the
    // cats and the cast by their word (ChatGPT review + agent, 2026-12-07).
    '**Sam** albo **sama** znaczy, że w obszarze nie ma {nikogo}. Nie ma '
        'tam też {Vgen}.',
  ),
  'alonewith': (
    'Sam z kimś',
    // Without "mówiący" and "tylko ... i nikt więcej" (ChatGPT + Gemini
    // (second opinion), 2026-12-06; ChatGPT's "osoba" made "ten" for
    // every story).
    '**Sam z** kimś (albo **sama z** kimś) znaczy, że w obszarze jest tylko '
        'ten, kto mówi, oraz ci, których wymienia. Nikogo więcej tam nie ma.',
  ),
  'others': (
    'Inni w obszarze',
    // DRAFT 2026-12-02 (TODO 142): {V} counts only when everyone is
    // counted, never by he or she or by a look (GEN-059).
    // In three sentences: what to count, when the thing counts, when it
    // never does; a look, not "what someone wears" (ChatGPT review +
    // agent, 2026-12-07).
    // The thing ends its sentence: no comma has to close "to, co zostało
    // zgubione".
    'Policz {pozostali} w obszarze tego, kto mówi. Tylko wtedy, gdy '
        'wypowiedź liczy wszystkich, dolicz też {Vacc}. Nigdy nie rób '
        'tego, gdy wypowiedź liczy według płci albo wyglądu. **Dokładnie 1 {inny}** znaczy: '
        '{raz}, nie {dwa} i nie zero.',
  ),
  'only': (
    'Tylko on, tylko ona',
    // No comma was closing "o tym, co zostało skradzione" (Gemini review +
    // agent, 2026-12-06): the thing now ends the sentence.
    'To prawda o tym, kto mówi, a o **nikim innym** już nie, także nie '
        'o {Vloc}.',
  ),
  'twogrids': (
    'Dwie plansze',
    'W niektórych sprawach są dwie plansze. Każda ma własne rzędy i '
        'kolumny, a w każdym jej rzędzie i w każdej jej kolumnie może być najwyżej '
        // As the English "both are on one of them", not "na jednej i tej
        // samej z nich" (ChatGPT review + agent, 2026-12-07).
        '{jeden}. Na **tej samej planszy** znaczy, że {oba} są na jednej '
        'planszy, a nie na dwóch różnych.',
  ),
  'position': (
    'To samo miejsce',
    '**To samo miejsce** na innej planszy: ten sam numer kolumny i ten sam '
        'numer rzędu, ale na drugiej planszy.',
  ),
  'except': (
    'Wszyscy oprócz',
    'To prawda o wszystkich innych, także o {Vloc}, a **nie** o tym, kto '
        'mówi.',
  ),
  'general': (
    'Wypowiedzi o wszystkich',
    'Wypowiedź, która nie należy do nikogo, mówi o wszystkich i zawsze jest '
        // owner, 2026-12-06 (review walkthrough): the English changed.
        'prawdziwa. Kiedy liczy wszystkich, liczy też {Vacc}.',
    // No comma was closing "to, co zostało skradzione" (Gemini review +
    // agent, 2026-12-06): the thing now ends the sentence.
  ),
  'notouch': (
    'Bez sąsiadów',
    'Zasada niektórych spraw: nikt nie jest na polu, które styka się z '
        'polem kogoś innego, **nawet na ukos**.',
  ),
  'liar': (
    'Jedna fałszywa wypowiedź', // owner, 2026-12-08: a statement, not a person
    'Zasada niektórych spraw: dokładnie **jedna** wypowiedź jest fałszywa, a '
        'wszystkie pozostałe są prawdziwe. Wypowiedzi o wszystkich są zawsze '
        'prawdziwe.',
  ),
  // Door and window cards (2026-12-11, GEN-097): agent draft.
  'opendoor': (
    'Otwarte drzwi',
    'Drzwi są na jednym z boków pola, w ścianie. Kto stoi na tym polu, jest '
        'przed nimi. Są otwarte: można przez nie patrzeć.',
  ),
  'closeddoor': (
    'Zamknięte drzwi',
    'Drzwi są na jednym z boków pola, w ścianie. Kto stoi na tym polu, jest '
        'przed nimi. Są zamknięte: zatrzymują wzrok jak ściana.',
  ),
  'window': (
    'Okno',
    'Okno jest na jednym z boków pola, w ścianie. Kto stoi na tym polu, jest '
        'przed nim. Można przez nie patrzeć.',
  ),
  // The card the word "door" of "in front of a door" opens (owner,
  // 2026-12-18: the door and the window of the statement tappable like
  // "in front of"; every door counts, open or closed, GEN-097).
  // Proposed copy, agent draft.
  'door': (
    'Drzwi',
    'Drzwi są na jednym z boków pola, w ścianie. Kto stoi na tym '
        'polu, jest przed nimi. Otwarte czy zamknięte, liczą się.',
  ),
  // The ways of thinking a hint step can be. Agent draft (2026-12-12),
  // batch 9/10 of 2026-12-11; no native speaker has read it. `{mnogie}`
  // is the plural after `{dwa}` ("dwie osoby", "dwa koty"), `{jego}` the
  // possessive of `{jeden}` ("jej", "jego").
  'tech_clue': (
    'Wypowiedź',
    'Wypowiedź o kimś wyklucza każde pole, na którym byłaby fałszywa. '
        '**Anna była na krześle**, a są dwa krzesła: Anna jest na jednym z '
        'tych dwóch pól.',
  ),
  'tech_single': (
    'Zostało jedno pole',
    'Gdy {jeden} ma już tylko jedno pole, to właśnie tam jest. Wtedy w '
        '{jego} rzędzie ani w {jego} kolumnie nie może być {nikogo}.',
  ),
  'tech_lastInLine': (
    'Ostatni w linii',
    'W rzędzie lub kolumnie, w których ktoś musi być, musi się znaleźć '
        '{jeden}. Gdy może tam być już tylko {jeden}, to jest w tej linii, a '
        '{jego} pola gdzie indziej odpadają.',
  ),
  'tech_oneFreeSquare': (
    'Jedno wolne pole',
    'Rząd lub kolumna, w których ktoś musi być, mają już tylko jedno wolne '
        'pole. Ktoś na nim stoi, nawet zanim wiesz kto, więc w linii '
        'poprzecznej przez to pole nie może być {nikogo}.',
  ),
  'tech_intersection': (
    'Wszystko w jednej linii',
    'Spójrz na pola, które ma jeszcze {jeden}. Jeśli wszystkie leżą w '
        'jednej kolumnie, ta kolumna jest {jego} i nie może w niej być '
        '{nikogo}. Jeśli tylko się krzyżują, pole leżące w jednej linii z '
        'każdym z nich odpada dla wszystkich innych.',
  ),
  'tech_pair': (
    'Dwie osoby razem',
    'Wypowiedź może łączyć {dwa} {mnogie}: jedno nad drugim, w tym samym '
        'obszarze, kilka kroków od siebie. Pole odpada dla jednego z nich, '
        'jeśli drugiemu nie zostawia żadnego pasującego pola.',
  ),
  'tech_subset': (
    'Wspólne rzędy',
    'Gdy {dwa} lub trzy {mnogie} mają wszystkie pozostałe pola w tylu samo '
        'rzędach, wypełniają te rzędy między sobą. W tych rzędach nie może '
        'być {nikogo}. Tak samo jest z kolumnami.',
  ),
  'tech_counting': (
    'Liczenie',
    'Niektóre wypowiedzi liczą: sam, z dokładnie dwoma innymi, dokładnie '
        'jeden na krześle. Gdy na pewno jest ich tam już dość, nie może tam '
        'być {nikogo}; gdy może tam być już tylko tyle, ile trzeba, nikogo '
        'z nich nie może zabraknąć. Podpowiedź pokazuje liczbę na tabliczce '
        'obszaru: **2 z 2**.',
  ),
  'tech_whatIf': (
    'Sprawdź i zobacz',
    'Załóż, że {jeden} stoi na jednym ze swoich ostatnich pól, i zobacz, co '
        'z tego wynika. Jeśli komuś nie zostanie żadne pole, jakiś rząd '
        'zostanie pusty albo liczenie się nie zgodzi, to pole odpada.',
  ),
  'tech_liarSplit': (
    'Która jest fałszywa?',
    'W sprawie, w której dokładnie jedna wypowiedź jest fałszywa, sprawdź '
        'po kolei każdą wypowiedź jako tę fałszywą, a wszystkie inne jako '
        'prawdziwe. Każda próba oprócz jednej prowadzi do czegoś '
        'niemożliwego; ta, która zostaje, wskazuje fałszywą wypowiedź.',
  ),
};

/// "On" told of the cats (owner, 2026-12-04, "Approve all"; GEN-070).
/// Agent draft (TODO 142).
const String plOnCats =
    // The objects' own names "karton", "koszyk", and in a box is on its
    // square (ChatGPT + Gemini (second opinion), 2026-12-06), keeping the
    // owner's fireplace (owner, 2026-12-06 (review walkthrough): a
    // fireplace, not a table) in place of ChatGPT's general sentence.
    // The large bookcase by its whole name, and "zajmują całe pole" (ChatGPT
    // review + agent, 2026-12-07).
    '**Na** obiekcie znaczy: na polu, które ten obiekt zajmuje. Kot może '
    // "liczy się tak, jakby był na tym obiekcie", the English "counts as
    // being on it" (owner, 2026-12-08).
    'być na stołku, na dużej biblioteczce albo na drzewie. Kot **w** '
    'kartonie lub **w** koszyku liczy się tak, jakby był na tym obiekcie. Inne, jak '
    'kominek, zajmują całe pole i żaden kot nie może tam być. Koty nie '
    'wchodzą do wody.';

/// "Others" told of the cats: the counted mouse is no cat (ChatGPT +
/// Gemini (second opinion), 2026-12-06; the owner's "hidden or lost" of
/// the same day kept in place of ChatGPT's "to, co ukryto"). The other
/// stories keep the shared text.
const String plOthersCats =
    'Policz pozostałe koty w obszarze kota, który mówi. Jeśli wypowiedź '
    'liczy wszystkich, dolicz też to, co zostało ukryte lub zgubione. Nie '
    'doliczaj tego, gdy wypowiedź liczy tylko koty określonej płci lub o '
    'określonym wyglądzie. Gdy liczy się też myszkę, **dokładnie 1 inny '
    'zwierzak** znaczy: jeden, ani mniej, ani więcej.';

mixin PlGlossary on WordingBase {
  @override
  String termTitle(String id) => plGlossary[id]?.$1 ?? id;

  @override
  String termText(String id, Mode mode) {
    // The plainer four of 2026-12-08, in the game and the books alike.
    final plain = plainTermText(id, mode);
    if (plain != null) return plain;
    if (id == 'on' && mode == Mode.cat) return plOnCats;
    if (id == 'others' && mode == Mode.cat) return plOthersCats;
    // nominative, genitive, accusative, locative of the silent piece.
    final v = switch (mode) {
      // "what was lost" (owner, 2026-12-07, problems 109 and 110; "to,
      // co zostało skradzione" from 2026-12-02); agent's draft (TODO 142).
      Mode.detective => const <String>[
        'to, co zostało zgubione',
        'tego, co zostało zgubione',
        'to, co zostało zgubione',
        'tym, co zostało zgubione',
      ],
      // "what was hidden" (owner, 2026-12-02; "myszka" until then).
      // "or lost": owner, 2026-12-06 (review walkthrough).
      Mode.cat => const <String>[
        'to, co zostało ukryte lub zgubione',
        'tego, co zostało ukryte lub zgubione',
        'to, co zostało ukryte lub zgubione',
        'tym, co zostało ukryte lub zgubione',
      ],
      Mode.christmas => const <String>['zguba', 'zguby', 'zgubę', 'zgubie'],
    };
    final (jeden, inny, raz, dwa) = switch (mode) {
      Mode.detective => ('jedna osoba', 'inna osoba', 'jedna', 'dwie'),
      Mode.cat => ('jeden kot', 'inny kot', 'jeden', 'dwa'),
      Mode.christmas => ('jedna postać', 'inna postać', 'jedna', 'dwie'),
    };
    // Nobody else, the others, both (2026-12-07): "nikogo innego",
    // "żadnego innego kota", "żadnej innej postaci".
    final (nikogo, pozostali, oba) = switch (mode) {
      Mode.detective => ('nikogo innego', 'pozostałe osoby', 'obie osoby'),
      Mode.cat => ('żadnego innego kota', 'pozostałe koty', 'oba koty'),
      Mode.christmas => (
        'żadnej innej postaci',
        'pozostałe postacie',
        'obie postacie',
      ),
    };
    return (plGlossary[id]?.$2 ?? id)
        // The find as a thing (the Grid card, item 310, 2026-12-11).
        .replaceAll('{thing}', switch (mode) {
          Mode.detective => 'zgubiona rzecz',
          Mode.cat => 'ukryta rzecz',
          Mode.christmas => 'zgubiona rzecz',
        })
        .replaceAll('{nikogo}', nikogo)
        .replaceAll('{pozostali}', pozostali)
        .replaceAll('{oba}', oba)
        .replaceAll('{Vgen}', v[1])
        .replaceAll('{Vacc}', v[2])
        .replaceAll('{Vloc}', v[3])
        .replaceAll('{V}', v[0])
        .replaceAll('{jeden}', jeden)
        .replaceAll('{inny}', inny)
        .replaceAll('{raz}', raz)
        .replaceAll('{dwa}', dwa)
        // The cards of the hint steps (agent draft, 2026-12-12, batch 9/10
        // of 2026-12-11; no native speaker has read it).
        .replaceAll('{mnogie}', switch (mode) {
          Mode.detective => 'osoby',
          Mode.cat => 'koty',
          Mode.christmas => 'postacie',
        })
        .replaceAll('{jego}', mode == Mode.cat ? 'jego' : 'jej')
        .replaceAll('{dwoch}', switch (mode) {
          Mode.detective => 'dwóch osób',
          Mode.cat => 'dwóch kotów',
          Mode.christmas => 'dwóch postaci',
        });
  }
}
