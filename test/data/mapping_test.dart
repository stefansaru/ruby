// The object-to-area mapping (GEN-029), the silent piece's letter (GEN-030)
// and the silent piece placed last (GEN-031), checked on the settings list and on
// every shipped case.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/more_settings.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/en/en_gb.dart';
import 'package:ruby/engine/lang/en/en_us.dart';
import 'package:ruby/engine/lang/words.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/gen/gen_check.dart';
import 'package:ruby/gen/gen_config.dart';

/// The areas of any setting that list the object called [name].
Set<String> areasOf(String name) => <String>{
  for (final s in settings)
    for (final k in s.kinds)
      if (k.name == name)
        for (final a in s.areas)
          if (a.allows(k)) a.name,
};

void main() {
  group('settings', () {
    test('GEN-029 every area lists only objects of its own setting', () {
      for (final s in settings) {
        final codes = <String>{for (final k in s.kinds) k.code};
        expect(codes.length, s.kinds.length, reason: '${s.id}: codes repeat');
        for (final a in s.areas) {
          expect(a.kinds, isNotEmpty, reason: '${s.id} ${a.name}');
          for (final code in a.kinds.split('')) {
            expect(codes, contains(code), reason: '${s.id} ${a.name}');
          }
          expect(
            a.kinds.split('').toSet().length,
            a.kinds.length,
            reason: '${s.id} ${a.name}: an object is listed twice',
          );
        }
      }
    });

    test('GEN-029 every object belongs in at least one area', () {
      for (final s in settings) {
        for (final k in s.kinds) {
          // Or a room that waits for its drawing (GEN-064): the trains'
          // wardrobe is in their Sleeper.
          expect(
            <AreaSpec>[
              ...s.areas,
              ...s.awaitedAreas,
            ].any((AreaSpec a) => a.allows(k)),
            isTrue,
            reason: '${s.id}: ${k.name} has no area',
          );
        }
      }
    });

    test('GEN-029 boats are on water, cars on roads, beds indoors', () {
      const water = <String>{'Lake', 'Sea', 'Pond'};
      // A boat may also lie pulled up on the Sand, a canoe on the Rocks or
      // stowed in the Hold (the plan of the long objects, 2026-12-01); none
      // is ever among trees or in a room.
      expect(<String>{...water, 'Sand'}.containsAll(areasOf('boat')), isTrue);
      expect(
        <String>{...water, 'Rocks', 'Hold'}.containsAll(areasOf('canoe')),
        isTrue,
      );
      expect(water.containsAll(areasOf('raft')), isTrue);
      // No boat on a ship's deck (owner, 2026-12-04, problem 79: "Yes, no
      // boat on any deck"): the lifeboat was gone and a rope and an anchor
      // stood on the open decks instead. The lifeboat is back on the Deck
      // alone since 2026-12-11 (owner, by multiple choice: "the lifeboat
      // back on the Ship's Deck"); the Bow keeps the rope and the anchor.
      // Off the Deck again on 2026-12-14 (owner, R26-10: "it looks odd").
      expect(areasOf('lifeboat'), isEmpty);
      // The Pier has the deck hatch (the rope coil until 2026-12-11) and the
      // barrel for an indoor stool and
      // table since the room audit (owner, 2026-12-05, "Approve all").
      // Off the Pier on 2026-12-14 (owner, R26-10: a ship's hatch on a dock).
      expect(areasOf('deck hatch'), <String>{'Deck', 'Bow'});
      expect(areasOf('anchor winch'), <String>{'Deck', 'Bow'});
      expect(areasOf('car'), <String>{'Garage', 'Street'});
      // A campfire also burns in the Cave (the room audit, 2026-12-01).
      expect(areasOf('campfire'), <String>{'Fire Ring', 'Cave'});
      expect(areasOf('swing'), <String>{'Playground'});
      expect(areasOf('skeleton'), <String>{'Dino Room'});
      // A lamp only blocks a square where it is a lamp post (input/problem5).
      // The train's Platform since the night of 2026-12-10 (GEN-092).
      // The station's platforms and forecourt since 2026-12-12 (GEN-100).
      expect(areasOf('street lamp'), <String>{
        'Street',
        'Square',
        'Park',
        'Platform 1',
        'Platform 2',
        'Platform 3',
        'Forecourt',
      });
      expect(areasOf('suitcase'), isNotEmpty);
      for (final s in settings) {
        for (final a in s.areas) {
          for (final k in s.kinds.where(a.allows)) {
            // Furniture stays indoors; trees stay outdoors.
            if (const <String>{
              'bed',
              'two-seat sofa',
              'shelf',
              'school desk',
            }.contains(k.name)) {
              expect(a.indoor, isTrue, reason: '${k.name} in ${a.name}');
            }
            if (const <String>{'tree', 'bush', 'palm'}.contains(k.name)) {
              expect(a.indoor, isFalse, reason: '${k.name} in ${a.name}');
            }
          }
        }
      }
    });

    test('GEN-029 the kitchen counter stands only where food is made or '
        'served, the pantry shelf only in pantries, shops and stores', () {
      // input/problem21 and problem23 (2026-12-01): the drawings show a
      // kitchen counter (bread, coffee, a till) and a pantry shelf (jars,
      // tins); the owner: "Remove now, new drawings later". A Bank or a
      // Library gets them back when their own drawings come.
      const food = <String>{
        'Kitchen', 'Cafe', 'Canteen', 'Galley', 'Bar', //
        'Bakery', 'Inn', 'Pantry',
        // The places of 2026-12-02 (GEN-061): shops and rooms that serve food.
        'Chocolate Shop', 'Coffee House', 'Bistro', 'Cafe Room', //
      };
      const stores = <String>{
        'Kitchen', 'Bakery', 'Pantry', 'Shop', 'Gift Shop', 'Store Room', //
        'Chocolate Shop', 'Basement', 'Wine Cellar', //
      };
      // The places of the packs of the three modes; the waiting ones are
      // another list.
      Set<String> rooms(String name) => <String>{
        for (final s in <SettingDef>[
          ...settings,
          ...catPlaces,
          ...christmasSettings,
        ])
          for (final k in s.kinds)
            if (k.name == name)
              for (final a in s.areas)
                if (a.allows(k)) a.name,
      };
      // And the station's Ticket Hall, whose counter sells tickets over a
      // till as a shop's does (GEN-100, 2026-12-12).
      expect(
        <String>{...food, 'Ticket Hall'}.containsAll(rooms('till counter')),
        isTrue,
        reason: '${rooms('till counter')}',
      );
      expect(
        food.containsAll(rooms('kitchen corner counter')),
        isTrue,
        reason: '${rooms('kitchen corner counter')}',
      );
      expect(
        stores.containsAll(rooms('shelf')),
        isTrue,
        reason: '${rooms('shelf')}',
      );
      for (final room in <String>['Bank', 'Library', 'Hall']) {
        expect(rooms('till counter'), isNot(contains(room)));
        expect(rooms('shelf'), isNot(contains(room)));
      }
      // The counter's drawing has a till: a shop or cafe counter, not a
      // kitchen worktop (owner, 2026-12-02). Kitchens, the Galley and the
      // Pantry keep the kitchen corner counter (a sink and pans).
      // Since 2026-12-05 the drawn bar counter stands in the Bar and the
      // Inn, and the Dining Cars keep only it (room audit, owner "Approve
      // all"); the Chocolate Shop and the Coffee House lost the bread
      // counter (owner, problems 82 to 84). The Canteens took the serving
      // counter in its place when it was drawn (input/new26, 2026-12-05).
      // The station's Ticket Hall sells tickets over it (GEN-100,
      // 2026-12-12); the bar counter left the trains with the station.
      expect(rooms('till counter'), <String>{
        'Cafe', 'Bakery', 'Bistro', 'Cafe Room', 'Ticket Hall', //
      });
      expect(rooms('bar counter'), <String>{'Bar', 'Inn'});
      // The Cabin's Pantry has the larder shelves in its place since they
      // were drawn (input/new26, 2026-12-05); the Cafes the corner cafe
      // counter.
      expect(
        rooms('kitchen corner counter'),
        containsAll(<String>['Kitchen', 'Galley']),
      );
      expect(rooms('kitchen corner counter'), isNot(contains('Cafe')));
      expect(rooms('larder shelves'), <String>{'Pantry'});
      // The rooms that lost the shelf and read as rooms with books; the
      // Bank's bookcase was a misfit (2026-12-02); it waits for the service
      // counter, and every Kitchen and the Galley a kitchen worktop.
      expect(rooms('bookcase'), containsAll(<String>['Library', 'Hall']));
      expect(rooms('bookcase'), isNot(contains('Bank')));
      // The service desk, drawn lying since the evening of 2026-12-02
      // (input/new14), stands where things are handed over a counter: the
      // Bank shows one. The hotel Lobby had it for a reception desk until
      // one was drawn (2026-12-03, input/new17; TODO 189).
      // The Bank and the Town Hall have it since the room audit of
      // 2026-12-05 (owner, "Approve all"): the service desk is a
      // post-office counter with parcels.
      // The Bank's left it for the bank teller counter the same evening
      // (owner, 2026-12-05, "Remove the desk").
      expect(rooms('reception desk'), <String>{'Lobby', 'Town Hall'});
      expect(rooms('service desk'), <String>{
        'Shop', 'Gift Shop', 'Mail Room', 'Post Office', //
        // The places of 2026-12-02, re-audited (places spec 2.4).
        'Bookshop', 'Department Store', 'Rental Hut', 'Station Hall', //
        // The Toy Shop, the Chocolate Shop and the Coffee House had it until
        // their own counters were drawn (input/new26, 2026-12-05): the toy
        // counter, the praline counter and the coffee bar.
      });
      expect(rooms('toy counter'), <String>{'Toy Shop'});
      expect(rooms('praline counter'), <String>{'Chocolate Shop'});
      // And the station's cafe since 2026-12-12 (GEN-100).
      expect(rooms('coffee bar'), <String>{'Coffee House', 'Station Cafe'});
      expect(rooms('bookshelf'), containsAll(<String>['Library', 'Hall']));
      expect(rooms('kitchen worktop'), <String>{'Kitchen', 'Galley'});
    });

    test('GEN-029 the sweep of 2026-12-02: a ladder only where work is done, '
        'park benches and street bins outdoors, no banquet in a workroom', () {
      // The owner's rulings on the emulator sweep
      // (output/explore_emulator_2026-12-01/report.md), each judged from
      // the drawing: the ladder lies flat ("Only where work is done"), the
      // green iron bench is a park bench, the bin a street bin, the long
      // table a banquet with food.
      Set<String> rooms(String name) => <String>{
        for (final s in <SettingDef>[
          ...settings,
          ...catPlaces,
          ...christmasSettings,
        ])
          for (final k in s.kinds)
            if (k.name == name)
              for (final a in s.areas)
                if (a.allows(k)) a.name,
      };
      expect(rooms('ladder'), <String>{
        'Garage', 'Barn', 'Orchard', 'Hold', //
        'Pantry', 'Store Room', 'Loading Bay', 'Stalls', 'Hay Loft', //
        'Sleigh Shed', //
        'Boat House', 'Basement', 'Potting Shed', // (2026-12-02, GEN-061)
      });
      // Outdoors only, and the bin also in the Garage.
      for (final s in <SettingDef>[
        ...settings,
        ...catPlaces,
        ...christmasSettings,
      ]) {
        for (final a in s.areas.where((AreaSpec a) => a.indoor)) {
          final names = <String>{
            for (final k in s.kinds)
              if (a.allows(k)) k.name,
          };
          expect(
            names,
            isNot(contains('garden bench')),
            reason: '${s.id} ${a.name}',
          );
          if (a.name != 'Garage') {
            expect(names, isNot(contains('bin')), reason: '${s.id} ${a.name}');
          }
        }
      }
      for (final room in <String>[
        'Classroom', 'Library', 'Bridge', 'Toy Bench', 'Paint Room', //
        'Wrapping Room', 'Mail Room', 'Post Office', //
      ]) {
        expect(rooms('long table'), isNot(contains(room)), reason: room);
      }
      expect(rooms('log pile'), isNot(contains('Hold')));
      // The Paint Room works at a workbench.
      expect(rooms('workbench'), contains('Paint Room'));
    });

    test('GEN-029 GEN-046 every room of the packs lists three long or '
        'cornered kinds and two of one square, but the rooms that wait for '
        'a drawing that fits them', () {
      // Owner, 2026-12-02: "Please remove all the misfits", and fill a room
      // back only with drawings that truly fit it. These rooms have none to
      // fill with; each waits for a drawing or for the owner to relax its
      // minimum (output/progress/gen_misfits_2026-12-02.md, "Not filled").
      // The drawings of the evening of 2026-12-02 (input/new14) filled
      // the Dunes, the Rocks, the Hold, the Pool, the Toy Bench, the Paint
      // Room, the Bank, the Mail Room, the Post Office and the Gym. These
      // wait for a tool bench, stalagmites and a coal heap drawn lying (the
      // standing ones came) or for more; the Ice Rink and the Frozen Pond
      // lost their benches and fences (GEN-058).
      // The places of 2026-12-02 (GEN-061) add their copies of these and
      // the rooms that wait for the ice kinds and the coal heap (GEN-064).
      // The drawings of the night of 2026-12-02 (docs/Art.md 12.25) filled
      // the three Garages (the tool bench, the cats' one the cardboard box
      // too), both Frozen Ponds and the Open Ice (the snow bank); the rinks
      // have the snow bank as their one long kind.
      // The round of 2026-12-03 (docs/Art.md 12.27) filled the Caves and
      // the Engines; the rinks have two long kinds (the snow bank, the ice
      // sculpture; the toboggan waits) and the Hay Loft waits for the feed
      // bin.
      const streams = <String>{
        'park Stream', 'forest Stream', 'farm Stream', 'farm_cat Stream', //
        'stable Frozen Stream', 'winterpark Frozen Stream', //
      };
      const fewLong = <String>{
        // No sofa, double bed, rug or long wooden bench in a train (owner,
        // 2026-12-03, problems 52 and 60): with the paired seats and the
        // bunk berths (drawn the same day) First and Second Class and the
        // Sleepers have two long kinds, the Engines one, the control
        // console (since 2026-12-04, problem 66: the log pile and the coal
        // heap left them). The Luggage Cars have four since the trunk stack and
        // the mail sacks came (2026-12-04, input/new19). The Hay Loft and
        // the rinks met the minimums with the feed bin and the toboggan.
        // No boat on a ship's deck (owner, 2026-12-04, problem 79): the
        // lifeboat left the Deck and the Bow, which kept the long bench and
        // the corner bench as their long kinds; the rope and the anchor
        // came as one-square things (docs/Art.md 12.42). The lifeboat is
        // back on the Deck since 2026-12-11 (owner, by multiple choice), its
        // third long kind; the Bow stays short.
        'ship Bow', //
        // The objects that did not fit their room left it (owner,
        // 2026-12-14, R26-10, the corner bench out of the Gym among them):
        // these rooms keep two long kinds until one that fits is drawn.
        'school Gym',
        'ship Deck',
        'ship Bridge',
        'camp Field',
        'museum Dino Room',
        'home_cat Garage',
        'paris Plaza',
        'cabin Pantry',
        'workshop Toy Bench',
        'stable Tack Room',
        'school_xmas Gym',
        // The Piste lies along the ski lift (GEN-103, 2026-12-13), most of
        // it the lift's pylons and chairs: a barrier is its long kind.
        'ski Piste',
        ...streams,
      };
      // A stream holds its plank bridges and nothing else (GEN-094,
      // 2026-12-11): one kind of one square, nothing long.
      const fewSingle = streams;
      const nothingLong = streams;
      final short = <String>{};
      for (final s in <SettingDef>[
        ...settings,
        ...catPlaces,
        ...christmasSettings,
      ]) {
        // A station's rooms are cars one square wide and a band one square
        // deep (GEN-100, 2026-12-12): its plan, not these minimums, says
        // what fits them.
        if (s.layout is StationLayout) continue;
        for (final a in s.areas) {
          final listed = s.kinds.where(a.allows);
          final room = '${s.id} ${a.name}';
          if (listed.where((KindSpec k) => k.wide).length < 3) short.add(room);
          if (listed.where((KindSpec k) => !k.wide).length < 2) short.add(room);
          // Every room keeps something long and something of one square.
          expect(
            listed.where((KindSpec k) => k.wide).isNotEmpty,
            !nothingLong.contains(room),
            reason: room,
          );
          expect(
            listed.where((KindSpec k) => !k.wide),
            isNotEmpty,
            reason: room,
          );
        }
      }
      expect(short, <String>{...fewLong, ...fewSingle});
    });

    test(
      'GEN-029 GEN-046 the three new kinds of 2026-12-02: a service '
      'counter, a bookshelf and a kitchen worktop, each the same everywhere',
      () {
        expect(objectShapes('service desk'), <Shape>[Shape.two]);
        expect(objectShapes('kitchen worktop'), <Shape>[Shape.two]);
        expect(objectShapes('bookshelf'), <Shape>[Shape.one]);
        for (final s in allSettings) {
          for (final k in s.kinds) {
            if (const <String>{
              'service desk', 'bookshelf', 'kitchen worktop', //
            }.contains(k.name)) {
              expect(k.sit, isFalse, reason: '${s.id} ${k.name}');
              expect(k.once, isFalse, reason: '${s.id} ${k.name}');
            }
          }
        }
        const gb = WordingEnGb();
        const us = WordingEnUs();
        // Problem 80 (owner, 2026-12-04, "Rename the object"): it stands in
        // the Kitchen, so its name does not say "kitchen".
        expect(gb.name(NameKind.object, 'kitchen worktop'), 'worktop');
        expect(us.name(NameKind.object, 'kitchen worktop'), 'countertop');
        expect(
          gb.forms(NameKind.object, 'service desk')['a'],
          'a service desk',
        );
      },
    );

    test('GEN-029 the second ruling of 2026-12-02: every borderline object '
        'left its room', () {
      bool lists(String place, String area, String kind) {
        final s = findSetting(place)!;
        final a = s.areas.firstWhere((AreaSpec x) => x.name == area);
        return s.kinds.any((KindSpec k) => k.name == kind && a.allows(k));
      }

      for (final (place, area, kind) in const <(String, String, String)>[
        ('ship', 'Hold', 'wardrobe'), ('ship', 'Hold', 'canoe'), //
        ('train', 'Baggage Van', 'wardrobe'), ('hotel', 'Pool', 'surfboard'),
        ('forest', 'Cave', 'fallen tree'), ('school', 'Gym', 'stool'),
        ('workshop', 'Toy Bench', 'corner desk'),
        ('workshop', 'Paint Room', 'corner desk'),
        ('workshop', 'Mail Room', 'corner desk'),
        ('village', 'Post Office', 'corner desk'),
        ('beach', 'Rocks', 'log pile'), ('beach', 'Dunes', 'log pile'),
        ('home', 'Garage', 'log pile'), ('stable', 'Hay Loft', 'long bench'),
        ('stable', 'Hay Loft', 'corner bench'),
        ('train', '1st Class', 'long table'), ('train', 'Engine', 'ladder'),
        ('museum', 'Gift Shop', 'shelf'), ('city', 'Bank', 'bookcase'),
        ('beach', 'Sand', 'boat'), ('stable', 'Frozen Pond', 'sleigh'),
        // The map viewers' report (owner, 2026-12-02, "Fix all"): the
        // hotel's desk is the school pupil's; benches and fences off the
        // ice; footbridges off the dry Paths.
        ('hotel', 'Lobby', 'school desk'), ('hotel', 'Suite', 'school desk'),
        ('hotel', 'Attic', 'school desk'),
        ('village', 'Ice Rink', 'long bench'),
        ('village', 'Ice Rink', 'corner bench'),
        ('village', 'Ice Rink', 'fence'),
        ('stable', 'Frozen Pond', 'long bench'),
        ('forest', 'Path', 'footbridge'), ('park', 'Path', 'footbridge'),
      ]) {
        expect(lists(place, area, kind), isFalse, reason: '$kind in $area');
      }
      expect(
        findSetting('hotel')!.kinds.map((KindSpec k) => k.name),
        isNot(contains('school desk')),
      );
      // The waiting places: no park bench or street bin indoors, no jar
      // shelf outside food rooms and stores, no leafy tree in the snow.
      const food = <String>{
        'Kitchen', 'Bakery', 'Potting Shed', 'Basement', 'Wine Cellar', //
        'Sweet Shop',
        'Chocolate Shop',
      };
      for (final s in moreSettings) {
        for (final a in s.areas) {
          final names = <String>{
            for (final k in s.kinds)
              if (a.allows(k)) k.name,
          };
          final room = '${s.id} ${a.name}';
          if (a.indoor) {
            expect(names, isNot(contains('garden bench')), reason: room);
            expect(names, isNot(contains('bin')), reason: room);
          } else {
            expect(names, isNot(contains('mat')), reason: room);
          }
          if (!food.contains(a.name)) {
            expect(names, isNot(contains('shelf')), reason: room);
          }
          if (s.christmas) expect(names, isNot(contains('tree')), reason: room);
        }
      }
    });

    test('GEN-058 nothing but what belongs on the ice stands on an ice '
        'floor', () {
      var rooms = 0;
      for (final s in allSettings) {
        for (final a in s.areas) {
          if (floorOf(a.name, s.id) != 'ice') continue;
          rooms++;
          for (final k in s.kinds.where(a.allows)) {
            expect(onIce, contains(k.name), reason: '${s.id} ${a.name}');
          }
        }
      }
      // The Ice Rink, the Frozen Pond, and two of the waiting places.
      expect(rooms, greaterThanOrEqualTo(4));
      for (final name in <String>['long bench', 'corner bench', 'fence']) {
        expect(onIce, isNot(contains(name)));
      }
    });

    test('GEN-029 GEN-046 the new kinds of the evening of 2026-12-02, each '
        'the same everywhere, in the rooms they were drawn for', () {
      const drawn = <String, (Shape, bool)>{
        'cargo pallet': (Shape.two, false),
        'cargo net': (Shape.three, false),
        'haystack': (Shape.two, true),
        'work table': (Shape.two, false),
        'rock pool': (Shape.two, false),
        'beach grass': (Shape.two, false),
        'lane rope': (Shape.three, false),
        'ball basket': (Shape.one, false),
      };
      Set<String> rooms(String name) => <String>{
        for (final s in <SettingDef>[
          ...settings,
          ...catPlaces,
          ...christmasSettings,
        ])
          for (final k in s.kinds)
            if (k.name == name)
              for (final a in s.areas)
                if (a.allows(k)) '${s.id} ${a.name}',
      };
      for (final MapEntry(key: name, value: (shape, sit)) in drawn.entries) {
        expect(objectShapes(name), <Shape>[shape], reason: name);
        for (final s in allSettings) {
          for (final k in s.kinds.where((KindSpec k) => k.name == name)) {
            expect(k.sit, sit, reason: '${s.id} $name');
            expect(k.once, isFalse, reason: '${s.id} $name');
          }
        }
      }
      // The Ocean Liner and the Grand Hotel, copies of 2026-12-11
      // (GEN-095), keep their bases' rooms; in no pack since 2026-12-12.
      expect(rooms('cargo pallet'), <String>{'ship Hold'});
      expect(rooms('cargo net'), <String>{'ship Hold'});
      expect(rooms('haystack'), <String>{'stable Hay Loft'});
      expect(rooms('work table'), <String>{
        'workshop Toy Bench', 'workshop Paint Room', //
      });
      expect(rooms('rock pool'), <String>{'beach Rocks'});
      expect(rooms('beach grass'), <String>{'beach Dunes'});
      expect(rooms('lane rope'), <String>{'hotel Pool'});
      expect(rooms('ball basket'), <String>{'school Gym', 'school_xmas Gym'});
      // Drawn lying on the night of 2026-12-02 (docs/Art.md 12.25), in the
      // rooms they were asked for (tool/sprite_prompts_rooms.py, ROOMS).
      expect(objectShapes('tool bench'), <Shape>[Shape.two]);
      expect(objectShapes('drying rack'), <Shape>[Shape.two]);
      expect(rooms('tool bench'), <String>{
        'home Garage', 'grandma Garage', 'home_cat Garage', //
      });
      expect(rooms('drying rack'), <String>{'workshop Paint Room'});
      // Drawn lying too on 2026-12-03 (docs/Art.md 12.27); out of both
      // Engines, and so of every room, since 2026-12-04 (problem 66: "Modern
      // in both trains"), the control console in its place; back in the
      // Steam Train's Engine alone since 2026-12-11 (GEN-095).
      // Out of every place with the station (GEN-100, 2026-12-12): an
      // engine of two squares is its nose and its cab.
      expect(rooms('coal heap'), isEmpty);
      expect(rooms('control console'), isEmpty);
      expect(rooms('stalagmites'), <String>{'forest Cave'});
      const us = WordingEnUs();
      expect(us.name(NameKind.object, 'rock pool'), 'tide pool');
    });

    test('APP-UX-013 the kinds shown in their first drawing only, where the '
        'second contradicts the room, are long and drawn', () {
      expect(firstDrawingOnly.keys, <String>{
        'long bench', 'corner bench', 'hedge', //
      });
      for (final name in firstDrawingOnly.keys) {
        // Long: two of them never touch (GEN-056), so the one drawing is
        // never seen twice side by side.
        expect(objectShapes(name).first, isNot(Shape.one), reason: name);
      }
      final home = findSetting('home')!;
      final cabin = findSetting('cabin')!;
      AreaSpec room(SettingDef s, String name) =>
          s.areas.firstWhere((AreaSpec a) => a.name == name);
      expect(onlyFirstDrawing('long bench', home, room(home, 'Hall')), isTrue);
      expect(
        onlyFirstDrawing('long bench', home, room(home, 'Garden')),
        isFalse,
      );
      expect(
        onlyFirstDrawing('corner bench', home, room(home, 'Kitchen')),
        isFalse,
      );
      expect(
        onlyFirstDrawing('corner bench', cabin, room(cabin, 'Porch')),
        isTrue,
      );
      expect(
        onlyFirstDrawing('hedge', cabin, room(cabin, 'Snowy Yard')),
        isTrue,
      );
      expect(onlyFirstDrawing('hedge', home, room(home, 'Garden')), isFalse);
      expect(onlyFirstDrawing('stool', home, room(home, 'Hall')), isFalse);
    });

    test('GEN-048 the names of the room audit: a Christmas tree, a Suite and '
        'an Attic, and what an American reads', () {
      const gb = WordingEnGb();
      const us = WordingEnUs();
      // The key stays "fir tree" (the case text, the data, fir_tree.png);
      // a player reads "Christmas tree" (owner, 2026-12-01).
      for (final w in <Wording>[gb, us]) {
        expect(w.name(NameKind.object, 'fir tree'), 'Christmas tree');
        expect(w.forms(NameKind.object, 'fir tree')['a'], 'a Christmas tree');
        expect(w.name(NameKind.object, 'pine tree'), 'pine tree');
        expect(w.forms(NameKind.object, 'apple tree')['a'], 'an apple tree');
        expect(w.name(NameKind.area, 'Suite'), 'Suite');
        expect(w.forms(NameKind.area, 'Attic')['in'], 'in the Attic');
        for (final name in <String>[
          'flower bush', 'dune', 'duck', 'beach ball', 'big rock', //
        ]) {
          expect(w.name(NameKind.object, name), name);
        }
      }
      expect(gb.name(NameKind.object, 'swim ring'), 'swim ring');
      expect(us.name(NameKind.object, 'swim ring'), 'swim ring');
      expect(gb.name(NameKind.object, 'paint pot'), 'paint pot');
      expect(us.name(NameKind.object, 'paint pot'), 'paint can');
      // The Hotel's rooms are no longer numbered, and each has its floor.
      final hotel = settings.firstWhere((SettingDef s) => s.id == 'hotel');
      final rooms = hotel.areas.map((AreaSpec a) => a.name).toSet();
      expect(rooms, containsAll(<String>['Suite', 'Attic']));
      expect(rooms.any((String n) => n.startsWith('Room ')), isFalse);
      expect(floorOf('Suite'), 'carpet');
      expect(floorOf('Attic'), 'wood');
      expect(floorOf('Room 1'), isNull);
      // The Dunes are sand, not a green meadow.
      expect(floorOf('Dunes'), 'sand');
    });

    test('GEN-029 the report from the phone: no boat in the Pines', () {
      final forest = settings.firstWhere((SettingDef s) => s.id == 'forest');
      final boat = forest.kinds.firstWhere((KindSpec k) => k.name == 'boat');
      for (final area in <String>['Pines', 'Clearing', 'Path', 'Cave']) {
        final spec = forest.areas.firstWhere((AreaSpec a) => a.name == area);
        expect(spec.allows(boat), isFalse, reason: area);
      }
    });
  });

  group('shipped cases', () {
    test('GEN-029 every object stands in an area that lists it', () {
      for (final tier in Tier.values) {
        for (final text in casePacks[tier.name]!) {
          final c = parseCase(text);
          expect(misplacedObject(c), isNull, reason: c.id);
        }
      }
    });

    test('GEN-029 a misplaced object is reported with its square', () {
      const text = '''
case test-misplaced
title The Stray Boat
setting forest
area P Pines
area L Lake
kind b sit boat
grid Forest 3 3
Pb. P.. L..
P.. P.. L..
P.. L.. L..
person A Anna f
person B Ben m
silent V Vera f
clue A is on b
clue B is in L
solution A=1:1:1 B=1:3:2 V=1:2:3
''';
      expect(
        misplacedObject(parseCase(text)),
        'a boat does not belong in the Pines (A1)',
      );
      expect(checkShipped(text, Tier.tutorial), contains('does not belong'));
    });

    test('GEN-030 the silent piece is listed last and begins with V', () {
      for (final tier in Tier.values) {
        for (final text in casePacks[tier.name]!) {
          final c = parseCase(text);
          final silent = c.people[c.silent];
          expect(c.silent, c.people.length - 1, reason: c.id);
          expect(silent.id, 'V', reason: c.id);
          expect(silent.name, startsWith('V'), reason: c.id);
          for (final p in c.people) {
            if (!p.isSilent) expect(p.id, isNot('V'), reason: c.id);
          }
        }
      }
    });

    test('GEN-030 a silent piece with another initial is not shipped', () {
      final text = casePacks['tutorial']!.first;
      final c = parseCase(text);
      final name = c.people[c.silent].name;
      final renamed = text
          .replaceAll('silent V $name', 'silent W Will')
          .replaceAll(' V=', ' W=');
      expect(renamed, isNot(text));
      expect(checkShipped(renamed, Tier.tutorial), contains('begin with V'));
    });

    test('GEN-031 the solver places the silent piece after every suspect', () {
      for (final tier in Tier.values) {
        for (final text in casePacks[tier.name]!) {
          final c = parseCase(text);
          final placed = <int>[
            for (final s in solveLogic(c).steps)
              if (s.technique == Technique.single) s.person!,
          ];
          expect(placed.last, c.silent, reason: c.id);
          expect(
            placed.where((int p) => p == c.silent).length,
            1,
            reason: c.id,
          );
        }
      }
    });

    test(
      'GEN-031 hints never name the silent piece before the last suspect',
      () {
        for (final tier in Tier.values) {
          for (final text in casePacks[tier.name]!.take(6)) {
            final c = parseCase(text);
            final s = CaseSession(c);
            for (var i = 0; i < c.people.length; i++) {
              final h = s.hint()!;
              expect(
                h.person == c.silent,
                i == c.people.length - 1,
                reason: c.id,
              );
              s.place(h.person, h.cell);
            }
            expect(s.solved, isTrue, reason: c.id);
          }
        }
      },
    );

    test('GEN-032 tutorial and easy cases need a statement and the people '
        'already placed, nothing more', () {
      for (final tier in <Tier>[Tier.tutorial, Tier.easy]) {
        for (final text in casePacks[tier.name]!) {
          final c = parseCase(text);
          final grade = solveLogic(c, max: Technique.single);
          expect(grade.solved, isTrue, reason: c.id);
          for (final s in grade.steps) {
            expect(
              s.technique == Technique.clue || s.technique == Technique.single,
              isTrue,
              reason: c.id,
            );
          }
        }
      }
    });
  });
}
