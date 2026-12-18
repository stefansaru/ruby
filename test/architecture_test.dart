// The layer rules, checked on the source files themselves (GEN-023).
// Each layer has a list of what it MAY import; anything else fails.
//
//   lib/engine/   pure Dart, stands alone: imports only its own files
//                 (lib/engine/lang/ holds one folder per language)
//   lib/gen/      dart:math, the engine, the data, its own files
//   lib/data/     imports only its own files
//   lib/lessons/  the tutorial lessons: the engine, the data, its own files
//   lib/services/ never a screen or a widget, and of Flutter only
//                 foundation and services: a service draws nothing; one
//                 file, random_case.dart, is the app's only door to the
//                 generator
//   lib/widgets/  never a screen or a service, and never names one
//                 (Progress, Sounds, RandomCases): a widget is told what
//                 to draw and reports what was done
//   lib/theme/    Flutter only: never the engine, a screen, a widget or a
//                 service
//   lib/screens/  never the generator, by import or by name
//   tool/         dart:io and the package; the only place that reads
//                 arguments and files
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

List<File> dartFiles(String dir) =>
    Directory(dir)
        .listSync(recursive: true)
        .whereType<File>()
        .where((File f) => f.path.endsWith('.dart'))
        .toList();

List<String> imports(File f) => <String>[
  for (final line in f.readAsLinesSync())
    if (line.startsWith('import ') || line.startsWith('export '))
      line.split(RegExp('[\'"]'))[1],
];

