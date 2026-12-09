// The lookup of a typed book code and the book ticks (APP-UX-035; GEN-082;
// docs/features/BookCodes.md).
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/books/books.dart';
import 'package:ruby/engine/book_code.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/services/book_cases.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';

void main() {
  setUp(() => Progress.init(MemoryStore()));

  /// The code of case [number] of [volume], edition 1.
  String codeOf(int volume, int number) => bookAppearances
      .firstWhere(
        (BookAppearance a) =>
            a.volume == volume && a.edition == 1 && a.number == number,
      )
      .code;

  test('APP-UX-035 every issued code opens its case, in its own story, '
      'named by where it is printed', () {
    // Three books of 120 since the afternoon of 2026-12-09 (180 before).
    expect(BookCases.byCode, hasLength(360));
    for (final (int volume, Mode mode) in <(int, Mode)>[
      (1, Mode.detective),
      (2, Mode.cat),
      (3, Mode.christmas),
    ]) {
      final code = codeOf(volume, 48);
      final b = BookCases.of(code)!;
      expect((b.volume, b.edition, b.number, b.mode), (volume, 1, 48, mode));
      expect(b.text, startsWith('case book-${mode.name}-'));
      expect(
        b.cardLine,
        '${words.bookVolume(volume)} · ${words.modeLabel(mode)} · Case 48',
      );
      expect(b.barLine, 'Volume $volume · Case 48');
    }
    expect(
      BookCases.of(codeOf(1, 48))!.cardLine,
      'Volume 1 · Detective · Case 48',
    );
  });

  test('APP-UX-035 the box: nothing under six digits, the case at six, '
      'typed with dashes and spaces', () {
    final code = codeOf(1, 48);
    final typed = '${code.substring(0, 3)} - ${code.substring(3)}';
    expect(BookCases.lookup(''), (
      digits: '',
      fault: null,
      match: null,
      found: null,
    ));
    expect(BookCases.lookup(code.substring(0, 5)).match, isNull);
    final found = BookCases.lookup(typed);
    expect(found.match, BookCodeMatch.found);
    expect(found.found!.code, code);
  });

  test('APP-UX-035 a code one or two digits off is a typing mistake; three '
      'off, more digits or a letter are not a code', () {
    final code = codeOf(1, 1);
    String off(int n) {
      final d = code.split('');
      for (var i = 0; i < n; i++) {
        d[i] = '${(int.parse(d[i]) + 1) % 10}';
      }
      return d.join();
    }

    expect(BookCases.lookup(off(1)).match, BookCodeMatch.typo);
    expect(BookCases.lookup(off(2)).match, BookCodeMatch.typo);
    expect(BookCases.lookup(off(1)).found, isNull);
    // The reserved example is never a code.
    expect(BookCases.lookup(bookCodeExample).found, isNull);
    expect(BookCases.lookup('${code}1').fault, BookCodeFault.tooLong);
    expect(BookCases.lookup('48a').fault, BookCodeFault.notDigit);
  });

  test('APP-UX-035 a code printed in two editions is named by the first; '
      'a code with no frozen case opens nothing', () {
    const text = 'case book-detective-01-01\n';
    final index = BookCases.index(
      const <BookCodeEntry>[
        BookCodeEntry(code: '007042', id: 'book-detective-01-01', mode: 'cat'),
        BookCodeEntry(code: '313131', id: 'none', mode: 'cat'),
      ],
      const <BookAppearance>[
        BookAppearance(volume: 4, edition: 2, number: 5, code: '007042'),
        BookAppearance(volume: 4, edition: 1, number: 9, code: '007042'),
        BookAppearance(volume: 4, edition: 1, number: 10, code: '007042'),
        BookAppearance(volume: 4, edition: 1, number: 1, code: '313131'),
      ],
      const <BookEdition>[
        BookEdition(
          volume: 4,
          edition: 1,
          mode: 'cat',
          cases: <FrozenBookCase>[
            FrozenBookCase(
              number: 9,
              id: 'book-detective-01-01',
              tier: 'easy',
              size: '4x4',
              sha256: '',
              text: text,
            ),
          ],
        ),
      ],
    );
    expect(index.keys, <String>['007042']);
    final b = index['007042']!;
    expect((b.volume, b.edition, b.number, b.mode), (4, 1, 9, Mode.cat));
  });

  test('APP-UX-035 book ticks are kept by code under their own key, and '
      'the last three opened, the latest first', () {
    final store = MemoryStore();
    Progress.init(store);
    Progress.markBookSolved('007042');
    Progress.markBookSolved('007042');
    expect(store.read('solved.books'), '007042');
    expect(Progress.solved.value, isNot(contains('007042')));
    for (final c in <String>['111', '222', '333', '111', '444']) {
      Progress.openedBook(c);
    }
    expect(Progress.bookRecent.value, <String>['444', '111', '333']);
    Progress.init(store);
    expect(Progress.bookSolved.value, <String>{'007042'});
    expect(Progress.bookRecent.value, <String>['444', '111', '333']);
    // The extras of a book case are its own whatever door is in use.
    Progress.setMode(Mode.cat);
    Progress.setExtrasShown('book-cat-01-01', <int>[1]);
    expect(store.read('extras.book-cat-01-01'), '1');
  });
}
