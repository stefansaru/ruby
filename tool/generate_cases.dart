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

import 'package:ruby/data/books/books.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_case.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_packs.dart';
import 'package:ruby/gen/gen_scene.dart' show distinctTitles, titleReadings;
import 'package:ruby/lessons/lessons.dart';

/// The title readings taken by each pack built so far in this run (its own
/// and the levels' before it).
final Map<String, List<String>> built = <String, List<String>>{};

/// The order the packs are titled in: the Detective levels, easiest first,
/// then the Christmas pack and the Cats pack.
final List<String> packOrder = <String>[
  for (final Tier t in Tier.values) t.name,
  christmasPack,
  catPack,
];

/// The shipped cases of the pack [name].
List<String> shipped(String name) => name == christmasPack
    ? christmasPackCases
    : name == catPack
    ? catPackCases
    : casePacks[name]!;

/// The titles a pack may not take (owner, 2026-12-03, problem 61: "no two
/// level names may be the same anywhere in the game"; GEN-033): those of
/// the lessons and of every pack before it in [packOrder], in every
/// language, as built in this run or, when they were not, as shipped. Until
/// then only the Detective levels were held apart, and each pack of the
/// other modes on its own. The frozen cases of the printed books come first
/// (GEN-085, 2026-12-09): every pack avoids their titles.
Set<String> takenBefore(String name) {
  final i = packOrder.indexOf(name);
  // The last pack built holds the readings of all before it.
  if (i > 0) {
    final before = built[packOrder[i - 1]];
    if (before != null) return <String>{...before};
  }
  return titleReadings(<CaseDef>[
    for (final l in lessons) parseCase(l.text),
    for (final e in bookEditions)
      for (final c in e.cases) parseCase(c.text),
    for (final t in packOrder.take(i))
      for (final x in shipped(t))
        if (!x.trimLeft().startsWith('case book-')) parseCase(x),
  ]);
}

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
    // The printed books' cases stand among the pack's (GEN-085): their
    // slots are not made. A probe makes the first slots as they come.
    final entries = probe != null
        ? <PackEntry>[
            for (final cfg in packs[name]!().take(probe)) PackEntry.slot(cfg),
          ]
        : layOut(packs[name]!(), frozenFor(name));
    final slots = <GenConfig>[
      for (final e in entries)
        if (e.slot != null) e.slot!,
    ];
    final frozenCount = entries.length - slots.length;
    final cases = <CaseDef>[];
    final funnel = <Gate, int>{for (final Gate g in Gate.values) g: 0};
    final hardest = <Technique, int>{};
    var draws = 0;
    for (final cfg in slots) {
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
        '${frozenCount > 0 ? ' and $frozenCount of the books' : ''}, '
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
    // No title twice in the game (GEN-033): every pack after the lessons
    // and the packs before it.
    final taken = takenBefore(name);
    final titled = distinctTitles(cases, taken);
    built[name] = <String>[...taken];
    final written = <GenConfig, String>{
      for (var i = 0; i < slots.length; i++) slots[i]: writeCase(titled[i]),
    };
    final text = renderLaidOutPack(name, entries, written);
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
