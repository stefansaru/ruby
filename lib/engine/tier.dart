import 'logic_solver.dart';

/// The difficulty ladder. A case belongs to a tier by the hardest technique
/// the logic solver needs for it (docs/Levels.md), not by its size; only
/// the last one, [huge], is also about size.
enum Tier {
  tutorial(Technique.clue, Technique.single),
  easy(Technique.clue, Technique.single),
  normal(Technique.lastInLine, Technique.pair),
  hard(Technique.subset, Technique.counting),
  expert(Technique.whatIf, Technique.liarSplit),

  /// "Very hard": the one tier that is about size. Grids of ten by ten
  /// and more, whose cases need at least a hard technique (owner,
  /// 2026-11-27).
  huge(Technique.subset, Technique.liarSplit);

  const Tier(this.easiest, this.hardest);

  /// The hardest technique a case of this tier needs lies in this range.
  final Technique easiest;
  final Technique hardest;

  bool accepts(Technique t) =>
      t.index >= easiest.index && t.index <= hardest.index;
}

/// The level a case's [id] names ("easy-012", "cat-huge-041",
/// "random-christmas-hard-77"), or null (a lesson, "lesson-03"). The case
/// bar says it where the title was (owner, 2026-12-05: "Case 12 · Easy";
/// APP-UX-022).
Tier? tierInId(String id) {
  for (final part in id.split('-')) {
    for (final tier in Tier.values) {
      if (tier.name == part) return tier;
    }
  }
  return null;
}
