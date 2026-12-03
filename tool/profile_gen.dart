// Times the generator phase by phase, pack by pack: where the time of a
// build goes (2026-12-03). Writes nothing; prints one block per pack.
//
//   dart run tool/profile_gen.dart                    every pack, every slot
//   dart run tool/profile_gen.dart --only=huge        one pack
//   dart run tool/profile_gen.dart --every=5          every fifth slot
//   dart run tool/profile_gen.dart --verbose          one line per slot
//   dart run tool/profile_gen.dart --dump=<file>      also write every case
//                                                     made, to compare runs
//
// The phases: scene (drawScene), list (every true statement), add (the
// exact solver while statements are added), kills (scoring them), drop
// (the exact solver while statements are dropped), unique (the gate),
// text (write and parse), logic (the logic solver gate), extras.
// All the logic is in lib/gen/; this file only reads arguments.

import 'dart:io';

import 'package:ruby/engine/case_text.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_case.dart';
import 'package:ruby/gen/gen_config.dart';

/// The clocks of one pack's run.
class _Clocks extends GenProfile {
  final Map<String, Stopwatch> watches = <String, Stopwatch>{};
  final Map<String, int> calls = <String, int>{};
  final List<int> tried = <int>[];

  @override
  T time<T>(String phase, T Function() run) {
    final w = watches.putIfAbsent(phase, Stopwatch.new)..start();
    calls[phase] = (calls[phase] ?? 0) + 1;
    try {
      return run();
    } finally {
      w.stop();
    }
  }

  @override
  void searched(int squares) => tried.add(squares);
}

void main(List<String> args) {
  String? option(String name) {
    for (final a in args) {
      if (a.startsWith('--$name=')) return a.substring(name.length + 3);
    }
    return null;
  }

  final only = option('only');
  final every = int.tryParse(option('every') ?? '1') ?? 1;
  final verbose = args.contains('--verbose');
  final dumpPath = option('dump');
  final dump = StringBuffer();
  final packs = <String, List<GenConfig> Function()>{
    for (final Tier t in Tier.values) t.name: () => campaign(t),
    christmasPack: christmasCampaign,
    catPack: catCampaign,
  };
  if (only != null && !packs.containsKey(only) || every < 1) {
    stderr.writeln(
      'usage: profile_gen [--only=<pack>] [--every=<n>] [--verbose]\n'
      'packs: ${packs.keys.join(', ')}',
    );
    exitCode = 64;
    return;
  }
  for (final name in packs.keys) {
    if (only != null && name != only) continue;
    final slots = packs[name]!();
    final profile = _Clocks();
    final funnel = <Gate, int>{for (final Gate g in Gate.values) g: 0};
    final watch = Stopwatch()..start();
    var draws = 0;
    var made = 0;
    var worst = 0;
    var worstId = '';
    for (var i = 0; i < slots.length; i += every) {
      final cfg = slots[i];
      final slot = Stopwatch()..start();
      final out = generateCase(cfg, profile: profile);
      final ms = slot.elapsedMilliseconds;
      if (ms > worst) {
        worst = ms;
        worstId = cfg.id;
      }
      draws += out.draws;
      if (out.result != null) {
        made++;
        dump.writeln(writeCase(out.result!));
      } else {
        dump.writeln('# ${cfg.id}: NO CASE');
      }
      for (final g in Gate.values) {
        funnel[g] = funnel[g]! + out.funnel[g]!;
      }
      if (verbose) {
        stdout.writeln(
          '  ${cfg.id} ${cfg.grids}: ${out.draws} draws, $ms ms, '
          '${out.grade?.hardest.name ?? 'NO CASE'}',
        );
      }
    }
    final ms = watch.elapsedMilliseconds;
    stdout
      ..writeln(
        '$name: $made cases, $draws draws, ${(ms / 1000).toStringAsFixed(1)} s, '
        'worst slot $worstId ${(worst / 1000).toStringAsFixed(1)} s',
      )
      ..writeln(
        '  funnel: ${<String>[for (final Gate g in Gate.values) '${g.name} ${funnel[g]}'].join(' > ')}',
      );
    final searched = List<int>.of(profile.tried)..sort();
    if (searched.isNotEmpty) {
      int at(double q) => searched[((searched.length - 1) * q).round()];
      stdout.writeln(
        '  squares tried per draw: median ${at(0.5)}, 99 % ${at(0.99)}, '
        '99.9 % ${at(0.999)}, most ${searched.last}',
      );
    }
    for (final e in profile.watches.entries) {
      final t = e.value.elapsedMilliseconds;
      stdout.writeln(
        '  ${e.key.padRight(7)} ${(t / 1000).toStringAsFixed(1).padLeft(7)} s '
        '${(100 * t / (ms == 0 ? 1 : ms)).toStringAsFixed(0).padLeft(3)} % '
        '${profile.calls[e.key]} calls',
      );
    }
  }
  if (dumpPath != null) File(dumpPath).writeAsStringSync(dump.toString());
}
