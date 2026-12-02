// Pictures of the screens for the owner, written only when RUBY_SHOTS names
// a folder: the case list with its pinned button, a case with heads and
// the same case with letters, in each story; the looks in each story; a
// sheet of every piece; floors, long objects standing and lying, corner
// objects every way round, objects without a drawing.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/objects.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/theme/palette.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/piece.dart';
import 'package:ruby/widgets/term_picture.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

Future<void> _save(
  WidgetTester tester,
  String dir,
  String name, {
  double ratio = 1,
}) async {
  await tester.runAsync(() async {
    final boundary =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: ratio);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$dir/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

/// Places everybody where the answer has them, but the last [leave].
Future<void> _place(WidgetTester tester, String text, {int leave = 2}) async {
  final c = parseCase(text);
  for (var p = 0; p + leave < c.people.length; p++) {
    await tester.tap(
      find.byKey(ValueKey<String>('person-${c.people[p].id}')),
      warnIfMissed: false,
    );
    await tester.pump();
    await tapSquare(tester, c, c.solution![p]);
  }
  await tester.pumpAndSettle();
}

void main() {
  roundShots();
  ticksAndVariantsShots();

  testWidgets('pictures of the screens, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    // The four faces of the game, as the app has them from pubspec.yaml.
    await loadGameFonts(tester);
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());

    Widget app(Widget home, String key) => RepaintBoundary(
      key: _boundary,
      child: MaterialApp(
        key: ValueKey<String>(key),
        theme: themeFor(),
        home: home,
      ),
    );

    for (final mode in Mode.values) {
      Progress.setMode(mode);
      await tester.pumpWidget(app(const HomeScreen(), 'home-${mode.name}'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Easy'));
      await tester.pumpAndSettle();
      await _save(tester, dir, 'home_${mode.name}');

      final pack = mode == Mode.christmas
          ? christmasPacks['normal']!
          : casePacks['normal']!;
      // A case with a kitchen, for the tiles.
      final index = pack.indexWhere((String t) => t.contains('Kitchen'));
      for (final heads in <bool>[true, false]) {
        Progress.setHeads(value: heads);
        final name = 'case_${mode.name}_${heads ? 'heads' : 'letters'}';
        await tester.pumpWidget(
          app(CaseScreen(pack: pack, index: index < 0 ? 0 : index), name),
        );
        await tester.pumpAndSettle();
        await _place(tester, pack[index < 0 ? 0 : index]);
        await _save(tester, dir, name);
      }
      Progress.setHeads(value: true);
    }
    // The looks: the case of each story in which most is worn (hat, glasses
    // and scarf, GEN-042), as heads and as letters, grid and cards. The
    // Christmas one has a reindeer, who is a lettered disc among the heads
    // until the bare cast is drawn.
    for (final (String name, Mode mode, List<String> pack)
        in <(String, Mode, List<String>)>[
          ('christmas', Mode.christmas, christmasPacks['expert']!),
          ('everyday', Mode.detective, casePacks['hard']!),
          ('cats', Mode.cat, casePacks['hard']!),
        ]) {
      var best = 0;
      var most = -1;
      for (var i = 0; i < pack.length; i++) {
        final c = parseCase(pack[i]);
        // Among the first people, who are the ones placed for the picture.
        final shown = c.people.take(c.people.length - 2);
        final worn = shown.fold(0, (int n, Person p) => n + p.traits.length);
        final kinds = <String>{for (final p in shown) ...p.traits}.length;
        final deer = shown.any(
          (Person p) =>
              c.lost != null &&
              christmasCast.indexWhere((CastMember m) => m.id == p.id) >= 8,
        );
        // A case about somebody: the victim, or the mouse, with its ring.
        final somebody =
            c.lost != null ||
            const <String>{'victim', 'mouse'}.contains(findOf(c, mode).key);
        final score =
            worn * 10 + kinds * 100 + (deer ? 500 : 0) + (somebody ? 1000 : 0);
        if (c.grids.length == 1 && score > most) {
          most = score;
          best = i;
        }
      }
      Progress.setMode(mode);
      for (final heads in <bool>[true, false]) {
        Progress.setHeads(value: heads);
        final shot = 'looks_${name}_${heads ? 'heads' : 'letters'}';
        await tester.pumpWidget(app(CaseScreen(pack: pack, index: best), shot));
        await tester.pumpAndSettle();
        // Everybody, the silent one too: its ring is part of the picture.
        await _place(tester, pack[best], leave: 0);
        await _save(tester, dir, shot, ratio: 3);
        await tester.drag(find.byType(Scrollable).last, const Offset(0, -900));
        await tester.pumpAndSettle();
        await _save(tester, dir, '${shot}_cards', ratio: 3);
      }
      Progress.setHeads(value: true);
    }
    // A sheet of pieces: every one of the Christmas cast, the first twelve
    // people and cats and the silent ones, each bare and with all three
    // looks, as a head and as a letter, at the size of a square of a
    // twelve by twelve grid, of a nine by nine one, and of a card.
    final art = Art.loaded.value;
    const all = <String>{'hat', 'glasses', 'scarf'};
    const names = <(String, String)>[
      ('Anna', 'Adam'), ('Bea', 'Ben'), ('Cora', 'Carl'), ('Dana', 'Dan'),
      ('Eva', 'Eli'), ('Faye', 'Finn'), //
    ];
    final star = lostFind('star');
    Widget one(
      Person p,
      Mode mode,
      Find find,
      int i,
      double size,
      bool heads,
    ) => Padding(
      padding: const EdgeInsets.all(2),
      child: PieceView(
        piece: pieceOf(art, p, mode, find, heads: heads),
        colour: p.isVictim ? Colors.black87 : personColor(i),
        letter: pieceLetter(p, find),
        size: size,
      ),
    );
    Widget row(double size) => Wrap(
      children: <Widget>[
        for (final traits in <Set<String>>[const <String>{}, all])
          for (final heads in <bool>[true, false]) ...<Widget>[
            for (final (int i, CastMember m) in christmasCast.indexed)
              one(
                Person(
                  id: m.id,
                  name: m.name,
                  gender: m.male ? Gender.male : Gender.female,
                  // What is drawn into a head is always worn.
                  traits: <String>{...m.wears, ...traits},
                ),
                Mode.christmas,
                star,
                i,
                size,
                heads,
              ),
            for (final mode in <Mode>[Mode.detective, Mode.cat]) ...<Widget>[
              for (final (int i, (String, String) pair) in names.indexed)
                for (final male in <bool>[false, true])
                  one(
                    Person(
                      id: pair.$1[0],
                      name: male ? pair.$2 : pair.$1,
                      gender: male ? Gender.male : Gender.female,
                      traits: traits,
                    ),
                    mode,
                    mode == Mode.cat ? catFinds.first : detectiveFinds.first,
                    i * 2 + (male ? 1 : 0),
                    size,
                    heads,
                  ),
              one(
                Person(
                  id: 'V',
                  name: 'Vera',
                  gender: Gender.female,
                  traits: traits,
                  isVictim: true,
                ),
                mode,
                mode == Mode.cat ? catFinds.first : detectiveFinds.first,
                0,
                size,
                heads,
              ),
              // A thing to find, drawn and not drawn.
              one(
                const Person(
                  id: 'V',
                  name: 'Vera',
                  gender: Gender.female,
                  isVictim: true,
                ),
                mode,
                mode == Mode.cat ? catFinds.last : detectiveFinds[1],
                0,
                size,
                heads,
              ),
            ],
            one(
              const Person(
                id: lostId,
                name: 'Star',
                gender: Gender.male,
                isVictim: true,
              ),
              Mode.christmas,
              star,
              0,
              size,
              heads,
            ),
            one(
              const Person(
                id: lostId,
                name: 'Toy drum',
                gender: Gender.male,
                isVictim: true,
              ),
              Mode.christmas,
              lostFind('toy_drum'),
              0,
              size,
              heads,
            ),
          ],
      ],
    );
    for (final (String name, double size) in <(String, double)>[
      ('small', 24),
      ('square', 34),
      ('card', 56),
    ]) {
      // A long sheet: a taller page than a phone.
      tester.view.physicalSize = Size(1080, size * 150);
      await tester.pumpWidget(
        app(
          Scaffold(
            backgroundColor: const Color(0xFFE9E2D0),
            body: SingleChildScrollView(child: row(size)),
          ),
          'looks-sheet-$name',
        ),
      );
      await tester.pumpAndSettle();
      await _save(tester, dir, 'looks_sheet_$name', ratio: 3);
    }
    tester.view.physicalSize = const Size(1080, 2340);

    // Floors and objects. A kitchen with the small tiles; a room with the
    // pale festive carpet; an object standing (top to bottom); a corner
    // object; an object that has no drawing yet.
    bool standing(CaseDef c, String kind) => objectsOf(c).any(
      (List<int> g) =>
          g.length > 1 &&
          c.kinds[c.cells[g.first].kind].name == kind &&
          c.cells[g.first].col == c.cells[g.last].col,
    );
    final wanted = <String, (Mode, bool Function(CaseDef))>{
      'floor_tile': (
        Mode.detective,
        (CaseDef c) =>
            c.areas.any((AreaDef a) => floorOf(a.name) == 'tile') &&
            c.grids.first.rows <= 6,
      ),
      'floor_festive_carpet': (
        Mode.christmas,
        (CaseDef c) =>
            c.areas.any((AreaDef a) => floorOf(a.name) == 'festive_carpet') &&
            c.grids.first.rows <= 6,
      ),
      'standing_bed': (Mode.detective, (CaseDef c) => standing(c, 'bed')),
      'standing_bookcase': (
        Mode.detective,
        (CaseDef c) => standing(c, 'bookcase'),
      ),
      'standing_fence': (Mode.detective, (CaseDef c) => standing(c, 'fence')),
      'corner_sofa': (
        Mode.detective,
        (CaseDef c) => c.kinds.any((ObjectKind k) => k.name == 'corner sofa'),
      ),
      'awaited_objects': (
        Mode.detective,
        (CaseDef c) =>
            c.grids.first.rows == 8 &&
            c.kinds
                    .where(
                      (ObjectKind k) =>
                          Art.loaded.value!.wide(k.name) == null &&
                          objectSquares(k.name) > 1,
                    )
                    .length >=
                4,
      ),
    };
    for (final entry in wanted.entries) {
      final (mode, test) = entry.value;
      final packs = mode == Mode.christmas
          ? christmasPacks.values
          : casePacks.values;
      Progress.setMode(mode);
      for (final pack in packs) {
        final index = pack.indexWhere((String t) => test(parseCase(t)));
        if (index < 0) continue;
        await tester.pumpWidget(
          app(CaseScreen(pack: pack, index: index), entry.key),
        );
        await tester.pumpAndSettle();
        await _place(tester, pack[index]);
        await _save(tester, dir, 'case_${entry.key}', ratio: 2);
        break;
      }
    }

    // Every way a long or a cornered object can lie, on one board made by
    // hand: four corner sofas, one for each empty quarter; two corner
    // counters; a bed, a bookcase and a long bench lying and standing.
    final lies = parseCase(_lies);
    final session = CaseSession(lies);
    await tester.pumpWidget(
      app(
        Scaffold(
          body: Center(
            child: CaseGrid(
              session: session,
              gridIndex: 0,
              onTapCell: (int _) {},
            ),
          ),
        ),
        'lies',
      ),
    );
    await tester.pumpAndSettle();
    await _save(tester, dir, 'objects_every_way', ratio: 3);

    await tester.pumpWidget(const SizedBox());
    Art.loaded.value = null;
  });
}

/// A board that no pack holds: every way an object can lie.
const String _lies = '''
case shot-lies
title Every Way
setting home
area L Living Room
kind f sit corner sofa
kind n block corner counter
kind b sit bed
kind o block bookcase
kind i sit long bench
kind j block fence
grid Home 8 8
Lf1 L.. L.. Lf2 Lf2 L.. Ln5 L..
Lf1 Lf1 L.. Lf2 L.. L.. Ln5 Ln5
L.. L.. L.. L.. L.. L.. L.. L..
Lf3 Lf3 L.. L.. Lf4 L.. Ln6 Ln6
L.. Lf3 L.. Lf4 Lf4 L.. Ln6 L..
L.. L.. Lia L.. Lid Lid Lid Lj7
Lb8 Lo9 Lia L.. Lbb Lbb L.. Lj7
Lb8 Lo9 Lia L.. Loc Loc L.. Lj7
person A Anna f
victim V Vera f
solution A=1:3:3 V=1:6:1
''';

/// The first case of the packs for which [test] holds, with its pack and
/// its index there. Found by what it is, never by where it stands.
(List<String>, int, CaseDef)? _findCase(
  Iterable<List<String>> packs,
  bool Function(CaseDef c) test,
) {
  for (final pack in packs) {
    for (var i = 0; i < pack.length; i++) {
      final c = parseCase(pack[i]);
      if (test(c)) return (pack, i, c);
    }
  }
  return null;
}

Future<void> _tapCard(WidgetTester tester, CaseDef c, int p) async {
  final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
  await tester.ensureVisible(card);
  await tester.pumpAndSettle();
  await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
  await tester.pumpAndSettle();
}

Future<void> _put(WidgetTester tester, CaseDef c, int p, int cell) async {
  await _tapCard(tester, c, p);
  await tapSquare(tester, c, cell);
  await tester.pumpAndSettle();
}

/// The pictures of the round of 2026-12-01: fixed fonts, numbers round
/// the grid, green and red pieces, the hint on the grid. Written only
/// when RUBY_SHOTS names a folder; meant to be looked at.
void roundShots() {
  testWidgets('pictures of fonts, numbers, right and wrong, and the hint on '
      'the grid, when RUBY_SHOTS is set', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());

    void phone(Size logical) {
      tester.view.physicalSize = logical * 3;
      tester.view.devicePixelRatio = 3;
    }

    const big = Size(360, 780);
    const small = Size(320, 568);
    var shown = 0;
    Future<void> show(Widget home) async {
      await tester.pumpWidget(
        RepaintBoundary(
          key: _boundary,
          child: MaterialApp(
            key: ValueKey<int>(shown++),
            debugShowCheckedModeBanner: false,
            theme: themeFor(),
            home: home,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    Future<void> save(String name) => _save(tester, dir, name, ratio: 3);

    // The case list and the menu.
    phone(big);
    await show(const HomeScreen());
    await save('home');
    await tester.tap(find.byType(PopupMenuButton<String>));
    await tester.pumpAndSettle();
    await save('menu');
    await tester.tapAt(const Offset(10, 400));
    await tester.pumpAndSettle();

    // A small case with long statements, on two phones, numbers on and off.
    final everyday = casePacks.values;
    final plain = _findCase(
      everyday,
      (CaseDef c) => c.grids.length == 1 && c.grids.first.cols == 5,
    )!;
    for (final (String name, Size size) in <(String, Size)>[
      ('360', big),
      ('320', small),
    ]) {
      phone(size);
      for (final numbers in <bool>[true, false]) {
        Progress.setGridNumbers(value: numbers);
        await show(CaseScreen(pack: plain.$1, index: plain.$2));
        await _put(tester, plain.$3, 0, plain.$3.solution![0]);
        await save('case_${name}_numbers_${numbers ? 'on' : 'off'}');
      }
    }
    Progress.setGridNumbers(value: true);
    phone(big);

    // One right and one wrong piece on each kind of floor, as heads and
    // as letters: is green told from grass, red from the carpet?
    for (final floor in <String>['grass', 'water', 'wood', 'carpet', 'sand']) {
      (CaseDef, int, int, int, int)? plan;
      final hit = _findCase(everyday, (CaseDef c) {
        if (c.grids.length != 1 || c.grids.first.cols > 6) return false;
        final answer = c.solution!;
        bool on(int x) => floorOf(c.areas[c.cells[x].area].name) == floor;
        for (var p = 0; p < c.people.length; p++) {
          if (!on(answer[p]) || c.cells[answer[p]].kind >= 0) continue;
          for (var q = 0; q < c.people.length; q++) {
            if (q == p || c.people[q].isVictim) continue;
            for (final x in c.cells) {
              if (x.kind < 0 &&
                  on(x.index) &&
                  !answer.contains(x.index) &&
                  !c.conflict(x.index, answer[p])) {
                plan = (c, p, answer[p], q, x.index);
                return true;
              }
            }
          }
        }
        return false;
      });
      if (hit == null || plan == null) continue;
      final (c, p, right, q, wrong) = plan!;
      for (final heads in <bool>[true, false]) {
        Progress.setHeads(value: heads);
        await show(CaseScreen(pack: hit.$1, index: hit.$2));
        await _put(tester, c, p, right);
        await _put(tester, c, q, wrong);
        await save('standing_${floor}_${heads ? 'heads' : 'letters'}');
      }
    }
    Progress.setHeads(value: true);

    // The pale festive carpet of the Christmas places.
    final festive = _findCase(
      christmasPacks.values,
      (CaseDef c) =>
          c.grids.length == 1 &&
          c.grids.first.cols <= 6 &&
          c.areas.any((AreaDef a) => floorOf(a.name) == 'festive_carpet'),
    );
    if (festive != null) {
      Progress.setMode(Mode.christmas);
      final c = festive.$3;
      for (final heads in <bool>[true, false]) {
        Progress.setHeads(value: heads);
        await show(CaseScreen(pack: festive.$1, index: festive.$2));
        await _put(tester, c, 0, c.solution![0]);
        await _put(tester, c, 1, c.solution![2]);
        await save('standing_festive_${heads ? 'heads' : 'letters'}');
      }
      Progress.setHeads(value: true);
      Progress.setMode(Mode.detective);
    }

    // Twelve by twelve: are the numbers and the badges still readable?
    final huge = _findCase(
      everyday,
      (CaseDef c) =>
          c.grids.length == 1 &&
          c.grids.first.rows == 12 &&
          c.grids.first.cols == 12,
    );
    if (huge != null) {
      final c = huge.$3;
      for (final heads in <bool>[true, false]) {
        Progress.setHeads(value: heads);
        await show(CaseScreen(pack: huge.$1, index: huge.$2));
        for (var p = 0; p < 6; p++) {
          await _put(tester, c, p, c.solution![p]);
        }
        // Two on each other's squares.
        await _put(tester, c, 6, c.solution![7]);
        await _put(tester, c, 7, c.solution![6]);
        await save('twelve_${heads ? 'heads' : 'letters'}');
      }
      Progress.setHeads(value: true);
      await tester.tap(find.byTooltip(words.hintButton));
      await tester.pumpAndSettle();
      await save('twelve_hint_wrong');
    }

    Future<void> hintFrames(String name) async {
      await tester.tap(find.byTooltip(words.hintButton));
      await tester.pumpAndSettle();
      await save('${name}_1');
      final next = find.byKey(const ValueKey<String>('hint-next'));
      for (var i = 2; i < 9 && next.evaluate().isNotEmpty; i++) {
        await tester.tap(next);
        await tester.pumpAndSettle();
        await save('${name}_$i');
      }
    }

    // The owner's example: somebody who was beside an object and in a
    // column, and whom the hint names first on an empty board.
    final like = _findCase(everyday, (CaseDef c) {
      if (c.liar || c.grids.length > 1 || c.grids.first.cols > 6) return false;
      final h = CaseSession(c).hint()!;
      final mine = <Clue>[
        for (final clue in c.clues)
          if (clue.subject == h.person) clue,
      ];
      return mine.length == 2 &&
          mine[0] is Is &&
          (mine[0] as Is).test is BesideKind &&
          ((mine[0] as Is).test as BesideKind).exactly == null &&
          mine[1] is Is &&
          (mine[1] as Is).test is InCol;
    });
    if (like != null) {
      for (final heads in <bool>[true, false]) {
        Progress.setHeads(value: heads);
        await show(CaseScreen(pack: like.$1, index: like.$2));
        await hintFrames('hint_beside_column_${heads ? 'heads' : 'letters'}');
      }
      Progress.setHeads(value: true);
    }

    // A longer walk: a hint that needs the rows and columns that are
    // taken and a step of the solver about somebody else.
    final longer = _findCase(everyday, (CaseDef c) {
      if (c.liar || c.grids.length > 1 || c.grids.first.cols > 6) return false;
      final s = CaseSession(c);
      for (var i = 0; i + 2 < c.people.length; i++) {
        final h = s.hint()!;
        s.place(h.person, h.cell);
      }
      final walk = hintWalk(c, s.pos, s.hint()!);
      return walk.steps.length >= 3 &&
          walk.steps.any((WalkStep s) => s.cause == WalkCause.taken) &&
          walk.steps.any((WalkStep s) => s.others.isNotEmpty);
    });
    if (longer != null) {
      final c = longer.$3;
      await show(CaseScreen(pack: longer.$1, index: longer.$2));
      final s = CaseSession(c);
      for (var i = 0; i + 2 < c.people.length; i++) {
        final h = s.hint()!;
        s.place(h.person, h.cell);
        await _put(tester, c, h.person, h.cell);
      }
      await hintFrames('hint_longer');
    }

    // A wrong placement of each kind, on the same kind of small case.
    final seen = <WrongReason>{};
    for (final pack in everyday) {
      for (var i = 0; i < pack.length && seen.length < 3; i++) {
        final c = parseCase(pack[i]);
        if (c.liar || c.grids.length > 1 || c.grids.first.cols > 5) continue;
        final answer = c.solution!;
        for (final x in c.cells) {
          if (!c.canOccupy(x.index) || answer.contains(x.index)) continue;
          final s = CaseSession(c)
            ..place(0, answer[0])
            ..place(1, x.index);
          final reason = hintWalk(c, s.pos, s.hint()!).reason!;
          if (seen.contains(reason)) continue;
          seen.add(reason);
          await show(CaseScreen(pack: pack, index: i));
          await _put(tester, c, 0, answer[0]);
          await _put(tester, c, 1, x.index);
          await hintFrames('hint_wrong_${reason.name}');
          break;
        }
      }
    }

    // The owner's cases of problems 24 to 29 (2026-12-01), on the boards
    // of the screenshots, every step, and one step back with Previous.
    (List<String>, int, CaseDef)? titled(String title) =>
        _findCase(everyday, (CaseDef c) => c.title == title);
    int square(CaseDef c, int col, int row) =>
        c.cells.indexWhere((Cell x) => x.col == col - 1 && x.row == row - 1);
    for (final (String name, String title, Mode mode, List<(int, int, int)> at)
        in <(String, String, Mode, List<(int, int, int)>)>[
          ('owner_birdsong', 'The Wrong Birdsong', Mode.cat, [(0, 2, 1)]),
          (
            'owner_parasol_28',
            'The Wrong Parasol',
            Mode.detective,
            [(1, 6, 1), (3, 2, 5), (4, 1, 6)],
          ),
          (
            'owner_parasol_29',
            'The Wrong Parasol',
            Mode.detective,
            [(0, 4, 4), (2, 3, 3), (3, 2, 5), (4, 1, 6)],
          ),
        ]) {
      final hit = titled(title);
      if (hit == null) continue;
      final c = hit.$3;
      Progress.setMode(mode);
      await show(CaseScreen(pack: hit.$1, index: hit.$2));
      for (final (p, col, row) in at) {
        await _put(tester, c, p, square(c, col, row));
      }
      await tester.tap(find.byTooltip(words.hintButton));
      await tester.pumpAndSettle();
      await save('${name}_1');
      final next = find.byKey(const ValueKey<String>('hint-next'));
      var i = 2;
      for (; i < 12 && next.evaluate().isNotEmpty; i++) {
        await tester.tap(next);
        await tester.pumpAndSettle();
        await save('${name}_$i');
      }
      await tester.tap(find.byKey(const ValueKey<String>('hint-previous')));
      await tester.pumpAndSettle();
      await save('${name}_${i - 2}_back');
    }
    Progress.setMode(Mode.detective);

    // The magnifying glass over the last square (APP-GAM-016): in the
    // middle of a grid, in its lower right corner (the handle turns), as
    // heads and as letters; and the piece it found.
    for (final (String name, bool Function(CaseDef, int) where)
        in <(String, bool Function(CaseDef, int))>[
          (
            'middle',
            (CaseDef c, int x) =>
                c.cells[x].row > 0 &&
                c.cells[x].col > 0 &&
                c.cells[x].row < c.grids.first.rows - 2 &&
                c.cells[x].col < c.grids.first.cols - 2,
          ),
          (
            'corner',
            (CaseDef c, int x) =>
                c.cells[x].row == c.grids.first.rows - 1 &&
                c.cells[x].col == c.grids.first.cols - 1,
          ),
        ]) {
      final hit = _findCase(everyday, (CaseDef c) {
        if (c.grids.length != 1 || c.grids.first.cols > 5) return false;
        final s = CaseSession(c);
        for (var p = 0; p < c.people.length; p++) {
          if (p != c.victim) s.place(p, c.solution![p]);
        }
        return s.lastSquare >= 0 && where(c, s.lastSquare);
      });
      if (hit == null) continue;
      final c = hit.$3;
      for (final heads in <bool>[true, false]) {
        Progress.setHeads(value: heads);
        await show(CaseScreen(pack: hit.$1, index: hit.$2));
        for (var p = 0; p < c.people.length; p++) {
          if (p != c.victim) await _put(tester, c, p, c.solution![p]);
        }
        await tester.pump(const Duration(milliseconds: 5100));
        await tester.pumpAndSettle();
        await save('glass_${name}_${heads ? 'heads' : 'letters'}');
        if (name == 'middle' && heads) {
          await tapSquare(tester, c, c.solution![c.victim]);
          await tester.pump();
          await save('glass_found_1_lingers');
          await tester.pump(const Duration(milliseconds: 560));
          await save('glass_found_2_going');
          await tester.pump(const Duration(milliseconds: 900));
          await save('glass_found_3_pulse');
        }
        await tester.pumpAndSettle();
      }
      Progress.setHeads(value: true);
    }

    // The glossary, from the top and at "Row and column" with the
    // numbers off, and a term's card over a case.
    await show(const GlossaryScreen());
    await save('glossary');
    await show(const GlossaryScreen(numbers: false));
    await save('glossary_numbers_off');
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -700));
    await tester.pumpAndSettle();
    await save('glossary_numbers_off_2');

    await tester.pumpWidget(const SizedBox());
    Art.loaded.value = null;
  });
}

/// The pictures of the rulings of late 2026-12-01: a statement about
/// everybody else ticked among the people placed (GEN-036), objects of one
/// kind in both drawings (APP-UX-013), and the farm with two hay bales.
void ticksAndVariantsShots() {
  testWidgets('pictures of ticks among the placed and of two drawings of a '
      'kind, when RUBY_SHOTS is set', (WidgetTester tester) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    addTearDown(tester.view.reset);
    Progress.init(MemoryStore());
    Progress.setMode(Mode.detective);
    tester.view.physicalSize = const Size(360, 780) * 3;
    tester.view.devicePixelRatio = 3;
    var shown = 0;
    Future<void> show(List<String> pack, int index) async {
      await tester.pumpWidget(
        RepaintBoundary(
          key: _boundary,
          child: MaterialApp(
            key: ValueKey<int>(shown++),
            debugShowCheckedModeBanner: false,
            theme: themeFor(),
            home: CaseScreen(pack: pack, index: index),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    Future<void> save(String name) =>
        _save(tester, '$dir/ticks_variants', name, ratio: 3);

    // The owner's case: "the only person who was beside ..." ticked with
    // only its speaker placed.
    final only = _findCase(casePacks.values, (CaseDef c) {
      for (final x in c.clues) {
        if (x is! OnlyOne || x.test is! BesideKind) continue;
        final s = CaseSession(c)..place(x.subject, c.solution![x.subject]);
        if (s.markOf(x) == ClueMark.met) return true;
      }
      return false;
    });
    if (only != null) {
      final (pack, i, c) = only;
      final x = c.clues.firstWhere(
        (Clue k) => k is OnlyOne && k.test is BesideKind,
      );
      await show(pack, i);
      await _put(tester, c, x.subject!, c.solution![x.subject!]);
      // The next card is selected and scrolled to; bring the speaker's
      // back into view.
      await tester.ensureVisible(
        find.byKey(ValueKey<String>('person-${c.people[x.subject!].id}')),
      );
      await tester.pumpAndSettle();
      await save('only_one_ticked');
    }

    // Two objects drawn alike in one area, in their two drawings.
    String alike(CaseDef c, List<int> g) {
      final x = c.cells[g.first];
      final way = g.length > 1
          ? lieOf(<(int, int)>[
              for (final y in g) (c.cells[y].row, c.cells[y].col),
            ]).name
          : '';
      return '${x.area} ${x.kind} $way';
    }

    bool both(CaseDef c, {required bool long}) {
      final v = variantsOf(c);
      final seen = <String, Set<int>>{};
      for (final g in objectsOf(c)) {
        if ((g.length > 1) != long) continue;
        seen.putIfAbsent(alike(c, g), () => <int>{}).add(v[g.first]!);
      }
      return seen.values.any((Set<int> s) => s.length == 2);
    }

    final room = _findCase(
      casePacks.values,
      (CaseDef c) => both(c, long: true),
    );
    if (room != null) {
      await show(room.$1, room.$2);
      await save('long_objects_both_drawings_${room.$3.id}');
    }
    // The farm with two hay bales: one drawing until hay_bale_2 is cut.
    final farm = _findCase(
      casePacks.values,
      (CaseDef c) =>
          objectsOf(c)
              .where(
                (List<int> g) =>
                    c.kinds[c.cells[g.first].kind].name == 'hay bale',
              )
              .length >=
          2,
    );
    if (farm != null) {
      await show(farm.$1, farm.$2);
      await save('farm_hay_bales_${farm.$3.id}');
    }
  });
}
