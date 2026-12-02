import 'package:flutter/material.dart';

/// The title of a case in the bar of its screen, whole whatever its
/// length (2026-12-01).
///
/// A title is two or three words in English ("The Curious Armchair") and
/// longer in most other languages ("Zepsuta fotografia rodzinna"); cut
/// with "…" it could not be read on a narrow phone. So: on one line when
/// it fits; otherwise on two lines in a smaller size, smaller again if it
/// must; and scaled down as the last resort. It takes the room the bar
/// gives its title and no more, so the buttons of the bar stay where they
/// are.
class BarTitle extends StatelessWidget {
  const BarTitle(this.text, {super.key});

  final String text;

  /// The sizes tried for two lines, as shares of the bar's own size.
  static const List<double> _shares = <double>[0.82, 0.7, 0.6];

  @override
  Widget build(BuildContext context) {
    final style = DefaultTextStyle.of(context).style;
    final size = style.fontSize;
    if (size == null) return Text(text);
    return LayoutBuilder(
      builder: (context, box) {
        final scaler = MediaQuery.textScalerOf(context);
        final direction = Directionality.of(context);
        bool fits(TextStyle s, int lines) {
          final painter = TextPainter(
            text: TextSpan(text: text, style: s),
            maxLines: lines,
            textDirection: direction,
            textScaler: scaler,
          )..layout(maxWidth: box.maxWidth);
          final ok =
              !painter.didExceedMaxLines && painter.height <= box.maxHeight;
          painter.dispose();
          return ok;
        }

        if (fits(style, 1)) return Text(text, maxLines: 1, softWrap: false);
        for (final share in _shares) {
          final small = style.copyWith(fontSize: size * share, height: 1);
          if (fits(small, 2)) return Text(text, style: small, maxLines: 2);
        }
        return FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(text, maxLines: 1, softWrap: false),
        );
      },
    );
  }
}
