// The glossary card "Behind" draws the counter, not its name (owner,
// 2026-12-12 22:18, input/behind_1.png: two labels "checkout counter"
// overlapping in the squares; "When pushing on the "behind" keyword, the
// explanation lacks a proper image"). Set RUBY_SHOTS to a folder to have
// the card saved there.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/term_picture.dart';

void main() {
  testWidgets('GEN-099 the card "Behind" draws the till counter lying across '
      'its two squares and the head of Anna behind it, with no word in the '
      'squares', (tester) async {
    await tester.runAsync(Art.load);
    addTearDown(() => Art.loaded.value = null);
    final art = Art.loaded.value!;
    final term = glossary.firstWhere((Term t) => t.id == 'behind');
    final picture = TermPicture.of(term)!;
    // Ticks on the counter's two squares, Anna on the first, the squares
    // in front crossed.
    expect(picture.yes.length, 2);
    expect(picture.placed.length, 1);
    expect(picture.yes, contains(picture.placed.values.single));
    expect(picture.no.length, 2);

    final key = GlobalKey();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: RepaintBoundary(
              key: key,
              child: Container(
                color: const Color(0xFFF2E4C8),
                width: 360,
                padding: const EdgeInsets.all(12),
                child: TermCard(term),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    final counter = art.long('till counter', Lie.h, 0)!.image;
    final head = art.head(picture.c.people[picture.placed.keys.single])!.image;
    final images = <ui.Image>[];
    var words = 0;
    expect(
      find.descendant(
        of: find.byType(TermPictureView),
        matching: find.byType(CustomPaint),
      ),
      paints..everything((Symbol method, List<dynamic> args) {
        if (method == #drawImageRect) images.add(args[0] as ui.Image);
        if (method == #drawParagraph) words++;
        return true;
      }),
    );
    // The counter once over both squares, and again over Anna's chin; her
    // head over its top.
    expect(images.where((ui.Image i) => i.isCloneOf(counter)).length, 2);
    expect(images.where((ui.Image i) => i.isCloneOf(head!)).length, 1);
    // Only the numbers round the grid: four columns and four rows, on both
    // sides; no name of the object.
    expect(words, 16);

    final shots = Platform.environment['RUBY_SHOTS'];
    if (shots != null) {
      await tester.runAsync(() async {
        final b =
            key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final image = await b.toImage(pixelRatio: 3);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        Directory(shots).createSync(recursive: true);
        File('$shots/behind_card.png')
            .writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }
  });
}
