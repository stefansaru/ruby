// Every L kind in the four corners of a room (owner, 2026-12-14,
// input/corner_sofa_flipped.png and input/kitchen_L_offset.png: backs on
// the outside of the L, against the walls; each drawing covering its
// squares), written only when RUBY_SHOTS names a folder:
// <folder>/ell_<kind>_<RUBY_SHOTS_TAG>.png.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/main.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

final GlobalKey _boundary = GlobalKey();

/// The L kinds, each with a place it stands in, its area and whether people
/// sit on it.
const List<(String, String, String, bool)> ellKinds =
    <(String, String, String, bool)>[
      ('corner sofa', 'home', 'Living Room', true),
      ('corner bench', 'park', 'Lawn', true),
      ('corner desk', 'school', 'Classroom', false),
      ('kitchen corner counter', 'home', 'Kitchen', false),
      ('corner cafe counter', 'beach', 'Cafe', false),
      ('hedge', 'home', 'Garden', false),
      ('flower bed', 'home', 'Garden', false),
      ('reeds', 'park', 'Pond', false),
      ('fence', 'farm', 'Field', false),
    ];

/// A room of four by four with the L [kind] in each corner, its back to
/// the walls.
String ellRoom(String kind, String setting, String area, bool sit) =>
    '''
case test-ell
setting $setting
area A $area
kind n ${sit ? 'sit' : 'block'} $kind
grid Room 4 4
An1 An1 An2 An2
An1 A.. A.. An2
An3 A.. A.. An4
An3 An3 An4 An4
person A Adam m
silent V Viola f
clue A is in A
solution A=1:2:2 V=1:3:3
''';

void main() {
  testWidgets('every L kind in the four corners, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    final tag = Platform.environment['RUBY_SHOTS_TAG'] ?? 'now';
    await tester.runAsync(Art.load);
    tester.view.physicalSize = const Size(1600, 1600);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());
    var shot = 0;
    for (final (kind, setting, area, sit) in ellKinds) {
      final CaseDef c;
      try {
        c = parseCase(ellRoom(kind, setting, area, sit));
      } on Object catch (e) {
        // ignore: avoid_print
        print('$kind: $e');
        continue;
      }
      final s = CaseSession(c);
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey<int>(shot++),
          theme: themeFor(),
          home: Scaffold(
            body: Center(
              child: RepaintBoundary(
                key: _boundary,
                child: ColoredBox(
                  color: const Color(0xFFF3E9D2),
                  child: SizedBox(
                    width: 344,
                    height: 344,
                    child: Center(
                      child: CaseGrid(
                        session: s,
                        gridIndex: 0,
                        onTapCell: (_) {},
                        mode: Mode.detective,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.runAsync(() async {
        final boundary =
            _boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$dir/ell_${kind.replaceAll(' ', '_')}_$tag.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }
  });
}
