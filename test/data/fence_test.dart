// The fence lies only across (GEN-046 as amended on 2026-12-03). Owner,
// 2026-12-03, after the last try at drawing it upright failed: "Hedge
// instead": no fence stands upright or turns a corner (its corner drawings
// have an upright arm of poles); the hedge makes those runs.

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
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
}
