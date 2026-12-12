// APP-L10N-004: the printed books' own words are said by every language
// (owner, 2026-12-08: "the tooling to produce the books in all supported
// languages"). They moved from tool/make_book.py into the wording layer:
// English (UK) says exactly what the books printed before, and every
// other language says every line, in its own words.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lang/where_seen.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/engine/tier.dart';

/// What makes a book line unprintable: nothing, a placeholder left, an
/// open bold mark, or a link mark (the pages print no links of the game).
///
/// [renderer] names the placeholders the book's renderer fills itself:
/// `pagesRange` keeps "{from}" and "{to}" (owner, 2026-12-08), `appCode`
/// keeps "{code}" (2026-12-09, docs/features/BookCodes.md), and each must
/// keep them all.
String? _fault(String line, {List<String> renderer = const <String>[]}) {
  if (line.trim().isEmpty) return 'empty';
  for (final mark in renderer) {
    if (!line.contains(mark)) return 'no $mark';
    line = line.replaceAll(mark, '');
  }
  if (line.contains('{') || line.contains('}')) return 'a placeholder';
  if (RegExp(r'\bnull\b').hasMatch(line)) return '"null"';
  if ('**'.allMatches(line).length.isOdd) return 'an open bold mark';
  if (line.contains('[[') || line.contains(']]')) return 'a link mark';
  return null;
}

/// The placeholders of the lines the book's renderer fills, by kind.
const Map<String, List<String>> rendererMarks = <String, List<String>>{
  'bookLine pagesRange': <String>['{from}', '{to}'],
  'bookLine appCode': <String>['{code}'],
  // The first page of the solutions (owner, 2026-12-10, TODO 296) and the
  // year of the copyright page (TODO 298).
  'bookLine stuckApp': <String>['{page}'],
  'bookLine firstEdition': <String>['{year}'],
  'bookLine rights': <String>['{year}'],
  // The app version the book matches (owner, 2026-12-12).
  'bookLine appVersion': <String>['{version}'],
};

