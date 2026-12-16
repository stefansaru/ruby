// The reading of a typed book code (GEN-082; docs/features/BookCodes.md):
// normalising character by character, the distance, and the sorting of a
// finished code into found, typing mistake and unknown, for every class of
// typo the concept names.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/book_code.dart';

void main() {
  group('GEN-082 normaliseBookCode', () {
    test('digits pass, in order', () {
      expect(normaliseBookCode('482913'), (digits: '482913', fault: null));
      expect(normaliseBookCode('007042'), (digits: '007042', fault: null));
    });

    test('empty and separators only: no digits, no fault', () {
      expect(normaliseBookCode(''), (digits: '', fault: null));
      expect(normaliseBookCode(' - . / '), (digits: '', fault: null));
    });

    test('spaces, no-break and thin spaces, hyphens, every dash, the minus, '
        'dots and slashes are dropped', () {
      for (final sep in <String>[
        ' ',
        '\t',
        ' ',
        ' ',
        ' ',
        '　',
        '-',
        '­',
        '‐',
        '‑',
        '‒',
        '–',
        '—',
        '―',
        '−',
        '﹣',
        '－',
        '.',
        '·',
        '．',
        '/',
        '∕',
        '／',
      ]) {
        expect(normaliseBookCode('482${sep}913'), (
          digits: '482913',
          fault: null,
        ), reason: 'U+${sep.runes.first.toRadixString(16)}');
      }
    });

    test('O and o read as 0; I, i, L and l as 1', () {
      expect(normaliseBookCode('O0o-IiL'), (digits: '000111', fault: null));
      expect(normaliseBookCode('l'), (digits: '1', fault: null));
    });

    test('Unicode decimal digits are read by their value', () {
      // Arabic-Indic, Devanagari, full width, mathematical bold, Thai.
      expect(normaliseBookCode('٤٨٢٩١٣'), (digits: '482913', fault: null));
      expect(normaliseBookCode('४८२९१३'), (digits: '482913', fault: null));
      expect(normaliseBookCode('４８２９１３'), (digits: '482913', fault: null));
      expect(normaliseBookCode('\u{1D7D2}\u{1D7D6}\u{1D7D0}'), (
        digits: '482',
        fault: null,
      ));
      expect(normaliseBookCode('๔๘๒'), (digits: '482', fault: null));
      expect(digitValue(0x30), 0);
      expect(digitValue(0x41), isNull);
    });

    test('any other character is a fault at once, with the digits before '
        'it', () {
      expect(normaliseBookCode('48a913'), (
        digits: '48',
        fault: BookCodeFault.notDigit,
      ));
      for (final s in <String>['x', '+', '#', 'B', '½', '²', '😀', ',']) {
        expect(
          normaliseBookCode('1$s').fault,
          BookCodeFault.notDigit,
          reason: s,
        );
      }
    });

    test('more than six digits is a fault, never cut', () {
      expect(normaliseBookCode('4829137'), (
        digits: '4829137',
        fault: BookCodeFault.tooLong,
      ));
      expect(normaliseBookCode('482-913-0').fault, BookCodeFault.tooLong);
    });
  });

  group('GEN-082 digitDistance and classifyBookCode', () {
    test('the distance counts the positions that differ', () {
      expect(digitDistance('482913', '482913'), 0);
      expect(digitDistance('482913', '482914'), 1);
      expect(digitDistance('482913', '842913'), 2);
      expect(digitDistance('482913', '000000'), 6);
      expect(digitDistance('482913', '4829130'), 7);
      expect(digitDistance('48291', '482913'), 6);
    });

    const known = <String>['507261', '007042'];

    test('found, a typing mistake at one and two digits, unknown at three', () {
      expect(classifyBookCode('507261', known), BookCodeMatch.found);
      expect(classifyBookCode('507262', known), BookCodeMatch.typo);
      expect(classifyBookCode('517262', known), BookCodeMatch.typo);
      expect(classifyBookCode('517362', known), BookCodeMatch.unknown);
      expect(classifyBookCode('007042', known), BookCodeMatch.found);
      expect(classifyBookCode('070042', known), BookCodeMatch.typo);
      expect(classifyBookCode('999999', known), BookCodeMatch.unknown);
      expect(
        classifyBookCode('507261', const <String>[]),
        BookCodeMatch.unknown,
      );
    });

    test('a code of another length is never near one of six', () {
      expect(classifyBookCode('5072610', known), BookCodeMatch.unknown);
    });

    test('every class of typo of a known code is called a typing mistake, '
        'never another case', () {
      const code = '507261';
      final d = code.split('');
      // One wrong digit.
      for (var i = 0; i < 6; i++) {
        for (var x = 0; x < 10; x++) {
          if ('$x' == d[i]) continue;
          final t = (List<String>.of(d)..[i] = '$x').join();
          expect(classifyBookCode(t, known), BookCodeMatch.typo, reason: t);
        }
      }
      // Two wrong digits, and every swap of two (neighbours or not).
      for (var i = 0; i < 6; i++) {
        for (var j = i + 1; j < 6; j++) {
          if (d[i] != d[j]) {
            final swapped =
                (List<String>.of(d)
                      ..[i] = d[j]
                      ..[j] = d[i])
                    .join();
            expect(classifyBookCode(swapped, known), BookCodeMatch.typo);
          }
          for (var x = 0; x < 10; x++) {
            for (var y = 0; y < 10; y++) {
              if ('$x' == d[i] || '$y' == d[j]) continue;
              final t =
                  (List<String>.of(d)
                        ..[i] = '$x'
                        ..[j] = '$y')
                      .join();
              expect(classifyBookCode(t, known), BookCodeMatch.typo);
            }
          }
        }
      }
    });
  });

  test('GEN-082 a code is printed with a hyphen after its third digit', () {
    expect(formatBookCode('482913'), '482-913');
    expect(formatBookCode('007042'), '007-042');
    expect(formatBookCode('4829137'), '482-9137');
    expect(formatBookCode('48'), '48');
    expect(formatBookCode(bookCodeExample), '482-913');
    expect(bookCodeMinDistance, 3);
    expect(bookCodeLength, 6);
  });

  group('APP-UX-035 bookCodeAsTyped (owner, 2026-12-16, audit F7)', () {
    ({String text, int cursor}) typed(String before, String after) =>
        bookCodeAsTyped(before, after, after.length);

    test('the hyphen comes with the fourth digit, digit by digit', () {
      var box = '';
      final shown = <String>[];
      for (final d in '904855'.split('')) {
        final now = typed(box, box + d);
        expect(now.cursor, now.text.length);
        box = now.text;
        shown.add(box);
      }
      expect(shown, <String>['9', '90', '904', '904-8', '904-85', '904-855']);
      // A seventh digit is shown as a 7-digit code is printed.
      expect(typed(box, '${box}1').text, '904-8551');
    });

    test('deleting takes digits away and the hyphen with the fourth', () {
      expect(typed('904-855', '904-85').text, '904-85');
      expect(typed('904-8', '904-').text, '904');
      expect(typed('904', '90').text, '90');
      expect(typed('9', '').text, '');
    });

    test('the hyphen alone deleted takes the digit before it, and the '
        'cursor stays there', () {
      final now = bookCodeAsTyped('904-855', '904855', 3);
      expect(now.text, '908-55');
      expect(now.cursor, 2);
    });

    test('pasted with or without its hyphen, or with spaces or another '
        'dash, it shows as printed', () {
      for (final paste in <String>[
        '904855',
        '904-855',
        ' 904 855 ',
        '904–855',
        '9-0-4-8-5-5',
      ]) {
        expect(typed('', paste), (text: '904-855', cursor: 7), reason: paste);
      }
    });

    test('a digit typed mid-code keeps the cursor after it', () {
      // "904-55", the cursor after the hyphen, an 8 typed: "904-855".
      final now = bookCodeAsTyped('904-55', '904-855', 5);
      expect(now, (text: '904-855', cursor: 5));
      // Typed before the hyphen: the hyphen moves on.
      final early = bookCodeAsTyped('904-55', '9041-55', 4);
      expect(early, (text: '904-155', cursor: 5));
    });

    test('a letter or any other character is left as typed', () {
      expect(typed('48', '48x'), (text: '48x', cursor: 3));
      expect(typed('', '9O4855'), (text: '9O4855', cursor: 6));
      expect(bookCodeAsTyped('', '904855', 99).cursor, 7);
    });
  });
}
