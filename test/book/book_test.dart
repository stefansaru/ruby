// Draws what the printed books are made of (docs/features/Books.md): the
// map of every case, its solved map, the pictures of the glossary, and one
// JSON file per book with every word a page shows. tool/make_book.py lays
// the pages out from these.
//
// It only runs when RUBY_BOOK names a folder (the gates leave it alone):
//
//   dart run tool/make_book_cases.dart
//   RUBY_BOOK=output/book RUBY_BOOK_LANGS=ro,en-US flutter test test/book/book_test.dart
//
// or all of it with `py -3 tool/make_books.py`. A book is made in every
// language of the menu, or in those RUBY_BOOK_LANGS names (owner,
// 2026-12-08; APP-L10N-004): a picture with words on it (a map with its
// area names, a solved map, a picture of a word) once per language under
// `<code>/`, a picture without words (a head on a card) once for all.
//
// The pictures come from the game's own widgets, so a printed map is the
// map the app draws.

import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/books/books.dart';
import 'package:ruby/data/periods.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/book_code.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lesson_people.dart' show lessonSquare;
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/gen/gen_book.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/theme/palette.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/piece.dart';
import 'package:ruby/widgets/term_picture.dart';

import 'book_openings.dart';

String hex(Color c) =>
    '#${(c.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';

/// The languages the books are made in: those RUBY_BOOK_LANGS names
/// ("ro,en-US", any case), else every language of the menu.
List<Language> bookLanguages(String? names) {
  if (names == null || names.trim().isEmpty) return availableLanguages;
  return <Language>[
    for (final name in names.split(','))
      if (name.trim().isNotEmpty)
        Language.values.firstWhere(
          (Language l) => l.code.toLowerCase() == name.trim().toLowerCase(),
          orElse: () => throw ArgumentError('no language $name'),
        ),
  ];
}

/// The pictures without words already drawn by this run, by key: a head is
/// the same in every language.
final Map<String, String> _faces = <String, String>{};

