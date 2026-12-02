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
/// and something lost in the silent place. The scene, the statements and
/// the answer are the same in every telling, so the steps fit all three.
CaseDef lessonCase(Lesson lesson, Mode mode) {
  final c = parseCase(lesson.text);
  if (mode != Mode.christmas) return c;
  final number = lessons.indexOf(lesson);
  // One of the things that have a drawing (model.dart).
  final lost = lostThings[(number < 0 ? 0 : number) % drawnLostThings];
  var next = 0;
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
        if (p.isVictim)
          Person(
            id: lostId,
            name: lostPersonName(lost),
            gender: p.gender,
            isVictim: true,
          )
        else
          _cast(christmasCast[next++]),
    ],
    clues: c.clues,
    extras: c.extras,
    liar: c.liar,
    noTouch: c.noTouch,
    lost: lost,
    solution: c.solution,
  );
}

Person _cast(CastMember m) => Person(
  id: m.id,
  name: m.name,
  gender: m.male ? Gender.male : Gender.female,
  // What they are drawn with, as in every Christmas case.
  traits: m.wears,
);
