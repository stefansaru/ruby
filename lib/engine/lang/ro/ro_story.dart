/// Romanian: the lines of a case that are not statements (the card of the
/// silent piece, the solved line, the name on a card), the hints, and the
/// "How to play" sheet of the books.
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

import '../../atoms.dart';
import '../../logic_solver.dart';
import '../../model.dart';
import '../../story.dart';
import '../../wrong_square.dart';
import '../base.dart';
import '../marks.dart';
import '../words.dart';
import 'ro_names.dart';
import 'ro_statements.dart';

mixin RoStory on WordingBase, RoNames, RoCommon {
  /// "persoană", "pisică", "prieten": one of those who make statements,
  /// with "o" or "un" in front.
  String aSuspect(CaseDef c, Mode mode) => christmas(c)
      ? 'un prieten'
      : (cats(c, mode) ? 'o pisică' : 'o persoană');

  @override
  String pieceTitle(CaseDef c, int p, Mode mode) {
    final find = findOf(c, mode);
    if (p != c.victim || find.named) return personName(c.people[p]);
    return capital(thingOf(find).noun.sg);
  }

  @override
  String traitsNote(Iterable<String> traits) => traits.isEmpty
      ? ''
      : ' (${traits.map((String t) => name(NameKind.trait, t)).join(', ')})';

  @override
  String victimLine(CaseDef c, Mode mode) {
    final v = c.people[c.victim];
    final find = findOf(c, mode);
    if (find.key == 'victim') {
      return '**Victima.** Era ${v.gender == Gender.male ? 'singur' : 'singură'} '
          'cu criminalul.';
    }
    final t = thingOf(find);
    final who = christmas(c)
        ? 'unul dintre prieteni'
        : (cats(c, mode) ? 'o pisică' : 'o persoană');
    return '**${capital(t.noun.def)} ${t.what}.** Exact $who este în aceeași '
        'zonă.';
  }

  @override
  String solvedLine(CaseDef c, List<int> pos, Mode mode) {
    final who = c.people[c.murdererIn(pos)];
    final male = who.gender == Gender.male;
    final culprit = personName(who);
    final victim = personName(c.people[c.victim]);
    final area = inAreaPlain(c, c.cells[pos[c.victim]].area);
    final find = findOf(c, mode);
    if (find.key == 'victim') {
      return '**$culprit** era ${male ? 'singur' : 'singură'} cu $victim '
          '$area. $culprit este ${male ? 'criminalul' : 'criminala'}.';
    }
    final t = thingOf(find);
    final with_ = find.named ? victim : t.noun.def;
    return 'Doar **$culprit** era cu $with_ $area. '
        '$culprit ${t.did} ${t.noun.def}.';
  }

  @override
  List<String> howToPlay(Mode mode) {
    final (each, one, last, answer) = switch (mode) {
      Mode.detective => (
        'Fiecare suspect',
        '**unul** singur, niciodată doi',
        'Despre **victimă**, sau despre lucrul furat ori ascuns, nu se spune '
            'nimic: stă',
        'Singura persoană din aceeași zonă cu victima este **criminalul**; '
            'singura din zona unui lucru este cea care l-a **luat** sau l-a '
            '**ascuns**.',
      ),
      Mode.cat => (
        'Fiecare pisică',
        '**una** singură, niciodată două',
        'Despre **șoricel**, sau despre orice altceva este ascuns ori '
            'pierdut, nu se spune nimic: stă',
        'Singura pisică din aceeași zonă este cea care l-a **găsit**.',
      ),
      Mode.christmas => (
        'Fiecare prieten',
        '**unul** singur, niciodată doi',
        'Despre ce s-a **pierdut** nu se spune nimic: stă',
        'Singurul prieten din aceeași zonă este cel care l-a **găsit**.',
      ),
    };
    final read =
        '**Citește.** $each spune unde a fost. Toate afirmațiile sunt '
        'adevărate, în afară de cazurile în care o regulă spune că una este '
        'falsă.';
    final place =
        '**Pune pe grilă.** $each primește o căsuță. Pe fiecare rând și pe '
        'fiecare coloană este $one. Un obiect închis la culoare își blochează '
        'căsuța; pe unul deschis la culoare se poate sta.';
    final found = '**Găsește.** $last pe căsuța care rămâne. $answer';
    return <String>[read, place, found];
  }
}

