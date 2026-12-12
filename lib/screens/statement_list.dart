import 'package:flutter/material.dart';

import '../engine/glossary.dart';
import '../engine/model.dart';
import '../engine/session.dart';
import '../engine/wording.dart';
import '../theme/faces.dart' show boldOf;
import 'person_card.dart';

/// The list under the grid: the case's rules and its statements about
/// everyone, then the people's cards.
///
/// The case-wide lines are a group of their own (owner, 2026-12-11, batch
/// 10, item 157, on the mockup `output/scratch/more37/rules_group.png`,
/// "B. Rules as their own group"): a small heading "Case rules" above them
/// and "Statements" above the people's cards. A case with no rule line and
/// no statement about everyone has neither heading: there is no group to
/// set apart, and its list stays as it was. *Why:* the rules read as one
/// more statement among the people's (APP-UX-007, retired 2026-12-01, had
/// asked for them apart; TODO 157).
///
/// Taken out of `case_screen.dart` on 2026-12-12 (the file reached 2000
/// lines).
class StatementList extends StatelessWidget {
  const StatementList({
    required this.c,
    required this.session,
    required this.mode,
    required this.rulesKey,
    required this.generalKey,
    required this.onTerm,
    required this.card,
    super.key,
  });

  final CaseDef c;
  final CaseSession session;
  final Mode mode;

  /// The keys a lesson's step measures: the rule lines and the statements
  /// about everyone (`SpotKind.rules`, `SpotKind.general`).
  final GlobalKey rulesKey;
  final GlobalKey generalKey;

  /// A word of the glossary tapped; null while a lesson leads.
  final ValueChanged<String>? onTerm;

  /// The card of person p.
  final Widget Function(BuildContext context, int p) card;

  /// The keys of the two headings, so a test can find them.
  static const Key rulesHeadingKey = ValueKey<String>('rules-heading');
  static const Key statementsHeadingKey = ValueKey<String>(
    'statements-heading',
  );

  /// True when [c] has a line of its own above the cards: a rule, or a
  /// statement about everyone. Then the list is in two groups.
  static bool grouped(CaseDef c, Mode mode) =>
      describeRules(c, mode).isNotEmpty ||
      c.clues.any((clue) => clue.subject == null);

  @override
  Widget build(BuildContext context) {
    final groups = grouped(c, mode);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (groups) ListHeading(words.rulesHeading, key: rulesHeadingKey),
        Column(
          key: rulesKey,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            for (final rule in describeRules(c, mode))
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
                // Behind the lightbulb, no "Rule:" (APP-UX-027).
                // Its areas and objects are links (problem 111).
                child: RuleLine(rule, onTerm: onTerm),
              ),
          ],
        ),
        Column(
          key: generalKey,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            for (final clue in c.clues)
              if (clue.subject == null)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 2,
                    horizontal: 4,
                  ),
                  child: StatementLine(
                    describeClue(c, clue, mode),
                    session.markOf(clue),
                    spans: linkedClue(c, clue, mode),
                    onTerm: onTerm,
                  ),
                ),
          ],
        ),
        if (groups)
          ListHeading(words.statementsHeading, key: statementsHeadingKey),
        for (var p = 0; p < c.people.length; p++) card(context, p),
      ],
    );
  }
}

/// A small heading of the list of statements, in capitals, in the mode's
/// own colour (the owner's mockup of 2026-12-11, item 157).
class ListHeading extends StatelessWidget {
  const ListHeading(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 2),
      child: Text(
        text.toUpperCase(),
        // Bold in the game's bold face, never by weight (APP-UX-009).
        style: boldOf(theme.textTheme.labelMedium)
            .copyWith(letterSpacing: 0.8, color: theme.colorScheme.primary),
      ),
    );
  }
}
