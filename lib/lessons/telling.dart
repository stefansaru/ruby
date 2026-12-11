/// The tutorial lessons as the chosen story tells them
/// (docs/features/Tutorial.md). Hand-written; the lessons themselves are in
/// lessons.dart.
library;

import '../data/christmas.dart';
import '../engine/case_text.dart';
import '../engine/lesson.dart';
import '../engine/model.dart';
import '../engine/wording.dart';
import 'lessons.dart';

/// The lessons a mode shows, in order. Christmas leaves out those marked
/// `atChristmas: false` (`Lesson.atChristmas`).
List<Lesson> lessonsFor(Mode mode) => <Lesson>[
  for (final lesson in lessons)
    if (mode != Mode.christmas || lesson.atChristmas) lesson,
];

/// The case of [lesson] with the cast of [mode]: everyday people for the
/// detective and the cats, and at Christmas the first of the Christmas cast
/// who may stand anywhere (GEN-071), each of the gender of the one they
/// stand for and with their looks, and something lost in the silent place.
/// The scene, the statements and
/// the answer are the same in every telling, so the steps fit all three.
CaseDef lessonCase(Lesson lesson, Mode mode) {
  final c = parseCase(lesson.text);
  if (mode != Mode.christmas) return c;
  final number = lessons.indexOf(lesson);
  // One of the things that have a drawing (model.dart).
  final lost = lostThings[(number < 0 ? 0 : number) % drawnLostThings];
  // A lesson has no `barred` line (GEN-071), so it casts nobody a rule
  // would keep out of a room: Frosty and the reindeer are passed over
  // (owner, 2026-12-05, "Swap Frosty out": lesson 10 put Frosty, the fifth
  // of the cast, in the Home's Hall, indoors; Ginger stands there since).
  //
  // Each takes the next of the cast of their own gender, and keeps the
  // looks the lesson gives them (2026-12-11, night, owner by multiple
  // choice, batch 2, item 154: lesson 9 is told at Christmas too; it counts
  // men and wears hats and glasses, so a man stays a man and a hat a hat).
  final cast = <CastMember>[
    for (final m in christmasCast)
      if (m.stays == Stays.anywhere) m,
  ];
  final taken = <CastMember>{};
  CastMember next(Person p) {
    final m = cast.firstWhere(
      (CastMember m) =>
          !taken.contains(m) && m.male == (p.gender == Gender.male),
    );
    taken.add(m);
    return m;
  }

  return CaseDef(
    id: c.id,
    title: c.title,
    setting: c.setting,
    grids: c.grids,
    areas: c.areas,
    kinds: c.kinds,
    cells: c.cells,
    openings: c.openings,
    people: <Person>[
      for (final p in c.people)
        if (p.isSilent)
          Person(
            id: lostId,
            name: lostPersonName(lost),
            gender: p.gender,
            isSilent: true,
          )
        else
          _cast(next(p), p.traits),
    ],
    clues: c.clues,
    extras: c.extras,
    liar: c.liar,
    noTouch: c.noTouch,
    lost: lost,
    solution: c.solution,
  );
}

Person _cast(CastMember m, Set<String> looks) => Person(
  id: m.id,
  name: m.name,
  gender: m.male ? Gender.male : Gender.female,
  // What they are drawn with, as in every Christmas case, and what the
  // lesson gives them.
  traits: <String>{...m.wears, ...looks},
);
