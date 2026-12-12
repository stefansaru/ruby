// The case of the owner's screenshots of 2026-12-12 22:18
// (input/behind_2.png, behind_3.png: Easy, book-detective-02-15, the beach
// café): its board with Cora behind the till counter and without her. Set
// RUBY_SHOTS to a folder to have the pictures saved there; without it the
// test only draws them.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart' show Mode;
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

const String _case = '''
case book-detective-02-15
setting beach
area A Sea
area B Dunes
area C Pier
area D Cafe
kind e sit raft
kind y block dune
kind 1 block barrel
kind n behind till counter
grid Beach 5 5
By. B.. B.. D.. D..
B.. By. D.. D.. D..
Ae1 A.. A.. Dn2 Dn2
Ae1 A.. A.. C1. D..
A.. A.. C.. C.. C..
open Beach 1 5 E window
open Beach 2 5 E window
open Beach 4 5 E window
person A Adam m
person B Bea f
person C Cora f
person D Dan m
silent V Viola f
clue A is in D
clue B is in B
clue B is col 3
clue C is col 5
clue C is on n
clue D is corner
solution A=1:2:4 B=1:1:3 C=1:3:5 D=1:5:1 V=1:4:2
''';

void main() {
  testWidgets('the beach café of input/behind_2.png draws with Cora behind '
      'the till counter and without her', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final shots = Platform.environment['RUBY_SHOTS'];
    final c = parseCase(_case);
    final cora = c.cells.firstWhere((Cell x) => x.row == 2 && x.col == 4);
    for (final behind in <bool>[false, true]) {
      final s = CaseSession(c);
      if (behind) {
        expect(
          s.place(c.people.indexWhere((p) => p.id == 'C'), cora.index),
          true,
        );
      }
      final key = GlobalKey();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Align(
              alignment: Alignment.topLeft,
              child: RepaintBoundary(
                key: key,
                child: SizedBox(
                  width: 400,
                  height: 400,
                  child: CaseGrid(
                    session: s,
                    gridIndex: 0,
                    mode: Mode.detective,
                    onTapCell: (_) {},
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(seconds: 3));
      expect(tester.takeException(), isNull);
      if (shots == null) continue;
      await tester.runAsync(() async {
        final b =
            key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final image = await b.toImage(pixelRatio: 3);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        Directory(shots).createSync(recursive: true);
        File('$shots/beach_cafe_${behind ? 'cora_behind' : 'empty'}.png')
            .writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }
  });
}
