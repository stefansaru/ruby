// The fifth gate: line coverage of the core (lib/engine and lib/gen together)
// must not fall below a floor. Reads coverage/lcov.info, which
// `flutter test --coverage` writes. Not a test: doctor.ps1 and doctor.sh run it
// with `dart run test/support/coverage_floor.dart`. Plain Dart so that it needs
// nothing installed beyond Flutter (docs/testing/Coverage.md, 2026-12-01).
//
//   dart run test/support/coverage_floor.dart [--lcov PATH] [--floor N] [--files]
//
// Generated files are left out: the case packs (lib/data/cases_*.dart) and the
// written lessons (lib/lessons/lessons.dart). They are data, not logic.
import 'dart:io';

/// The floor, a whole percent: the level reached on 2026-12-01 rounded down.
/// Raise it when coverage rises; never lower it to let a change in.
const int defaultFloor = 99;

bool isGenerated(String path) =>
    RegExp(r'^lib/data/cases_[a-z_]+\.dart$').hasMatch(path) ||
    path == 'lib/lessons/lessons.dart';

/// One source file's line counts, keyed by its path from the repo root.
class FileCount {
  FileCount(this.path);
  final String path;
  int found = 0;
  int hit = 0;
  final List<int> missed = [];
}

/// Reads an lcov file into per-file counts. Paths are normalised to
/// `lib/...` with forward slashes whatever the platform wrote.
Map<String, FileCount> readLcov(String text) {
  final out = <String, FileCount>{};
  FileCount? cur;
  for (final raw in text.split('\n')) {
    final line = raw.trim();
    if (line.startsWith('SF:')) {
      var p = line.substring(3).replaceAll(r'\', '/');
      final i = p.lastIndexOf('/lib/');
      if (i >= 0) p = p.substring(i + 1);
      cur = out.putIfAbsent(p, () => FileCount(p));
    } else if (line.startsWith('DA:') && cur != null) {
      final parts = line.substring(3).split(',');
      final n = int.parse(parts[0]);
      final c = int.parse(parts[1]);
      cur.found++;
      if (c > 0) {
        cur.hit++;
      } else {
        cur.missed.add(n);
      }
    } else if (line == 'end_of_record') {
      cur = null;
    }
  }
  return out;
}

/// The folder a file is reported under: lib/engine/lang separately from
/// lib/engine, otherwise the first folder below lib/.
String folderOf(String path) {
  final parts = path.split('/');
  if (parts.length >= 4 && parts[1] == 'engine' && parts[2] == 'lang') {
    return 'lib/engine/lang';
  }
  if (parts.length >= 3) return 'lib/${parts[1]}';
  return 'lib';
}

String pct(int hit, int found) =>
    found == 0 ? '-' : (100 * hit / found).toStringAsFixed(2);

void main(List<String> args) {
  var lcovPath = 'coverage/lcov.info';
  var floor = defaultFloor;
  var files = false;
  for (var i = 0; i < args.length; i++) {
    switch (args[i]) {
      case '--lcov':
        lcovPath = args[++i];
      case '--floor':
        floor = int.parse(args[++i]);
      case '--files':
        files = true;
      default:
        stderr.writeln('unknown argument ${args[i]}');
        exit(2);
    }
  }
  final f = File(lcovPath);
  if (!f.existsSync()) {
    stderr.writeln('$lcovPath not found: run flutter test --coverage first');
    exit(2);
  }
  final counts = readLcov(f.readAsStringSync())
    ..removeWhere((p, _) => isGenerated(p) || !p.startsWith('lib/'));

  final byFolder = <String, List<int>>{};
  for (final c in counts.values) {
    final s = byFolder.putIfAbsent(folderOf(c.path), () => [0, 0]);
    s[0] += c.hit;
    s[1] += c.found;
  }
  var allHit = 0, allFound = 0, coreHit = 0, coreFound = 0;
  stdout.writeln('| Folder | Lines | Hit | Coverage % |');
  stdout.writeln('|---|---:|---:|---:|');
  for (final k in byFolder.keys.toList()..sort()) {
    final s = byFolder[k]!;
    stdout.writeln('| $k | ${s[1]} | ${s[0]} | ${pct(s[0], s[1])} |');
    allHit += s[0];
    allFound += s[1];
    if (k.startsWith('lib/engine') || k == 'lib/gen') {
      coreHit += s[0];
      coreFound += s[1];
    }
  }
  stdout.writeln(
    '| **all of lib/** | $allFound | $allHit | '
    '${pct(allHit, allFound)} |',
  );
  stdout.writeln(
    '| **core: engine + gen** | $coreFound | $coreHit | '
    '${pct(coreHit, coreFound)} |',
  );
  if (files) {
    stdout.writeln();
    stdout.writeln('| File | Lines | Hit | Coverage % | Missed lines |');
    stdout.writeln('|---|---:|---:|---:|---|');
    for (final k in counts.keys.toList()..sort()) {
      final c = counts[k]!;
      final miss = c.missed.length > 40
          ? '${c.missed.take(40).join(' ')} ...'
          : c.missed.join(' ');
      stdout.writeln(
        '| $k | ${c.found} | ${c.hit} | '
        '${pct(c.hit, c.found)} | $miss |',
      );
    }
  }
  final core = coreFound == 0 ? 0.0 : 100 * coreHit / coreFound;
  if (core < floor) {
    stdout.writeln(
      'FAILED: core coverage ${core.toStringAsFixed(2)}% '
      'is under the floor of $floor%',
    );
    exit(1);
  }
  stdout.writeln(
    'Core coverage ${core.toStringAsFixed(2)}% '
    '(floor $floor%).',
  );
}
