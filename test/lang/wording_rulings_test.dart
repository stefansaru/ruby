// The owner's wording rulings of 2026-12-03 (GEN-041 as amended), read in
// English on the lessons' own cases: the wrong-square line says it of the
// square, the solved line names the area before the find, the mouse is "the
// mouse", the plant is a potted plant, an area one is on takes "on", and a
// line statement about an object one can be on says he was not on it.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/lang/en/en_gb.dart';
import 'package:ruby/engine/lang/marks.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/engine/wrong_square.dart';
import 'package:ruby/lessons/lessons.dart';

const WordingEnGb en = WordingEnGb();

CaseDef lesson(int n) => parseCase(lessons[n - 1].text);

String plain(String s) => stripLinks(s).replaceAll('**', '');

int kindOf(CaseDef c, String name) =>
    c.kinds.indexWhere((ObjectKind k) => k.name == name);

void main() {
  test('GEN-041 a wrong square is said of the square: "this square is not '
      'in row 3"', () {
    final c = lesson(2);
    final bea = c.people.indexWhere((Person p) => p.id == 'B');
    final row3 = c.clues.indexWhere(
      (Clue k) => k is Is && k.subject == bea && k.test is InRow,
    );
    expect(
      plain(
        en.wrongSquare(
          c,
          bea,
          WrongWhy.statement(row3, c.clues[row3]),
          Mode.detective,
        ),
      ),
      'Wrong square: this square is not in row 3.',
    );
    // A statement about an object reads as the square's own.
    final adam = c.people.indexWhere((Person p) => p.id == 'A');
    final towel = c.clues.indexWhere(
      (Clue k) => k is Is && k.subject == adam && k.test is OnKind,
    );
    expect(
      plain(
        en.wrongSquare(
          c,
          adam,
          WrongWhy.statement(towel, c.clues[towel]),
          Mode.detective,
        ),
      ),
      // A hay bale since 2026-12-11 (lesson 2 moved to the Farm: a beach
      // room without water or a rock to climb was not left).
      'Wrong square: this square has no hay bale.',
    );
  });

  test('GEN-075 the solved line says who found the find and in which '
      'area, and the mouse is "the mouse" on its card', () {
    final c = lesson(1);
    final line = plain(en.solvedLine(c, c.solution!, Mode.cat));
    // Owner, 2026-12-05, problem 95; until then "Cora was the only cat in
    // the Hall with the mouse. Cora found it."
    expect(line, 'Cora found the mouse in the Hall.');
    expect(en.pieceTitle(c, c.silent, Mode.cat), 'Mouse');
    expect(line, isNot(contains('Vera')));
  });

  test('GEN-041 a cat statement that counts anyone names the mouse', () {
    final c = lesson(8);
    final more = c.clues.whereType<More>().single;
    expect(
      plain(en.clue(c, more, Mode.cat)),
      'Count the cats and the mouse. The total in the Garden was greater '
      'than the total in the Lobby.',
    );
  });

  test('GEN-041 "had a rug in his column, but was not on it" for an object '
      'one can be on; a blocking object needs no tail', () {
    final c = lesson(3);
    final rug = kindOf(c, 'round rug');
    // A fireplace since 2026-12-09 (R03: a table until then, which a cat
    // sits on); a potted plant since 2026-12-11 (the lessons refurnished to
    // the room rules: a Home has no fireplace).
    final table = kindOf(c, 'plant');
    final bruno = c.people.indexWhere((Person p) => p.id == 'B');
    expect(
      plain(en.clue(c, Is(bruno, LineHas(rug, row: false)), Mode.detective)),
      // Lesson 3 has one rug: "the round rug" (GEN-074).
      'He had the round rug in his column, but was not on it.',
    );
    expect(
      plain(en.clue(c, Is(bruno, LineHas(table, row: true)), Mode.detective)),
      'He had the potted plant in his row.',
    );
    expect(
      plain(
        en.clue(c, Is(bruno, Not(LineHas(rug, row: true))), Mode.detective),
      ),
      'He had no round rug in his row.',
    );
  });

  test('GEN-041 the plant is a potted plant, and one is on the Terrace', () {
    final c = lesson(14);
    final plant = kindOf(c, 'plant');
    expect(
      plain(en.clue(c, Is(0, BesideKind(plant)), Mode.detective)),
      // Two potted plants in lesson 14 since 2026-12-09 (R03).
      // A plant borders another area (GEN-106).
      'She was beside a potted plant, in the same area as the potted plant.',
    );
    // Lesson 8's Terrace is its Suite since 2026-12-11 (the lessons
    // refurnished: a Hotel has no Terrace); the wording of an area one is
    // "on" is read on the same case with the old name.
    final hotel = parseCase(
      lessons[7].text.replaceFirst('area T Suite', 'area T Terrace'),
    );
    final terrace = hotel.areas.indexWhere((AreaDef a) => a.name == 'Terrace');
    expect(
      plain(en.clue(hotel, Is(0, InArea(<int>{terrace})), Mode.detective)),
      'He was on the Terrace.',
    );
  });

  test('APP-GAM-008 the end of the tutorial has its line and its buttons in '
      'English', () {
    expect(en.lastLessonLine, 'That was the last lesson.');
    expect(en.backToCases, 'Back to the cases');
    expect(en.replayLesson, 'Replay the lesson');
  });

  test('GEN-041 no two speakers of a lesson share a name that has no head '
      'of its own and the same sex (audit A5: no two share a face)', () {
    // The heads drawn by name (assets/art/people_heads), the witness's copy.
    const drawn = <String>{
      'adam', 'anna', 'bea', 'ben', 'carl', 'cora', 'dan', 'dana', 'eli', //
      'hugo', 'leo', 'max', 'otto',
    };
    for (final l in lessons) {
      final c = parseCase(l.text);
      final undrawn = <Gender, int>{};
      for (final p in c.people) {
        if (p.isSilent || drawn.contains(p.name.toLowerCase())) continue;
        undrawn[p.gender] = (undrawn[p.gender] ?? 0) + 1;
      }
      // One undrawn head per sex at most: the stand-in is one per sex.
      expect(undrawn.values.every((int n) => n <= 1), isTrue, reason: c.id);
    }
  });
}
