// In Letters the find of a solved board is its drawing under the glass, as
// in Heads (the gameplay audit of 2026-12-12, A-07: on Very hard 7 the coin
// stayed a black "?" disc under the magnifying glass). While the case is
// open it is its letter, as ruled (owner, 2026-12-01, problem 32).
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart' show findOf;
import 'package:ruby/engine/wording.dart' show Mode;
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

Future<bool> _drawsImage(
  WidgetTester tester,
  CaseSession s,
  ui.Image image,
) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: 400,
          height: 400,
          child: CaseGrid(
            key: const ValueKey<String>('grid'),
            session: s,
            gridIndex: 0,
            mode: Mode.detective,
            heads: false,
            onTapCell: (_) {},
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  var found = false;
  expect(
    find.descendant(
      of: find.byKey(const ValueKey<String>('grid')),
      matching: find.byType(CustomPaint),
    ),
    paints..everything((Symbol method, List<dynamic> args) {
      if ((method == #drawImageRect || method == #drawImage) &&
          identical(args[0], image)) {
        found = true;
      }
      return true;
    }),
  );
  return found;
}

void main() {
  testWidgets('in Letters a solved board shows the find drawn under the '
      'glass; an open one its letter', (WidgetTester tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    // A one-grid Detective case whose find has a drawing.
    late CaseDef c;
    late ui.Image token;
    for (final text in casePacks['easy']!) {
      final d = parseCase(text);
      if (d.grids.length != 1) continue;
      final t = art.token(
        d.people[d.silent],
        Mode.detective,
        findOf(d, Mode.detective),
      );
      if (t == null) continue;
      c = d;
      token = t;
      break;
    }
    final open = CaseSession(c);
    for (var p = 0; p < c.people.length; p++) {
      if (p != c.silent) open.place(p, c.solution![p]);
    }
    open.place(c.silent, c.solution![c.silent]);
    expect(open.solved, isTrue);
    expect(await _drawsImage(tester, open, token), isTrue);
    // One piece short of the end: the find is its letter.
    final half = CaseSession(c)..place(c.silent, c.solution![c.silent]);
    expect(await _drawsImage(tester, half, token), isFalse);
  });
}
