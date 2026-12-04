/// Polish: the titles and explanations of the glossary. `**` marks bold.
/// What changes with the story is filled by [PlGlossary.termText]:
/// `{V}` the silent piece in the nominative ("to, co zostało skradzione",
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
  'area': (
    'Obszar',
    'Pokój albo strefa mapy, otoczona grubymi ścianami, z nazwą na '
        'tabliczce. Wszyscy w tym samym obszarze dzielą go ze sobą.',
  ),
  'grid': (
    'Plansza',
    'Cała plansza z polami. W żadnym rzędzie ani w żadnej kolumnie nie ma '
        '{dwoch}. W niektórych sprawach są dwie plansze, każda z własnymi '
        'rzędami i kolumnami.',
  ),
  'rowcol': (
    'Rząd i kolumna',
    'Kolumny i rzędy mają **numery**, wypisane wokół planszy: kolumny od '
        'lewej, rzędy od góry. Pole ma nazwę z obu numerów: **kolumna 3, '
        'rząd 2**. W każdym rzędzie jest zawsze tylko {jeden}, i w każdej '
        'kolumnie też.',
  ),
  'in': (
    'W obszarze',
    '**W** obszarze (albo **na** nim, **przy** nim) znaczy: na dowolnym '
        'polu tego obszaru. Grube ściany pokazują, gdzie obszar się kończy, '
        'a jego nazwa jest wypisana na ścianie.',
  ),
  'on': (
    'Na obiekcie',
    '**Na** obiekcie (albo **w** nim: w aucie, w łódce) znaczy: na jego '
        'polu. Na niektórych obiektach ktoś może być: na krześle, łóżku, '
        'dywanie. Inne, jak stół, wypełniają swoje pole i nikt nie może tam '
        'być.',
  ),
  'beside': (
    'Obok',
    '**Obok** znaczy: na polu tuż nad obiektem, tuż pod nim, tuż z jego '
        'lewej albo prawej strony, w tym samym obszarze. Pole na ukos się '
        'nie liczy. Pole za ścianą też się nie liczy. Kto jest **na** długim '
        'obiekcie, jest na nim, a nie obok niego.',
  ),
  'sides': (
    'Z dokładnie N stron',
    'Policz pola tuż nad, tuż pod, tuż z lewej i tuż z prawej strony, w tym '
        'samym obszarze, na których jest ten obiekt. **Z dokładnie 2 '
        'stron** znaczy: na dwóch z nich. Ani więcej, ani mniej.',
  ),
  'front': (
    'Przed',
    'Drzwi albo okno są na jednym z boków pola. Kto jest na tym polu, jest '
        '**przed** nimi. Drzwi między dwoma obszarami mają pole przed sobą '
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
        'Ściana zatrzymuje wzrok, chyba że właśnie tam ma drzwi albo okno.',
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
        '**na prawo** jest tak samo.',
  ),
  'both': (
    'Wyżej i na prawo',
    'Jedno i drugie naraz: rząd położony wyżej **i** kolumna położona '
        'bardziej w prawo. Odległość w każdą stronę jest dowolna, nie tylko '
        'po przekątnej. Pozostałe trzy pary działają tak samo.',
  ),
  'exactly': (
    'Dokładnie N rzędów lub kolumn',
    '**Dokładnie 2 rzędy wyżej** ustala odległość w rzędach, a kolumna '
        'jest dowolna. Z kolumnami jest odwrotnie.',
  ),
  'diagonal': (
    'Przekątna',
    'Na tej samej **przekątnej**: o tyle samo rzędów dalej, o ile kolumn '
        'dalej. Takie pola leżą na ukos od siebie.',
  ),
  'steps': (
    'Kroki',
    '**Kroki** to liczba rzędów plus liczba kolumn między dwoma polami. Dwa '
        'rzędy w dół i jedna kolumna w bok to 3 kroki.',
  ),
  'samearea': (
    'Ten sam obszar',
    '**Obszar** to wszystko wewnątrz tych samych grubych ścian; jego nazwa '
        'jest na nim wypisana. W **tym samym obszarze** znaczy: wewnątrz '
        'tych samych ścian, nawet daleko od siebie.',
  ),
  'alone': (
    'Sam',
    '**Sam** albo **sama** znaczy, że w obszarze nie ma nikogo innego, '
        'nawet {Vgen}.',
  ),
  'alonewith': (
    'Sam z kimś',
    '**Sam z** kimś (albo **sama z** kimś) znaczy, że w obszarze są tylko '
        'mówiący i ci, których wymienia, i nikt więcej.',
  ),
  'others': (
    'Inni w obszarze',
    // DRAFT 2026-12-02 (TODO 142): {V} counts only when everyone is
    // counted, never by he or she or by a look (GEN-059).
    'Policz wszystkich innych w obszarze tego, kto mówi, także {Vacc}, ale '
        'tylko wtedy, gdy zeznanie liczy wszystkich: nigdy, gdy liczy według '
        'płci albo według tego, co ktoś nosi. **Dokładnie 1 {inny}** znaczy: '
        '{raz}, nie {dwa} i nie zero.',
  ),
  'only': (
    'Tylko on, tylko ona',
    'To prawda o tym, kto mówi, a o **nikim innym** już nie: o {Vloc} też '
        'nie.',
  ),
  'twogrids': (
    'Dwie plansze',
    'W niektórych sprawach są dwie plansze. Każda ma własne rzędy i '
        'kolumny, a w każdym jej rzędzie i w każdej jej kolumnie jest tylko '
        '{jeden}. Na **tej samej planszy** znaczy: na jednej i tej samej z '
        'nich.',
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
    'Zeznania o wszystkich',
    'Zeznanie, które nie należy do nikogo, mówi o wszystkich i zawsze jest '
        'prawdziwe. Liczy {Vacc} tak samo jak każdego innego.',
  ),
  'notouch': (
    'Bez sąsiadów',
    'Zasada niektórych spraw: nikt nie jest na polu, które styka się z '
        'polem kogoś innego, **nawet na ukos**.',
  ),
  'liar': (
    'Jeden kłamca',
    'Zasada niektórych spraw: dokładnie **jedno** zeznanie jest fałszywe, a '
        'wszystkie pozostałe są prawdziwe. Zeznania o wszystkich są zawsze '
        'prawdziwe.',
  ),
};

