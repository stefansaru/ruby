/// The words of the printed books in Polish (docs/features/Books.md;
/// APP-L10N-004, 2026-12-08). Agent draft of the English of
/// en/en_book.dart, read by ChatGPT only (owner, 2026-12-07: ChatGPT for
/// review), no native speaker (TODO 142). The words of the game are kept:
/// "pole", "plansza", "obszar", "wypowiedź", "sprawa", "ptaszek",
/// "krzyżyk", and "ty". A number takes its noun by [byNumber].
library;

import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';
import 'pl_grammar.dart';
import 'pl_names.dart';
import 'pl_story.dart';

mixin PlBook on WordingBase, PlNames, PlStory {
  @override
  String bookLine(BookLine line) => switch (line) {
    BookLine.contents => 'Spis treści',
    BookLine.howToPlay => 'Jak grać',
    BookLine.stuck => 'Gdy utkniesz',
    BookLine.tip1 =>
      'Pisz ołówkiem. Gdy masz pewność, wpisz literę w pole. Na polu, '
          'na którym nikt nie może stanąć, postaw mały krzyżyk.',
    BookLine.tip2 =>
      'Zacznij od wypowiedzi, które zostawiają niewiele możliwych pól, '
          'na przykład wskazują obiekt, rząd i kolumnę naraz albo mały '
          'obszar.',
    BookLine.tip3 =>
      'Gdy kogoś ustawisz, zaznacz krzyżykiem pozostałe pola w jego '
          'rzędzie i kolumnie.',
    BookLine.tip4 =>
      'Jeśli w rzędzie lub kolumnie zostało tylko jedno możliwe pole, '
          'stoi na nim ktoś albo leży tam zguba.',
    BookLine.tip5 =>
      'Po ustawieniu każdej osoby przeczytaj wypowiedź jeszcze raz. '
          'Nawet jeśli z początku niewiele podpowiadała, teraz może '
          'zostawiać tylko jedno możliwe pole.',
    BookLine.tip6 =>
      'Jeśli wypowiedź mówi, że ktoś był sam, zguby nie było w jego '
          'obszarze.',
    BookLine.wordsTitle => 'Co znaczą słowa',
    BookLine.wordsNote =>
      'Pole z kolorowym tłem i ptaszkiem to pole, na którym zgodnie z '
          'wypowiedzią można stanąć. Czerwony krzyżyk oznacza pole, które '
          'odpada. Litera w kółku oznacza kogoś, kto już ma swoje pole.',
    BookLine.seeTitle => 'Co zobaczysz na planszy',
    BookLine.canBeOnTitle => 'Na tych obiektach możesz stanąć',
    BookLine.canBeOnNote =>
      'Z wypowiedzi możesz się dowiedzieć, że ktoś był na takim '
          'obiekcie.',
    BookLine.nobodyOnTitle => 'Na tych obiektach nikt nie może stanąć',
    BookLine.nobodyOnNote =>
      'Zajmują całe swoje pole. Możesz stanąć obok nich.',
    BookLine.doorsTitle => 'Drzwi i okna',
    BookLine.doorsNote =>
      'Są w ścianach. Kto stoi na polu obok nich, stoi przed nimi.',
    BookLine.areasTitle => 'Obszary',
    BookLine.areasNote =>
      'Nie na każdej planszy znajdziesz wszystkie obszary. Nazwa każdego '
          'obszaru jest na tabliczce.',
    BookLine.practice => 'Tu możesz sprawdzić swoje pomysły',
    BookLine.solution => 'Rozwiązanie',
    BookLine.solutions => 'Rozwiązania',
    BookLine.notes => 'Notatki',
    BookLine.promoSpread => 'Wypowiedzi po lewej, plansza po prawej',
    BookLine.promoSpreadSub =>
      'Przeczytaj, co mówi każdy. Ustal, gdzie kto był.',
    BookLine.promoLearn => 'Nauczysz się w pięć minut',
    BookLine.promoLearnSub =>
      'Zasady na jednej stronie, każde słowo z obrazkiem.',
    BookLine.promoWords => 'Każde słowo ma jedno znaczenie',
    BookLine.promoWordsSub =>
      '„Obok”, „nad”, „sam”: znaczenie każdego z tych słów pokazuje '
          'mała plansza.',
    BookLine.promoLevelsSub =>
      'Od bardzo łatwych do najtrudniejszych, rozdział po rozdziale.',
    BookLine.promoSolutions => 'Z rozwiązaniami',
    BookLine.promoSolutionsSub =>
      'Każda sprawa ma dokładnie jedno rozwiązanie, sprawdzone przez '
          'komputer.',
    BookLine.promoGet => 'Co dostajesz',
    BookLine.promoGetSub => 'Drukuj dowolne strony tyle razy, ile chcesz.',
    BookLine.promoFormats => 'PDF w formatach A4 i US Letter',
    BookLine.promoHowTo => 'Zasady gry i obrazkowy słowniczek',
    BookLine.promoAtBack => 'Wszystkie rozwiązania na końcu',
    // Owner, 2026-12-08: the HTML books' page range and the links
    // between a spread's cards and its grids.
    BookLine.pagesRange => 'strony {from}–{to}',
    // Book codes (owner, 2026-12-09; docs/features/BookCodes.md).
    BookLine.appCode => 'Kod do aplikacji {code}',
    // Agent draft (2026-12-10, TODO 296), read by nobody fluent: the last
    // tip of the "stuck" heading; the tip of the book code until then.
    BookLine.stuckApp =>
      'W aplikacji podpowiedź prowadzi cię przez sprawę na planszy, krok po '
          'kroku, i przy każdym kroku podaje powód. Ta książka pokazuje tylko '
          'rozwiązane plansze, od strony {page}. Więcej na '
          'jini.solutions/ruby.',
    // Agent draft (2026-12-10, TODO 295), read by nobody fluent.
    BookLine.examples => 'Przykłady',
    // The copyright page (owner, 2026-12-10, TODO 298). Agent draft, read
    // by nobody fluent; the font and holder names stay as in English.
    BookLine.firstEdition => 'Wydanie pierwsze, {year}',
    // Agent draft (2026-12-12), read by nobody fluent.
    BookLine.appVersion =>
      'Sprawy odpowiadają wersji {version} aplikacji. Więcej o aplikacji na '
          'naszej stronie.',
    BookLine.rights => '© {year} Jini Solutions. Wszelkie prawa zastrzeżone.',
    BookLine.noCopy =>
      'Z wyjątkiem przypadków dozwolonych przez prawo żadna część tej '
          'książki nie może być powielana, przechowywana w systemie '
          'wyszukiwania informacji ani przekazywana w jakiejkolwiek formie i '
          'za pomocą jakichkolwiek środków bez uprzedniej pisemnej zgody '
          'wydawcy.',
    BookLine.pdfLicence =>
      'Ten plik PDF jest licencjonowany wyłącznie do twojego osobistego, '
          'niekomercyjnego użytku. Możesz wydrukować na własny użytek tyle '
          'kopii, ile chcesz. Nie wolno ci udostępniać, sprzedawać ani '
          'rozpowszechniać pliku ani jego stron, ani w formie cyfrowej, ani '
          'drukowanej.',
    // Agent draft (2026-12-09, TODO 281), read by nobody fluent: the worked
    // line under the books' picture of "Jedna fałszywa wypowiedź".
    BookLine.liarExample =>
      'Ben powiedział, że był w **rzędzie 4**. Jest w rzędzie 3, więc to '
          'jego wypowiedź jest **fałszywa**.',
  };

  @override
  String bookModeLine(BookModeLine line, Mode mode) => switch (line) {
    BookModeLine.sub => switch (mode) {
      Mode.detective => 'Łamigłówki logiczne o zgubionym skarbie',
      // Owner, 2026-12-10 (TODO 315): not only about the mouse.
      Mode.cat => 'Łamigłówki logiczne z kotami',
      Mode.christmas => 'Świąteczne łamigłówki logiczne',
    },
    BookModeLine.story => switch (mode) {
      Mode.detective =>
        'Coś się zgubiło. Każdy mówi, gdzie był. Jedna osoba to znalazła.',
      Mode.cat => 'Każdy kot mówi, gdzie był. Jeden z nich znalazł myszkę.',
      Mode.christmas =>
        'W Wigilię coś się zgubiło. Każdy mówi, gdzie był. Kto to znalazł?',
    },
    BookModeLine.lastTip => switch (mode) {
      Mode.detective =>
        'Niektóre wypowiedzi pozwalają wykluczyć część pól, na których '
            'mogłaby być zguba. Możesz z nich skorzystać, zanim ustawisz '
            'wszystkich.',
      Mode.cat =>
        'Niektóre wypowiedzi pozwalają wykluczyć część pól, na których '
            'mogłaby być myszka albo inna ukryta rzecz. Możesz z nich '
            'skorzystać, zanim ustawisz wszystkie koty.',
      Mode.christmas =>
        'Niektóre wypowiedzi pozwalają wykluczyć część pól, na których '
            'mogłaby być zguba. Możesz z nich skorzystać, zanim ustawisz '
            'wszystkie postacie.',
    },
    BookModeLine.step1 => switch (mode) {
      Mode.detective =>
        '**Czytaj.** Na karcie każdej osoby są jej wypowiedzi. Wszystkie '
            'są prawdziwe, chyba że w opisie sprawy podano, że dokładnie '
            'jedna z nich jest fałszywa.',
      Mode.cat =>
        '**Czytaj.** Na karcie każdego kota są jego wypowiedzi. Wszystkie '
            'są prawdziwe, chyba że w opisie sprawy podano, że dokładnie '
            'jedna z nich jest fałszywa.',
      Mode.christmas =>
        '**Czytaj.** Na karcie każdej postaci są jej wypowiedzi. '
            'Wszystkie są prawdziwe, chyba że w opisie sprawy podano, że '
            'dokładnie jedna z nich jest fałszywa.',
    },
    BookModeLine.step2 => switch (mode) {
      Mode.detective =>
        '**Ustawiaj.** Postaw każdą osobę na jednym polu. **Nigdy nie '
            'stawiaj dwóch** osób w jednym rzędzie ani w jednej kolumnie. '
            'Sprawdź listy obiektów w danej sprawie: na niektórych można '
            'stanąć, a inne blokują swoje pola.',
      Mode.cat =>
        '**Ustawiaj.** Postaw każdego kota na jednym polu. **Nigdy nie '
            'stawiaj dwóch** kotów w jednym rzędzie ani w jednej kolumnie. '
            'Sprawdź listy obiektów w danej sprawie: na niektórych kot może '
            'stanąć, a inne blokują swoje pola. Koty nie wchodzą do wody.',
      Mode.christmas =>
        '**Ustawiaj.** Postaw każdą postać na jednym polu. **Nigdy nie '
            'stawiaj dwóch** postaci w jednym rzędzie ani w jednej kolumnie. '
            'Sprawdź listy obiektów w danej sprawie: na niektórych można '
            'stanąć, a inne blokują swoje pola.',
    },
    BookModeLine.step3 => switch (mode) {
      Mode.detective =>
        '**Szukaj.** **Zguba** nie ma własnej karty. Gdy ustawisz '
            'wszystkie osoby, zostaną jeden rząd i jedna kolumna, w których '
            'nie ma żadnej osoby. Zguba leży na polu, na którym się '
            'przecinają. W tym samym obszarze jest dokładnie jedna osoba. To '
            'ona **znalazła** zgubę.',
      Mode.cat =>
        '**Szukaj.** **Myszka** (albo to, co ukryto lub zgubiono) nie ma '
            'własnej karty. Gdy ustawisz wszystkie koty, zostaną jeden rząd i '
            'jedna kolumna, w których nie ma żadnego kota. Myszka lub inna '
            'zguba jest na polu, na którym się przecinają. W tym samym '
            'obszarze jest dokładnie jeden kot. To on **znalazł** to, czego '
            'szukasz.',
      Mode.christmas =>
        '**Szukaj.** **Zguba** nie ma własnej karty. Gdy ustawisz '
            'wszystkie postacie, zostaną jeden rząd i jedna kolumna, w '
            'których nie ma żadnej postaci. Zguba leży na polu, na którym się '
            'przecinają. W tym samym obszarze jest dokładnie jedna postać. To '
            'ona **znalazła** zgubę.',
    },
    BookModeLine.example => switch (mode) {
      Mode.detective =>
        'Na tej planszy 3×3 Anna stoi w rzędzie 1 i kolumnie 2, a Ben w '
            'rzędzie 3 i kolumnie 1. Rubin leży na przecięciu pozostałego '
            'rzędu 2 i pozostałej kolumny 3. Ben jest w tym samym obszarze co '
            'rubin, a Anna jest poza nim. To Ben znalazł rubin.',
      Mode.cat =>
        'Na tej planszy 3×3 Anna stoi w rzędzie 1 i kolumnie 2, a Ben w '
            'rzędzie 3 i kolumnie 1. Myszka jest na przecięciu pozostałego '
            'rzędu 2 i pozostałej kolumny 3. Ben jest w tym samym obszarze co '
            'myszka, a Anna jest poza nim. To Ben znalazł myszkę.',
      Mode.christmas =>
        'Na tej planszy 3×3 Juniper stoi w rzędzie 1 i kolumnie 2, a '
            'Tinsel w rzędzie 3 i kolumnie 1. Gwiazda leży na przecięciu '
            'pozostałego rzędu 2 i pozostałej kolumny 3. Tinsel jest w tym '
            'samym obszarze co gwiazda, a Juniper jest poza nim. To Tinsel '
            'znalazł gwiazdę.',
    },
    // The first two of the three examples (owner, 2026-12-10, TODO 295: one
    // per step). Agent draft, read by nobody fluent; "kuchnia" in lower
    // case inside a sentence, as the lessons write it.
    BookModeLine.exampleRead => switch (mode) {
      Mode.detective || Mode.cat =>
        'Anna mówi, że była w **kolumnie 2**. Jej wypowiedź dopuszcza trzy '
            'pola z ptaszkiem i żadnego innego. Tak czytaj każdą kartę.',
      Mode.christmas =>
        'Juniper mówi, że była w **kolumnie 2**. Jej wypowiedź dopuszcza '
            'trzy pola z ptaszkiem i żadnego innego. Tak czytaj każdą kartę.',
    },
    BookModeLine.examplePlace => switch (mode) {
      Mode.detective =>
        'Anna mówi też, że była w **kuchni**, czyli w górnym rzędzie. Tylko '
            'jedno pole jest jednocześnie w kolumnie 2 i w kuchni, więc tam ją '
            'ustawiasz. Zaznacz krzyżykiem pozostałe pola w jej rzędzie i '
            'kolumnie: nikt inny nie może na nich być.',
      Mode.cat =>
        'Anna mówi też, że była w **kuchni**, czyli w górnym rzędzie. Tylko '
            'jedno pole jest jednocześnie w kolumnie 2 i w kuchni, więc tam ją '
            'ustawiasz. Zaznacz krzyżykiem pozostałe pola w jej rzędzie i '
            'kolumnie: żaden inny kot nie może na nich być.',
      Mode.christmas =>
        'Juniper mówi też, że była w **kuchni**, czyli w górnym rzędzie. '
            'Tylko jedno pole jest jednocześnie w kolumnie 2 i w kuchni, więc '
            'tam ją ustawiasz. Zaznacz krzyżykiem pozostałe pola w jej rzędzie '
            'i kolumnie: żadna inna postać nie może na nich być.',
    },
    BookModeLine.onePerLine => switch (mode) {
      Mode.detective =>
        'Najwyżej jedna osoba w każdym rzędzie i każdej kolumnie.',
      Mode.cat => 'Najwyżej jeden kot w każdym rzędzie i każdej kolumnie.',
      Mode.christmas =>
        'Najwyżej jedna postać w każdym rzędzie i każdej kolumnie.',
    },
    // Per story (owner, 2026-12-09, B4). A list of names follows in the
    // nominative: 'na' would ask for the locative, so the lead names the
    // objects. Agent draft.
    BookModeLine.canBeOnLead => switch (mode) {
      Mode.detective => 'Obiekty, na których możesz stanąć:',
      Mode.cat => 'Obiekty, na których koty mogą być:',
      // "być", where one is, not how (ChatGPT, 2026-12-09).
      Mode.christmas => 'Obiekty, na których postacie mogą być:',
    },
    BookModeLine.nobodyOnLead => switch (mode) {
      Mode.detective => 'Obiekty, na których nikt nie może stanąć:',
      Mode.cat => 'Obiekty, na których żaden kot nie może być:',
      Mode.christmas => 'Obiekty, na których żadna postać nie może być:',
    },
  };

  @override
  String bookCase(int number) => 'Sprawa $number';

  @override
  String bookChapter(int number) => 'Rozdział $number';

  @override
  String bookPage(String page) => 'strona $page';

  @override
  String bookPageAfter(String page) => ': strona $page.';

  /// "2 pola", "5 pól", "2 lub 3 pola": the noun follows the last number.
  @override
  String bookSquares(int squares, [int? most]) {
    final last = most ?? squares;
    final noun = byNumber(last, 'pole', 'pola', 'pól');
    return most == null || most == squares
        ? '$squares $noun'
        : '$squares lub $most $noun';
  }

  @override
  String bookTitleCounts(int cases, int places, String from, String to) =>
      '${_cases(cases)}  ·  ${_places(places)}  ·  od $from do $to';

  /// "Kto znalazł rubin?"
  @override
  String bookAsk(CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    return 'Kto ${findDid(find, G.m)} ${findNoun(find).acc}?';
  }

  @override
  String bookVolume(int number) => 'Tom $number';

  /// Agent draft (TODO 285, APP-UX-036; TODO 142).
  @override
  String bookEdition(int number) => 'Wydanie $number';

  @override
  String bookLanguage() => 'Polski';

  @override
  String bookPromoCover(int cases, int places) =>
      '${_cases(cases)}  ·  ${_places(places)}  ·  A4 i Letter';

  @override
  String bookPromoPages(int pages) =>
      '$pages ${byNumber(pages, 'strona', 'strony', 'stron')}, w pełnym '
      'kolorze';

  /// "60 spraw w 12 rozdziałach": the locative plural is one form.
  @override
  String bookPromoCases(int cases, int chapters) =>
      '${_cases(cases)} w $chapters '
      '${chapters == 1 ? 'rozdziale' : 'rozdziałach'}';

  @override
  String bookFromTo(String from, String to) => 'Od $from do $to';

  String _cases(int n) => '$n ${byNumber(n, 'sprawa', 'sprawy', 'spraw')}';

  String _places(int n) => '$n ${byNumber(n, 'miejsce', 'miejsca', 'miejsc')}';

  @override
  String? plainTermText(String id, Mode mode) => switch (id) {
    'rowcol' => switch (mode) {
      Mode.detective =>
        'Pod planszą i po jej lewej stronie znajdziesz **numery** '
            'kolumn i rzędów. Kolumny '
            'liczy się od lewej, a rzędy od góry. Pole wskazują oba numery, '
            'na przykład: **kolumna 3, rząd 2**. W każdym rzędzie i w każdej '
            'kolumnie może być najwyżej jedna osoba.',
      Mode.cat =>
        'Pod planszą i po jej lewej stronie znajdziesz **numery** '
            'kolumn i rzędów. Kolumny '
            'liczy się od lewej, a rzędy od góry. Pole wskazują oba numery, '
            'na przykład: **kolumna 3, rząd 2**. W każdym rzędzie i w każdej '
            'kolumnie może być najwyżej jeden kot.',
      Mode.christmas =>
        'Pod planszą i po jej lewej stronie znajdziesz **numery** '
            'kolumn i rzędów. Kolumny '
            'liczy się od lewej, a rzędy od góry. Pole wskazują oba numery, '
            'na przykład: **kolumna 3, rząd 2**. W każdym rzędzie i w każdej '
            'kolumnie może być najwyżej jedna postać.',
    },
    'others' => switch (mode) {
      Mode.detective =>
        'Nie licz tego, kto mówi. Jeśli w wypowiedzi podano, że trzeba '
            'policzyć także rubin, uwzględnij go razem z innymi osobami w '
            'obszarze. Jeśli wypowiedź wymienia grupę, na przykład osoby w '
            'kapeluszach, licz tylko tę grupę. **Dokładnie 1 inna** znaczy: '
            'jedna i tylko jedna.',
      Mode.cat =>
        'Nie licz tego, kto mówi. Jeśli w wypowiedzi podano, że trzeba '
            'policzyć także myszkę, uwzględnij ją razem z innymi kotami w '
            'obszarze. Jeśli wypowiedź wymienia grupę, na przykład koty w '
            'kapeluszach, licz tylko tę grupę. **Dokładnie 1 inny** znaczy: '
            'jeden i tylko jeden.',
      Mode.christmas =>
        'Nie licz tego, kto mówi. Jeśli w wypowiedzi podano, że trzeba '
            'policzyć także gwiazdę, uwzględnij ją razem z innymi postaciami '
            'w obszarze. Jeśli wypowiedź wymienia grupę, na przykład postacie '
            'w kapeluszach, licz tylko tę grupę. **Dokładnie 1 inna** znaczy: '
            'jedna i tylko jedna.',
    },
    'only' => switch (mode) {
      Mode.detective =>
        'Osoba, która mówi, jako jedyna pasuje do opisu w wypowiedzi. '
            'Jeśli wypowiedź mówi też, że zguba nie pasuje do tego opisu, weź '
            'to pod uwagę.',
      Mode.cat =>
        'Kot, który mówi, jako jedyny pasuje do opisu w wypowiedzi. Jeśli '
            'wypowiedź mówi też, że myszka nie pasuje do tego opisu, weź to '
            'pod uwagę.',
      Mode.christmas =>
        'Postać, która mówi, jako jedyna pasuje do opisu w wypowiedzi. '
            'Jeśli wypowiedź mówi też, że zguba nie pasuje do tego opisu, weź '
            'to pod uwagę.',
    },
    'general' => switch (mode) {
      Mode.detective =>
        'Wypowiedź w ramce nad kartami dotyczy wszystkich i zawsze jest '
            'prawdziwa. Przeczytaj ją i sprawdź, kogo lub co masz policzyć.',
      Mode.cat =>
        'Wypowiedź w ramce nad kartami dotyczy wszystkich i zawsze jest '
            'prawdziwa. Przeczytaj ją i sprawdź, kogo lub co masz policzyć.',
      Mode.christmas =>
        'Wypowiedź w ramce nad kartami dotyczy wszystkich i zawsze jest '
            'prawdziwa. Przeczytaj ją i sprawdź, kogo lub co masz policzyć.',
    },
    _ => null,
  };
}
