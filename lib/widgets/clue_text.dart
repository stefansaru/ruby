import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../engine/glossary.dart';
import '../theme/faces.dart';

/// A sentence from the engine's wording, with `**key words**` drawn bold:
/// in the bold face ([boldOf]), not with a bold weight (APP-UX-009).
///
/// With [spans] and [onTerm] the words that belong to a glossary term are
/// links: they look like the other key words (bold, no underline, no blue;
/// owner, 2026-11-26) and a tap on one calls [onTerm] with the term's id.
class ClueText extends StatefulWidget {
  const ClueText(this.text, {this.style, super.key})
    : spans = null,
      onTerm = null;

  /// The pieces of a statement as [linkedClue] cuts them.
  const ClueText.linked(
    List<ClueSpan> this.spans, {
    this.onTerm,
    this.style,
    super.key,
  }) : text = '';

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
    final spans = widget.spans;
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
          for (final span in spans)
            TextSpan(
              text: span.text,
              style: span.bold ? bold : null,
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
