/// Generates one case and judges it. A case ships only after passing every
/// gate below, in this order; the funnel counts how far each draw got, so a
/// slot that keeps failing shows where.
library;

import 'dart:math';

import '../data/christmas.dart' show findSetting;
import '../data/layout.dart';
import '../engine/case_text.dart';
import '../engine/clue.dart';
import '../engine/exact_solver.dart';
import '../engine/logic_solver.dart';
import '../engine/model.dart';
import '../engine/openings.dart';
import 'gen_clues.dart';
import 'gen_config.dart';
import 'gen_scene.dart';

enum Gate {
  /// A scene with a rule-abiding placement was drawn.
  scene,

  /// A clue list leaves exactly one placement.
  unique,

  /// A liar case does not give its lie away at a glance: the false
  /// statement has a placement with the rules and the statements about
  /// everyone alone (GEN-084; owner, 2026-12-09, R02). Every other case
  /// passes it.
  fairLie,

  /// The written case parses back to the same case.
  wellFormed,

  /// The logic solver solves it: no guessing needed.
  logic,

  /// The hardest technique needed belongs to the requested tier.
  tier,

  /// The clues are a mix, not one sentence repeated.
  variety,
}

class GenOutcome {
  GenOutcome(
    this.result,
    this.grade,
    this.funnel,
    this.draws, [
    this.families = const <Family>[],
  ]);

  /// The accepted case, or null when the slot ran out of attempts.
  final CaseDef? result;
  final LogicResult? grade;

  /// The family of each clue of the accepted case, in clue order.
  final List<Family> families;

  /// How many draws passed each gate.
  final Map<Gate, int> funnel;
  final int draws;
}

T _timed<T>(GenProfile? profile, String phase, T Function() f) =>
    profile == null ? f() : profile.time(phase, f);

/// Same config, same case: everything random comes from [GenConfig.seed].
/// [profile], when given, is told where the time goes.
GenOutcome generateCase(GenConfig cfg, {GenProfile? profile}) {
  final rnd = Random(cfg.seed);
  final funnel = <Gate, int>{for (final Gate g in Gate.values) g: 0};
  void pass(Gate g) => funnel[g] = funnel[g]! + 1;

  for (var draw = 1; draw <= cfg.attempts; draw++) {
    final scene = _timed(profile, 'scene', () => drawScene(cfg, rnd));
    if (scene == null) continue;
    pass(Gate.scene);

    // A count of squares tried, never a clock: a draw whose search runs
    // out is given up on every machine alike, and the next one is drawn
    // (GEN-067).
    final budget = SearchBudget(cfg.searchBudget);
    final chosen = chooseClues(
      scene,
      cfg,
      rnd,
      profile: profile,
      budget: budget,
    );
    profile?.searched(budget.used);
    if (chosen == null) continue;
    final clues = <Clue>[for (final Candidate x in chosen) x.clue];
    final c = scene.copyWith(
      clues: clues,
      liar: cfg.liar,
      // No door or window that no clue speaks of (GEN-034).
      // A place whose doors are a plan keeps them all (GEN-091).
      openings: usedOpenings(
        scene,
        clues,
        keepDoors: (cfg.layout ?? findSetting(cfg.setting)!.layout) is! OpenAir,
      ),
    );
    final found = _timed(
      profile,
      'unique',
      () => solveExact(c, budget: budget),
    );
    if (budget.spent || found.length != 1 || c.check(found.first) != null) {
      continue;
    }
    pass(Gate.unique);

    if (lieGivenAway(c.copyWith(solution: found.first)) != null) continue;
    pass(Gate.fairLie);

    final text = writeCase(c);
    // What was written must read back as the same case. A text the parser
    // refuses here is a fault in the writer, so it is not caught.
    final back = _timed(profile, 'text', () => parseCase(text));
    if (writeCase(back) != text) continue;
    pass(Gate.wellFormed);

    final grade = _timed(profile, 'logic', () => solveLogic(back));
    if (!grade.solved) continue;
    pass(Gate.logic);

    final hardest = grade.hardest;
    if (!cfg.tier.accepts(hardest)) continue;
    pass(Gate.tier);

    // The relative families count as one kind of statement, and few of
    // the statements may be of it (GEN-025).
    final kinds = <Family>{for (final Candidate x in chosen) x.family.sort};
    final most = kinds
        .map(
          (Family f) =>
              chosen.where((Candidate x) => x.family.sort == f).length,
        )
        .reduce(max);
    final relative = chosen.where((Candidate x) => x.family.relative).length;
    final wanted = cfg.tier.index >= Tier.normal.index ? 3 : 2;
    if (kinds.length < wanted ||
        most * 10 > chosen.length * 6 ||
        relative > relativeCap(chosen.length)) {
      continue;
    }
    pass(Gate.variety);

    // Extras last, so they never decide which draw is accepted. Counted as
    // statements they must not make the case harder for the logic solver
    // (GEN-035, GEN-039): the last are let go until they do not (no random
    // call; hard-068 of 2026-12-02 needed a what-if with all of them).
    final extras = _timed(profile, 'extras', () {
      // Those that add nothing are let go first (R14 b, 2026-12-09).
      final extras = dropUselessExtras(back, chooseExtras(back, cfg, rnd));
      while (extras.isNotEmpty &&
          solveLogic(back.copyWith(clues: <Clue>[...back.clues, ...extras]))
                  .hardest
                  .index >
              hardest.index) {
        extras.removeLast();
      }
      return extras;
    });
    final full = parseCase(writeCase(back.copyWith(extras: extras)));
    return GenOutcome(full, grade, funnel, draw, <Family>[
      for (final Candidate x in chosen) x.family,
    ]);
  }
  return GenOutcome(null, null, funnel, cfg.attempts);
}