void main() {
  tearDown(() => setLanguage(Language.enGb));

  test('APP-L10N-004 English (UK) says the words the books printed before '
      '2026-12-08', () {
    final w = wordingOf(Language.enGb);
    expect(w.bookLine(BookLine.practice), 'Try ideas here');
    expect(w.bookLine(BookLine.seeTitle), 'What you will see on the grid');
    expect(w.bookLine(BookLine.wordsTitle), 'What the words mean');
    expect(
      w.bookModeLine(BookModeLine.canBeOnLead, Mode.detective),
      'You can be on:',
    );
    expect(
      w.bookModeLine(BookModeLine.story, Mode.detective),
      'Something is lost. Everyone says where they were. One of them found '
      'it.',
    );
    expect(w.bookCase(12), 'Case 12');
    // B4 (owner, 2026-12-09): the leads of a case's object lines per story;
    // the keys in book.json stay canBeOnLead and nobodyOnLead.
    expect(
      w.bookModeLine(BookModeLine.nobodyOnLead, Mode.detective),
      'Nobody can be on:',
    );
    expect(
      w.bookModeLine(BookModeLine.canBeOnLead, Mode.cat),
      'Cats can be on:',
    );
    expect(
      w.bookModeLine(BookModeLine.nobodyOnLead, Mode.cat),
      'No cat can be on:',
    );
    expect(
      w.bookModeLine(BookModeLine.canBeOnLead, Mode.christmas),
      'Characters can be on:',
    );
    expect(
      w.bookModeLine(BookModeLine.nobodyOnLead, Mode.christmas),
      'No character can be on:',
    );
    expect(w.bookChapter(1), 'Chapter 1');
    expect(w.bookPage('10'), 'page 10');
    expect(w.bookPageAfter('10'), ': page 10.');
    expect(w.bookCast(3, Mode.detective), '3 people');
    expect(w.bookCast(4, Mode.cat), '4 cats');
    expect(w.bookCast(5, Mode.christmas), '5 characters');
    expect(w.bookSquares(2), '2 squares');
    expect(w.bookSquares(2, 3), '2 or 3 squares');
    expect(
      w.bookTitleCounts(60, 12, '4×4', '9×9'),
      '60 cases  ·  12 places  ·  from 4×4 to 9×9',
    );
    expect(w.bookLevel(Tier.tutorial), 'very easy');
    expect(w.bookPromoPages(142), '142 pages, full colour');
    expect(w.bookPromoCases(60, 12), '60 cases in 12 chapters');
    expect(w.bookFromTo('4×4', '9×9'), 'From 4×4 to 9×9');
    // The book's name (owner, 2026-12-08): "Volume 1" and the language.
    expect(w.bookVolume(1), 'Volume 1');
    expect(w.bookLanguage(), 'English');
    expect(wordingOf(Language.enUs).bookLanguage(), 'English (US)');
    expect(wordingOf(Language.ro).bookVolume(1), 'Volumul 1');
    expect(wordingOf(Language.ro).bookLanguage(), 'Română');
  });

  test('APP-L10N-005 every language says the line of the book code, "App '
      'code {code}", with one place for the code; and the last tip of "When '
      'you are stuck" (owner, 2026-12-10, TODO 296) names the app, the first '
      'page of the solutions once and the website', () {
    expect(
      wordingOf(Language.enGb).bookLine(BookLine.appCode),
      'App code {code}',
    );
    expect(
      wordingOf(Language.enGb).bookLine(BookLine.stuckApp),
      'In the app, a hint walks you through the case on the grid, one step '
      'at a time, with the reason for each step. This book shows only the '
      'solved grids, from page {page}. Find out more on jini.solutions/ruby.',
    );
    for (final language in Language.values) {
      final w = wordingOf(language);
      final code = w.bookLine(BookLine.appCode);
      expect('{code}'.allMatches(code), hasLength(1), reason: language.code);
      final stuck = w.bookLine(BookLine.stuckApp);
      expect('{page}'.allMatches(stuck), hasLength(1), reason: language.code);
      expect(stuck, contains('jini.solutions/ruby'), reason: language.code);
    }
  });

  test('APP-L10N-004 the copyright page (owner, 2026-12-10, TODO 298; three '
      'lines struck by TODO 301): the holder is the same in every language, '
      'and the year has its one place', () {
    for (final language in Language.values) {
      final w = wordingOf(language);
      final reason = language.code;
      expect(
        w.bookLine(BookLine.rights),
        contains('Jini Solutions'),
        reason: reason,
      );
      expect(
        '{year}'.allMatches(w.bookLine(BookLine.rights)),
        hasLength(1),
        reason: reason,
      );
      expect(
        '{year}'.allMatches(w.bookLine(BookLine.firstEdition)),
        hasLength(1),
        reason: reason,
      );
      // The app version the book matches has its one place (owner,
      // 2026-12-12: "the books must match the app").
      expect(
        '{version}'.allMatches(w.bookLine(BookLine.appVersion)),
        hasLength(1),
        reason: reason,
      );
    }
  });

  test('APP-L10N-004 the question under a grid names the own find of the case, '
      'in every story', () {
    final w = wordingOf(Language.enGb);
    final c = catalogueCase();
    expect(w.bookAsk(c, Mode.detective), 'Who found the ruby?');
    expect(w.bookAsk(c, Mode.cat), 'Who found the mouse?');
    expect(
      w.bookAsk(catalogueCase(lost: 'star'), Mode.christmas),
      'Who found the star?',
    );
    expect(
      wordingOf(Language.ro).bookAsk(c, Mode.detective),
      'Cine a găsit rubinul?',
    );
  });

  test('APP-L10N-004 a book counts with the plurals of the case list', () {
    for (final language in Language.values) {
      final w = wordingOf(language);
      for (final mode in Mode.values) {
        for (final n in <int>[1, 2, 3, 5, 9, 22]) {
          expect(
            w.packLine('home', '5x5', n + 1, mode),
            endsWith(w.bookCast(n, mode)),
            reason: '${language.code} ${mode.name} $n',
          );
          expect(
            w.bookCast(n, mode),
            matches(RegExp('^$n\\s')),
            reason: '${language.code} ${mode.name} $n',
          );
        }
      }
    }
    expect(wordingOf(Language.pl).bookCast(5, Mode.detective), '5 osób');
  });

  for (final language in Language.values) {
    final code = language.code;
    test('APP-L10N-004 [$code] says every line of the books: nothing empty, '
        'no placeholder, no mark, each with its place', () {
      final w = wordingOf(language);
      final sayings = bookSayings();
      expect(sayings, isNotEmpty);
      for (final s in sayings) {
        final where = '$code ${s.kind} ${s.form}';
        final line = s.say(w);
        expect(
          _fault(line, renderer: rendererMarks[s.kind] ?? const <String>[]),
          isNull,
          reason: '$where: "$line"',
        );
        expect(whereOf(s), isNotNull, reason: where);
      }
      // Every fixed line and every line of a story is in the list.
      expect(
        sayings.where((Saying s) => s.kind.startsWith('bookLine ')).length,
        BookLine.values.length,
      );
      expect(
        sayings.where((Saying s) => s.kind.startsWith('bookModeLine ')).length,
        BookModeLine.values.length * Mode.values.length,
      );
    });

    if (language == Language.enGb || language == Language.enUs) continue;
    test('APP-L10N-004 [$code] no line of the books is left in English, but '
        'the words the language lists as its own too', () {
      final w = wordingOf(language);
      final en = wordingOf(Language.enGb);
      final same = <String>[
        for (final line in BookLine.values)
          if (w.bookLine(line) == en.bookLine(line) &&
              !w.sameAsEnglish.contains(w.bookLine(line)))
            line.name,
        for (final line in BookModeLine.values)
          for (final mode in Mode.values)
            if (w.bookModeLine(line, mode) == en.bookModeLine(line, mode))
              '${line.name} ${mode.name}',
        if (w.bookCase(12) == en.bookCase(12)) 'bookCase',
        if (w.bookChapter(1) == en.bookChapter(1)) 'bookChapter',
        if (w.bookLanguage() == en.bookLanguage()) 'bookLanguage',
        if (w.bookAsk(catalogueCase(), Mode.detective) ==
            en.bookAsk(catalogueCase(), Mode.detective))
          'bookAsk',
      ];
      expect(same, isEmpty, reason: '$code says these as English does');
    });
  }

  test('APP-L10N-004 the question under a grid is said of every find of the '
      'books, in every language', () {
    // The books are about the drawn finds of each story; each is said.
    for (final language in Language.values) {
      final w = wordingOf(language);
      for (var i = 0; i < detectiveFinds.length; i++) {
        final line = w.bookAsk(catalogueCase(turn: i), Mode.detective);
        expect(_fault(line), isNull, reason: '${language.code} $line');
      }
      for (final lost in lostThings) {
        final line = w.bookAsk(catalogueCase(lost: lost), Mode.christmas);
        expect(_fault(line), isNull, reason: '${language.code} $line');
      }
    }
  });
}
