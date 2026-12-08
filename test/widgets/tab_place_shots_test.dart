// Pictures of where the area names are written (owner, 2026-12-07,
// problems 124 and 125; APP-UX-008): the two screenshots rebuilt by hand
// and pack cases that had a turned or a cut name, in Romanian and English,
// written only when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/p124/after flutter test test/widgets/tab_place_shots_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/fonts.dart';
import 'tab_fixtures.dart';

final GlobalKey _boundary = GlobalKey();

/// Pack cases that had a turned or cut name in Romanian before 2026-12-07:
/// the first two of one grid and the first of two grids in each mode.
const List<String> _picked = <String>[
  'tutorial-001',
  'tutorial-006',
  'hard-052',
  'cat-tutorial-005',
  'cat-tutorial-008',
  'cat-hard-052',
  'christmas-tutorial-001',
  'christmas-tutorial-005',
  'christmas-hard-052',
  'huge-001',
  // 2026-12-08 ("prefer empty squares"): the owner's input/5 (a 6 by 6 park
  // of Cats, "Loc de joacă" squeezed into one square), two of 9 by 9.
  'cat-normal-003',
  'expert-035',
  'cat-expert-036',
];

void main() {
  testWidgets('pictures of the area names, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    Progress.init(MemoryStore());

    final texts = <String, (String, Mode)>{
      'p124': (problem124, Mode.cat),
      'p125': (problem125, Mode.cat),
    };
    for (final mode in Mode.values) {
      for (final pack in packsFor(mode).values) {
        for (final text in pack) {
          final id = parseCase(text).id;
          if (_picked.contains(id)) texts[id] = (text, mode);
        }
      }
    }

    // RUBY_SHOTS_LANGS: language names, comma-separated (since 2026-12-08;
    // ro and en-GB when not set).
    final langs = Platform.environment['RUBY_SHOTS_LANGS'];
    final languages = langs == null
        ? <Language>[Language.ro, Language.enGb]
        : <Language>[
            for (final n in langs.split(','))
              Language.values.firstWhere((Language l) => l.name == n),
          ];
    for (final language in languages) {
      setLanguage(language);
      for (final MapEntry(key: id, value: (text, mode)) in texts.entries) {
        final c = parseCase(text);
        Progress.setMode(mode);
        final session = CaseSession(c);
        tester.view.physicalSize = const Size(411, 460) * 2;
        tester.view.devicePixelRatio = 2;
        await tester.pumpWidget(const SizedBox());
        await tester.pumpWidget(
          RepaintBoundary(
            key: _boundary,
            child: MaterialApp(
              key: UniqueKey(),
              debugShowCheckedModeBanner: false,
              theme: themeFor(),
              home: Scaffold(
                body: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      for (var g = 0; g < c.grids.length; g++)
                        Expanded(
                          child: CaseGrid(
                            session: session,
                            gridIndex: g,
                            onTapCell: (_) {},
                            mode: mode,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.runAsync(() async {
          final boundary =
              _boundary.currentContext!.findRenderObject()!
                  as RenderRepaintBoundary;
          final image = await boundary.toImage(pixelRatio: 2);
          final bytes = await image.toByteData(
            format: ui.ImageByteFormat.png,
          );
          File('$dir/${language.name}_$id.png')
            ..createSync(recursive: true)
            ..writeAsBytesSync(bytes!.buffer.asUint8List());
        });
      }
    }
    setLanguage(Language.enGb);
    Progress.setMode(Mode.detective);
  });
}
