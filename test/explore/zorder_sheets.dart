// The pictures of the z-order requirements for the owner (2026-12-18,
// APP-UX-044 to APP-UX-076): the walls' question drawn three ways (a wall
// in front of a head covers its lowest quarter, all of it, or above that
// faintly; `wallCover`), the street lamp of book-detective-07-61, every
// mode's boards solved, a lesson, the door scenes' cases, a book picture
// (on paper) and moving things at three moments. Not a gate (no _test
// suffix). Run alone:
//   RUBY_SHEETS=<dir> flutter test test/explore/zorder_sheets.dart
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

final GlobalKey _boundary = GlobalKey();
const Size _box = Size(480, 480);

(Mode, CaseDef) _case(String id) {
  for (final (mode, texts) in <(Mode, List<String>)>[
    (Mode.detective, <String>[for (final p in casePacks.values) ...p]),
    (Mode.cat, catPackCases),
    (Mode.christmas, christmasPackCases),
  ]) {
    for (final t in texts) {
      if (t.startsWith('case $id\n')) return (mode, parseCase(t));
    }
  }
  throw StateError(id);
}

(Mode, CaseDef) _first(bool Function(CaseDef c) test) {
  for (final (mode, texts) in <(Mode, List<String>)>[
    (Mode.detective, <String>[for (final p in casePacks.values) ...p]),
    (Mode.cat, catPackCases),
    (Mode.christmas, christmasPackCases),
  ]) {
    for (final t in texts) {
      final c = parseCase(t);
      if (c.grids.length == 1 && test(c)) return (mode, c);
    }
  }
  throw StateError('none');
}

void main() {
  pick();
  testWidgets('z-order sheets', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_SHEETS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    Directory(dir).createSync(recursive: true);
    Future<void> shot(
      String name,
      Mode mode,
      CaseDef c, {
      bool paper = false,
      double? t,
      (int, int)? zoom,
    }) async {
      final s = CaseSession(c);
      for (var p = 0; p < c.people.length; p++) {
        s.place(p, c.solution![p]);
      }
      final g = GridGeometry(c.grids.first, _box);
      final r = zoom == null ? null : g.rectOf(zoom.$1, zoom.$2);
      await _save(
        tester,
        '$dir/$name.png',
        s,
        mode,
        paper: paper,
        t: t,
        crop: r == null
            ? null
            : Rect.fromLTRB(
                r.left - r.width,
                r.top - r.height * 0.6,
                r.right + r.width,
                r.bottom + r.height * 0.6,
              ),
      );
    }

    // The walls' question: two heads behind a front wall, three ways.
    for (final (id, row, col) in <(String, int, int)>[
      ('book-detective-07-62', 1, 0),
      ('easy-034', 4, 4),
    ]) {
      final (mode, c) = _case(id);
      for (final w in WallCover.values) {
        wallCover = w;
        await shot('walls_${id}_${w.name}', mode, c, zoom: (row, col));
      }
    }
    wallCover = WallCover.quarter;
    // The lamp and the clock, after; on paper (a book picture).
    final (dm, book) = _case('book-detective-07-61');
    await shot('lamp_after_book-detective-07-61', dm, book);
    await shot('lamp_zoom_book-detective-07-61', dm, book, zoom: (3, 2));
    await shot('clock_zoom_book-detective-07-61', dm, book, zoom: (4, 0));
    await shot('paper_book-detective-07-61', dm, book, paper: true);
    // Every mode's first case of a level, solved.
    for (final id in <String>[
      'easy-001',
      'cat-easy-001',
      'christmas-easy-001',
    ]) {
      final (mode, c) = _case(id);
      await shot('mode_$id', mode, c);
    }
    // A lesson, solved.
    final lesson = lessonCase(lessons[6], Mode.detective);
    await shot('lesson_7', Mode.detective, lesson);
    // Moving things at three moments: a station's cars, a seesaw, the water.
    for (final (name, test) in <(String, bool Function(CaseDef))>[
      ('train', (CaseDef c) => c.setting == 'train'),
      ('seesaw', (CaseDef c) => c.kinds.any((k) => k.name == 'seesaw')),
      ('float', (CaseDef c) => c.kinds.any((k) => k.name == 'swim ring')),
    ]) {
      final (mode, c) = _first(test);
      for (final t in <double>[0.4, 1.3, 2.2]) {
        await shot('moving_${name}_${c.id}_t$t', mode, c, t: t);
      }
    }
  });
}

/// The cases where the walls' question shows most (RUBY_PICK=n): of
/// the first n Detective cases, solved, the pixels a whole wall takes that
/// the quarter leaves, printed, the most first.
void pick() => testWidgets('z-order walls pick', (WidgetTester tester) async {
  final n = int.tryParse(Platform.environment['RUBY_PICK'] ?? '');
  if (n == null) return;
  await tester.runAsync(Art.load);
  final out = <(int, String)>[];
  final texts = <String>[for (final p in casePacks.values) ...p];
  for (final t in texts.take(n)) {
    final c = parseCase(t);
    if (c.grids.length != 1) continue;
    final s = CaseSession(c);
    for (var p = 0; p < c.people.length; p++) {
      s.place(p, c.solution![p]);
    }
    final shots = <ByteData>[];
    for (final w in <WallCover>[WallCover.quarter, WallCover.whole]) {
      wallCover = w;
      await _save(tester, null, s, Mode.detective, bytes: shots);
    }
    final a = shots[0], b = shots[1];
    var d = 0;
    var (sx, sy) = (0.0, 0.0);
    for (var i = 0; i < a.lengthInBytes; i += 4) {
      if (a.getUint32(i) == b.getUint32(i)) continue;
      d++;
      sx += (i ~/ 4) % (2 * _box.width.round());
      sy += (i ~/ 4) ~/ (2 * _box.width.round());
    }
    final g = GridGeometry(c.grids.first, _box);
    final at = d == 0 ? Offset.zero : Offset(sx / d / 2, sy / d / 2);
    var where = '';
    for (var r = 0; r < c.grids.first.rows; r++) {
      for (var k = 0; k < c.grids.first.cols; k++) {
        if (g.rectOf(r, k).contains(at)) where = '$r,$k';
      }
    }
    out.add((d, '${c.id}@$where'));
  }
  wallCover = WallCover.quarter;
  out.sort((x, y) => y.$1.compareTo(x.$1));
  debugPrint(out.take(12).join(' '));
});

Future<void> _save(
  WidgetTester tester,
  String? path,
  CaseSession s,
  Mode mode, {
  bool paper = false,
  double? t,
  Rect? crop,
  List<ByteData>? bytes,
}) async {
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
                onPaper: paper,
                life: t == null ? null : ValueNotifier<double>(t),
                onTapCell: (_) {},
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.runAsync(() async {
    final b =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    var image = await b.toImage(pixelRatio: 2);
    if (crop != null) {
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
      image = await rec.endRecording().toImage(
        (crop.width * 2).round(),
        (crop.height * 2).round(),
      );
    }
    if (bytes != null) bytes.add((await image.toByteData())!);
    if (path == null) return;
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    File(path).writeAsBytesSync(png!.buffer.asUint8List());
  });
}