void main() {
  final out = Platform.environment['RUBY_BOOK'];
  final languages = bookLanguages(Platform.environment['RUBY_BOOK_LANGS']);
  // RUBY_BOOK_REUSE keeps every picture already drawn and writes the words
  // afresh: after a change of the books' own words only, a run of minutes
  // and not of an hour (2026-12-08). Never after a change of the art, the
  // grid or a name on a map.
  final reuse = Platform.environment['RUBY_BOOK_REUSE'] != null;

  test('APP-L10N-004 the worked example of the rules page: the find on row '
      '2, column 3, alone in its area with the second person', () {
    for (final mode in Mode.values) {
      final c = exampleCase(mode);
      final pos = c.solution!;
      final find = c.cells[pos[c.silent]];
      expect((find.row, find.col), (1, 2), reason: mode.name);
      final first = c.cells[pos[0]];
      final second = c.cells[pos[1]];
      expect((first.row, first.col), (0, 1), reason: mode.name);
      expect((second.row, second.col), (2, 0), reason: mode.name);
      expect(second.area, find.area, reason: mode.name);
      expect(first.area, isNot(find.area), reason: mode.name);
      expect(c.answerIn(pos), 1, reason: mode.name);
    }
  });

  test("APP-L10N-004 the books' own pictures of three words (2026-12-09): the "
      'stools of a statement about everyone crossed out and the rest open; '
      'under no touching the squares next to Ben and the find crossed out '
      'and four left to Anna; Ben off the row his false statement names', () {
    for (final mode in Mode.values) {
      final own = bookPictures(mode);
      expect(own.keys, <String>['general', 'notouch', 'liar']);
      for (final p in own.values) {
        expect(p.example, isNot(contains('[[')), reason: mode.name);
        expect(p.example.trim(), isNotEmpty, reason: mode.name);
      }
      final general = own['general']!.picture;
      expect(general.no, hasLength(3), reason: mode.name);
      expect(general.yes, hasLength(13), reason: mode.name);
      expect(general.placed, isEmpty, reason: mode.name);
      final notouch = own['notouch']!.picture;
      final squares = <int, String>{
        for (final Cell x in notouch.c.cells)
          x.index: '${String.fromCharCode(65 + x.col)}${x.row + 1}',
      };
      expect(notouch.yes.map((int x) => squares[x]).toSet(), <String>{
        'D1',
        'D3',
        'A4',
        'C4',
      }, reason: mode.name);
      expect(notouch.no.map((int x) => squares[x]).toSet(), <String>{
        'A1',
        'C1',
        'A3',
        'C3',
        'D4',
      }, reason: mode.name);
      expect(own['notouch']!.example, contains('**'), reason: mode.name);
      final liar = own['liar']!.picture;
      expect(liar.yes, hasLength(4), reason: mode.name);
      final benAt = liar.c.cells[liar.placed[1]!];
      expect(benAt.row, 2, reason: mode.name);
      expect(liar.yes.contains(liar.placed[1]), isFalse, reason: mode.name);
    }
    // Christmas speaks of its own lost thing, never of the ruby.
    for (final p in bookPictures(Mode.christmas).values) {
      expect(p.example.toLowerCase(), isNot(contains('ruby')));
    }
  });

  test('APP-L10N-004 the books are made in every language of the menu, or in '
      'those RUBY_BOOK_LANGS names', () {
    expect(bookLanguages(null), availableLanguages);
    expect(bookLanguages('ro, en-us'), <Language>[Language.ro, Language.enUs]);
    expect(() => bookLanguages('xx'), throwsArgumentError);
  });

  if (out != null) {
    // What a run made, for tool/make_book.py to read.
    File('$out/langs.json')
      ..createSync(recursive: true)
      ..writeAsStringSync(
        jsonEncode(<String>[for (final l in languages) l.code]),
      );
  }

  for (final language in languages) {
    testWidgets('the pictures and words of the books in ${language.code}, when '
        'RUBY_BOOK is set', (WidgetTester tester) async {
      if (out == null) return;
      // Every word in the book's own language (APP-L10N-004); English (UK)
      // only until 2026-12-08.
      setLanguage(language);
      addTearDown(() => setLanguage(Language.enGb));
      final code = language.code;
      await tester.runAsync(Art.load);
      final art = Art.loaded.value!;
      // The books are set in the game's own four faces (owner, 2026-12-01:
      // "Use the game's pixel fonts"), each in the job it has in the game
      // (lib/theme/faces.dart): Tiny5 for the names of the areas and the
      // numbers round a grid, Geist Pixel for a letter on a disc. The test
      // runner has none of them and draws a face it does not have as black
      // boxes, so each is loaded from assets/fonts, and a missing file fails
      // the run: a book without its faces is not a book.
      //
      // `paperFace` is what `CaseGrid` writes everything in when it is told
      // `onPaper`; only the solved maps are drawn that way (below), and what
      // matters on them is the letter on a disc, so it is Geist Pixel here.
      for (final (String family, String name) in <(String, String)>[
        (textFace, 'VT323-Regular.ttf'),
        (boldFace, 'Jersey15-Regular.ttf'),
        (tinyFace, 'Tiny5.ttf'),
        (gridFace, 'GeistPixel-Square.ttf'),
        (paperFace, 'GeistPixel-Square.ttf'),
      ]) {
        final font = File('assets/fonts/$name');
        expect(font.existsSync(), isTrue, reason: 'no ${font.path}');
        final loader = FontLoader(family)
          ..addFont(
            Future<ByteData>.value(font.readAsBytesSync().buffer.asByteData()),
          );
        await tester.runAsync(loader.load);
      }
      tester.view.physicalSize = const Size(1400, 1400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      Future<void> shoot(
        Widget child,
        double width,
        String path, {
        double ratio = 2,
      }) async {
        if (reuse && File(path).existsSync()) return;
        final key = GlobalKey();
        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData(fontFamily: textFace),
            home: Material(
              color: Colors.white,
              child: Align(
                alignment: Alignment.topLeft,
                child: RepaintBoundary(
                  key: key,
                  child: SizedBox(
                    width: width,
                    child: DefaultTextStyle(
                      style: const TextStyle(
                        fontFamily: textFace,
                        color: Colors.black,
                      ),
                      child: child,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull, reason: path);
        await tester.runAsync(() async {
          final boundary =
              key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final image = await boundary.toImage(pixelRatio: ratio);
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          File(path)
            ..createSync(recursive: true)
            ..writeAsBytesSync(bytes!.buffer.asUint8List());
        });
      }

      for (final book in books) {
        final file = File('$out/cases/$book.txt');
        if (!file.existsSync()) continue;
        final mode = Mode.values.byName(book);
        // The pictures of the words carry the names of their objects and
        // areas, and since 2026-12-08 the drawing of the book's own find
        // (the "Area" picture): one set per language and book.
        for (final term in glossary) {
          final picture = TermPicture.of(term);
          if (picture == null) continue;
          await shoot(
            TermPictureView(picture, mode: mode),
            picture.c.grids.length > 1 ? 560 : 320,
            '$out/$code/terms/$book/${term.id}.png',
          );
        }
        // The books' own pictures of three words the game's glossary
        // explains without one (owner, 2026-12-09, TODO 281).
        final own = bookPictures(mode);
        for (final entry in own.entries) {
          await shoot(
            GridPictureView(entry.value.picture),
            320,
            '$out/$code/terms/$book/${entry.key}.png',
          );
        }
        // The worked example of the rules page (owner, 2026-12-08, the
        // review of the en-US book): a 3x3 grid of two areas, two people
        // and the find, solved, drawn as the solutions are.
        final example = exampleCase(mode);
        final shown = CaseSession(example);
        for (var p = 0; p < example.people.length; p++) {
          shown.pos[p] = example.solution![p];
        }
        await shoot(
          CaseGrid(
            session: shown,
            gridIndex: 0,
            onTapCell: (_) {},
            mode: mode,
            onPaper: true,
            solidTabs: true,
          ),
          420,
          '$out/$code/$book/example.png',
        );
        // The two examples before it (owner, 2026-12-10, TODO 295: one per
        // step), on the same grid, drawn as the pictures of the words are:
        // "Read", the three squares of column 2 ticked for Anna's statement;
        // "Place", Anna on the one square of column 2 in the Kitchen (the
        // top row), the rest of her row and column crossed out.
        final column2 = <int>{
          for (final Cell x in example.cells)
            if (x.col == 1) x.index,
        };
        final annaAt = example.cells
            .firstWhere((Cell x) => x.row == 0 && x.col == 1)
            .index;
        final steps = <String, GridPicture>{
          'read': GridPicture(
            c: example,
            yes: column2,
            find: findOf(example, mode),
            mode: mode,
          ),
          'place': GridPicture(
            c: example,
            placed: <int, int>{0: annaAt},
            no: <int>{
              for (final Cell x in example.cells)
                if ((x.row == 0 || x.col == 1) && x.index != annaAt) x.index,
            },
            find: findOf(example, mode),
            mode: mode,
          ),
        };
        for (final entry in steps.entries) {
          await shoot(
            GridPictureView(entry.value),
            320,
            '$out/$code/$book/example_${entry.key}.png',
          );
        }
        final places = bookSettings(book);
        final cases = <Map<String, Object?>>[];
        // The cases with no code (below): not numbered, or not the app's.
        final uncoded = <String>[];
        // The picture of a person on their card, drawn once per book for all
        // languages: the same person with the same looks is the same picture
        // in every case, and a head carries no words.
        final faces = _faces;
        // The objects each place's cases lay, for its "What you will see"
        // page: only those (owner, 2026-12-19, "Only those in the cases";
        // every object of the place until then, many met on no grid).
        final kindsUsed = <String, Set<String>>{};
        // The opening of each kind that shows best alone, per place
        // (book_openings.dart).
        final openingPicks = <String, Map<String, OpeningCut>>{};
        for (final text in file.readAsStringSync().split('\n====\n')) {
          final c = parseCase(text);
          kindsUsed.putIfAbsent(c.setting, () => <String>{}).addAll(<String>{
            for (final Cell x in c.cells)
              if (x.kind >= 0) c.kinds[x.kind].name,
          });
          for (final o in c.openings) {
            final pick = openingCut(c, o);
            final picks = openingPicks.putIfAbsent(
              c.setting,
              () => <String, OpeningCut>{},
            );
            final id = openingId(o);
            if (picks[id] == null || pick.score > picks[id]!.score) {
              picks[id] = pick;
            }
          }
          final find = findOf(c, mode);
          // The case's code (docs/features/BookCodes.md, 2026-12-09): the
          // code of the app's case with this very text, so that a book
          // never prints a code that opens another grid (since 2026-12-11
          // the case of a slot is made again with the packs).
          // Not named `code`: that is the language's, and the maps and
          // solved maps are filed under it (2026-12-09: a `code` here hid
          // it, and the maps of every language went under the case's code
          // and were drawn once, in the first language's words).
          // A case not yet numbered, or not the app's, has no code (null):
          // the words and pictures are made before the numbering since
          // 2026-12-09, so that `make_book.py --order-only` can give it the
          // page order; a batch of PDFs with a case without a code fails
          // there (`make_one`).
          final caseCode = bookCodeByText[text.trim()];
          if (caseCode == null) uncoded.add(c.id);
          // Who is on a card is shown as the game shows them since
          // 2026-12-01: their own head with their looks laid over it, the
          // thing to find as its drawing, a lettered disc for whoever has no
          // drawing. The same painter as the game's cards (`PieceView`), so
          // a book never shows a look the case did not give. The letter to
          // write on the map is added beside the head by tool/make_book.py.
          final faceOf = <String>[];
          final lettered = <bool>[];
          for (var p = 0; p < c.people.length; p++) {
            final person = c.people[p];
            final piece = pieceOf(art, person, mode, find, heads: true);
            final drawn = piece.image != null;
            final key = <String>[
              person.name,
              ...person.traits.toList()..sort(),
              if (person.isSilent) find.key,
              // A disc is of the colour of the person's place in the case.
              if (!drawn) 'disc$p',
            ].join('_').toLowerCase().replaceAll(' ', '_');
            if (!faces.containsKey('$book/$key')) {
              faces['$book/$key'] = '$book/faces/$key.png';
              await shoot(
                drawn
                    // A portrait with no circle, no ring and no edge, its
                    // tile filling the picture (owner, 2026-12-02, problem
                    // 37: "just show the portraits as big as the circle
                    // itself and remove the circle"). The find likewise,
                    // without its gold ring: on a card its grey card and its
                    // sentence already say it is silent.
                    ? SizedBox.square(
                        dimension: 240,
                        child: CustomPaint(painter: _Portrait(piece)),
                      )
                    // Whoever has no drawing stays a lettered disc: the disc
                    // is the piece itself, not a frame round a portrait.
                    : Padding(
                        padding: const EdgeInsets.all(24),
                        child: PieceView(
                          piece: piece,
                          colour: person.isSilent
                              ? Colors.black87
                              : personColor(p),
                          letter: pieceLetter(person, find),
                          size: 192,
                          face: gridFace,
                        ),
                      ),
                240,
                '$out/${faces['$book/$key']}',
              );
            }
            faceOf.add(faces['$book/$key']!);
            lettered.add(!drawn);
          }
          // The map as the player meets it: nobody placed.
          final empty = CaseSession(c);
          final solved = CaseSession(c);
          for (var p = 0; p < c.people.length; p++) {
            solved.pos[p] = c.solution![p];
          }
          // Nobody is "selected" on paper.
          final maps = <String>[];
          final plain = <String>[];
          final answers = <String>[];
          for (var g = 0; g < c.grids.length; g++) {
            final tag = c.grids.length > 1 ? '_$g' : '';
            await shoot(
              // Not `onPaper`: with nobody placed the game's own grid is
              // already what a page needs (no crosses, no ring, no marks),
              // and it writes each thing in its own face.
              CaseGrid(
                session: empty,
                gridIndex: g,
                onTapCell: (_) {},
                mode: mode,
                // The tabs of the area names solid, not see-through as in
                // the game: a thin edge of a letter is lost in print (B1's
                // decision, 2026-12-02).
                solidTabs: true,
              ),
              1100,
              '$out/$code/$book/maps/${c.id}$tag.png',
            );
            // The same map unlit, for the grey "Try ideas here" grid: no
            // shade indoors and no light of lamps or windows (APP-UX-037),
            // which left its floors too bright to read once made grey
            // (owner, 2026-12-18: "please ensure that the lighting effects
            // are disabled").
            await shoot(
              CaseGrid(
                session: empty,
                gridIndex: g,
                onTapCell: (_) {},
                mode: mode,
                solidTabs: true,
                lit: false,
              ),
              1100,
              '$out/$code/$book/maps_plain/${c.id}$tag.png',
            );
            await shoot(
              // The solved map without the numbers round it and with the
              // magnifying glass over the find (owner, 2026-12-10, TODO
              // 297); numbered, without the glass, until then.
              CaseGrid(
                session: solved,
                gridIndex: g,
                onTapCell: (_) {},
                mode: mode,
                onPaper: true,
                solidTabs: true,
                numbers: false,
                glass: c.solution![c.silent],
              ),
              500,
              '$out/$code/$book/solved/${c.id}$tag.png',
            );
            maps.add('$code/$book/maps/${c.id}$tag.png');
            plain.add('$code/$book/maps_plain/${c.id}$tag.png');
            answers.add('$code/$book/solved/${c.id}$tag.png');
          }
          final setting = places.firstWhere(
            (SettingDef s) => s.id == c.setting,
          );
          // `book-<book>-<chapter>-<n>`: a place can have several chapters.
          final chapter = int.parse(c.id.split('-')[2]);
          final culprit = c.answerIn(c.solution!);
          cases.add(<String, Object?>{
            'id': c.id,
            // Printed right-aligned on the case's heading line and with its
            // solution, "App code 482-913" (BookLine.appCode).
            'code': caseCode == null ? null : formatBookCode(caseCode),
            'chapter': chapter,
            // No title: the titles left the books on 2026-12-05 (owner;
            // APP-UX-025).
            'setting': setting.id,
            'tier': tierLabel(tierOfBookCase(c.id, book)),
            // The level as the contents list it: "very easy".
            'level': words.bookLevel(tierOfBookCase(c.id, book)),
            'rows': c.grids.first.rows,
            'cols': c.grids.first.cols,
            'find': find.key,
            // How many the line under the case's head counts: "4 people".
            // The silent piece is a thing and is not counted, but the kitten
            // is a cat, and a cat case about it counts it with the cats
            // (owner, 2026-12-07, problem 132: "there are actually +1 cats,
            // so instead of 3 cats, should be 4 cats").
            'counted': c.people.length - (catFind(mode, find) ? 0 : 1),
            // The same count in words: "4 people", "4 pisici".
            'cast': words.bookCast(
              c.people.length - (catFind(mode, find) ? 0 : 1),
              mode,
            ),
            'maps': maps,
            // The unlit maps, one per grid, for the practice grids.
            'plain': plain,
            'solved': answers,
            // The case's rules in the case's own story: the cats' climbing
            // and water lines need the mode (until 2026-12-07 the books asked
            // for the detective's and had none of them), cut into pieces so
            // that the links of an area or an object print as plain words.
            'rules': <Object>[
              for (final String rule in describeRules(c, mode))
                // The cats' climbing line names objects the line "Cats can
                // be on:" already lists (owner, 2026-12-10, TODO 302:
                // "ensure no duplicates"): the books leave it out. The
                // game keeps it, having no such list.
                if (mode != Mode.cat || rule != words.catsClimbLine(c))
                  spans(plainSpans(rule)),
            ],
            // The objects on this grid, for the lines under the case's head.
            // "On" is what a piece of this case may be on: a cat may sit on
            // what blocks a person (GEN-073).
            'kinds': <Map<String, Object?>>[
              for (var k = 0; k < c.kinds.length; k++)
                if (c.cells.any((Cell x) => x.kind == k))
                  <String, Object?>{
                    'name': c.kinds[k].name,
                    // As the statements say it: "Christmas tree", not the
                    // key "fir tree" (printed as the key until 2026-12-07).
                    'said': words.name(NameKind.object, c.kinds[k].name),
                    'on': c.canBeOnKind(k),
                  },
            ],
            'general': <Object>[
              for (final Clue clue in c.clues)
                if (clue.subject == null) spans(linkedClue(c, clue, mode)),
            ],
            // The glossary terms this case uses, its rules included.
            'terms': <String>{
              for (final Clue clue in c.clues) ...termsOfClue(clue, c),
              if (c.noTouch) 'notouch',
              if (c.liar) 'liar',
              if (c.grids.length > 1) 'twogrids',
            }.toList(),
            'people': <Map<String, Object?>>[
              for (var p = 0; p < c.people.length; p++)
                () {
                  final person = c.people[p];
                  return <String, Object?>{
                    'letter': pieceLetter(person, find),
                    'hasLetter': hasLetter(person, find),
                    'name': pieceTitle(c, p, mode),
                    'silent': person.isSilent,
                    // What follows the name: " (hat, glasses)".
                    'traitsNote': person.isSilent && !find.named
                        ? ''
                        : words.traitsNote(person.traits),
                    'colour': person.isSilent ? '#222222' : hex(personColor(p)),
                    'face': faceOf[p],
                    // The picture is already a disc with the letter on it.
                    'lettered': lettered[p],
                    'says': person.isSilent
                        ? <Object>[spans(plainSpans(describeSilent(c, mode)))]
                        : <Object>[
                            for (final Clue clue in c.clues)
                              if (clue.subject == p)
                                spans(linkedClue(c, clue, mode)),
                          ],
                  };
                }(),
            ],
            'answer': describeSolved(c, c.solution!, mode),
            // What the reader writes the answer under: "Who found the
            // ruby?", "Who found the mouse?" (every case is about a thing
            // since 2026-12-02, GEN-059; found, not taken, since 2026-12-07).
            // Proposed copy, the books' own, in the wording since 2026-12-08.
            'ask': words.bookAsk(c, mode),
            'culprit': culprit < 0 ? '' : c.people[culprit].name,
            'squares': <String, String>{
              for (var p = 0; p < c.people.length; p++)
                // As a reader would say it: "column 2, row 3". The maps of
                // the book carry numbers on their columns since 2026-12-01.
                pieceLetter(c.people[p], find): words.square(c, c.solution![p]),
            },
          });
        }
        // A cat case about the kitten counts it with the cats, and only such
        // a case (owner, 2026-12-07); the cat book has the kitten six times.
        for (final x in cases) {
          final people = (x['people']! as List<Object?>).length;
          final kitten = catFind(mode, findFor(x['id']! as String, null, mode));
          expect(
            x['counted'],
            kitten ? people : people - 1,
            reason: '${x['id']}',
          );
        }
        if (mode == Mode.cat) {
          expect(cases.where((x) => x['find'] == 'kitten'), isNotEmpty);
        }
        // The doors and windows, each cut from a map of its chapter, the
        // picture as wide as a tile's picture is (book_openings.dart).
        for (final MapEntry(key: place, value: picks) in openingPicks.entries) {
          for (final MapEntry(key: id, value: pick) in picks.entries) {
            await shoot(
              CutView(
                cut: pick.cut,
                width: 1100,
                child: CaseGrid(
                  session: CaseSession(pick.c),
                  gridIndex: pick.c.cells[pick.opening.cell].grid,
                  onTapCell: (_) {},
                  mode: mode,
                  scene: true,
                ),
              ),
              pick.cut.width,
              '$out/$code/$book/openings/${place}_$id.png',
              ratio: 640 / pick.cut.width,
            );
          }
        }
        final json = <String, Object?>{
          'book': book,
          'language': code,
          'howToPlay': <String>[
            for (final step in <BookModeLine>[
              BookModeLine.step1,
              BookModeLine.step2,
              BookModeLine.step3,
            ])
              words.bookModeLine(step, mode),
          ],
          // The three worked examples of the rules page in the order of
          // the steps (owner, 2026-12-10, TODO 295); one, the last, until
          // then under the key `example`.
          'examples': <String>[
            '$code/$book/example_read.png',
            '$code/$book/example_place.png',
            '$code/$book/example.png',
          ],
          'words': bookWords(mode, cases, places),
          'terms': <Map<String, Object?>>[
            for (final term in glossary)
              () {
                final picture = TermPicture.of(term);
                // The books' own picture of a word, where the glossary
                // has none (2026-12-09, TODO 281).
                final mine = own[term.id];
                return <String, Object?>{
                  'id': term.id,
                  'title': term.title,
                  'text': termText(term, mode),
                  'picture': picture == null && mine == null
                      ? null
                      : '$code/terms/$book/${term.id}.png',
                  'wide': (picture?.c.grids.length ?? 1) > 1,
                  // A picture of the whole board has no statement.
                  // In the language's quote marks (owner, 2026-12-19);
                  // the book puts the label and the lightbulb before it.
                  'example': switch (picture == null
                      ? mine?.example
                      : picture.whole
                      ? null
                      : picture.example(mode)) {
                    final String e => words.quoteExample(e),
                    null => null,
                  },
                };
              }(),
          ],
          'chapters': <Map<String, Object?>>[
            for (final setting in places)
              <String, Object?>{
                'id': setting.id,
                // The place whose strip heads the chapter: its own, or its
                // base's while a copy in another period has none (GEN-095,
                // `placeTopOf`; 2026-12-11).
                'strip':
                    File('assets/art/ui/place_tops/${setting.id}.png')
                            .existsSync() ||
                        setting.base == null
                    ? setting.id
                    : setting.base,
                // As the game's lists say the place (2026-12-08).
                'name': words.name(NameKind.place, setting.id),
                // The names as the statements and the grids say them.
                'areas': <String>[
                  for (final a in setting.areas)
                    words.name(NameKind.area, a.name, place: setting.id),
                ],
                'objects': <Map<String, Object?>>[
                  for (final k in setting.kinds)
                    if (kindsUsed[setting.id]?.contains(k.name) ?? false)
                      <String, Object?>{
                        'name': k.name,
                        'said': words.name(NameKind.object, k.name),
                        'on': k.sit,
                        // How many squares it covers; two numbers for a name
                        // with two shapes (GEN-046).
                        'squares': <int>{
                          for (final Shape s in k.shapes) s.squares,
                        }.toList(),
                        // "2 squares", "2 or 3 squares"; empty for one square.
                        'squaresNote': squaresNote(<int>{
                          for (final Shape s in k.shapes) s.squares,
                        }),
                        // The kept board drawing where the old first one
                        // left the game (owner, 2026-12-13; Art.wideName),
                        // the place's period's own where it has one: the
                        // drawing the board lays (APP-AST-007, 2026-12-19).
                        'art': art.bookArt(k.name, periodOf(setting.id)),
                        // The other drawings a grid may show of a one-square
                        // object (APP-UX-013), beside the first, so that two
                        // rocks drawn apart are read as one "rock" (owner,
                        // 2026-12-08, the review of the en-US book).
                        'more': art.wide(k.name) != null
                            ? <String>[]
                            : <String>{
                                    for (var v = 1; v <= 2; v++)
                                      if (art.bookArt(
                                            k.name,
                                            periodOf(setting.id),
                                            v,
                                          )
                                          case final String n)
                                        n,
                                  }
                                  .where(
                                    (String n) =>
                                        n !=
                                        art.bookArt(
                                          k.name,
                                          periodOf(setting.id),
                                        ),
                                  )
                                  .toList(),
                      },
                ],
                // The doors and windows its cases have, in their own part
                // of the page, as the board draws them (owner, 2026-12-19;
                // among the objects nobody can be on, in the fallback
                // drawings objects/door, door_open and window, from
                // 2026-12-11 until then).
                'openings': <Map<String, Object?>>[
                  for (final id in openingIds)
                    if (openingPicks[setting.id]?[id] != null)
                      <String, Object?>{
                        'name': id,
                        'said': termOf(id).title,
                        'picture': '$code/$book/openings/${setting.id}_$id.png',
                      },
                ],
              },
          ],
          'cases': cases,
        };
        File('$out/$code/$book/book.json')
          ..createSync(recursive: true)
          ..writeAsStringSync(const JsonEncoder.withIndent(' ').convert(json));
        if (uncoded.isNotEmpty) {
          // ignore: avoid_print
          print(
            '$code/$book: ${uncoded.length} cases without a code, not the '
            "app's or not numbered (run `dart run tool/make_book_cases.dart`; "
            'or `py -3 tool/make_book.py --order-only`, then '
            '`dart run tool/number_book.dart --book=all`): '
            '${uncoded.join(', ')}',
          );
        }
      }
    }, timeout: const Timeout(Duration(minutes: 30)));
  }
}

/// The case of the worked example on the rules page (owner, 2026-12-08):
/// a 3x3 grid, the Kitchen on top and the Hall under it; the first person
/// on row 1, column 2, the second on row 3, column 1, and the find on row
/// 2, column 3, in the Hall with the second. The two are Anna and Ben, or
/// Juniper and Tinsel at Christmas, as `BookModeLine.example` says. It is
/// no case of a book: it shows the last step only.
CaseDef exampleCase(Mode mode) {
  final christmas = mode == Mode.christmas;
  final (String a, String b, String v) = christmas
      ? ('J', 'T', '?')
      : ('A', 'B', 'V');
  return parseCase(
    <String>[
      'case book-example',
      'title The Worked Example',
      'setting home',
      if (christmas) 'lost star',
      'area K Kitchen',
      'area H Hall',
      'grid Home 3 3',
      'K.. K.. K..',
      'H.. H.. H..',
      'H.. H.. H..',
      if (christmas) ...<String>[
        'person J Juniper f',
        'person T Tinsel m',
        'silent ? Star m',
      ] else ...<String>[
        'person A Anna f',
        'person B Ben m',
        'silent V Vera f',
      ],
      'solution $a=1:1:2 $b=1:3:1 $v=1:2:3',
    ].join('\n'),
  );
}

/// A picture the books draw themselves for a word the game's glossary
/// explains without one, and the line under it.
typedef BookPicture = ({GridPicture picture, String example});

/// The books' own pictures of three words (owner, 2026-12-09, TODO 281:
/// "add some examples for 'Statements about everyone', 'No touching', 'One
/// false statement'", "a picture and a worked line each, as the other
/// words"), by the word's id. The scenes are in the case text format, as
/// the glossary's are, with the glossary's cast (Anna, Ben and the thing
/// to find) in every story; the squares lit and crossed out are worked out
/// from the case's own rules, so a picture cannot disagree with the rule it
/// shows. The line under a picture is the engine's own sentence where there
/// is one (the statement about everyone, the no-touching rule line); under
/// the false statement it is the books' own `BookLine.liarExample`. The
/// game's glossary shows these three words without a picture still.
Map<String, BookPicture> bookPictures(Mode mode) {
  const people = 'person A Anna f\nperson B Ben m\nsilent V Vera f';
  CaseDef scene(String id, String grid, String after) => parseCase(
    'case book-$id\ntitle $id\nsetting home\n$grid\n$people\n$after',
  );
  // A Christmas example is told with a Christmas lost thing, as the
  // glossary's are (`TermPicture`): no card at Christmas speaks of the ruby.
  CaseDef told(CaseDef c) => mode == Mode.christmas && c.lost == null
      ? c.copyWith(lost: lostThings.first)
      : c;
  Find shown(CaseDef c) => mode == Mode.christmas && c.lost == null
      ? lostFind(lostThings.first)
      : findOf(c, mode);
  int who(CaseDef c, String id) =>
      c.people.indexWhere((Person p) => p.id == id);
  GridPicture picture(
    CaseDef c, {
    required Set<int> yes,
    Map<int, int> placed = const <int, int>{},
    Set<int> no = const <int>{},
  }) => GridPicture(
    c: c,
    placed: placed,
    yes: yes,
    no: no,
    find: shown(c),
    mode: mode,
  );

  // Statements about everyone: "No one was on a stool, and the ruby wasn't
  // there either." Nobody is placed; the stools are crossed out and every
  // other square is open to everyone.
  final general = scene('general', '''
area K Kitchen
area G Garden
kind c sit stool
grid Home 4 4
K.. Kc. G.. G..
K.. K.. G.. G..
K.. K.. G.. Gc.
Kc. K.. G.. G..''', 'clue * count 0 on c');
  final stools = <int>{
    for (final Cell x in general.cells)
      if (x.kind >= 0) x.index,
  };

  // No touching: Ben on B2 and the thing to find on E5; Anna may be on any
  // square not in their rows and columns and not next to either, not even
  // diagonally. The squares a newcomer would still count, those touching
  // one of them at a corner, are crossed out.
  final notouch = scene('notouch', '''
area K Kitchen
grid Home 5 5
K.. K.. K.. K.. K..
K.. K.. K.. K.. K..
K.. K.. K.. K.. K..
K.. K.. K.. K.. K..
K.. K.. K.. K.. K..''', 'rule notouch\nclue A is in K');
  final ben = lessonSquare(notouch, 'B2');
  final vera = lessonSquare(notouch, 'E5');
  bool clear(int x) => !notouch.conflict(x, ben) && !notouch.conflict(x, vera);

  // One false statement: Anna said she was in column 1 and is; Ben said he
  // was in row 4 and is in row 3. Row 4, where his statement puts him, is
  // lit; he is drawn where he is.
  final liar = scene('liar', '''
area K Kitchen
grid Home 4 4
K.. K.. K.. K..
K.. K.. K.. K..
K.. K.. K.. K..
K.. K.. K.. K..''', 'rule liar\nclue A is col 1\nclue B is row 4');

  return <String, BookPicture>{
    'general': (
      picture: picture(
        general,
        yes: <int>{
          for (final Cell x in general.cells)
            if (!stools.contains(x.index)) x.index,
        },
        no: stools,
      ),
      example: stripLinks(
        words.clue(told(general), general.clues.single, mode),
      ),
    ),
    'notouch': (
      picture: picture(
        notouch,
        placed: <int, int>{who(notouch, 'B'): ben, who(notouch, 'V'): vera},
        yes: <int>{
          for (final Cell x in notouch.cells)
            if (notouch.canOccupy(x.index) &&
                !notouch.clash(x.index, ben) &&
                !notouch.clash(x.index, vera))
              x.index,
        },
        no: <int>{
          for (final Cell x in notouch.cells)
            if (clear(x.index) &&
                (notouch.touching(x.index, ben) ||
                    notouch.touching(x.index, vera)))
              x.index,
        },
      ),
      // The rule line as a case prints it: the first rule of a no-touch
      // case on a square grid.
      example: stripLinks(describeRules(told(notouch), mode).first),
    ),
    'liar': (
      picture: picture(
        liar,
        placed: <int, int>{
          who(liar, 'A'): lessonSquare(liar, 'A1'),
          who(liar, 'B'): lessonSquare(liar, 'C3'),
          who(liar, 'V'): lessonSquare(liar, 'D2'),
        },
        yes: <int>{
          for (final Cell x in liar.cells)
            if (x.row == 3) x.index,
        },
      ),
      example: words.bookLine(BookLine.liarExample),
    ),
  };
}

/// The books' own words in the language in use (APP-L10N-004), for
/// tool/make_book.py: every fixed line, the lines of [mode]'s story, and the
/// lines with a number, said for every number the book can need. A page
/// number is the mark `{page}`, which the page puts a page field in place
/// of.
Map<String, Object?> bookWords(
  Mode mode,
  List<Map<String, Object?>> cases,
  List<SettingDef> places,
) {
  final sides = <int>{for (final c in cases) c['rows']! as int}.toList()
    ..sort();
  String size(int n) => '$n\u00d7$n';
  final from = size(sides.first);
  final to = size(sides.last);
  final distinct = <String>{for (final p in places) p.id}.length;
  return <String, Object?>{
    'title': words.appTitle,
    'mode': words.modeLabel(mode),
    'volume': words.bookVolume(bookVolumeOf(mode)),
    'volumeNumber': bookVolumeOf(mode),
    'language': words.bookLanguage(),
    'lines': <String, String>{
      for (final line in BookLine.values) line.name: words.bookLine(line),
      for (final line in BookModeLine.values)
        line.name: words.bookModeLine(line, mode),
      'exampleLabel': words.exampleLabel,
    },
    'caseHeads': <String>[
      for (var n = 1; n <= cases.length; n++) words.bookCase(n),
    ],
    'chapterHeads': <String>[
      for (var n = 1; n <= places.length; n++) words.bookChapter(n),
    ],
    'page': words.bookPage('{page}'),
    'pageAfter': words.bookPageAfter('{page}'),
    'titleCounts': words.bookTitleCounts(cases.length, distinct, from, to),
    'promoCover': words.bookPromoCover(cases.length, distinct),
    'promoCases': words.bookPromoCases(cases.length, places.length),
    'fromTo': words.bookFromTo(from, to),
    // The pages of a book are counted only once Word has laid it out.
    'promoPages': <String, String>{
      for (var n = 1; n <= 400; n++) '$n': words.bookPromoPages(n),
    },
  };
}

/// Under an object of a chapter's page: "2 squares", "2 or 3 squares"; an
/// empty line for an object of one square.
String squaresNote(Set<int> squares) {
  final sorted = squares.toList()..sort();
  if (sorted.last == 1) return '';
  return sorted.length == 1
      ? words.bookSquares(sorted.first)
      : words.bookSquares(sorted.first, sorted.last);
}

/// The pieces of a sentence for the page: text, bold, and the glossary
/// term a piece links to.
List<Map<String, Object?>> spans(List<ClueSpan> pieces) =>
    <Map<String, Object?>>[
      for (final ClueSpan s in pieces)
        <String, Object?>{'t': s.text, 'b': s.bold, 'term': s.term},
    ];

/// A person's drawing on a card of a book, bare: the head turned upright
/// with its looks laid over it tile on tile (`paintLooks`), or the thing to
/// find, filling the picture. What `PieceView` draws inside its circle,
/// without the circle's edges (owner, 2026-12-02). A head cut out of a whole
/// figure is still cut round, as in the game: a square cut would show.
class _Portrait extends CustomPainter {
  _Portrait(this.piece);

  final Piece piece;

  @override
  void paint(Canvas canvas, Size size) {
    final image = piece.image!;
    final tile = Offset.zero & size;
    final paint = Paint()..filterQuality = FilterQuality.medium;
    final whole = Rect.fromLTWH(
      0,
      0,
      image.width.toDouble(),
      image.height.toDouble(),
    );
    if (piece.thing) {
      canvas.drawImageRect(image, whole, tile, paint);
      return;
    }
    final part = piece.part;
    final centre = tile.center;
    canvas.save();
    if (part != null) canvas.clipPath(Path()..addOval(tile));
    canvas
      ..translate(centre.dx, centre.dy)
      ..rotate(piece.turns * 1.5707963267948966)
      ..translate(-centre.dx, -centre.dy)
      ..drawImageRect(image, part ?? whole, tile, paint)
      ..restore();
    if (piece.looks.isNotEmpty) paintLooks(canvas, tile, piece.looks);
  }

  @override
  bool shouldRepaint(_Portrait old) => old.piece != piece;
}

/// Whether the thing to find in a case of [mode] is itself a cat, and so
/// counted with the cats: the kitten (owner, 2026-12-07). The mouse is no
/// cat.
/// The volume number of [mode]'s book (owner, 2026-12-08 night: "Ruby
/// Detective Sudoku Volume 1 should be Detective, Volume 2 should be Cats,
/// Volume 3 should be Christmas, and each volume can get its own separate
/// editions"; all three were "Volume 1" until then).
int bookVolumeOf(Mode mode) => switch (mode) {
  Mode.detective => 1,
  Mode.cat => 2,
  Mode.christmas => 3,
};

bool catFind(Mode mode, Find find) => mode == Mode.cat && find.key == 'kitten';

/// The level a book case was made for, read back from the book's plan.
Tier tierOfBookCase(String id, String book) =>
    bookCampaign(book).firstWhere((cfg) => cfg.id == id).tier;

/// The code of every book case by its text as the app has it (GEN-082):
/// where a case is printed first. A slot's code names the slot, and the
/// slot's case is made again with the packs (2026-12-11), so the code is
/// printed only beside the very text the app opens with it: a book made
/// from older packs prints none.
final Map<String, String> bookCodeByText = <String, String>{
  for (final e in bookEditions)
    for (final c in e.cases)
      c.text.trim(): bookAppearances
          .firstWhere(
            (BookAppearance a) =>
                a.volume == e.volume &&
                a.edition == e.edition &&
                a.number == c.number,
          )
          .code,
};
