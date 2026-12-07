// Draws what the printed books are made of (docs/features/Books.md): the
// map of every case, its solved map, the pictures of the glossary, and one
// JSON file per book with every word a page shows. tool/make_book.py lays
// the pages out from these.
//
// It only runs when RUBY_BOOK names a folder (the gates leave it alone):
//
//   dart run tool/make_book_cases.dart
//   RUBY_BOOK=output/book flutter test test/book/book_test.dart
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
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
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

String hex(Color c) =>
    '#${(c.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';

void main() {
  final out = Platform.environment['RUBY_BOOK'];

  testWidgets('the pictures and words of the books, when RUBY_BOOK is set', (
    WidgetTester tester,
  ) async {
    if (out == null) return;
    // The books are printed in English whatever the game speaks
    // (docs/features/Books.md).
    setLanguage(Language.enGb);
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

    // The glossary pictures are the same in every book.
    for (final term in glossary) {
      final picture = TermPicture.of(term);
      if (picture == null) continue;
      await shoot(
        TermPictureView(picture),
        picture.c.grids.length > 1 ? 560 : 320,
        '$out/terms/${term.id}.png',
      );
    }

    for (final book in books) {
      final file = File('$out/cases/$book.txt');
      if (!file.existsSync()) continue;
      final mode = Mode.values.byName(book);
      final places = bookSettings(book);
      final cases = <Map<String, Object?>>[];
      // The picture of a person on their card, drawn once per book: the
      // same person with the same looks is the same picture in every case.
      final faces = <String, String>{};
      for (final text in file.readAsStringSync().split('\n====\n')) {
        final c = parseCase(text);
        final find = findOf(c, mode);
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
          if (!faces.containsKey(key)) {
            faces[key] = '$book/faces/$key.png';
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
              '$out/${faces[key]}',
            );
          }
          faceOf.add(faces[key]!);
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
            '$out/$book/maps/${c.id}$tag.png',
          );
          await shoot(
            CaseGrid(
              session: solved,
              gridIndex: g,
              onTapCell: (_) {},
              mode: mode,
              onPaper: true,
              solidTabs: true,
            ),
            500,
            '$out/$book/solved/${c.id}$tag.png',
          );
          maps.add('$book/maps/${c.id}$tag.png');
          answers.add('$book/solved/${c.id}$tag.png');
        }
        final setting = places.firstWhere((SettingDef s) => s.id == c.setting);
        // `book-<book>-<chapter>-<n>`: a place can have several chapters.
        final chapter = int.parse(c.id.split('-')[2]);
        final culprit = c.answerIn(c.solution!);
        cases.add(<String, Object?>{
          'id': c.id,
          'chapter': chapter,
          // No title: the titles left the books on 2026-12-05 (owner;
          // APP-UX-025).
          'setting': setting.id,
          'tier': tierLabel(tierOfBookCase(c.id, book)),
          'rows': c.grids.first.rows,
          'cols': c.grids.first.cols,
          'find': find.key,
          // How many the line under the case's head counts: "4 people".
          // The silent piece is a thing and is not counted, but the kitten
          // is a cat, and a cat case about it counts it with the cats
          // (owner, 2026-12-07, problem 132: "there are actually +1 cats,
          // so instead of 3 cats, should be 4 cats").
          'counted': c.people.length - (catFind(mode, find) ? 0 : 1),
          'maps': maps,
          'solved': answers,
          // The case's rules in the case's own story: the cats' climbing
          // and water lines need the mode (until 2026-12-07 the books asked
          // for the detective's and had none of them), cut into pieces so
          // that the links of an area or an object print as plain words.
          'rules': <Object>[
            for (final String rule in describeRules(c, mode))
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
                  'traits': person.isSilent && !find.named
                      ? <String>[]
                      : person.traits.toList(),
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
          // Proposed copy, the books' own.
          'ask': 'Who ${find.did} the ${find.name}?',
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
      final json = <String, Object?>{
        'book': book,
        'howToPlay': howToPlay(mode),
        'ask': switch (mode) {
          // "The thief is" until 2026-12-07 (owner, problems 109 and 110).
          Mode.detective || Mode.christmas => 'It was found by',
          Mode.cat => 'The mouse was found by',
        },
        'terms': <Map<String, Object?>>[
          for (final term in glossary)
            () {
              final picture = TermPicture.of(term);
              return <String, Object?>{
                'id': term.id,
                'title': term.title,
                'text': termText(term, mode),
                'picture': picture == null ? null : 'terms/${term.id}.png',
                'wide': (picture?.c.grids.length ?? 1) > 1,
                'example': picture?.example(mode),
              };
            }(),
        ],
        'chapters': <Map<String, Object?>>[
          for (final setting in places)
            <String, Object?>{
              'id': setting.id,
              'name': setting.name,
              // The names as the statements and the grids say them.
              'areas': <String>[
                for (final a in setting.areas)
                  words.name(NameKind.area, a.name, place: setting.id),
              ],
              'objects': <Map<String, Object?>>[
                for (final k in setting.kinds)
                  <String, Object?>{
                    'name': k.name,
                    'said': words.name(NameKind.object, k.name),
                    'on': k.sit,
                    // How many squares it covers; two numbers for a name
                    // with two shapes (GEN-046).
                    'squares': <int>{for (final Shape s in k.shapes) s.squares}
                        .toList(),
                    'art': art.wide(k.name) != null
                        ? 'wide/${artName(k.name)}'
                        : art.object(k.name) != null
                        ? 'objects/${artName(k.name)}'
                        : null,
                  },
              ],
            },
        ],
        'cases': cases,
      };
      File('$out/$book/book.json')
        ..createSync(recursive: true)
        ..writeAsStringSync(const JsonEncoder.withIndent(' ').convert(json));
    }
  }, timeout: const Timeout(Duration(minutes: 30)));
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
bool catFind(Mode mode, Find find) => mode == Mode.cat && find.key == 'kitten';

/// The level a book case was made for, read back from the book's plan.
Tier tierOfBookCase(String id, String book) =>
    bookCampaign(book).firstWhere((cfg) => cfg.id == id).tier;
