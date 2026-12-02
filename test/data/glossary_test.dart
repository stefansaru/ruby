import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/lessons/lessons.dart';

void main() {
  test('every picture of the glossary parses, lights at least one square and '
      'crosses out only squares its clue refuses', () {
    final ids = <String>{};
    for (final term in glossary) {
      expect(ids.add(term.id), isTrue, reason: term.id);
      final picture = TermPicture.of(term);
      if (picture == null) {
        expect(term.no, isEmpty, reason: term.id);
        continue;
      }
      expect(picture.yes, isNotEmpty, reason: term.id);
      expect(picture.no, hasLength(term.no.length), reason: term.id);
      for (final cell in picture.no) {
        expect(cell, greaterThanOrEqualTo(0), reason: term.id);
        expect(picture.yes.contains(cell), isFalse, reason: term.id);
        expect(picture.placed.containsValue(cell), isFalse, reason: term.id);
      }
      // The picture is of the term it belongs to.
      expect(termsOfClue(picture.clue), contains(term.id), reason: term.id);
      // Its own sentence links the term.
      final spans = picture.linked();
      expect(
        spans.where((ClueSpan s) => s.term == term.id),
        hasLength(1),
        reason: '${term.id}: ${picture.example()}',
      );
    }
  });

  test('the pictures of beside, above and left light what the rules say', () {
    String squares(String id) {
      final p = TermPicture.of(termOf(id))!;
      final out = <String>[for (final x in p.yes) p.c.cellLabel(x)]..sort();
      return out.join(' ');
    }

    expect(squares('beside'), 'B2 C1 C3');
    expect(squares('above'), 'A1 A2 C1 C2 D1 D2');
    expect(squares('left'), 'A1 A3 A4 B1 B3 B4');
    expect(squares('on'), 'B2');
    expect(squares('front'), 'B3 C3');
    expect(squares('see'), 'A1 B1 C2 D1');
    expect(squares('alone'), 'C2 D2');
    expect(squares('position'), 'B2');
  });

  test('APP-UX-004 every statement of every shipped case and lesson links every term '
      'it uses, in every story, and the pieces read as the sentence', () {
    final texts = <String>[
      for (final pack in casePacks.values) ...pack,
      ...christmasPackCases,
      for (final lesson in lessons) lesson.text,
    ];
    var seen = 0;
    final used = <String>{};
    for (final text in texts) {
      final c = parseCase(text);
      for (final mode in Mode.values) {
        if ((mode == Mode.christmas) != (c.lost != null)) continue;
        for (final clue in <Clue>[...c.clues, ...c.extras]) {
          final sentence = describeClue(c, clue, mode);
          final terms = termsOfClue(clue);
          final spans = linkedClue(c, clue, mode);
          expect(
            spans.map((ClueSpan s) => s.text).join(),
            sentence.replaceAll('**', ''),
          );
          for (final id in terms) {
            expect(
              spans.where((ClueSpan s) => s.term == id),
              hasLength(1),
              reason: '$id in "$sentence" (${c.id})',
            );
          }
          for (final span in spans) {
            if (span.term != null) expect(span.bold, isTrue);
          }
          used.addAll(terms);
          seen++;
        }
      }
    }
    expect(seen, greaterThan(3000));
    // Every term with words to find is used by some shipped statement,
    // except the one the generator does not draw.
    for (final term in glossary) {
      if (!term.linked) continue;
      if (term.id == 'except') continue;
      expect(used, contains(term.id));
    }
  });

  test('the explanation follows the story', () {
    final alone = termOf('alone');
    expect(termText(alone), contains('the victim'));
    expect(termText(alone, Mode.cat), contains('the mouse'));
    expect(termText(alone, Mode.christmas), contains('what is lost'));
    for (final term in glossary) {
      for (final mode in Mode.values) {
        expect(termText(term, mode), isNot(contains('{')), reason: term.id);
      }
      expect(termText(term, Mode.cat), isNot(contains('victim')));
      expect(termText(term, Mode.christmas), isNot(contains('victim')));
    }
  });
}
