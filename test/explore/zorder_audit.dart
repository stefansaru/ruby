// The z-order audit of the heads (owner, 2026-12-18, easy-068: "Is there a
// way to audit analyze and fix z-ordering"): every pack case solved, each
// head sorted by what stands in front of it (its square's south wall: part
// and opening; a side wall of its row; since 2026-12-18 the object of the
// row below, by kind), and the first few of every sort
// drawn, its square and the one below, into RUBY_AUDIT/<sort>_<case>.png.
// Not a gate (no _test suffix). Run alone:
//   RUBY_AUDIT=<dir> flutter test test/explore/zorder_audit.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/border_plan.dart';
import 'package:ruby/widgets/case_grid.dart';

final GlobalKey _boundary = GlobalKey();
const Size _box = Size(480, 480);

/// The sorts of the head on square [at]: what stands before it.
List<String> sortsOf(CaseDef c, BorderPlan plan, int at) {
  final out = <String>[];
  for (final e in plan.edges) {
    if (e.kind != BorderKind.wall) continue;
    final o = e.opening;
    final hole = o == null
        ? 'plain'
        : !o.isDoor
        ? 'window'
        : o.closed
        ? 'doorshut'
        : 'dooropen';
    if (e.cell == at && e.side == Side.south) {
      out.add('${c.setting}-${e.part!.name}-$hole');
    }
    if (e.part == WallPart.side && (e.cell == at || e.other == at)) {
      if (o != null) out.add('${c.setting}-side-$hole');
    }
  }
  // An object of the row below in front of it, drawn whole over it since
  // 2026-12-18 (owner, "Object in front wins"; APP-UX-062): one sort per
  // object kind.
  final x = c.cells[at];
  final rows = c.grids[x.grid].cellAt;
  if (x.row + 1 < rows.length) {
    final below = rows[x.row + 1][x.col];
    if (below >= 0 && c.cells[below].kind >= 0) {
      out.add('object-${c.kinds[c.cells[below].kind].name}');
    }
  }
  return out;
}

void main() {
  testWidgets('z-order audit of the heads', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_AUDIT'];
    if (dir == null) return;
    final most = int.tryParse(Platform.environment['RUBY_EACH'] ?? '') ?? 2;
    await tester.runAsync(Art.load);
    final seen = <String, int>{};
    final notes = StringBuffer();
    final packs = <(Mode, List<String>)>[
      for (final p in casePacks.values) (Mode.detective, p),
      (Mode.christmas, christmasPackCases),
      (Mode.cat, catPackCases),
    ];
    for (final (mode, pack) in packs) {
      for (final text in pack) {
        final c = parseCase(text);
        final plan = BorderPlan.of(c, 0);
        final want = <int>{};
        for (final at in c.solution!) {
          for (final s in sortsOf(c, plan, at)) {
            final n = seen[s] ?? 0;
            if (n >= most) continue;
            seen[s] = n + 1;
            want.add(at);
            notes.writeln(
              '$s ${c.id} r${c.cells[at].row + 1}'
              'c${c.cells[at].col + 1}',
            );
          }
        }
        if (want.isEmpty || c.grids.length != 1) continue;
        await _render(tester, c, mode, want, dir);
      }
    }
    File('$dir/notes.txt').writeAsStringSync(notes.toString());
    final counts =
        (seen.entries.toList()..sort((a, b) => a.key.compareTo(b.key)))
            .map((e) => '${e.key} ${e.value}')
            .join('\n');
    File('$dir/sorts.txt').writeAsStringSync(counts);
  });
}

Future<void> _render(
  WidgetTester tester,
  CaseDef c,
  Mode mode,
  Set<int> heads,
  String dir,
) async {
  final s = CaseSession(c);
  final sol = c.solution!;
  for (var i = 0; i < sol.length; i++) {
    s.place(i, sol[i]);
  }
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: RepaintBoundary(
            key: _boundary,
            child: SizedBox.fromSize(
              size: _box,
              child: CaseGrid(
                key: UniqueKey(),
                session: s,
                gridIndex: 0,
                mode: mode,
                onTapCell: (_) {},
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump(const Duration(seconds: 3));
  final g = GridGeometry(c.grids.first, _box);
  await tester.runAsync(() async {
    final b =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await b.toImage(pixelRatio: 2);
    for (final at in heads) {
      final x = c.cells[at];
      final r = g.rectOf(x.row, x.col);
      final crop = Rect.fromLTRB(
        r.left - r.width * 0.5,
        r.top - r.height * 0.2,
        r.right + r.width * 0.5,
        r.bottom + r.height,
      );
      final rec = ui.PictureRecorder();
      Canvas(rec).drawImageRect(
        image,
        Rect.fromLTRB(
          crop.left * 2,
          crop.top * 2,
          crop.right * 2,
          crop.bottom * 2,
        ),
        Rect.fromLTWH(0, 0, crop.width * 2, crop.height * 2),
        Paint()..filterQuality = FilterQuality.none,
      );
      final out = await rec.endRecording().toImage(
        (crop.width * 2).round(),
        (crop.height * 2).round(),
      );
      final png = await out.toByteData(format: ui.ImageByteFormat.png);
      File('$dir/${c.id}_r${x.row + 1}c${x.col + 1}.png')
          .writeAsBytesSync(png!.buffer.asUint8List());
    }
  });
}
