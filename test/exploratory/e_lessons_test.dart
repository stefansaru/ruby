// Exploratory campaign E (2026-12-08): every lesson of the Tutorial tab,
// opened from the main page through a door, played step by step to its end
// as a player would, with a picture of every step and the words of every
// step written down. Runs only when RUBY_EXPLORE is set:
//
//   $env:RUBY_EXPLORE=1; flutter test test/exploratory/e_lessons_test.dart
//
// Output: output/explore_campaign/E/lessons/<run>/ (ignored by git),
// or the folder in RUBY_E_OUT.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

import '../support/doors.dart';
import '../support/fonts.dart';
import '../support/languages.dart';
import '../support/lesson_play.dart';

final GlobalKey _boundary = GlobalKey();

String outRoot() =>
    Platform.environment['RUBY_E_OUT'] ?? 'output/explore_campaign/E';

class Run {
  const Run(this.language, this.mode, this.size, {this.only});
  final Language language;
  final Mode mode;
  final Size size;

  /// Lesson ids to play; null for all.
  final Set<String>? only;

  String get name =>
      '${language.code}_${mode.name}_${size.width.toInt()}x${size.height.toInt()}';
}

const _phone = Size(412, 915);
const _small = Size(360, 780);
const _land = Size(915, 412);

final runs = <Run>[
  const Run(Language.enGb, Mode.detective, _phone),
  const Run(Language.ro, Mode.cat, _phone),
  const Run(Language.de, Mode.christmas, _phone),
  // Lesson 9 is not told at Christmas: German plays it with the cats.
  const Run(Language.de, Mode.cat, _phone, only: <String>{'lesson-09'}),
  const Run(Language.enGb, Mode.christmas, _small),
  const Run(
    Language.ro,
    Mode.detective,
    _small,
    only: <String>{'lesson-01', 'lesson-02', 'lesson-08', 'lesson-13'},
  ),
  const Run(
    Language.de,
    Mode.detective,
    _land,
    only: <String>{'lesson-01', 'lesson-02', 'lesson-05', 'lesson-10'},
  ),
  const Run(
    Language.enGb,
    Mode.cat,
    _land,
    only: <String>{'lesson-01', 'lesson-02', 'lesson-14'},
  ),
];

void main() {
  tearDown(dropTestWordings);
  final explore = Platform.environment['RUBY_EXPLORE'];
  final pick = Platform.environment['RUBY_E_RUN'];
  for (final run in runs) {
    if (pick != null && !run.name.contains(pick)) continue;
    testWidgets('E lessons ${run.name}, when RUBY_EXPLORE is set', (
      WidgetTester tester,
    ) async {
      if (explore == null) return;
      await _play(tester, run);
    }, timeout: const Timeout(Duration(minutes: 30)));
  }
}

Future<void> _play(WidgetTester tester, Run run) async {
  final dir = '${outRoot()}/lessons/${run.name}';
  final log = StringBuffer()..writeln('# lessons ${run.name}');
  var n = 0;
  PackageInfo.setMockInitialValues(
    appName: 'ruby',
    packageName: 'solutions.jini.ruby',
    version: '0.1.0',
    buildNumber: '1',
    buildSignature: '',
  );
  await tester.runAsync(Art.load);
  await loadGameFonts(tester);
  tester.view.physicalSize = run.size * 2;
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  Progress.init(MemoryStore());
  speak(run.language);
  Progress.language.value = run.language;

  Future<void> settle() async {
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();
  }

  Future<void> save(String step) async {
    n++;
    final name = '${n.toString().padLeft(3, '0')}_$step';
    await tester.runAsync(() async {
      final boundary =
          _boundary.currentContext!.findRenderObject()!
              as RenderRepaintBoundary;
      final image = await boundary.toImage();
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      File('$dir/$name.png')
        ..createSync(recursive: true)
        ..writeAsBytesSync(bytes!.buffer.asUint8List());
    });
    log.writeln('### $name');
  }

  void words0(String head) {
    final lines = <String>[];
    for (final w in tester.widgetList<RichText>(find.byType(RichText))) {
      final s = w.text.toPlainText().trim();
      if (s.isEmpty) continue;
      lines.add(s.replaceAll('\n', ' / '));
    }
    log.writeln('#### $head: ${lines.join(' | ')}');
  }

  await tester.pumpWidget(
    RepaintBoundary(key: _boundary, child: const DetectiveSudokuApp()),
  );
  await settle();
  await openDoor(tester, run.mode);
  await settle();
  final tab = find.descendant(
    of: find.byType(TabBar),
    matching: find.text(words.lessonsLabel),
  );
  await tester.tap(tab.first);
  await settle();
  await save('tutorial_tab');
  words0('tutorial tab');

  final shown = lessonsFor(run.mode);
  for (var i = 0; i < shown.length; i++) {
    final id = readHeader(shown[i].text).id;
    if (run.only != null && !run.only!.contains(id)) continue;
    final row = find.byKey(ValueKey<String>(id));
    await tester.scrollUntilVisible(
      row,
      120,
      scrollable: find
          .descendant(
            of: find.byType(TabBarView),
            matching: find.byWidgetPredicate(
              (Widget w) =>
                  w is Scrollable && w.axisDirection == AxisDirection.down,
            ),
          )
          .first,
    );
    await settle();
    await tester.tap(row);
    await settle();
    log.writeln('## $id');
    var guard = 0;
    while (true) {
      final w = walkthroughOf(tester);
      if (w == null) break;
      log.writeln('- [${w.count}] ${w.title} :: ${w.text}');
      await save('${id.substring(7)}_s${w.count.split('/').first.trim()}');
      if (!await doLessonStep(tester)) break;
      if (++guard > 60) break;
    }
    await settle();
    await save('${id.substring(7)}_end');
    words0('end of $id');
    // A solved card scrolled through its tips, then back to the list.
    final back = find.byType(BackButton);
    final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
    nav.pop();
    await settle();
    if (back.evaluate().isNotEmpty) {}
  }
  await save('tutorial_tab_after');
  words0('tutorial tab after');
  File('$dir/log.md')
    ..createSync(recursive: true)
    ..writeAsStringSync(log.toString());
  expect(tester.takeException(), isNull);
}
