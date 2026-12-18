// The first drawing of a long or cornered object (`wide/<name>.png`) is the
// picture of its glossary entry, its card and the books (`Art.wideName`), so
// it must be the drawing the board lays (`wide/<name>_h1`, or `_ne1` for a
// cornered kind) where that is drawn. Owner, 2026-12-18, on page 14 of a
// draft book: the corner bench and the corner sofa showed the old drawings
// of before the move of 2026-12-13 (eight such files had survived it).
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test("APP-AST-007 wide/<name>.png is the board's first drawing wherever "
      'that is drawn '
      '(owner, 2026-12-18)', () {
    final dir = Directory('assets/art/wide');
    final turned = RegExp(r'_(h|v|ne|nw|se|sw)\d+$|_blank$');
    final wrong = <String>[];
    var checked = 0;
    for (final f in dir.listSync().whereType<File>()) {
      final name = f.uri.pathSegments.last;
      if (!name.endsWith('.png')) continue;
      final base = name.substring(0, name.length - 4);
      if (turned.hasMatch(base)) continue;
      for (final way in const ['_h1', '_ne1']) {
        final first = File('${dir.path}/$base$way.png');
        if (!first.existsSync()) continue;
        checked++;
        final a = f.readAsBytesSync();
        final b = first.readAsBytesSync();
        var same = a.length == b.length;
        for (var i = 0; same && i < a.length; i++) {
          same = a[i] == b[i];
        }
        if (!same) wrong.add('$base (differs from $base$way)');
        break;
      }
    }
    expect(checked, greaterThan(40));
    expect(wrong, isEmpty);
  });
}
