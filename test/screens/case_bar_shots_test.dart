// Pictures of the case bar of 2026-12-04 (owner): no title, six buttons at
// equal distances, the X button off and on (and mid-wobble), and the title
// shown under the bar (APP-UX-012, APP-GAM-017, APP-UX-022). Written only
// when RUBY_SHOTS names a folder; meant to be looked at.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_bar.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

Future<void> _save(WidgetTester tester, String dir, String name) async {
  await tester.runAsync(() async {
    final boundary =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$dir/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

/// Material's icon font, which a test does not load by itself: the X
/// button's stand-in is drawn with two of its icons. Found beside the
/// tester the SDK runs (`bin/cache/artifacts/material_fonts`).
Future<void> _loadMaterialIcons(WidgetTester tester) async {
  var at = File(Platform.resolvedExecutable).parent;
  while (at.parent.path != at.path &&
      !Directory('${at.path}/material_fonts').existsSync()) {
    at = at.parent;
  }
  final file = File('${at.path}/material_fonts/materialicons-regular.otf');
  if (!file.existsSync()) return;
  final bytes = file.readAsBytesSync();
  await tester.runAsync(() async {
    final loader = FontLoader('MaterialIcons')
      ..addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
    await loader.load();
  });
}

void main() {
  testWidgets('pictures of the case bar, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final root = Platform.environment['RUBY_SHOTS'];
    if (root == null) return;
    final dir = '$root/case_bar';
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    await _loadMaterialIcons(tester);
    tester.view.physicalSize = const Size(360, 780) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());

    var shown = 0;
    for (final (String name, Mode mode, String text)
        in <(String, Mode, String)>[
          ('detective', Mode.detective, casePacks['normal']![3]),
          ('cat', Mode.cat, catPacks['normal']![3]),
          ('christmas', Mode.christmas, christmasPacks['normal']![3]),
        ]) {
      Progress.setMode(mode);
      final c = parseCase(text);
      await tester.pumpWidget(
        RepaintBoundary(
          key: _boundary,
          child: MaterialApp(
            key: ValueKey<int>(shown++),
            debugShowCheckedModeBanner: false,
            theme: themeFor(),
            home: Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: TextButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            CaseScreen(pack: <String>[text], index: 0),
                      ),
                    ),
                    child: const Text('open'),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      // The title as the case opens, once the page has slid in.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump(const Duration(milliseconds: 600));
      await _save(tester, dir, '${name}_1_title_on_open');
      await tester.pump(titleToastFor);
      await tester.pumpAndSettle();
      await _save(tester, dir, '${name}_2_x_off');

      // X mode on, three crosses along a row, the last caught mid-wobble.
      await setXMode(tester, on: true);
      final free = <int>[
        for (final x in c.cells)
          if (c.canOccupy(x.index) && !c.solution!.contains(x.index)) x.index,
      ];
      for (final cell in free.take(2)) {
        await tapSquare(tester, c, cell);
        await tester.pumpAndSettle();
      }
      await _save(tester, dir, '${name}_3_x_on');
      await tapSquare(tester, c, free[2]);
      await tester.pump(XModeButton.wobbleFor ~/ 8);
      await _save(tester, dir, '${name}_4_x_wobble');
      await tester.pumpAndSettle();

      // A tap on the bar's top: the title again.
      final top = tester.getRect(
        find.byKey(const ValueKey<String>('case-bar-top')),
      );
      await tester.tapAt(Offset(top.center.dx, top.top + 4));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await _save(tester, dir, '${name}_5_title_on_tap');
      await tester.pump(titleToastFor);
      await tester.pumpAndSettle();
    }
    expect(tester.takeException(), isNull);
  });
}
