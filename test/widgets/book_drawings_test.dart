// APP-AST-007: the books show the drawings the app shows. The maps, the
// solved maps, the pictures of the words and the heads of a book are drawn
// by the app's own widgets (test/book/book_test.dart); the pictures of the
// objects in a book's lists are files named by the app (`Art.wideName`,
// `Art.objectName`, through `Art.bookArt`), and each must be the very drawing the board lays first
// for that kind, the place's period's own where it has one. Owner, 2026-12-18, on page 14 of a draft book: the corner
// sofa and the corner bench showed old drawings the board no longer used.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/periods.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/term_picture.dart';

/// The bytes of `assets/art/<key>.png`.
List<int> _bytes(String key) => File('assets/art/$key.png').readAsBytesSync();

bool _same(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

void main() {
  testWidgets('APP-AST-007 the picture of every kind of every place in the '
      "books and in the glossary is the board's first drawing of that kind", (
    WidgetTester tester,
  ) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    final wrong = <String>[];
    final seen = <String>{};
    for (final s in <SettingDef>[
      ...settings,
      ...catSettings,
      ...christmasSettings,
    ]) {
      final period = periodOf(s.id);
      for (final k in s.kinds) {
        if (!seen.add('${period.name}/${k.name}')) continue;
        // What the board lays first: lying across (an L with its empty
        // quarter top right), else its one-square drawing, in [period]
        // (null: the shared drawings).
        String boardKey(Period? period) {
          final board = art.wide(k.name, period) != null
              ? art
                        .long(
                          k.name,
                          cornerFirst(k.name) ? Lie.ne : Lie.h,
                          0,
                          period: period,
                        )
                        ?.image ??
                    art.wide(k.name, period)
              : art.object(k.name, 0, period);
          expect(board, isNotNull, reason: '${s.id}: ${k.name}');
          return art.keyOf(board!)!;
        }

        // The file the books print it from (book_test.dart, 'art'), read
        // by tool/make_book.py from assets/art: the place's own board.
        final book = art.bookArt(k.name, period);
        expect(book, isNotNull, reason: '${s.id}: ${k.name}');
        final placed = boardKey(period);
        if (!_same(_bytes(book!), _bytes(placed))) {
          wrong.add('${s.id}: ${k.name}: book $book, board $placed');
        }
        // The glossary's picture, of no place: the shared board drawing.
        final shown = drawingsOfObject(art, k.name).first;
        final glossary = art.keyOf(shown.image)!;
        final shared = boardKey(null);
        if (!_same(_bytes(glossary), _bytes(shared))) {
          wrong.add('${s.id}: ${k.name}: glossary $glossary, board $shared');
        }
      }
    }
    expect(seen.length, greaterThan(100));
    expect(wrong, isEmpty);
  });

  test('APP-AST-007 the books draw their maps, solved maps, pictures of the '
      "words and heads with the app's own widgets, and name the pictures of "
      'their objects by the app', () {
    final source = File('test/book/book_test.dart').readAsStringSync();
    for (final used in <String>[
      'CaseGrid(',
      'TermPictureView(',
      'GridPictureView(',
      'pieceOf(',
      'PieceView(',
      'art.bookArt(k.name, periodOf(setting.id))',
    ]) {
      expect(source, contains(used), reason: used);
    }
    // No drawing of the board read from its file by the book run: every
    // picture of the art goes through the app's `Art` (only the places'
    // strips, `assets/art/ui/`, are looked up by their files).
    final paths = RegExp('assets/art/([a-z_]+)/').allMatches(source);
    expect(paths.map((m) => m.group(1)).toSet(), <String>{'ui'});
  });
}
