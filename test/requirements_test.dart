// Keeps the requirements and the tests in step.
//
// GEN register (docs/requirements/gen/): every requirement is cited by a
// test, and every id a test cites exists.
//
// APP requirements (docs/requirements/app_requirements/, since 2026-12-01):
// a file that says `**Checked by tests:** yes` is cited by at least one
// test, and every APP id a test cites has that line. A retired one is
// cited by none. The index (docs/requirements/Requirements.md) lists
// every APP file with the status mark the file itself gives.
//
// A test CITES a requirement by starting its name (of a test, testWidgets
// or group) with the id; several ids may lead, as in
// 'GEN-003 APP-GAM-002 solved only ...'. An id named anywhere else in a
// test file (a comment, the middle of a name) cites nothing, but it must
// still exist.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

final RegExp genId = RegExp(r'GEN-\d{3}');
final RegExp appId = RegExp(r'APP-[A-Z0-9]+-\d{3}');
final RegExp anyId = RegExp(r'(?:GEN|APP-[A-Z0-9]+)-\d{3}');

/// The leading ids of a test's name: `test('GEN-001 APP-GAM-001 ...`.
final RegExp citation = RegExp(
  r'''\b(?:test|testWidgets|group)\(\s*['"]((?:(?:GEN|APP-[A-Z0-9]+)-\d{3}[ ,]+)+)''',
);

List<File> testFiles() => Directory('test')
    .listSync(recursive: true)
    .whereType<File>()
    .where(
      (File f) =>
          f.path.endsWith('_test.dart') &&
          !f.path.endsWith('requirements_test.dart'),
    )
    .toList();

/// Every id cited at the start of a test's name.
Set<String> cited() => <String>{
  for (final f in testFiles())
    for (final m in citation.allMatches(f.readAsStringSync()))
      for (final id in anyId.allMatches(m.group(1)!)) id.group(0)!,
};

/// Every id named anywhere in a test file.
Set<String> named() => <String>{
  for (final f in testFiles())
    for (final m in anyId.allMatches(f.readAsStringSync())) m.group(0)!,
};

String fileName(File f) => f.uri.pathSegments.last;

/// The first status mark of a status line: ✅ ⚠️ ❌ ⛔ 🟡.
String? markOf(String line) =>
    RegExp('(✅|⚠️|❌|⛔|🟡)').firstMatch(line)?.group(0);

void main() {
  final register = Directory('docs/requirements/gen');
  final apps = Directory('docs/requirements/app_requirements');

  Set<String> registered() => <String>{
    for (final f in register.listSync().whereType<File>())
      if (genId.hasMatch(fileName(f))) genId.firstMatch(fileName(f))!.group(0)!,
  };

  Map<String, String> appFiles() => <String, String>{
    for (final f in apps.listSync(recursive: true).whereType<File>())
      if (appId.hasMatch(fileName(f)))
        appId.firstMatch(fileName(f))!.group(0)!: f.readAsStringSync(),
  };

  Set<String> checkedApps() => <String>{
    for (final MapEntry(:key, :value) in appFiles().entries)
      if (value.contains('**Checked by tests:** yes')) key,
  };

  test('the register is there', () {
    expect(register.existsSync(), isTrue);
    expect(registered().length, greaterThan(20));
    expect(File('docs/requirements/gen/_TEMPLATE.md').existsSync(), isTrue);
    expect(appFiles().length, greaterThan(20));
  });

  test('every GEN requirement is cited at the start of a test name', () {
    expect(registered().difference(cited()), isEmpty);
  });

  test('every GEN or APP id a test names is a requirement', () {
    final known = <String>{...registered(), ...appFiles().keys};
    expect(named().difference(known), isEmpty);
  });

  test('every APP requirement marked as checked by tests is cited at the '
      'start of a test name, and every one cited is marked', () {
    final citedApps = cited().where(appId.hasMatch).toSet();
    expect(checkedApps().difference(citedApps), isEmpty, reason: 'uncited');
    expect(citedApps.difference(checkedApps()), isEmpty, reason: 'unmarked');
  });

  test('a retired APP requirement is neither cited nor marked', () {
    for (final MapEntry(:key, :value) in appFiles().entries) {
      final status = RegExp(r'\*\*Status:\*\*.*').firstMatch(value)!.group(0)!;
      if (markOf(status) != '⛔') continue;
      expect(cited(), isNot(contains(key)), reason: key);
      expect(checkedApps(), isNot(contains(key)), reason: key);
    }
  });

  test('every requirement file has the four headings and its own id', () {
    for (final f in register.listSync().whereType<File>()) {
      final file = fileName(f);
      if (!genId.hasMatch(file)) continue;
      final text = f.readAsStringSync();
      expect(
        text,
        startsWith('# ${genId.firstMatch(file)!.group(0)}'),
        reason: file,
      );
      for (final heading in <String>[
        '## Requirement',
        '## Why',
        '## How it is enforced',
        '## Covered by',
      ]) {
        expect(text, contains(heading), reason: file);
      }
      expect(text, contains('**Status:**'), reason: file);
      expect(text, contains('**Since:**'), reason: file);
    }
    for (final MapEntry(:key, :value) in appFiles().entries) {
      expect(value, startsWith('# $key'), reason: key);
      expect(value, contains('## Requirement'), reason: key);
      expect(value, contains('## Why'), reason: key);
      expect(
        markOf(
          value
              .split('\n')
              .firstWhere(
                (String l) => l.startsWith('**Status:**'),
                orElse: () => '',
              ),
        ),
        isNotNull,
        reason: '$key has no status mark',
      );
    }
  });

  test('the index lists every requirement', () {
    final index = File('docs/requirements/gen/README.md').readAsStringSync();
    for (final r in registered()) {
      expect(index, contains('[$r]'), reason: r);
    }
  });

  test('the APP index lists every APP file once, with the status mark the '
      'file gives', () {
    final index = File('docs/requirements/Requirements.md')
        .readAsLinesSync()
        .where((String l) => l.startsWith('| [APP-'))
        .toList();
    final files = appFiles();
    final listed = <String>[
      for (final row in index) appId.firstMatch(row)!.group(0)!,
    ];
    expect(listed.toSet(), files.keys.toSet());
    expect(listed.length, listed.toSet().length, reason: 'listed twice');
    for (final row in index) {
      final id = appId.firstMatch(row)!.group(0)!;
      final status = RegExp(r'\*\*Status:\*\*.*')
          .firstMatch(files[id]!)!
          .group(0)!;
      final cells = row.split('|');
      expect(
        markOf(cells[cells.length - 2]),
        markOf(status),
        reason: '$id: the index and the file disagree',
      );
    }
  });
}