String name(File f) => f.path.replaceAll(r'\', '/');

/// A file in the same folder: no scheme and no path.
bool sibling(String i) => !i.contains(':') && !i.contains('/');

/// True when [f] importing [i] stays inside [folder] (a relative import,
/// followed through its `../`): the engine has a folder per language
/// (lib/engine/lang/) and those files import each other and the engine.
bool within(String folder, File f, String i) {
  if (i.contains(':')) return false;
  final parts = name(f).split('/')..removeLast();
  for (final step in i.split('/')) {
    if (step == '..') {
      if (parts.isEmpty) return false;
      parts.removeLast();
    } else if (step != '.') {
      parts.add(step);
    }
  }
  return parts.join('/').startsWith('$folder/');
}

/// An import that reaches the generator, however it is spelled.
bool reachesGen(String i) =>
    RegExp('(^|/)gen/').hasMatch(i) || i.startsWith('package:ruby/gen');

const String door = 'lib/services/random_case.dart';

void main() {
  test('the folders this test guards exist and are not empty', () {
    for (final dir in <String>[
      'lib/engine',
      'lib/gen',
      'lib/data',
      'lib/lessons',
      'lib/services',
      'lib/screens',
      'lib/widgets',
      'lib/theme',
      'lib/engine/lang',
      'tool',
    ]) {
      expect(dartFiles(dir), isNotEmpty, reason: dir);
    }
  });

  test('GEN-023 the engine imports nothing but itself', () {
    for (final f in dartFiles('lib/engine')) {
      for (final i in imports(f)) {
        expect(
          within('lib/engine', f, i),
          isTrue,
          reason: '${name(f)} imports $i',
        );
      }
    }
  });

  test('GEN-023 the generator imports only dart:math, engine and data', () {
    for (final f in dartFiles('lib/gen')) {
      for (final i in imports(f)) {
        // dart:convert since 2026-12-09: the JSON of the book codes
        // (lib/gen/book_codes.dart); it reads no file.
        final allowed =
            i == 'dart:math' ||
            i == 'dart:convert' ||
            sibling(i) ||
            i.startsWith('../engine/') ||
            i.startsWith('../data/');
        expect(allowed, isTrue, reason: '${name(f)} imports $i');
      }
    }
  });

  test('GEN-023 data files import only data files', () {
    for (final f in dartFiles('lib/data')) {
      for (final i in imports(f)) {
        // lib/data/books is data too: the books find their cases in the
        // packs by the index (GEN-085, 2026-12-11; from 2026-12-09 the
        // index sorted a book case into its level by the frozen books).
        expect(
          sibling(i) ||
              (name(f).startsWith('lib/data/books/') && i == '../cases.dart'),
          isTrue,
          reason: '${name(f)} imports $i',
        );
      }
    }
  });

  test('GEN-023 the lessons import only engine, data and their own files', () {
    for (final f in dartFiles('lib/lessons')) {
      for (final i in imports(f)) {
        final allowed =
            sibling(i) ||
            i.startsWith('../engine/') ||
            i.startsWith('../data/');
        expect(allowed, isTrue, reason: '${name(f)} imports $i');
      }
    }
  });

  test('GEN-023 only one service of the app reaches the generator', () {
    final app = dartFiles('lib')
        .where((File f) => !name(f).startsWith('lib/gen/') && name(f) != door)
        .toList();
    expect(app, isNotEmpty);
    for (final f in app) {
      for (final i in imports(f)) {
        expect(reachesGen(i), isFalse, reason: '${name(f)} imports $i');
      }
    }
    final doorFile = File(door);
    expect(imports(doorFile).where(reachesGen), isNotEmpty);
    // The door hands out case text, not the generator: it re-exports nothing.
    expect(
      doorFile.readAsLinesSync().where((String l) => l.startsWith('export ')),
      isEmpty,
    );
  });

  test('GEN-023 screens, widgets, theme and lessons never name the '
      'generator', () {
    for (final f in <File>[
      ...dartFiles('lib/screens'),
      ...dartFiles('lib/widgets'),
      ...dartFiles('lib/theme'),
      ...dartFiles('lib/lessons'),
      File('lib/main.dart'),
    ]) {
      final text = f.readAsStringSync();
      for (final word in <String>[
        'generateCase',
        'randomConfig',
        'randomChristmasConfig',
        'GenConfig',
        'checkShipped',
        'campaign(',
        'Campaign(',
        'renderPack',
        'drawScene',
        'chooseClues',
      ]) {
        expect(text, isNot(contains(word)), reason: '${name(f)}: $word');
      }
    }
  });

  test('GEN-023 a widget never names a service: it is told what to draw '
      'and reports what was done', () {
    for (final f in dartFiles('lib/widgets')) {
      final text = f.readAsStringSync();
      for (final word in <String>['Progress.', 'Sounds.', 'RandomCases.']) {
        expect(text, isNot(contains(word)), reason: '${name(f)}: $word');
      }
    }
  });

  test('GEN-023 a service draws nothing: of Flutter it imports only '
      'foundation and services', () {
    for (final f in dartFiles('lib/services')) {
      for (final i in imports(
        f,
      ).where((String i) => i.startsWith('package:flutter/'))) {
        expect(
          i == 'package:flutter/foundation.dart' ||
              i == 'package:flutter/services.dart',
          isTrue,
          reason: '${name(f)} imports $i',
        );
      }
    }
  });

  test('GEN-023 the app layers point one way', () {
    void never(String dir, List<String> folders) {
      for (final f in dartFiles(dir)) {
        for (final i in imports(f)) {
          for (final folder in folders) {
            expect(
              i.contains('$folder/'),
              isFalse,
              reason: '${name(f)} imports $i',
            );
          }
        }
      }
    }

    never('lib/services', <String>['screens', 'widgets']);
    never('lib/widgets', <String>['screens', 'services']);
    never('lib/theme', <String>['screens', 'services', 'widgets', 'engine']);
  });

  test('GEN-023 nothing in lib reads files or uses parts', () {
    for (final f in dartFiles('lib')) {
      for (final i in imports(f)) {
        expect(i, isNot('dart:io'), reason: name(f));
        expect(i, isNot('dart:html'), reason: name(f));
        expect(i, isNot('dart:mirrors'), reason: name(f));
      }
      expect(
        f.readAsLinesSync().where((String l) => l.startsWith('part ')),
        isEmpty,
        reason: name(f),
      );
    }
  });

  test('GEN-023 tools import only dart:io and the package', () {
    for (final f in dartFiles('tool')) {
      for (final i in imports(f)) {
        // dart:math in the numbering of the books only (2026-12-09, the
        // freeze until 2026-12-11): the secure source of chance its codes
        // are drawn with is given from the tool, so that lib/gen has none
        // of its own (GEN-016).
        expect(
          i == 'dart:io' ||
              i.startsWith('package:ruby/') ||
              (i == 'dart:math' && name(f) == 'tool/number_book.dart'),
          isTrue,
          reason: '${name(f)} imports $i',
        );
      }
    }
  });

  test('GEN-016 the engine and the generator have no clock and no '
      'unseeded chance', () {
    for (final f in <File>[
      ...dartFiles('lib/engine'),
      ...dartFiles('lib/gen'),
    ]) {
      final text = f.readAsStringSync();
      for (final word in <String>['DateTime', 'Stopwatch', 'Random()']) {
        expect(text, isNot(contains(word)), reason: '${name(f)}: $word');
      }
    }
  });

  test('GEN-038 the second witness shares no code with the game', () {
    // The oracle and the mirror are only worth something while they do
    // not lean on what they check.
    for (final path in <String>[
      'test/support/oracle.dart',
      'test/support/transform.dart',
    ]) {
      final f = File(path);
      expect(f.existsSync(), isTrue, reason: path);
      expect(imports(f), isEmpty, reason: '$path imports ${imports(f)}');
    }
  });

  test('GEN-022 a generated file says so, and only generated files do', () {
    for (final f in dartFiles('lib')) {
      // The book codes since 2026-12-09, made from their JSON (GEN-082).
      final generated =
          RegExp(r'lib/data/cases_\w+\.dart$').hasMatch(name(f)) ||
          name(f) == 'lib/data/books/book_codes.dart' ||
          // The frozen book cases since 2026-12-18 (GEN-108).
          name(f) == 'lib/data/books/frozen_cases.dart' ||
          // The critters' feet, measured on their drawings (APP-UX-077).
          name(f) == 'lib/widgets/critter_feet.dart';
      final says = f.readAsStringSync().startsWith('// GENERATED by ');
      expect(says, generated, reason: name(f));
    }
  });

  test('GEN-022 the lessons file says which script writes it, and only it '
      'does', () {
    // lib/lessons/lessons.dart is written by tool/write_lessons.py from
    // tool/lessons.txt and is never edited by hand (CLAUDE.md).
    for (final f in dartFiles('lib')) {
      final written = name(f) == 'lib/lessons/lessons.dart';
      final says = f.readAsStringSync().startsWith(
        '// WRITTEN by `py -3 tool/write_lessons.py`',
      );
      expect(says, written, reason: name(f));
    }
  });

  test('no hand-written source file grows past 2000 lines', () {
    for (final dir in <String>['lib', 'tool', 'test']) {
      for (final f in dartFiles(dir)) {
        if (RegExp(r'lib/data/cases_\w+\.dart$').hasMatch(name(f))) continue;
        // The frozen book cases are generated too (GEN-108, 2026-12-18).
        if (name(f) == 'lib/data/books/frozen_cases.dart') continue;
        expect(f.readAsLinesSync().length, lessThan(2000), reason: name(f));
      }
    }
  });

  test('no Python tool grows past 2000 lines, but the one that holds the '
      'art prompts', () {
    // Since 2026-12-01 the rule covers tool/*.py too. The prompt writer is
    // mostly the prompt text of every sheet; splitting it is TODO work for
    // the owner to rule on, and it may not grow past where it is now.
    // Raised from 5100 to 5600 on 2026-12-01: the plan and prompts of the
    // sixteen waiting places (owner's ruling "prepare them, add later") were
    // added. Splitting the file into parts is left for later.
    // The book tool crossed 2000 on the night of 2026-12-10 with Letter for
    // the KDP target (TODO 202); its split into pages, pictures and the
    // command line is TODO 336, and this bound holds it meanwhile.
    const known = <String, int>{
      'tool/write_sprite_prompts.py': 5600,
      'tool/make_book.py': 2100,
    };
    final scripts = Directory('tool')
        .listSync()
        .whereType<File>()
        .where((File f) => f.path.endsWith('.py'))
        .toList();
    expect(scripts, isNotEmpty);
    for (final f in scripts) {
      expect(
        f.readAsLinesSync().length,
        lessThan(known[name(f)] ?? 2000),
        reason: name(f),
      );
    }
  });
}
