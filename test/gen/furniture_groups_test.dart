// GEN-072: furniture comes in groups. Owner, 2026-12-05, problem 81 (three
// tables in the Cafe): "I would like the room to be more visually varied
// and more naturally looking"; ruled "Furniture groups".
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';
import 'package:ruby/gen/gen_scene.dart';

/// A Cafe of the City with one table at row 1, column 1 and, with
/// [chair], a chair beside it.
String cafe({String room = 'Cafe', String chair = 'A..'}) =>
    'case easy-001\ntitle The Peculiar Ruby in the $room\nsetting city\n'
    'area A $room\nkind t block small table\nkind c sit chair\n'
    'grid City 3 3\nAt. $chair A..\nA.. A.. A..\nA.. A.. A..\n'
    'person A Anna f\nperson B Ben m\nsilent V Vera f\n';

void main() {
  test('GEN-072 the groups name kinds there are, and every partner is of '
      'one square', () {
    final kinds = <String, KindSpec>{
      for (final s in allSettings)
        for (final k in s.kinds) k.name: k,
    };
    expect(
      furnitureGroups.keys,
      containsAll(<String>['small table', 'school desk', 'two-seat sofa']),
    );
    expect(furnitureGroups['small table'], <String>['chair', 'stool']);
    expect(furnitureGroups['school desk'], <String>['chair']);
    expect(furnitureGroups['two-seat sofa'], <String>['round rug', 'armchair']);
    for (final e in furnitureGroups.entries) {
      expect(kinds, contains(e.key));
      for (final p in e.value) {
        expect(kinds[p]?.wide, isFalse, reason: p);
      }
    }
  });

  test('GEN-072 the shipped check finds a head with no partner beside it, '
      'only in a room that lists one', () {
    expect(
      ungroupedHead(parseCase(cafe())),
      contains('has no chair beside it'),
    );
    expect(ungroupedHead(parseCase(cafe(chair: 'Ac.'))), isNull);
    // The Shop lists the table and neither a chair nor a stool.
    expect(ungroupedHead(parseCase(cafe(room: 'Shop'))), isNull);
    // A chair in another room is not beside it in the same room.
    final split = parseCase(
      'case easy-001\ntitle The Peculiar Ruby in the Bank\nsetting city\n'
      'area A Cafe\narea B Bank\nkind t block small table\nkind c sit chair\n'
      'grid City 3 3\nAt. Bc. B..\nA.. A.. B..\nA.. A.. B..\n'
      'person A Anna f\nperson B Ben m\nsilent V Vera f\n',
    );
    expect(ungroupedHead(split), isNotNull);
  });

  test('GEN-072 a case in a place there is not is refused, and a lesson is '
      'not judged', () {
    expect(
      ungroupedHead(
        parseCase(cafe().replaceFirst('setting city', 'setting x')),
      ),
      contains('unknown setting'),
    );
    expect(
      ungroupedHead(parseCase(cafe().replaceFirst('easy-001', 'lesson-01'))),
      isNull,
    );
    // So do the map checks it runs beside (GEN-053, GEN-054).
    final nowhere = parseCase(cafe().replaceFirst('setting city', 'setting x'));
    expect(looseBridge(nowhere), contains('unknown setting'));
    expect(shutOutdoors(nowhere), contains('unknown setting'));
  });

  test('GEN-072 every case of every pack and every drawn scene keeps the '
      'groups', () {
    for (final pack in <List<String>>[
      ...casePacks.values,
      catPackCases,
      christmasPackCases,
    ]) {
      for (final text in pack) {
        final c = parseCase(text);
        expect(ungroupedHead(c), isNull, reason: c.id);
      }
    }
    // Scenes drawn on their own, in every place of the three modes.
    final rnd = Random(72);
    var heads = 0;
    for (final s in <SettingDef>[...settings, ...christmasSettings]) {
      for (var i = 0; i < 6; i++) {
        final scene = drawScene(
          GenConfig(
            id: 'huge-001',
            seed: 0,
            setting: s.id,
            grids: const <(int, int)>[(8, 8)],
            tier: Tier.huge,
            lost: s.christmas ? 'star' : null,
          ),
          rnd,
        );
        if (scene == null) continue;
        expect(ungroupedHead(scene), isNull, reason: '${s.id} $i');
        heads += objectsOf(scene)
            .where(
              (List<int> g) => furnitureGroups.containsKey(
                scene.kinds[scene.cells[g.first].kind].name,
              ),
            )
            .length;
      }
    }
    expect(heads, greaterThan(0));
  });
}