mixin RoHints on WordingBase, RoNames, RoCommon, RoStory {
  @override
  String hintStepOf(int number, int of) => 'Pasul $number din $of';

  @override
  String get hintLastButton => 'Ultimul pas';

  @override
  String get hintPreviousButton => 'Înapoi';

  @override
  String hintTaken(CaseDef c, int person, Mode mode) =>
      'Nu pe rândurile și coloanele deja ocupate.';

  @override
  String hintOneLeft(CaseDef c, int person, Mode mode) =>
      'A rămas o singură căsuță pentru ${piece(c, person, mode, bare: true)}.';

  @override
  String hintOnlyLeft(CaseDef c, int person, Mode mode) =>
      'Doar această căsuță a rămas pentru '
      '${piece(c, person, mode, bare: true)}.';

  @override
  String hintWrongStatement(CaseDef c, int person, int clue, Mode mode) =>
      '${because(c, clue, mode, null)} Această căsuță nu se potrivește cu '
      'afirmația.';

  @override
  String hintWrongClash(
    CaseDef c,
    int person,
    int other,
    Clash clash,
    Mode mode,
  ) {
    final who = piece(c, person, mode);
    final there = piece(c, other, mode, first: true);
    return switch (clash) {
      Clash.row =>
        '$there este deja pe acest rând, deci $who nu poate fi aici.',
      Clash.column =>
        '$there este deja pe această coloană, deci $who nu poate fi aici.',
      Clash.touch =>
        '$there este pe o căsuță vecină cu aceasta, iar nimeni nu era pe o '
            'căsuță vecină cu altcineva.',
    };
  }

  /// "Căsuță greșită: acolo nu era lângă un **gard**." (owner,
  /// 2026-12-02: one line in every story, the hint's first reason.)
  @override
  String wrongSquare(CaseDef c, int person, WrongWhy why, Mode mode) {
    const head = 'Căsuță greșită';
    switch (why.reason) {
      case WrongReason.statement:
        final said = denied(c, why.said!, mode);
        if (said != null) return '$head: acolo $said.';
      case WrongReason.clash:
        final both =
            '${piece(c, person, mode)} și ${piece(c, why.other!, mode)}';
        final n = (why.line ?? 0) + 1;
        return switch (why.clash!) {
          Clash.row => '$head: $both sunt pe rândul $n.',
          Clash.column => '$head: $both sunt pe coloana $n.',
          Clash.touch => '$head: $both se ating.',
        };
      case WrongReason.walk:
    }
    return '$head.';
  }

  @override
  String hintNotAmong(CaseDef c, int person, Mode mode) =>
      'Deci această căsuță nu este printre cele rămase pentru '
      '${piece(c, person, mode, bare: true)}.';

  @override
  String hintTakeOff(CaseDef c, int person, Mode mode) {
    final who = c.people[person];
    if (isThing(c, person, mode)) {
      // A thing is taken with no "pe" and no pronoun before it; the
      // pronoun that follows agrees with its noun.
      final fem = thingOf(findOf(c, mode)).noun.fem;
      return 'Ia ${piece(c, person, mode)} de pe această căsuță și '
          'pune-${fem ? 'o' : 'l'} în altă parte.';
    }
    final o = who.gender == Gender.male ? 'l' : 'o';
    return 'Ia-$o pe ${piece(c, person, mode)} de pe această căsuță și '
        'pune-$o în altă parte.';
  }

  /// What a step that rests on statement or rule [index] says: the rule,
  /// or who said the statement and the statement itself.
  String because(CaseDef c, int? index, Mode mode, int? lie) {
    if (index == null) return '';
    if (index == victimRule) {
      final find = findOf(c, mode);
      if (find.key == 'victim') {
        return 'Victima era singură cu criminalul, deci în zona aceea sunt '
            'exact **două** persoane.';
      }
      final t = thingOf(find);
      if (find.named) {
        return 'O singură pisică ${t.did} ${t.noun.def}, deci în zona aceea '
            'sunt exact **doi**: ${t.noun.def} și o pisică.';
      }
      final (one, exactly) = christmas(c)
          ? ('Un singur prieten', '**un** prieten')
          : (cats(c, mode)
                ? ('O singură pisică', '**o** pisică')
                : ('O singură persoană', '**o** persoană'));
      return '$one ${t.did} ${t.noun.def}, deci în zona aceea sunt '
          '${t.noun.def} și exact $exactly.';
    }
    if (index == noTouchRule) {
      return 'Nimeni nu era pe o căsuță vecină cu altcineva.';
    }
    final what = c.clues[index];
    final text = stripLinks(clue(c, what, mode));
    final speaker = what.subject;
    if (index == lie) {
      return speaker == null
          ? 'Afirmația falsă este: $text'
          : 'Afirmația falsă este cea spusă de ${piece(c, speaker, mode)}: '
                '$text';
    }
    return speaker == null
        ? 'Afirmație despre toți: $text'
        : '${piece(c, speaker, mode, first: true)} a spus: $text';
  }

  @override
  String step(CaseDef c, LogicStep s, Mode mode, int? lie) {
    String named(int? p) => p == null ? 'cineva' : piece(c, p, mode);
    String forWhom(int? p) =>
        p == null ? 'cineva' : piece(c, p, mode, bare: true);
    // With two grids a row, a column or a square is named with its grid.
    final two = c.grids.length > 1;
    switch (s.technique) {
      case Technique.clue:
      case Technique.pair:
      case Technique.counting:
        return because(c, s.clue, mode, lie);
      case Technique.single:
        final cell = c.cells[s.placed!];
        return '${piece(c, s.person!, mode, first: true)} este pe '
            '**${square(c, s.placed!)}**, deci **rândul ${cell.row + 1}** și '
            '**coloana ${cell.col + 1}** ${two ? 'de acolo ' : ''}sunt '
            'ocupate.';
      case Technique.lastInLine:
        final (grid, isRow, index) = s.line!;
        final where = two ? ' de pe grila ${gridName(c, grid)}' : '';
        final line = isRow ? '**rândul ${index + 1}**' : '**coloana ${index + 1}**';
        return 'Pe $line$where trebuie să fie cineva și doar '
            '${named(s.person)} mai poate fi acolo.';
      case Technique.intersection:
        // 2026-12-01 (problem 26): the line, or the squares, named.
        final one = s.line;
        if (one != null) {
          final (grid, isRow, index) = one;
          final where = two ? ' de pe grila ${gridName(c, grid)}' : '';
          final (what, that) = isRow
              ? ('rândul', 'pe acel rând')
              : ('coloana', 'pe acea coloană');
          return 'Toate căsuțele rămase pentru ${forWhom(s.person)} sunt pe '
              '**$what ${index + 1}**$where, deci nimeni altcineva nu poate '
              'fi $that.';
        }
        final out = s.squaresOut;
        final list = out.map((int x) => '**${square(c, x)}**').join(' și ');
        return 'Toate căsuțele rămase pentru ${forWhom(s.person)} sunt pe '
            'același rând sau pe aceeași coloană cu '
            '${out.length == 1 ? 'căsuța' : 'căsuțele'} $list, deci nimeni '
            'altcineva nu poate fi ${out.length == 1 ? 'acolo' : 'pe ele'}.';
      case Technique.subset:
        return 'Câțiva pot fi doar pe tot atâtea rânduri sau coloane câți '
            'sunt ei, deci nimeni altcineva nu poate fi pe acele rânduri sau '
            'coloane.';
      case Technique.whatIf:
        return 'O căsuță pentru ${forWhom(s.person)} duce la o fundătură, '
            'deci este eliminată.';
      case Technique.liarSplit:
        return 'Exact o afirmație este falsă: încearcă-le una câte una, ca '
            'și cum ar fi minciuna.';
    }
  }
}
