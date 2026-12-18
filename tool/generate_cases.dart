// Builds the shipped case packs in lib/data/.
//
//   dart run tool/generate_cases.dart              write every pack
//   dart run tool/generate_cases.dart --only=easy  one tier
//   dart run tool/generate_cases.dart --dry-run    build, compare with the
//                                                  files on disk, write nothing
//   dart run tool/generate_cases.dart --probe=6    first N slots per tier,
//                                                  funnel only, write nothing
//   --verbose                                      one line per slot
//
// All the logic is in lib/gen/; this file only reads arguments and files.

import 'dart:io';

import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_case.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_packs.dart';

void main(List<String> args) {
  final dryRun = args.contains('--dry-run');
  final verbose = args.contains('--verbose');
  String? option(String name) {
    for (final a in args) {
      if (a.startsWith('--$name=')) return a.substring(name.length + 3);
    }
    return null;
  }

  final only = option('only');
  final probe = int.tryParse(option('probe') ?? '');
  // A mistyped flag must not quietly rewrite every pack or pass a gate.
  final known = RegExp(r'^--(dry-run|verbose|only=\w+|probe=\d+)$');
  final unknown = args.where((String a) => !known.hasMatch(a)).toList();
  final packs = <String, List<GenConfig> Function()>{
    for (final Tier t in Tier.values) t.name: () => campaign(t),
    christmasPack: christmasCampaign,
    catPack: catCampaign,
  };
  final badTier = only != null && !packs.containsKey(only);
  if (unknown.isNotEmpty || badTier || (probe != null && probe < 1)) {
    stderr.writeln(
      'usage: generate_cases [--only=<tier>] [--dry-run] [--probe=<n>] '
      '[--verbose]\n'
      'packs: ${packs.keys.join(', ')}',
    );
    exitCode = 64;
    return;
  }
  var failed = false;

  for (final name in packs.keys) {
    if (only != null && name != only) continue;
    final watch = Stopwatch()..start();
    // The printed books' slots stand among the pack's (GEN-085), made like
    // the others since 2026-12-11. A probe makes the first slots as they
    // come.
    final slots = probe != null
        ? packs[name]!().take(probe).toList()
        : layOut(packs[name]!(), bookSlotsFor(name));
    final bookCount = slots
        .where((GenConfig c) => c.id.startsWith('book-'))
        .length;
    // A frozen book case (GEN-108) is carried verbatim, never made again.
    final frozen = <GenConfig, String>{};
    final cases = <CaseDef>[];
    final funnel = <Gate, int>{for (final Gate g in Gate.values) g: 0};
    final hardest = <Technique, int>{};
    var draws = 0;
    for (final cfg in slots) {
      if (isFrozen(cfg)) {
        final text = slotText(cfg, (GenConfig c) => '');
        frozen[cfg] = text;
        cases.add(parseCase(text));
        continue;
      }
      final slotWatch = Stopwatch()..start();
      final out = generateCase(cfg);
      draws += out.draws;
      if (verbose) {
        stdout.writeln(
          '  ${cfg.id} ${cfg.setting} ${cfg.grids}: '
          '${out.draws} draws, ${slotWatch.elapsedMilliseconds} ms, '
          '${out.grade?.hardest.name}',
        );
      }
      for (final g in Gate.values) {
        funnel[g] = funnel[g]! + out.funnel[g]!;
      }
      if (out.result == null) {
        stdout.writeln('  ${cfg.id}: NO CASE after ${out.draws} draws');
        failed = true;
        continue;
      }
      cases.add(out.result!);
      hardest.update(out.grade!.hardest, (int n) => n + 1, ifAbsent: () => 1);
    }
    stdout
      ..writeln(
        '$name: ${cases.length}/${slots.length} cases made'
        "${bookCount > 0 ? ", $bookCount of them the books'" : ''}"
        "${frozen.isNotEmpty ? ' (${frozen.length} frozen)' : ''}, "
        '$draws draws, ${watch.elapsed.inSeconds}s',
      )
      ..writeln(
        '  funnel: ${<String>[for (final Gate g in Gate.values) '${g.name} ${funnel[g]}'].join(' > ')}',
      )
      ..writeln(
        '  hardest technique: ${<String>[for (final MapEntry<Technique, int> e in hardest.entries) '${e.key.name} ${e.value}'].join(', ')}',
      );
    if (probe != null) continue;
    if (cases.length != slots.length) {
      // A short pack is never written or compared: the file on disk stays.
      stdout.writeln('  $name: pack not written, slots are missing');
      continue;
    }

    final file = File('lib/data/cases_$name.dart');
    final written = <GenConfig, String>{
      for (var i = 0; i < slots.length; i++)
        slots[i]: frozen[slots[i]] ?? writeCase(cases[i]),
    };
    final text = renderLaidOutPack(name, slots, written);
    if (dryRun) {
      final same =
          file.existsSync() &&
          file.readAsStringSync().replaceAll('\r\n', '\n') == text;
      stdout.writeln(
        same ? '  ${file.path}: unchanged' : '  ${file.path}: DIFFERS',
      );
      if (!same) failed = true;
    } else {
      file.writeAsStringSync(text);
      stdout.writeln('  wrote ${file.path}');
    }
  }
  if (failed) exitCode = 1;
}
