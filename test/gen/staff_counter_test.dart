// The counters where staff stand block their squares like every counter:
// nobody stands on them, and a statement says "beside the bar counter"
// (owner, 2026-12-13: "Let's drop the "behind counter" and replace it with
// "beside counter"", then "Make sure nobody can be placed behind, only
// beside. It looks weird"). GEN-099 ("behind the counter", 2026-12-11) is
// retired: docs/History.md.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/gen/gen_check.dart';

/// A shop with a till counter across B2 and C2 and a stool at D3.
const String _shop = '''
case shop
title The Shop
setting city
area S Shop
kind q block till counter
kind c sit stool
grid City 4 4
S.. S.. S.. S..
S.. Sqa Sqa S..
S.. S.. S.. Sc.
S.. S.. S.. S..
person A Anna f
person B Ben m
person C Cora f
silent V Vera f
clue A is beside q''';

String plain(String s) => stripLinks(s).replaceAll('**', '');

void main() {
  final shop = parseCase(_shop);

  test('GEN-046 the case text knows no "behind": a kind is sit or block', () {
    expect(
      () => parseCase(_shop.replaceFirst('kind q block', 'kind q behind')),
      throwsA(isA<CaseFormatException>()),
    );
    expect(writeCase(shop), contains('kind q block till counter\n'));
  });

  test('GEN-046 a counter where staff stand reads "beside" in every '
      'language, and its card says nobody can be there', () {
    final en = wordings[Language.enGb]!;
    expect(
      plain(en.clue(shop, const Is(0, BesideKind(0)), Mode.detective)),
      contains('beside the till counter'),
    );
    for (final w in wordings.values) {
      for (final s in <String>[
        w.clue(shop, const Is(0, BesideKind(0)), Mode.detective),
        ...w.objectUseLines(shop, 0, Mode.detective),
      ]) {
        expect(
          plain(s).toLowerCase(),
          isNot(
            matches(
              RegExp(
                r'behind|hinter |detrás|derrière|dietro|\bza |atrás|în spatele',
              ),
            ),
          ),
          reason: '${w.language.name}: $s',
        );
      }
      expect(
        w.objectUseLines(shop, 0, Mode.detective).first,
        w
            .objectUseLines(
              parseCase(_shop.replaceFirst('till counter', 'table')),
              0,
              Mode.detective,
            )
            .first,
        reason: w.language.name,
      );
    }
  });

  test('GEN-099 is retired: nobody stands on a counter where staff stand in '
      'any shipped Detective or Christmas case: the kind blocks, no solution '
      'puts a person on it, and staffCounterFault refuses one that can be '
      'stood on', () {
    expect(
      File('docs/requirements/gen/GEN-099.md').readAsStringSync(),
      contains('**Status:** retired'),
    );
    var counters = 0;
    for (final pack in <Iterable<String>>[
      ...casePacks.values,
      christmasPackCases,
    ]) {
      for (final text in pack) {
        final c = parseCase(text);
        expect(staffCounterFault(c), isNull, reason: c.id);
        for (final k in c.kinds) {
          if (staffCounterKinds.contains(k.name)) {
            counters++;
            expect(k.canOccupy, isFalse, reason: '${c.id} ${k.name}');
          }
        }
        for (final x in c.solution!) {
          final k = c.cells[x].kind;
          expect(
            k >= 0 && staffCounterKinds.contains(c.kinds[k].name),
            isFalse,
            reason: '${c.id}: someone on a ${k >= 0 ? c.kinds[k].name : ''}',
          );
        }
      }
    }
    expect(counters, greaterThan(100));
    final wrong = parseCase(
      _shop
          .replaceFirst('case shop', 'case easy-001')
          .replaceFirst('kind q block', 'kind q sit'),
    );
    expect(staffCounterFault(wrong), contains('till counter'));
    // A Cats case keeps them as furniture tops a cat climbs (GEN-073).
    final cat = parseCase(
      _shop
          .replaceFirst('case shop', 'case cat-easy-001')
          .replaceFirst('kind q block', 'kind q sit'),
    );
    expect(staffCounterFault(cat), isNull);
  });
}
