// The fence lies only across (GEN-046 as amended on 2026-12-03). Owner,
// 2026-12-03, after the last try at drawing it upright failed: "Hedge
// instead": no fence stands upright or turns a corner (its corner drawings
// have an upright arm of poles); the hedge makes those runs.

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/gen/gen_check.dart';

void main() {
  test('GEN-046 no case of any pack has a fence standing up or round a '
      'corner, and the check refuses one', () {
    final all = <String>[
      for (final p in casePacks.values) ...p,
      ...catPackCases,
      ...christmasPackCases,
    ];
    var fences = 0;
    for (final text in all) {
      final c = parseCase(text);
      expect(uprightFence(c), isNull, reason: c.id);
      if (c.kinds.any((k) => acrossOnly.contains(k.name))) fences++;
    }
    // Fences still stand, lying across.
    expect(fences, greaterThan(100));

    const upright = '''
case x
title X
setting home
area G Garden
area H Hall
kind j block fence
kind r sit round rug
grid Home 4 4
G.. Gj1 G.. G..
G.. Gj1 G.. G..
G.. Gj1 G.. G..
H.. H.. H.. H..
person A Anna f
silent V Vera f
clue A is in G
solution A=1:1:1 V=1:2:4
''';
    expect(uprightFence(parseCase(upright)), contains('stands up'));
  });

  test('GEN-046 no volleyball net stands up and down in any pack, nets '
      'still lie across, and the check refuses a standing one (owner, '
      '2026-12-12: "no vertical nets please")', () {
    final all = <String>[
      for (final p in casePacks.values) ...p,
      ...catPackCases,
      ...christmasPackCases,
    ];
    expect(acrossOnly, contains('volleyball net'));
    var nets = 0;
    for (final text in all) {
      final c = parseCase(text);
      expect(uprightFence(c), isNull, reason: c.id);
      if (c.kinds.any((k) => k.name == 'volleyball net')) nets++;
    }
    expect(nets, greaterThan(0));

    const standing = '''
case x
title X
setting home
area G Garden
area H Hall
kind v block volleyball net
kind r sit round rug
grid Home 4 4
G.. Gv1 G.. G..
G.. Gv1 G.. G..
G.. Gv1 G.. G..
H.. H.. H.. H..
person A Anna f
silent V Vera f
clue A is in G
solution A=1:1:1 V=1:2:4
''';
    expect(
      uprightFence(parseCase(standing)),
      contains('a volleyball net stands up'),
    );
  });

  test('GEN-046 a waterfall is one square or two lying across: both are in '
      'the packs, none stands (owner, 2026-12-12: "Make a wider waterfall '
      'too if possible")', () {
    final all = <String>[
      for (final p in casePacks.values) ...p,
      ...catPackCases,
      ...christmasPackCases,
    ];
    expect(acrossOnly, contains('waterfall'));
    final sizes = <int, int>{};
    for (final text in all) {
      final c = parseCase(text);
      for (final group in objectsOf(c)) {
        if (c.kinds[c.cells[group.first].kind].name != 'waterfall') continue;
        sizes[group.length] = (sizes[group.length] ?? 0) + 1;
        final row = c.cells[group.first].row;
        expect(
          group.every((int x) => c.cells[x].row == row),
          isTrue,
          reason: c.id,
        );
      }
    }
    expect(sizes.keys.toSet(), <int>{1, 2});

    const standing = '''
case x
title X
setting park
area P Pond
area L Lawn
kind w block waterfall
kind r block rock
grid Park 4 4
P.. Pw1 P.. P..
P.. Pw1 P.. P..
L.. L.. L.. L..
L.. L.. L.. L..
person A Anna f
silent V Vera f
clue A is in P
solution A=1:1:1 V=1:2:3
''';
    expect(
      uprightFence(parseCase(standing)),
      contains('a waterfall stands up'),
    );
  });

  test('GEN-046 no straight counter where staff stand stands down a '
      'column in any pack, they still lie across, and the corner cafe counter '
      'keeps its L (owner, 2026-12-12)', () {
    final straight = staffCounterKinds.difference(<String>{
      'corner cafe counter',
    });
    expect(straight, hasLength(6));
    expect(acrossOnly.containsAll(straight), isTrue);
    expect(acrossOnly, isNot(contains('corner cafe counter')));
    final all = <String>[
      for (final p in casePacks.values) ...p,
      ...catPackCases,
      ...christmasPackCases,
    ];
    var across = 0;
    for (final text in all) {
      final c = parseCase(text);
      for (final group in objectsOf(c)) {
        final name = c.kinds[c.cells[group.first].kind].name;
        if (!straight.contains(name)) continue;
        final row = c.cells[group.first].row;
        expect(
          group.every((int x) => c.cells[x].row == row),
          isTrue,
          reason: '${c.id} $name',
        );
        across++;
      }
    }
    expect(across, greaterThan(100));
  });
}