/// "On" told of the cats (owner, 2026-12-04, "Approve all"; GEN-070).
/// Agent draft (TODO 142).
const String plOnCats =
    '**Na** obiekcie (albo **w** nim) znaczy: na jego polu. Kot może być na '
    'wielu obiektach: na krześle, na biblioteczce, na drzewie. **W** pudle '
    'albo w koszu liczy się tak samo jak na nich. Inne, jak stół, '
    'wypełniają swoje pole i żaden kot nie może tam być. Żaden kot nie '
    'wchodzi do wody.';

mixin PlGlossary on WordingBase {
  @override
  String termTitle(String id) => plGlossary[id]?.$1 ?? id;

  @override
  String termText(String id, Mode mode) {
    if (id == 'on' && mode == Mode.cat) return plOnCats;
    // nominative, genitive, accusative, locative of the silent piece.
    final v = switch (mode) {
      // "what was stolen" (owner, 2026-12-02); agent's draft (TODO 142).
      Mode.detective => const <String>[
        'to, co zostało skradzione',
        'tego, co zostało skradzione',
        'to, co zostało skradzione',
        'tym, co zostało skradzione',
      ],
      // "what was hidden" (owner, 2026-12-02; "myszka" until then).
      Mode.cat => const <String>[
        'to, co zostało ukryte',
        'tego, co zostało ukryte',
        'to, co zostało ukryte',
        'tym, co zostało ukryte',
      ],
      Mode.christmas => const <String>['zguba', 'zguby', 'zgubę', 'zgubie'],
    };
    final (jeden, inny, raz, dwa) = switch (mode) {
      Mode.detective => ('jedna osoba', 'inna osoba', 'jedna', 'dwie'),
      Mode.cat => ('jeden kot', 'inny kot', 'jeden', 'dwa'),
      Mode.christmas => ('jedna postać', 'inna postać', 'jedna', 'dwie'),
    };
    return (plGlossary[id]?.$2 ?? id)
        .replaceAll('{Vgen}', v[1])
        .replaceAll('{Vacc}', v[2])
        .replaceAll('{Vloc}', v[3])
        .replaceAll('{V}', v[0])
        .replaceAll('{jeden}', jeden)
        .replaceAll('{inny}', inny)
        .replaceAll('{raz}', raz)
        .replaceAll('{dwa}', dwa)
        .replaceAll('{dwoch}', switch (mode) {
          Mode.detective => 'dwóch osób',
          Mode.cat => 'dwóch kotów',
          Mode.christmas => 'dwóch postaci',
        });
  }
}
