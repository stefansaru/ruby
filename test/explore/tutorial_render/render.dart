// Throwaway render harness for the tutorial reading audit (2026-12-03):
// every step of every lesson, in every story, in one language, drawn at
// phone size to PNG, with an index of what each picture shows. Skipped
// unless RUBY_TUTORIAL_RENDER names the output folder:
//
//   RUBY_TUTORIAL_RENDER=output/tutorial_audit/renders \
//       flutter test test/explore/tutorial_render --concurrency=8
//
// Writes <root>/<lang>/<mode>/lessonNN_stepMM.png (the step as it opens),
// lessonNN_stepMM_after.png (after the move a "Your move" step waits for),
// lessonNN_end.png (the page when the walkthrough is over, if not already
// drawn), lesson01_closed.png (the X tapped on step 3: Resume tutorial),
// and <root>/<lang>/index.txt.
//
// Size: 1080 x 2340 pixels; RUBY_TUTORIAL_DPR sets the device pixel ratio
// (3 by default: 360 x 780 logical, the size lesson_screen_test checks).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/lessons.dart';
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/walkthrough.dart';

import '../../support/fonts.dart';
import '../../support/languages.dart';
import '../../support/lesson_play.dart';
import '../../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

/// Roboto and the Material icons from the Flutter SDK, so that any piece
/// of Material left on the screen is drawn as on a phone.
Future<void> _loadSdkFonts(WidgetTester tester) async {
  final root =
      Platform.environment['FLUTTER_ROOT'] ??
      'C:/Users/stefa/flutter/flutter_windows_3.41.4-stable/flutter';
  final dir = '$root/bin/cache/artifacts/material_fonts';
  for (final (family, files) in <(String, List<String>)>[
    (
      'Roboto',
      <String>['roboto-regular.ttf', 'roboto-medium.ttf', 'roboto-bold.ttf'],
    ),
    ('MaterialIcons', <String>['materialicons-regular.otf']),
  ]) {
    final loader = FontLoader(family);
    for (final f in files) {
      final file = File('$dir/$f');
      if (!file.existsSync()) continue;
      loader.addFont(
        Future<ByteData>.value(file.readAsBytesSync().buffer.asByteData()),
      );
    }
    _trace('loading $family');
    await tester.runAsync(loader.load);
  }
}

void _trace(String what) {
  if (Platform.environment['RUBY_TUTORIAL_TRACE'] != null) {
    stdout.writeln('TRACE $what');
  }
}

String _two(int n) => '$n'.padLeft(2, '0');

/// The words a text draws bold: `**x**` and the glossary links.
List<String> _boldWords(String text) => <String>[
  for (final m in RegExp(r'\*\*(.+?)\*\*').allMatches(text)) m.group(1)!,
  for (final m in RegExp(r'\[\[[^|\]]+\|([^\]]+)\]\]').allMatches(text))
    m.group(1)!,
];

