// A sentence as the player reads it, for a test that looks for one on the
// screen. A tappable word is drawn with one no-break space either side
// inside its shade (owner, 2026-12-07, problem 117; `ClueText.linkPad`), so
// the text on the screen is "She was  in  the  Hall .";
// with the padding taken out it reads as the wording wrote it.
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/widgets/clue_text.dart';

/// [text] with the padding of the tappable words taken out.
///
/// Also the no-break space a tappable "column 2" keeps before its number
/// (`ClueText.padded`), read as a space, and the word joiner that keeps a
/// person card's "·" off the start of a line, read as nothing.
String unpadded(String text) => text
    .replaceAll('⁠', '')
    .replaceAllMapped(
      RegExp(r'([^\s ]) (\d)'),
      (Match m) => '${m[1]} ${m[2]}',
    )
    .replaceAll(ClueText.linkPad, '');

/// The texts on the screen that read [sentence], links padded or not.
Finder findSentence(String sentence) => find.byWidgetPredicate(
  (Widget w) => w is RichText && unpadded(w.text.toPlainText()) == sentence,
  description: 'a sentence reading "$sentence"',
);
