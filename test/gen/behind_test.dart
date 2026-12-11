// Behind a counter where staff stand (GEN-099; owner, 2026-12-11:
// "Counters should have space for people to be behind them", then by
// multiple choice "Only some counters", worded "behind the counter").
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/gen/gen_check.dart';

import '../support/oracle.dart';

/// A shop with a sales counter across B2 and C2 and a bar counter at D4;
/// Anna stands behind the sales counter at B2.
const String _shop = '''
case shop
title The Shop
setting city
area S Shop
kind q behind sales counter
kind b behind bar counter
kind c sit stool
grid City 4 4
S.. S.. S.. S..
S.. Sqa Sqa S..
S.. S.. S.. Sc.
S.. S.. S.. Sb.
person A Anna f
person B Ben m
person C Cora f
silent V Vera f
clue A is on q''';

String plain(String s) => stripLinks(s).replaceAll('**', '');

void main() {
  final shop = parseCase(_shop);
  int at(String label) =>
      shop.cells.firstWhere((Cell x) => shop.cellLabel(x.index) == label).index;

  test('GEN-099 the case text writes a counter where staff stand "behind": '
      'one can be on its square, and the text reads back the same', () {
    final q = shop.kinds.first;
    expect(q.behind, isTrue);
    expect(q.canOccupy, isTrue);
    expect(shop.kinds[2].behind, isFalse);
    expect(writeCase(shop), contains('kind q behind sales counter\n'));
    expect(writeCase(parseCase(writeCase(shop))), writeCase(shop));
    expect(shop.canOccupy(at('B2')), isTrue);
    // A behind kind is no furniture top to climb: it is stood at already.
    expect(
      () => parseCase('$_shop\nclimb q'),
      throwsA(isA<CaseFormatException>()),
    );
  });

  test('GEN-099 behind means on its square; the squares in front of it are '
      'beside it, the other square of a long counter is not, and the view '
      'passes over the counter one stands behind', () {
    const on = OnKind(0);
    const beside = BesideKind(0);
    expect(on.test(shop, at('B2')), isTrue);
    expect(on.test(shop, at('C2')), isTrue);
    expect(on.test(shop, at('B3')), isFalse);
    expect(beside.test(shop, at('B3')), isTrue);
    expect(beside.test(shop, at('B2')), isFalse);
    // From D2 looking down the stool at D3 is met first: it stops the view
    // of the bar counter at D4, as any object does.
    expect(const Sees(2).test(shop, at('D2')), isTrue);
    expect(const Sees(1).test(shop, at('D2')), isFalse);
    expect(const LineHas(0, row: true).test(shop, at('B2')), isFalse);
    expect(const LineHas(0, row: true).test(shop, at('A2')), isTrue);
    // The second witness reads "behind" as a square one can be on.
    final seen = Oracle(_shop).squareTest(<String>['on', 'q']);
    expect(seen((0, 1, 1)), isTrue);
    expect(seen((0, 2, 1)), isFalse);
  });

  test('GEN-099 the statements say "behind" in English, as the owner '
      'worded it, and each language its own word', () {
    final en = wordings[Language.enGb]!;
    expect(
      plain(en.clue(shop, const Is(0, OnKind(0)), Mode.detective)),
      contains('behind the sales counter'),
    );
    expect(
      plain(en.clue(shop, const Count(OnKind(1), 0), Mode.detective)),
      contains('behind the bar counter'),
    );
    expect(
      plain(en.clue(shop, const Is(0, LineHas(1, row: false)), Mode.detective)),
      'She had the bar counter in her column, but was not behind it.',
    );
    expect(
      plain(en.clue(shop, const Is(0, OnKind(2)), Mode.detective)),
      contains('on the stool'),
    );
    expect(en.objectUseLines(shop, 0, Mode.detective), <String>[
      'People can stand behind it.',
    ]);
    const words = <Language, String>{
      Language.enGb: 'behind',
      Language.enUs: 'behind',
      Language.de: 'hinter',
      Language.es: 'detrás',
      Language.fr: 'derrière',
      Language.it: 'dietro',
      Language.pl: 'za ',
      Language.ptBr: 'atrás',
      Language.ptPt: 'atrás',
      Language.ro: 'în spatele',
    };
    for (final w in wordings.values) {
      final word = words[w.language]!;
      expect(
        plain(w.clue(shop, const Is(0, OnKind(0)), Mode.detective)),
        contains(word),
        reason: w.language.name,
      );
      expect(w.termTitle('behind'), isNotEmpty, reason: w.language.name);
      expect(
        w.termText('behind', Mode.detective),
        isNotEmpty,
        reason: w.language.name,
      );
      expect(
        w.objectUseLines(shop, 0, Mode.detective).single,
        isNot(w.objectUseLines(shop, 2, Mode.detective).single),
        reason: w.language.name,
      );
    }
    expect(termsOfClue(const Is(0, OnKind(0)), shop), contains('behind'));
    expect(termsOfClue(const Is(0, OnKind(2)), shop), contains('on'));
  });

  test('GEN-099 every shipped case writes "behind" exactly the counters '
      'where staff stand outside the Cats pack, and none in it; people stand '
      'behind them and statements say so', () {
    expect(behindFault(parseCase(_shop)), isNull);
    var behind = 0;
    var standing = 0;
    var said = 0;
    for (final pack in <Iterable<String>>[
      ...casePacks.values,
      christmasPackCases,
      catPackCases,
    ]) {
      for (final text in pack) {
        final c = parseCase(text);
        expect(behindFault(c), isNull, reason: c.id);
        final cats = c.id.startsWith('cat-') || c.id.startsWith('book-cat');
        for (final k in c.kinds) {
          expect(
            k.behind,
            !cats && behindKinds.contains(k.name),
            reason: '${c.id} ${k.name}',
          );
          if (k.behind) behind++;
        }
        final pos = c.solution!;
        if (pos.any((int x) {
          final k = c.cells[x].kind;
          return k >= 0 && c.kinds[k].behind;
        })) {
          standing++;
        }
        for (final clue in <Clue>[...c.clues, ...c.extras]) {
          if (objectsOfClue(clue).any((int k) => c.kinds[k].behind) &&
              termsOfClue(clue, c).contains('behind')) {
            said++;
          }
        }
      }
    }
    expect(behind, greaterThan(100));
    expect(standing, greaterThan(20));
    expect(said, greaterThan(20));
    // A Detective case that writes a counter where staff stand "block" is
    // refused, and so is a Cats case that writes it "behind".
    final wrong = parseCase(
      _shop
          .replaceFirst('case shop', 'case easy-001')
          .replaceFirst('kind q behind', 'kind q sit'),
    );
    expect(behindFault(wrong), contains('sales counter'));
    final cat = parseCase(_shop.replaceFirst('case shop', 'case cat-easy-001'));
    expect(behindFault(cat), contains('sales counter'));
  });
}
