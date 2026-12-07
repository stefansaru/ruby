import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../engine/glossary.dart';
import '../theme/faces.dart';

/// A sentence from the engine's wording, with `**key words**` drawn bold:
/// in the bold face ([boldOf]), not with a bold weight (APP-UX-009).
///
/// With [spans] and [onTerm] the words that belong to a glossary term, an
/// object or an area are links: bold like the other key words, no
/// underline, no blue (owner, 2026-11-26), on a soft square shade of the
/// colour beneath, [linkShade] (owner, 2026-12-07, problem 111: "a simple
/// highlight background behind the clickable keywords"; "Same color, only
/// slightly darker"; "~12% darker, square"); a tap on one calls [onTerm]
/// with its id. Bold words that lead nowhere, or every word while [onTerm]
/// is null (a lesson's walkthrough), have no shade. A shaded word has one
/// space either side inside its shade and its tap, [linkPad] (owner,
/// 2026-12-07, problem 117); a word without a tap has none. APP-UX-004.
class ClueText extends StatefulWidget {
  const ClueText(this.text, {this.style, this.onTerm, super.key})
    : spans = null;

  /// The pieces of a statement as [linkedClue] cuts them.
  const ClueText.linked(
    List<ClueSpan> this.spans, {
    this.onTerm,
    this.style,
    super.key,
  }) : text = '';

  /// The shade behind a tappable word: black at 12%, which makes whatever
  /// the text lies on (a card, a note, the paper of any mode) 12% darker
  /// and keeps its hue, so one value serves every panel (owner,
  /// 2026-12-07, problem 111). Painted as the words' background: square,
  /// as high as the line's glyphs, wrapping with them, the line's height
  /// unchanged.
  static const Color linkShade = Color(0x1F000000);

  /// The space on each side of a tappable word, inside its shade and its
  /// tap (owner, 2026-12-07, problem 117: "one space before and after the
  /// word, so there is a big enough area to click"). A no-break space, as
  /// wide as a space in each of the game's four fonts: a line never breaks
  /// between the shade's edge and its word, so a shade never starts or ends
  /// a line with an empty strip, and "baie" keeps its full stop on its line.
  ///
  /// [padded] draws a tappable word with it.
  static const String linkPad = ' ';

  /// A tappable word as it is drawn: [linkPad] either side, except before
  /// a word that follows an elided article (French "l'arbre" stays
  /// "l'arbre " in its shade, not "l' arbre"); and the space before a closing number
  /// ("column 2", "coluna 2") made unbreakable, so the number never wraps
  /// alone onto the next line (exploratory tests, 2026-12-07). [before] is
  /// the text just before the word.
  static String padded(String before, String text) {
    final elided = before.endsWith("'") || before.endsWith('’');
    final kept = text.replaceFirstMapped(
      RegExp(r' (\d+)$'),
      (Match m) => ' ${m[1]}',
    );
    return '${elided ? '' : linkPad}$kept$linkPad';
  }

  final String text;
  final List<ClueSpan>? spans;
  final ValueChanged<String>? onTerm;
  final TextStyle? style;

  @override
  State<ClueText> createState() => _ClueTextState();
}

class _ClueTextState extends State<ClueText> {
  final List<TapGestureRecognizer> _taps = <TapGestureRecognizer>[];

  void _drop() {
    for (final tap in _taps) {
      tap.dispose();
    }
    _taps.clear();
  }

  @override
  void dispose() {
    _drop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _drop();
    final bold = boldOf(DefaultTextStyle.of(context).style.merge(widget.style));
    // A sentence that carries links (`[[area|area]]`, a hint's or a
    // card's words, 2026-12-02) is cut like a statement; without [onTerm]
    // its links are only bold words.
    final spans =
        widget.spans ??
        (widget.text.contains('[[') ? plainSpans(widget.text) : null);
    if (spans == null) {
      final parts = widget.text.split('**');
      return Text.rich(
        TextSpan(
          children: <TextSpan>[
            for (var i = 0; i < parts.length; i++)
              TextSpan(text: parts[i], style: i.isOdd ? bold : null),
          ],
        ),
        style: widget.style,
      );
    }
    final onTerm = widget.onTerm;
    return Text.rich(
      TextSpan(
        children: <TextSpan>[
          for (final (i, span) in spans.indexed)
            TextSpan(
              // A tappable word has one space either side inside its shade
              // and its tap (owner, 2026-12-07, problem 117: "Era [ in ]
              // [ baie ]"), so a finger finds it; the spaces between the
              // words are kept as they are ([ClueText.padded]).
              text: span.term != null && onTerm != null
                  ? ClueText.padded(i == 0 ? '' : spans[i - 1].text, span.text)
                  : span.text,
              style: span.term != null && onTerm != null
                  ? (span.bold ? bold : const TextStyle()).copyWith(
                      background: Paint()..color = ClueText.linkShade,
                    )
                  : span.bold
                  ? bold
                  : null,
              recognizer: span.term == null || onTerm == null
                  ? null
                  : (() {
                      final tap = TapGestureRecognizer()
                        ..onTap = () => onTerm(span.term!);
                      _taps.add(tap);
                      return tap;
                    })(),
            ),
        ],
      ),
      style: widget.style,
    );
  }
}
