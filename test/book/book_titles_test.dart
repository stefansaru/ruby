// The titles left the books with the game (owner, 2026-12-05: "The titles
// leave the books too"; APP-UX-025): the book maker heads a case "Case 12"
// and reads no title, and the book's data carries none.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('APP-UX-025 the books print no case title: make_book.py reads none, '
      'heads a case "Case <n>", and the data written for it has none', () {
    final maker = File('tool/make_book.py').readAsStringSync();
    expect(maker, isNot(contains("case['title']")));
    expect(maker, isNot(contains("middle['title']")));
    expect(maker, isNot(contains("hard['title']")));
    expect(maker, contains("return 'Case %d' % n"));
    final data = File('test/book/book_test.dart').readAsStringSync();
    expect(data, isNot(contains("'title': c.title")));
  });
}
