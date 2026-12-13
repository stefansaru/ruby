// Every drawing the game, its tools and its json name is in assets/art, and
// the drawings the owner took out of the game stay out (owner, 2026-12-13,
// input/partB_choices.txt: moved to the sapphire pack or deleted; "the game
// points to a kept or regenerated drawing of the same kind").
import 'dart:convert';
import 'dart:io';

import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/periods.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/board_objects.dart';
import 'package:ruby/widgets/case_grid.dart' show boardWallShare;
import 'package:ruby/widgets/grid_geometry.dart';
import 'package:ruby/widgets/term_picture.dart';

/// Every drawing under assets/art, by its name without `.png`.
final Set<String> drawings = <String>{
  for (final f in Directory('assets/art').listSync(recursive: true))
    if (f is File && f.path.endsWith('.png'))
      f.path
          .substring('assets/art/'.length, f.path.length - 4)
          .replaceAll(r'\', '/'),
};

/// Every folder under assets/art.
final Set<String> folders = <String>{
  for (final f in Directory('assets/art').listSync(recursive: true))
    if (f is Directory)
      f.path.substring('assets/art/'.length).replaceAll(r'\', '/'),
};

/// The drawings the owner took out of the game on 2026-12-13
/// (input/partB_choices.txt "move to sapphire" and "delete"; the old first
/// drawings `wide/<name>` among them), and the old ones only the glossary
/// or the books still showed. Their places on the board, in the glossary
/// and in the books take a kept drawing of the kind (`Art.wideName`). The
/// Vintage mail sacks and trunk stacks were replaced by copies of the shared
/// drawings (GEN-095: a Vintage place keeps copies of its own).
const List<String> removed = <String>[
  'objects/plank_bridge',
  'wide/bank_teller_counter',
  'wide/bank_teller_counter_h1',
  'wide/bank_teller_counter_h2',
  'wide/bank_teller_counter_h3',
  'wide/bank_teller_counter_h4',
  'wide/barrier',
  'wide/bed',
  'wide/blackboard',
  'wide/bookcase',
  'wide/bunk_berth',
  'wide/canteen_counter',
  'wide/canteen_counter_h1',
  'wide/canteen_counter_h2',
  'wide/cargo_net',
  'wide/cargo_pallet',
  'wide/clothes_rack',
  'wide/coffee_bar',
  'wide/display_case',
  'wide/drying_rack',
  'wide/fallen_tree',
  'wide/larder_shelves',
  'wide/log_pile',
  'wide/long_desk',
  'wide/long_desk_h2',
  'wide/long_sofa',
  'wide/mail_sacks',
  'wide/pastry_case',
  'wide/piano',
  'wide/skylight',
  'wide/till_counter',
  'wide/till_counter_h1',
  'wide/till_counter_h2',
  'wide/tool_bench',
  'wide/trunk_stack',
  'wide/two-seat_sofa',
  'wide/vanity_unit',
  'wide/wardrobe',
  'wide/window_seat',
  'wide/wrapping_table',
  'vintage/wide/reception_desk_h1_blank',
  'vintage/wide/till_counter_h1_blank',
];

/// Names in code that are no drawing of the game, each with its reason.
const Map<String, String> notDrawings = <String, String>{
  // A rule of the pixel pass for a drawing that is not in the game today.
  'ui/top_detective_mark': 'tool/pixel_pass.py',
  // A test's own made-up file.
  'borders/brick_wall_row': 'tool/pixellab/test_check_art.py',
};

/// Files that only record an old round (their names are history).
const Set<String> history = <String>{'sprite_prompts_round19.py'};

/// The drawing names written in [text]: a quoted `<folder>/<name>`, with or
/// without `assets/art/` and `.png`, outside comments; a name that ends in
/// `_` or `/` is the start of one the code completes.
Iterable<String> namesIn(String text) sync* {
  final tops = <String>{for (final f in folders) f.split('/').first};
  final pattern = RegExp(
    '[\'"](?:assets/art/)?((?:${tops.join('|')})/[A-Za-z0-9_\\-/]+?)'
    '(?:\\.png)?[\'"]',
  );
  for (final line in const LineSplitter().convert(text)) {
    final s = line.trimLeft();
    if (s.startsWith('//') || s.startsWith('#')) continue;
    for (final m in pattern.allMatches(line)) {
      final name = m.group(1)!;
      if (name.endsWith('_') || name.endsWith('/')) continue;
      yield name;
    }
  }
}

/// The keys of [json] that name a drawing, at any depth.
Iterable<String> keysIn(Object? json) sync* {
  if (json is Map) {
    for (final e in json.entries) {
      final k = e.key as String;
      if (RegExp('^[a-z_]+/').hasMatch(k)) {
        yield k.endsWith('.png') ? k.substring(0, k.length - 4) : k;
      }
      yield* keysIn(e.value);
    }
  }
}

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(() => Art.loaded.value = null);

  test('no code or tool names a drawing that is not in assets/art', () {
    final missing = <String>[];
    for (final root in <String>['lib', 'tool']) {
      for (final f in Directory(root).listSync(recursive: true)) {
        if (f is! File) continue;
        final path = f.path.replaceAll(r'\', '/');
        final name = path.split('/').last;
        if (!(name.endsWith('.dart') || name.endsWith('.py'))) continue;
        // The generated packs name no drawing.
        if (name.startsWith('cases_') || history.contains(name)) continue;
        for (final d in namesIn(f.readAsStringSync())) {
          if (drawings.contains(d) || folders.contains(d)) continue;
          if (notDrawings[d] == path) continue;
          missing.add('$path: $d');
        }
      }
    }
    expect(missing, isEmpty);
  });

  test('no json of the art names a drawing that is not there', () {
    final missing = <String>[];
    for (final name in <String>['sizes', 'perches', 'top_spots']) {
      final json = jsonDecode(File('assets/art/$name.json').readAsStringSync());
      for (final k in keysIn(json)) {
        if (!drawings.contains(k)) missing.add('$name.json: $k');
      }
    }
    // The PixelLab plan: what each entry finds in the game today.
    final plan = jsonDecode(
      File('tool/pixellab/prompts.json').readAsStringSync(),
    ) as Map<String, Object?>;
    for (final e in plan['entries']! as List<Object?>) {
      final entry = e! as Map<String, Object?>;
      for (final k in (entry['existing'] as List<Object?>?) ?? <Object?>[]) {
        if (!drawings.contains(k)) missing.add('prompts.json: $k');
      }
    }
    expect(missing, isEmpty);
  });

  test('the drawings the owner took out stay out, and so do their drafts', () {
    for (final d in removed) {
      expect(drawings.contains(d), isFalse, reason: d);
    }
    // A full install never lays them again: their drafts are not ok.
    for (final stem in <String>[
      'bank_teller_counter_lying_v1',
      'bank_teller_counter_lying_v2',
      'serving_counter_lying_v1',
      'serving_counter_lying_v2',
      'long_desk_lying_v1',
      'mail_sacks_lying_vintage_v1',
      'trunk_stack_lying_vintage_v1',
    ]) {
      final md = File('sprites/pixellab/raw/$stem.md');
      if (!md.existsSync()) continue;
      expect(md.readAsStringSync(), contains('status: "not ok"'), reason: stem);
    }
  });

  testWidgets('every kind of every place has its drawings: the glossary '
      'card, the books and every way it can lie', (WidgetTester tester) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    final places = <SettingDef>[
      ...settings,
      ...catSettings,
      ...christmasSettings,
      ...vintagePlaces,
    ];
    for (final s in places) {
      final period = periodOf(s.id);
      for (final k in s.kinds) {
        expect(
          drawingsOfObject(art, k.name),
          isNotEmpty,
          reason: '${s.id}: ${k.name} (glossary)',
        );
        final name = art.wide(k.name) != null
            ? art.wideName(k.name)
            : art.objectName(k.name);
        expect(
          drawings.contains(name),
          isTrue,
          reason: '${s.id}: ${k.name} (books: $name)',
        );
        for (final shape in k.shapes) {
          if (shape == Shape.one) continue;
          final ways = shape == Shape.ell
              ? <Lie>[Lie.ne, Lie.se, Lie.sw, Lie.nw]
              : acrossOnly.contains(k.name)
              ? <Lie>[Lie.h]
              : <Lie>[Lie.h, Lie.v];
          for (final way in ways) {
            for (final pick in <int>[0, 1]) {
              final long = art.long(k.name, way, pick, period: period);
              expect(
                long,
                isNotNull,
                reason: '${s.id}: ${k.name} ${way.name} $pick',
              );
              // Its name is the shared one; the drawing may be the
              // period's own.
              expect(
                drawings.contains(long!.name) ||
                    drawings.contains('${period.name}/${long.name}'),
                isTrue,
                reason: '${s.id}: ${k.name} ${way.name} $pick: ${long.name}',
              );
            }
          }
        }
      }
    }
  });

  testWidgets('an object card opened on a board shows exactly the drawings '
      'that board lays, for every kind of the packs', (
    WidgetTester tester,
  ) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    final seen = <String>{};
    for (final text in <String>[
      for (final pack in casePacks.values) ...pack,
      ...catPackCases,
      ...christmasPackCases,
    ]) {
      final c = parseCase(text);
      final names = <String>{
        for (final x in c.cells)
          if (x.kind >= 0) c.kinds[x.kind].name,
      };
      // Each kind once is enough; a case with a new kind is looked at whole.
      if (seen.containsAll(names)) continue;
      // The board, laid at another size than the card's own (the choice of
      // drawing does not depend on the size).
      final board = <String, Set<(ui.Image, int, bool, bool)>>{};
      for (var gi = 0; gi < c.grids.length; gi++) {
        final grid = c.grids[gi];
        final objects = BoardObjects(
          c,
          GridGeometry(grid, Size(grid.cols * 50.0, grid.rows * 50.0)),
          art,
          wallShare: boardWallShare,
        );
        for (final group in objects.order(gi)) {
          final l = objects.layout(group);
          if (l == null) continue;
          board.putIfAbsent(l.kind, () => <(ui.Image, int, bool, bool)>{}).add((
            l.image,
            l.turns,
            l.flipX,
            l.flipY,
          ));
        }
      }
      for (final name in names) {
        seen.add(name);
        final card = <(ui.Image, int, bool, bool)>{
          for (final d in drawingsOfObject(art, name, c))
            (d.image, d.turns, d.flipX, d.flipY),
        };
        expect(card, board[name] ?? isEmpty, reason: '$name in ${c.setting}');
      }
    }
    expect(seen.length, greaterThan(100));
  });

  testWidgets('a glossary card shows the main board drawing of the kind: lying '
      'across (or its L as drawn), else its one-square drawing', (
    WidgetTester tester,
  ) async {
    await tester.runAsync(Art.load);
    final art = Art.loaded.value!;
    for (final s in <SettingDef>[
      ...settings,
      ...catSettings,
      ...christmasSettings,
    ]) {
      for (final k in s.kinds) {
        final shown = drawingsOfObject(art, k.name);
        expect(shown, isNotEmpty, reason: k.name);
        final first = shown.first;
        final ui.Image? main;
        if (art.wide(k.name) != null) {
          final way = k.shape == Shape.ell ? Lie.ne : Lie.h;
          main = art.long(k.name, way, 0)?.image ?? art.wide(k.name);
          // The board's turn too (the corner bench opening upwards is its
          // downward drawing turned).
          expect(first.turns, art.long(k.name, way, 0)?.turns ?? 0);
        } else {
          main = art.object(k.name);
        }
        expect(identical(first.image, main), isTrue, reason: k.name);
        // Never an old first drawing the board no longer lays.
        final key = art.keyOf(first.image)!;
        expect(drawings.contains(key), isTrue, reason: '${k.name}: $key');
        expect(removed.contains(key), isFalse, reason: '${k.name}: $key');
      }
    }
  });

  testWidgets('every object drawing stands centred across its canvas, its '
      'frames taken together, within two pixels', (WidgetTester tester) async {
    // The install lays each drawing centred across its squares and the board
    // lays the canvas centred on them (owner, 2026-12-13,
    // input/plank_bridge_card.png: "every object drawing is placed centred
    // in its squares"). Not measured: the L-shaped turns (their arms are
    // where the L is), and the kinds laid against a wall by their own rule.
    const againstWall = <String>{'window_seat'};
    final stems = <String, List<String>>{};
    for (final d in drawings) {
      final top = d.split('/');
      if (!<String>{'objects', 'wide'}.contains(top[top.length - 2])) continue;
      final name = top.last;
      if (RegExp(r'_(ne|nw|se|sw)\d').hasMatch(name)) continue;
      if (againstWall.any(name.startsWith)) continue;
      final stem = d.replaceFirst(RegExp(r'_f\d+$'), '');
      stems.putIfAbsent(stem, () => <String>[]).add(d);
    }
    final off = <String>[];
    await tester.runAsync(() async {
      for (final MapEntry(key: stem, value: files) in stems.entries) {
        if (!drawings.contains(stem)) continue;
        int? left;
        int? right;
        var width = 0;
        for (final f in files) {
          final codec = await ui.instantiateImageCodec(
            File('assets/art/$f.png').readAsBytesSync(),
          );
          final image = (await codec.getNextFrame()).image;
          final bytes = (await image.toByteData())!;
          width = image.width;
          for (var y = 0; y < image.height; y++) {
            for (var x = 0; x < image.width; x++) {
              if (bytes.getUint8((y * image.width + x) * 4 + 3) <= 40) continue;
              if (left == null || x < left) left = x;
              if (right == null || x + 1 > right) right = x + 1;
            }
          }
          image.dispose();
        }
        if (left == null) continue;
        final margin = left - (width - right!);
        if (margin.abs() > 2) off.add('$stem: $left | ${width - right}');
      }
    });
    expect(off, isEmpty);
  });
}