void renderLanguage(Language language) {
  final root = Platform.environment['RUBY_TUTORIAL_RENDER'];
  final index = <String>[];

  tearDown(dropTestWordings);

  for (final mode in Mode.values) {
    testWidgets('tutorial renders, ${language.code}, ${mode.name}, when '
        'RUBY_TUTORIAL_RENDER is set', (WidgetTester tester) async {
      if (root == null) return;
      final dpr =
          double.tryParse(Platform.environment['RUBY_TUTORIAL_DPR'] ?? '') ?? 3;
      final dir = '$root/${language.code}/${mode.name}';
      _trace('start');
      await tester.runAsync(Art.load);
      _trace('art');
      await loadGameFonts(tester);
      _trace('game fonts');
      if (Platform.environment['RUBY_TUTORIAL_SDK_FONTS'] != null) {
        await _loadSdkFonts(tester);
      }
      _trace('fonts');
      tester.view.physicalSize = const Size(1080, 2340);
      tester.view.devicePixelRatio = dpr;
      addTearDown(tester.view.reset);
      Progress.init(MemoryStore());
      speak(language);
      Progress.language.value = language;
      Progress.setMode(mode);
      final watch = Stopwatch()..start();
      var pictures = 0;
      final failures = <String>[];

      void note(String line) => index.add(line);

      Future<void> save(String name) async {
        await tester.runAsync(() async {
          final boundary =
              _boundary.currentContext!.findRenderObject()!
                  as RenderRepaintBoundary;
          final image = await boundary.toImage(pixelRatio: dpr);
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          File('$dir/$name.png')
            ..createSync(recursive: true)
            ..writeAsBytesSync(bytes!.buffer.asUint8List());
          image.dispose();
        });
        pictures++;
        _trace('saved $name');
      }

      String exceptions() {
        final seen = <String>[];
        for (
          Object? e = tester.takeException();
          e != null;
          e = tester.takeException()
        ) {
          seen.add('$e'.split('\n').first);
        }
        return seen.isEmpty ? '' : '  EXCEPTION: ${seen.join(' | ')}\n';
      }

      String describeSpot(CaseDef c, LessonStep step) {
        final parts = <String>[];
        final spot = step.spot;
        if (spot != null) {
          final cells = spotSquares(c, spot);
          parts.add(
            '${spot.kind.name}'
            '${spot.name.isEmpty ? '' : ' "${spot.name}"'}'
            '${spot.squares.isEmpty ? '' : ' ${spot.squares.join(',')}'}'
            '${cells == null || cells.isEmpty || cells.length > 6 ? '' : ' = ${cells.map((int x) => words.square(c, x)).join('; ')}'}',
          );
        }
        String who(String letter) {
          if (letter == 'V') {
            return c.people.firstWhere((Person p) => p.isSilent).name;
          }
          final suspects = <Person>[
            for (final p in c.people)
              if (!p.isSilent) p,
          ];
          final i = letter.codeUnitAt(0) - 'A'.codeUnitAt(0);
          return i >= 0 && i < suspects.length ? suspects[i].name : letter;
        }

        switch (step.act) {
          case Act.next:
            break;
          case Act.place:
            parts.add(
              'waits: place ${step.person} (${who(step.person)}) on '
              '${step.square} = ${words.square(c, lessonSquare(c, step.square))}'
              '${step.wrong ? ' [wrong on purpose]' : ''}',
            );
          case Act.lift:
            parts.add('waits: lift ${step.person} (${who(step.person)})');
          case Act.select:
            parts.add(
              'waits: select card ${step.person} (${who(step.person)})',
            );
          case Act.more:
            parts.add(
              'waits: "+" on card ${step.person} (${who(step.person)})',
            );
          case Act.hint:
            parts.add('waits: the lamp (hint)');
          case Act.hintNext:
            parts.add('waits: the lamp again (next step of the hint)');
          case Act.restart:
            parts.add('waits: start again');
        }
        return parts.isEmpty ? 'nothing' : parts.join('; ');
      }

      String buttons() {
        final w = walkthroughOf(tester);
        final out = <String>[];
        if (w != null) {
          out.add('Previous${w.onPrevious == null ? ' (off)' : ''}');
          final label = w.onNext == null
              ? words.walkYourMove
              : (w.last ? words.walkDone : words.walkNext);
          out.add('"$label"${w.onNext == null ? ' (off)' : ''}');
          out.add('X');
        }
        final reopen = find.byKey(const ValueKey<String>('walkthrough-reopen'));
        if (reopen.evaluate().isNotEmpty) {
          out.add('bottom button "${closedLabel(tester)}"');
        }
        if (find
            .byKey(const ValueKey<String>('solved-next'))
            .evaluate()
            .isNotEmpty) {
          out.add('solved card "Next lesson"');
        }
        return out.isEmpty ? 'none' : out.join(', ');
      }

      String stripState() {
        final strip = find.byType(WalkthroughStrip);
        if (strip.evaluate().isEmpty) return '';
        final w = tester.widget<WalkthroughStrip>(strip);
        final scroll = find.descendant(
          of: strip,
          matching: find.byType(Scrollable),
        );
        var extra = 0.0;
        if (scroll.evaluate().isNotEmpty) {
          extra = tester
              .state<ScrollableState>(scroll.first)
              .position
              .maxScrollExtent;
        }
        final size = tester.getSize(strip);
        return '  strip: ${size.height.toStringAsFixed(0)} px high'
            '${w.compact ? ', compact (86%)' : ''}'
            '${extra > 0 ? ', TEXT SCROLLS by ${extra.toStringAsFixed(0)} px' : ''}\n';
      }

      /// The move a waiting step asks for, at the lit place, as a player
      /// would make it. Logs instead of failing when it is not lit.
      Future<void> act(CaseDef c, LessonStep step, String name) async {
        final w = walkthroughOf(tester)!;
        final origin = tester.getTopLeft(find.byType(WalkthroughOverlay));
        Future<void> tapLit(Offset at) async {
          if (!w.holes.any((Rect h) => h.inflate(4).contains(at - origin))) {
            failures.add('$name: the move is not inside what is lit');
          }
          await tester.tapAt(at);
        }

        switch (step.act) {
          case Act.next:
            await tester.tap(
              find.byKey(const ValueKey<String>('walkthrough-next')),
            );
          case Act.place:
            await tapLit(squareCentre(tester, c, lessonSquare(c, step.square)));
          case Act.hint:
          case Act.hintNext:
            await tapLit(tester.getCenter(find.byTooltip(words.hintButton)));
          case Act.lift:
          case Act.select:
          case Act.more:
          case Act.restart:
            if (w.holes.length != 1) {
              failures.add('$name: ${w.holes.length} holes for a single tap');
            }
            await tester.tapAt(origin + w.holes.first.center);
        }
        await tester.pumpAndSettle();
      }

      Future<void> open(List<Lesson> shown, int i) async {
        await tester.pumpWidget(
          RepaintBoundary(
            key: _boundary,
            child: MaterialApp(
              key: ValueKey<String>('${language.code}-${mode.name}-$i'),
              debugShowCheckedModeBanner: false,
              theme: themeFor(),
              locale: Locale(language.languageCode, language.countryCode),
              supportedLocales: <Locale>[
                for (final l in Language.values)
                  Locale(l.languageCode, l.countryCode),
              ],
              localizationsDelegates: GlobalMaterialLocalizations.delegates,
              home: CaseScreen.lesson(
                key: ValueKey<String>('${mode.name}-$i'),
                lessons: shown,
                index: i,
              ),
            ),
          ),
        );
        _trace('pumped $i');
        await tester.pumpAndSettle();
        _trace('settled $i');
      }

      note('');
      note('=' * 72);
      note('${language.code} / ${mode.name}');
      note('=' * 72);
      final shown = lessonsFor(mode);
      for (var i = 0; i < shown.length; i++) {
        final lesson = shown[i];
        final number = lessons.indexOf(lesson) + 1;
        // RUBY_TUTORIAL_ONLY=1,2 draws those lessons only (a trial run).
        final only = Platform.environment['RUBY_TUTORIAL_ONLY'];
        if (only != null && !only.split(',').contains('$number')) continue;
        final c = lessonCase(lesson, mode);
        final tag = 'lesson${_two(number)}';
        note('');
        note(
          '--- lesson $number: ${words.caseTitle(c.id, c.title)} '
          '(${lesson.walk.length} steps, ${lesson.tips.length} tips)',
        );
        try {
          await open(shown, i);
          var guard = 0;
          var lastWasAfter = false;
          while (guard++ < 80) {
            final w = walkthroughOf(tester);
            final step = lessonStepOf(tester);
            if (w == null || step == null) break;
            final n = int.parse(w.count.split('/').first.trim());
            final name = '${tag}_step${_two(n)}';
            await save(name);
            final bold = _boldWords(w.text);
            note('${mode.name}/$name.png  [${w.count}]');
            note('  title: ${w.title}');
            note('  text: ${w.text.replaceAll('\n', ' / ')}');
            if (bold.isNotEmpty) {
              note('  bold/link words: ${bold.join(', ')}');
            }
            note(
              '  lights: ${describeSpot(c, step)}; ${w.holes.length} lit place(s)',
            );
            note('  buttons: ${buttons()}');
            final s = stripState();
            if (s.isNotEmpty) index.add(s.trimRight());
            final e = exceptions();
            if (e.isNotEmpty) {
              index.add(e.trimRight());
              failures.add('$name: $e');
            }
            await act(c, step, name);
            lastWasAfter = false;
            if (step.act != Act.next) {
              await save('${name}_after');
              lastWasAfter = true;
              final next = walkthroughOf(tester);
              note('${mode.name}/${name}_after.png  (after the move)');
              note(
                next == null
                    ? '  walkthrough over; '
                          '${find.byKey(const ValueKey<String>('solved-next')).evaluate().isNotEmpty ? 'solved card shown' : 'no solved card'}'
                    : '  next step: [${next.count}] ${next.title}',
              );
              note('  buttons: ${buttons()}');
              final e2 = exceptions();
              if (e2.isNotEmpty) {
                index.add(e2.trimRight());
                failures.add('${name}_after: $e2');
              }
            }
          }
          if (!lastWasAfter) {
            await save('${tag}_end');
            note('${mode.name}/${tag}_end.png  (walkthrough over)');
            note('  buttons: ${buttons()}');
          }
          if (lesson.tips.isNotEmpty) {
            note(
              '  tips in the solved card: '
              '${lesson.tips.map((LessonStep t) => lessonText(t.title, c, mode)).join(' | ')}',
            );
          }
          final e = exceptions();
          if (e.isNotEmpty) {
            index.add(e.trimRight());
            failures.add('$tag end: $e');
          }
        } on Object catch (error) {
          failures.add('$tag: FAILED $error'.split('\n').first);
          note('  FAILED: ${'$error'.split('\n').first}');
          exceptions();
        }
      }

      // The X on lesson 1's third step, and the button that brings it back.
      try {
        // A fresh store: lesson 1 is solved by now and would show no steps.
        // `Progress.init` sets the wording back to English: switch it as
        // the app does (`Progress.setLanguage`), then as the harness does.
        Progress.init(MemoryStore());
        Progress.setLanguage(language);
        speak(language);
        Progress.language.value = language;
        Progress.setMode(mode);
        await open(shown, 0);
        for (var k = 0; k < 2; k++) {
          final w = walkthroughOf(tester);
          if (w == null || w.onNext == null) break;
          await tester.tap(
            find.byKey(const ValueKey<String>('walkthrough-next')),
          );
          await tester.pumpAndSettle();
        }
        await tester.tap(
          find.byKey(const ValueKey<String>('walkthrough-close')),
        );
        await tester.pumpAndSettle();
        await save('lesson01_closed');
        note('');
        note('${mode.name}/lesson01_closed.png  (X tapped on step 3)');
        note('  buttons: ${buttons()}');
      } on Object catch (error) {
        failures.add('closed: FAILED $error'.split('\n').first);
      }
      exceptions();

      note('');
      note(
        '${mode.name}: $pictures pictures, '
        '${failures.length} problems, ${watch.elapsed.inSeconds} s',
      );
      for (final f in failures) {
        note('  PROBLEM: $f');
      }
      final file = File('$root/${language.code}/index.txt')
        ..createSync(recursive: true);
      file.writeAsStringSync(
        mode == Mode.values.first
            ? '${index.join('\n')}\n'
            : '${file.readAsStringSync()}${index.join('\n')}\n',
      );
      index.clear();
      stdout.writeln(
        'RENDER ${language.code} ${mode.name}: $pictures pictures, '
        '${failures.length} problems, ${watch.elapsed.inSeconds} s',
      );
      Art.loaded.value = null;
    });
  }
}

/// The label of the button that reopens the walkthrough.
String closedLabel(WidgetTester tester) {
  final reopen = find.byKey(const ValueKey<String>('walkthrough-reopen'));
  final texts = find.descendant(of: reopen, matching: find.byType(Text));
  return texts.evaluate().isEmpty
      ? '?'
      : tester.widget<Text>(texts.first).data ?? '?';
}
