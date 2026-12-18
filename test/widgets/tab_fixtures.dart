// The owner's two screenshots of 2026-12-07, rebuilt by hand (APP-UX-008):
// input/problem124.jpeg (a Cats case at home: the Garage an L round the
// Kitchen, the Hall down the right) and input/problem125.jpeg (a Cats case
// on the rooftops: the Balcony, the Roofs on two squares and one above,
// the Attic), and input/5 of 2026-12-08. Read by the tab tests and the
// pictures of the tabs.
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/services/packs.dart';
import 'package:ruby/theme/faces.dart';
import 'package:ruby/widgets/border_paint.dart' show borderArt;
import 'package:ruby/widgets/case_grid.dart';

/// Problem 124: "Garaj" hung from the third row of its L; "Bucătărie"
/// turned up its left wall.
const String problem124 = '''
case p124
title Problem 124
setting home_cat
area G Garage
area K Kitchen
area H Hall
kind a block car
kind k block kitchen worktop
kind s block shelf
grid Home 4 4
G.. G.. K.. Hs.
G.. K.. K.. H..
G.. Kk1 Kk1 H..
G.. Ga1 Ga1 G..
person A Adam m
person B Ben m
person C Carl m
silent D Cora f
solution A=1:1:2 B=1:2:3 C=1:3:4 D=1:4:1
''';

/// Problem 125: "Acoperișuri" cut to "Acoperiș..." on its one square of
/// top wall; "Mansardă" turned up its left wall.
const String problem125 = '''
case p125
title Problem 125
setting rooftops
area B Balcony
area R Roofs
area A Attic
kind e sit steps
kind a block chimney
kind k block cardboard box
grid Roofs 4 4
Be1 B.. B.. B..
Be1 B.. B.. A..
Be1 R.. A.. A..
Ra. R.. A.. Ak.
person A Adam m
person B Ben m
person C Carl m
silent D Cora f
solution A=1:1:1 B=1:2:2 C=1:3:4 D=1:4:3
''';

/// The owner's input/5 of 2026-12-08: the Cats pack's cat-normal-003, a
/// 6 by 6 park whose Playground has one square under its top wall, where
/// "Loc de joacă" was squeezed, and room on its third and sixth rows.
const String problem5 = '''
case p5
title Input 5
setting park
area A Cafe
area B Playground
area C Rose Garden
area D Lawn
area E Path
kind k block till counter
kind c sit stool
kind s sit slide
kind w sit swing
kind y block flower bush
kind u block bush
climb k
grid Park 6 6
D.. C.. C.. Cy. C.. C..
D.. Du. E.. B.. Cy. C..
A.. A.. E.. B.. B.. B..
Ak1 Ac. Eu. B.. Bw. B..
Ak1 A.. B.. Bs2 Bs2 B..
A.. A.. B.. B.. B.. B..
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eli m
silent V Val m
solution A=1:6:5 B=1:4:2 C=1:2:4 D=1:3:6 E=1:1:3 V=1:5:1
''';

/// The owner's `output/scratch/more3/cat-expert-082-360.png` of 2026-12-10
/// (TODO 335), cut down: an Apartment Building whose Roof Terrace is one
/// square wide and three tall, its top square holding the sunbed, so that
/// "Roof Terrace" went on the bottom wall of its one square, squeezed to
/// 60% ("the Roof Terrace label appears stretched").
const String roofTerrace = '''
case roof
title Roof Terrace
setting flats
area S Stairwell
area L Living Room
area B Bedroom
area E Roof Terrace
kind u sit sunbed
kind c sit stool
grid Apartment_Building 5 5
S.. S.. L.. L.. Eu.
S.. L.. L.. L.. E..
Bc. L.. L.. L.. E..
B.. B.. L.. L.. L..
B.. B.. B.. L.. L..
person A Adam m
person B Bea f
person C Carl m
person D Dan m
silent V Val m
solution A=1:1:3 B=1:2:4 C=1:3:5 D=1:4:1 V=1:5:2
''';

/// How a tab is set: flat across, turned up a wall, or cut.
String tabKind(AreaTab t) => t.most != null
    ? 'cut'
    : t.turned
    ? 'vertical'
    : 'flat';

/// The tab of the area called [name] (its key) in [c] on [g].
AreaTab tabOf(CaseDef c, GridGeometry g, String name) => areaTabs(
  c,
  g,
  tinyFace,
).firstWhere((AreaTab t) => c.areas[t.area].name == name);

/// The width a phone gives the board (411 dp less its margins), shared by
/// the grids of a case side by side, as on the case screen.
const double boardWidth = 395;

GridGeometry phoneGeometry(CaseDef c, int grid) =>
    GridGeometry(c.grids[grid], Size(boardWidth / c.grids.length, boardWidth));

/// Every tab of every pack case in [language], counted by how it is set
/// (flat, vertical, cut), how many of the flat ones stand on the bottom of
/// their squares ('bottom'), and the narrowest any name is set, per cent
/// of the face's width, rounded down ('least'; never under
/// [tabLeastWidth], TODO 335).
Map<String, int> sweepTabs(Language language) {
  setLanguage(language);
  final counts = <String, int>{
    'flat': 0,
    'vertical': 0,
    'cut': 0,
    'bottom': 0,
    'least': 100,
  };
  for (final mode in Mode.values) {
    for (final pack in packsFor(mode).values) {
      for (final text in pack) {
        final c = parseCase(text);
        for (var g = 0; g < c.grids.length; g++) {
          for (final t in areaTabs(c, phoneGeometry(c, g), tinyFace)) {
            counts[tabKind(t)] = counts[tabKind(t)]! + 1;
            if (t.bottom && t.most == null) {
              counts['bottom'] = counts['bottom']! + 1;
            }
            if (t.narrow.floor() < counts['least']!) {
              counts['least'] = t.narrow.floor();
            }
          }
        }
      }
    }
  }
  setLanguage(Language.enGb);
  return counts;
}

/// How high the wall (or low edge) on the bottom of square ([r], [k]) of
/// grid [gi] rises into it, in pixels of [g]: a tab standing on that wall
/// stands on top of it (owner, 2026-12-16, audit F6).
double footAt(CaseDef c, GridGeometry g, int r, int k, {int gi = 0}) =>
    math.min(
      (tabFeetOf(c, gi)[c.grids[gi].cellAt[r][k]] ?? 0) * g.cell / borderArt,
      tabFootMost(g),
    );

/// Where flat tab [t], standing on the bottom wall from square ([r], [k]),
/// has its bottom left: on top of the highest wall under its name.
Offset standingAt(CaseDef c, GridGeometry g, AreaTab t, int r, int k) {
  final squares = ((t.nameBox.right - g.rectOf(r, k).left) / g.cell - 0.01)
      .ceil();
  var foot = 0.0;
  for (var i = 0; i < squares; i++) {
    final here = footAt(c, g, r, k + i);
    if (here > foot) foot = here;
  }
  return g.rectOf(r, k).bottomLeft.translate(0, -foot);
}
