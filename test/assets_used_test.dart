// Every drawing the game ships is one it can ask for (2026-12-13, stage 5,
// docs/process/ArchitectureReview_2026-12-13.md): a drawing no code can
// name only makes the app larger. The art is asked for by names built from
// words written in lib/ (a kind's name with its spaces made underscores,
// "objects/", "_2", "_h1", "hat_01"...), so a drawing is reachable when some
// string written in lib/ is part of its file name: four letters or more
// anywhere in it, a shorter word as the whole name or its first part before
// an underscore. That is generous (it may keep a drawing nothing asks for),
// never strict: a drawing it calls unreachable has no word in lib/ that
// could name it.
//
// The six drawings it found on 2026-12-13 (the tram's five, a cat ornament
// "paw") were removed; tool/cut_sheets.py would cut them again from their
// sheets, and this test would then name them.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The folders of assets the pubspec ships.
List<String> shippedFolders() => <String>[
  for (final line in File('pubspec.yaml').readAsLinesSync())
    if (RegExp(r'^\s+- (assets/[^\s#]+/)\s*$').firstMatch(line)
        case final RegExpMatch m)
      m.group(1)!,
];

/// Every string literal of lib/ (pieces between interpolations too),
/// lower case, spaces made underscores, the part after its last slash.
Set<String> wordsOfLib() {
  final out = <String>{};
  final literals = <RegExp>[
    RegExp(r"'([^'\\\n]{3,})'"),
    RegExp(r'"([^"\\\n]{3,})"'),
  ];
  final interpolation = RegExp(r'\$\{[^}]*\}|\$[a-zA-Z_]+');
  for (final f in Directory('lib').listSync(recursive: true)) {
    if (f is! File || !f.path.endsWith('.dart')) continue;
    final source = f.readAsStringSync();
    for (final m in literals.expand((RegExp r) => r.allMatches(source))) {
      final t = m.group(1)!.trim().toLowerCase().replaceAll(' ', '_');
      for (final part in t.split(interpolation)) {
        final p = part.replaceAll(RegExp(r'^[/_]+|[/_]+$'), '');
        if (p.length >= 3) out.add(p.split('/').last);
      }
    }
  }
  return out;
}

void main() {
  test('every shipped drawing has a word in lib/ that can name it', () {
    final words = wordsOfLib();
    final unreachable = <String>[];
    for (final folder in shippedFolders()) {
      final dir = Directory(folder);
      if (!dir.existsSync()) continue;
      for (final f in dir.listSync()) {
        if (f is! File || !f.path.endsWith('.png')) continue;
        final name = f.uri.pathSegments.last;
        final stem = name.substring(0, name.length - 4);
        final named = words.any(
          (String w) =>
              (w.length >= 4 && stem.contains(w)) ||
              stem == w ||
              stem.startsWith('${w}_'),
        );
        if (!named) unreachable.add('$folder$name');
      }
    }
    expect(unreachable, isEmpty);
  });

  test('the pubspec ships the art folders this test reads', () {
    expect(shippedFolders(), contains('assets/art/objects/'));
    expect(shippedFolders(), contains('assets/art/ui/ornaments/cat/'));
  });
}
