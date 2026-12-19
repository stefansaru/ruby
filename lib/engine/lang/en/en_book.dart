/// The words of the printed books in English (docs/features/Books.md;
/// APP-L10N-004). Until 2026-12-08 they were written in tool/make_book.py
/// and test/book/book_test.dart; they moved here unchanged, word for word,
/// so that every language says them (owner, 2026-12-08: "the tooling to
/// produce the books in all supported languages"). All of it is proposed
/// copy, but for the detective's sub, story and last tip, which follow the
/// owner's rulings of 2026-12-02 and 2026-12-07 (lost and found, GEN-059,
/// GEN-060).
library;

import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';
import 'en_statements.dart';
import 'en_story.dart';

mixin EnBook on WordingBase, EnCommon, EnStory {
  @override
  String bookLine(BookLine line) => switch (line) {
    BookLine.contents => 'Contents',
    BookLine.howToPlay => 'How to play',
    BookLine.stuck => 'When you are stuck',
    BookLine.tip1 =>
      'Use a pencil. Write a letter on a square when you are sure, and a '
          'small cross on a square nobody can be on.',
    BookLine.tip2 =>
      'Start with the statements that leave few squares: on an object, a '
          'row together with a column, a small area.',
    BookLine.tip3 =>
      'Once you place someone, cross out the other squares in their row '
          'and column.',
    BookLine.tip4 =>
      'If a row or column has just one possible square left, that '
          'square holds someone or what is lost.',
    BookLine.tip5 =>
      'Read a statement again after each placement. One that said little at '
          'first may now leave a single square.',
    BookLine.tip6 =>
      'If a statement says someone was alone, what is lost was not in '
          'their area.',
    BookLine.wordsTitle => 'What the words mean',
    BookLine.wordsNote =>
      'A tinted square with a tick is a square the statement allows. A red '
          'cross is a square that does not count. A letter in a circle is '
          'someone already placed.',
    BookLine.seeTitle => 'What you will see on the grid',
    BookLine.canBeOnTitle => 'You can be on these',
    BookLine.canBeOnNote => 'A statement may say someone was on one.',
    BookLine.nobodyOnTitle => 'Nobody can be on these',
    BookLine.nobodyOnNote => 'They fill their square. You can be beside one.',
    BookLine.doorsTitle => 'Doors and windows',
    BookLine.doorsNote => 'They sit in the walls. Whoever stands on the square beside one is in front of it.',
    BookLine.areasTitle => 'The areas',
    BookLine.areasNote =>
      // "on a tag" (owner, 2026-12-09, R07: one word for where an area's
      // name is, everywhere; "written on it" until then).
      'Not every grid has all of them. The name of an area is on a tag.',
    BookLine.practice => 'Try ideas here',
    BookLine.solution => 'Solution',
    BookLine.solutions => 'Solutions',
    BookLine.notes => 'Notes',
    BookLine.promoSpread => 'Statements on the left, the grid on the right',
    BookLine.promoSpreadSub =>
      'Read what everyone says. Work out where everyone was.',
    BookLine.promoLearn => 'Learn it in five minutes',
    BookLine.promoLearnSub =>
      'The rules on one page, every word with a picture.',
    BookLine.promoWords => 'Every word has one meaning',
    BookLine.promoWordsSub =>
      'Beside, above, alone: a small grid shows each of them.',
    BookLine.promoLevelsSub =>
      'From very easy to the hardest, chapter by chapter.',
    BookLine.promoSolutions => 'Solutions included',
    BookLine.promoSolutionsSub =>
      'Every case has exactly one answer, checked by machine.',
    BookLine.promoGet => 'What you get',
    BookLine.promoGetSub => 'Print the pages you want, as often as you like.',
    BookLine.promoFormats => 'PDF in A4 and PDF in US Letter',
    BookLine.promoHowTo => 'How to play and a picture glossary',
    BookLine.promoAtBack => 'All solutions at the back',
    // Owner, 2026-12-08: the HTML books' page range and the links
    // between a spread's cards and its grids.
    BookLine.pagesRange => 'pages {from}–{to}',
    // Book codes (owner, 2026-12-09; docs/features/BookCodes.md).
    BookLine.appCode => 'App code {code}',
    // Owner, 2026-12-10 (TODO 296, ruled "Short"); the "Stuck? In the
    // game, open the Book door ..." tip of 2026-12-09 until then.
    BookLine.stuckApp =>
      'In the app, a hint walks you through the case on the grid, one step '
          'at a time, with the reason for each step. This book shows only the '
          'solved grids, from page {page}. Find out more on jini.solutions/ruby.',
    BookLine.examples => 'Examples',
    // The copyright page (owner, 2026-12-10, TODO 298). PROPOSED COPY,
    // read by ChatGPT and Gemini (output/translation/ai/copyright_review_*).
    BookLine.firstEdition => 'First edition, {year}',
    // The app version the book matches (owner, 2026-12-12: "the books must
    // match the app"; docs/features/Books.md). PROPOSED COPY.
    BookLine.appVersion =>
      'The cases match version {version} of the app. Find more about the app '
          'on our website.',
    BookLine.rights => '© {year} Jini Solutions. All rights reserved.',
    BookLine.noCopy =>
      'Except as permitted by law, no part of this book may be reproduced, '
          'stored in a retrieval system or transmitted in any form or by any '
          'means without the prior written permission of the publisher.',
    BookLine.pdfLicence =>
      'This PDF is licensed for your personal, non-commercial use. You may '
          'print as many copies as you like for your own use. You may not '
          'share, sell or distribute the file or its pages, digitally or in '
          'print.',
    // The worked line under the books' picture of "One false statement"
    // (owner, 2026-12-09, TODO 281). NEW ENGLISH SENTENCE, PROPOSED COPY:
    // listed for the owner's approval in
    // output/progress/books_layout_20261209.md.
    BookLine.liarExample =>
      'Ben said he was in **row 4**. He is in row 3, so his statement is the '
          '**false** one.',
  };

  @override
  String bookModeLine(BookModeLine line, Mode mode) => switch (line) {
    BookModeLine.sub => switch (mode) {
      Mode.detective => 'Lost treasure logic puzzles',
      // Owner, 2026-12-10 (TODO 315, in Romanian: "Enigme de logică cu
      // pisici"; "It's not only about the mouse, but also other things").
      // PROPOSED ENGLISH; "Cats and mouse logic puzzles" until then.
      Mode.cat => 'Logic puzzles with cats',
      Mode.christmas => 'Christmas logic puzzles',
    },
    BookModeLine.story => switch (mode) {
      Mode.detective =>
        'Something is lost. Everyone says where they were. One of them '
            'found it.',
      Mode.cat => 'Every cat says where it was. One of them found the mouse.',
      Mode.christmas =>
        'Something is lost on Christmas Eve. Everyone says where they were. '
            'Who found it?',
    },
    BookModeLine.lastTip => switch (mode) {
      Mode.detective =>
        'Some statements narrow down where the lost thing can be. You can '
            'use them before everyone is placed.',
      Mode.cat =>
        'Some statements narrow down where the mouse, or whatever is '
            'hidden, can be. You can use them before every cat is placed.',
      Mode.christmas =>
        'Some statements help you narrow down where the lost thing can '
            'be. You can use them before every character is placed.',
    },
    BookModeLine.step1 => switch (mode) {
      Mode.detective =>
        "**Read.** Each person's card lists their statements. All "
            'statements in the case are true unless the case says exactly one '
            'is false.',
      Mode.cat =>
        "**Read.** Each cat's card lists its statements. All statements "
            'in the case are true unless the case says exactly one is false.',
      Mode.christmas =>
        "**Read.** Each character's card lists their statements. All "
            'statements in the case are true unless the case says exactly one '
            'is false.',
    },
    BookModeLine.step2 => switch (mode) {
      Mode.detective =>
        '**Place.** Put each person on one square. **No two** people can '
            "share a row or a column. Check the case's object lists: some "
            'objects can be stood on, and others block their squares.',
      Mode.cat =>
        '**Place.** Put each cat on one square. **No two** cats can share '
            "a row or a column. Check the case's object lists: a cat can be "
            "on some objects, and others block their squares. Cats don't go "
            'in the water.',
      Mode.christmas =>
        '**Place.** Put each character on one square. **No two** characters can '
            "share a row or a column. Check the case's object lists: some "
            'objects can be stood on, and others block their squares.',
    },
    BookModeLine.step3 => switch (mode) {
      Mode.detective =>
        '**Find.** **What is lost** has no card of its own. Once everyone '
            'is placed, find the one row and the one column with no person in '
            'them. The lost thing is on the square where they cross. Exactly '
            'one person is in that area, and that person **found** it.',
      Mode.cat =>
        '**Find.** The **mouse**, or whatever else is hidden or lost, has '
            'no card of its own. Once every cat is placed, find the one row '
            'and the one column with no cat in them. It is on the square '
            'where they cross. Exactly one cat is in that area, and that cat '
            '**found** it.',
      Mode.christmas =>
        '**Find.** What is **lost** has no card of its own. Once every '
            'character is placed, find the one row and the one column with no '
            'character in them. The lost thing is on the square where they '
            'cross. Exactly one character is in that area, and that character '
            '**found** it.',
    },
    BookModeLine.example => switch (mode) {
      Mode.detective =>
        'On this 3×3 grid, Anna is in row 1 and column 2, and Ben is in '
            'row 3 and column 1. The ruby goes on the square where row 2 and '
            "column 3 cross. Ben is the only person in the ruby's area, so he "
            'found it.',
      Mode.cat =>
        'On this 3×3 grid, Anna is in row 1 and column 2, and Ben is in '
            'row 3 and column 1. The mouse goes on the square where row 2 and '
            "column 3 cross. Ben is the only cat in the mouse's area, so he "
            'found it.',
      Mode.christmas =>
        'On this 3×3 grid, Juniper is in row 1 and column 2, and Tinsel '
            'is in row 3 and column 1. The star goes on the square where row '
            "2 and column 3 cross. Tinsel is the only character in the star's "
            'area, so Tinsel found it.',
    },
    // The first two of the three examples (owner, 2026-12-10, TODO 295: one
    // per step). PROPOSED COPY.
    BookModeLine.exampleRead => switch (mode) {
      Mode.detective || Mode.cat =>
        'Anna says she was in **column 2**. Her statement allows the three '
            'ticked squares and no other. Read every card this way.',
      Mode.christmas =>
        'Juniper says she was in **column 2**. Her statement allows the '
            'three ticked squares and no other. Read every card this way.',
    },
    BookModeLine.examplePlace => switch (mode) {
      Mode.detective =>
        'Anna also says she was in the **Kitchen**, the top row. Only one '
            'square is in both column 2 and the Kitchen, so she goes there. '
            'Cross out the other squares of her row and column: nobody else '
            'can be in them.',
      Mode.cat =>
        'Anna also says she was in the **Kitchen**, the top row. Only one '
            'square is in both column 2 and the Kitchen, so she goes there. '
            'Cross out the other squares of her row and column: no other cat '
            'can be in them.',
      Mode.christmas =>
        'Juniper also says she was in the **Kitchen**, the top row. Only one '
            'square is in both column 2 and the Kitchen, so she goes there. '
            'Cross out the other squares of her row and column: no other '
            'character can be in them.',
    },
    BookModeLine.onePerLine => switch (mode) {
      Mode.detective => 'At most one person per row and column.',
      Mode.cat => 'At most one cat per row and column.',
      Mode.christmas => 'At most one character per row and column.',
    },
    // Per story (owner, 2026-12-09, B4); the detective's as before.
    BookModeLine.canBeOnLead => switch (mode) {
      Mode.detective => 'You can be on:',
      Mode.cat => 'Cats can be on:',
      Mode.christmas => 'Characters can be on:',
    },
    BookModeLine.nobodyOnLead => switch (mode) {
      Mode.detective => 'Nobody can be on:',
      Mode.cat => 'No cat can be on:',
      Mode.christmas => 'No character can be on:',
    },
  };

  @override
  String bookCase(int number) => 'Case $number';

  @override
  String bookChapter(int number) => 'Chapter $number';

  @override
  String bookPage(String page) => 'page $page';

  @override
  String bookPageAfter(String page) => ': page $page.';

  @override
  String bookSquares(int squares, [int? most]) =>
      most == null || most == squares
      ? '$squares squares'
      : '$squares or $most squares';

  @override
  String bookTitleCounts(int cases, int places, String from, String to) =>
      '${_n(cases, 'case')}  ·  ${_n(places, 'place')}  ·  from $from to $to';

  @override
  String bookAsk(CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    return 'Who ${findDid(find)} the ${findName(find)}?';
  }

  @override
  String bookVolume(int number) => 'Volume $number';

  /// On the card of the book icon (2026-12-09, TODO 285; APP-UX-036).
  /// PROPOSED COPY.
  @override
  String bookEdition(int number) => 'Edition $number';

  /// "English" for the British book (owner, 2026-12-08: "Ruby Detective
  /// Sudoku · Christmas · Volume 1 · English"); en_us.dart says "English
  /// (US)".
  @override
  String bookLanguage() => 'English';

  @override
  String bookPromoCover(int cases, int places) =>
      '${_n(cases, 'case')}  ·  ${_n(places, 'place')}  ·  A4 and Letter';

  @override
  String bookPromoPages(int pages) => '${_n(pages, 'page')}, full colour';

  @override
  String bookPromoCases(int cases, int chapters) =>
      '${_n(cases, 'case')} in ${_n(chapters, 'chapter')}';

  @override
  String bookFromTo(String from, String to) => 'From $from to $to';

  /// "1 case", "60 cases" (ChatGPT review of en-US, 2026-12-08: the books
  /// never count one, but the wording is asked for one).
  String _n(int n, String one) => '$n ${n == 1 ? one : '${one}s'}';

  @override
  String? plainTermText(String id, Mode mode) => switch (id) {
    'rowcol' => switch (mode) {
      Mode.detective =>
        'Columns and rows carry **numbers**, written below and to the left of the '
            'grid: '
            'columns from the left, rows from the top. A square is named by '
            'both: **column 3, row 2**. At most one person can be in each row '
            'and each column.',
      Mode.cat =>
        'Columns and rows carry **numbers**, written below and to the left of the '
            'grid: '
            'columns from the left, rows from the top. A square is named by '
            'both: **column 3, row 2**. At most one cat can be in each row '
            'and each column.',
      Mode.christmas =>
        'Columns and rows carry **numbers**, written below and to the left of the '
            'grid: '
            'columns from the left, rows from the top. A square is named by '
            'both: **column 3, row 2**. At most one character can be in each row '
            'and each column.',
    },
    'others' => switch (mode) {
      Mode.detective =>
        "Don't count the speaker. Count the ruby along with the other "
            'people in the area only if the statement says to include it. If '
            'the statement names a group, such as people with hats, count '
            'only that group. **Exactly 1 other** means one other, no more '
            'and no less.',
      Mode.cat =>
        "Don't count the speaker. Count the mouse along with the other "
            'cats in the area only if the statement says to include it. If '
            'the statement names a group, such as cats with hats, count only '
            'that group. **Exactly 1 other** means one other, no more and no '
            'less.',
      Mode.christmas =>
        "Don't count the speaker. Count the star along with the other "
            'characters in the area only if the statement says to include it. If '
            'the statement names a group, such as characters with hats, count '
            'only that group. **Exactly 1 other** means one other, no more '
            'and no less.',
    },
    'only' => switch (mode) {
      Mode.detective =>
        'The speaker is the only person who fits the statement. If it '
            'also says the lost thing does not fit, use that too.',
      Mode.cat =>
        'The speaker is the only cat who fits the statement. If it also '
            'says the mouse does not fit, use that too.',
      Mode.christmas =>
        'The speaker is the only character who fits the statement. If it '
            'also says what is lost does not fit, use that too.',
    },
    'general' => switch (mode) {
      Mode.detective =>
        "A statement above the people's cards is always true. Read it to "
            'see who or what it includes.',
      Mode.cat =>
        "A statement above the cats' cards is always true. Read it to see "
            'who or what it includes.',
      Mode.christmas =>
        "A statement above the characters' cards is always true. Read it to "
            'see who or what it includes.',
    },
    _ => null,
  };
}
