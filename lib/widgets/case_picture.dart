import 'package:flutter/material.dart';

import '../engine/case_text.dart';
import '../engine/model.dart' show CaseDef;
import '../engine/session.dart';
import '../engine/wording.dart' show Mode;
import 'case_grid.dart';

/// A case's board as a small still picture: its first grid without the
/// numbers round it, nobody placed, or, when [solved], everyone where the
/// certified solution puts them (owner, 2026-12-12: "grids shown = a small
/// board picture beside each case's name, as on the book page (solved ones
/// solved)"; APP-UX-040). The Book page's cards (APP-UX-035) and the rows
/// of a list with "Hide grids" off draw it. It takes no tap.
class CasePicture extends StatelessWidget {
  const CasePicture({
    required this.text,
    required this.mode,
    this.solved = false,
    this.heads = true,
    super.key,
  });

  /// The case, in the text format.
  final String text;
  final Mode mode;
  final bool solved;

  /// Heads or letters, as the menu says.
  final bool heads;

  /// The cases read so far, by their text: a list scrolls back and forth.
  static final Map<String, CaseDef> _cases = <String, CaseDef>{};

  /// [text] read once.
  static CaseDef caseOf(String text) =>
      _cases.putIfAbsent(text, () => parseCase(text));

  /// The headers read so far, by their text.
  static final Map<String, CaseHeader> _headers = <String, CaseHeader>{};

  /// [text]'s header, read once.
  static CaseHeader headerOf(String text) =>
      _headers.putIfAbsent(text, () => readHeader(text));

  /// A board of [c], solved when [solved].
  static CaseSession sessionOf(CaseDef c, {required bool solved}) {
    final session = CaseSession(c);
    if (solved) {
      for (final (person, cell) in c.solution!.indexed) {
        session.place(person, cell);
      }
    }
    return session;
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: CaseGrid(
      session: sessionOf(caseOf(text), solved: solved),
      gridIndex: 0,
      onTapCell: (_) {},
      mode: mode,
      heads: heads,
      numbers: false,
    ),
  );
}
