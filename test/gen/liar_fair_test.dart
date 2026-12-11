// GEN-084: a liar case does not give its lie away at a glance (owner,
// 2026-12-09, R02 of the exploratory campaign).
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart' show Mode;
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_clues.dart';
import 'package:ruby/services/packs.dart';

/// cat-expert-078 of the packs of 2026-12-08, kept here so that a remade
/// pack does not move it: Bea's "She was on a barrel" is the lie, and the
/// statement about everyone "No one was on a barrel" gives it away.
const String _givenAway = '''
case cat-expert-078
title The Magic Cat Treat Bag in the Bow
setting ship
rule liar
area A Deck
area B Bridge
area C Hold
area D Bow
area E Galley
area F Cabin
kind p sit rope coil
kind x block ship wheel
kind t block small table
kind c sit chair
kind l sit barrel
kind j sit cargo pallet
kind i block kitchen worktop
kind b sit bed
climb t i
grid Ship 7 7
C.. B.. Bx. B.. B.. B.. Bx.
C.. E.. B.. B.. B.. B.. B..
C.. E.. E.. B.. Bc. Bt. D..
C.. Ei2 Ei2 Dl. D.. D.. Dl.
C.. Cl. Cj1 D.. D.. Fb3 F..
A.. C.. Cj1 F.. Ft. Fb3 F..
A.. Ap. C.. F.. Fc. F.. F..
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eva f
person F Faye f
silent V Viola f
clue A is in B|F
clue B is on l
clue C only on b
clue D is line row j
clue E offset B * -1
clue E is col 4
clue F others any 1
clue * count 0 on l
clue * group f not border
solution A=1:7:7 B=1:4:5 C=1:5:6 D=1:6:2 E=1:3:4 F=1:2:3 V=1:1:1
''';

void main() {
  test('GEN-084 the lie of the case of 2026-12-08 is given away by a '
      'statement about everyone, and the check says so', () {
    final c = parseCase(_givenAway);
    expect(lieGivenAway(c), isNotNull);
    // Without the statement about everyone the lie has a placement.
    expect(
      lieGivenAway(c.copyWith(clues: c.clues.take(7).toList())),
      isNull,
    );
    // A case with no liar rule is never judged by it.
    expect(lieGivenAway(c.copyWith(liar: false)), isNull);
  });

  test('GEN-084 no liar case of any pack gives its lie away, and each '
      'passes the shipped check', () {
    var liars = 0;
    for (final mode in Mode.values) {
      for (final MapEntry(key: tier, value: pack) in packsFor(mode).entries) {
        for (final text in pack) {
          final c = parseCase(text);
          if (!c.liar) continue;
          liars++;
          expect(lieGivenAway(c), isNull, reason: '${mode.name} ${c.id}');
          expect(
            checkShipped(text, Tier.values.byName(tier)),
            isNull,
            reason: '${mode.name} ${c.id}',
          );
        }
      }
    }
    expect(liars, greaterThanOrEqualTo(60));
  });
}
