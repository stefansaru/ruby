import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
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
      expect(
        termsOfClue(picture.clue, picture.c),
        contains(term.id),
        reason: term.id,
      );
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
          final terms = termsOfClue(clue, c);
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
    // "what was lost" since 2026-12-07 (owner, problems 109 and 110).
    expect(termText(alone), contains('what was lost'));
    expect(termText(alone, Mode.cat), contains('what was hidden or lost'));
    expect(termText(alone, Mode.christmas), contains('what is lost'));
    for (final term in glossary) {
      for (final mode in Mode.values) {
        expect(termText(term, mode), isNot(contains('{')), reason: term.id);
      }
      for (final mode in Mode.values) {
        expect(termText(term, mode), isNot(contains('victim')));
      }
    }
  });

  test('APP-UX-004 every "area" and "grid" an English statement, card or '
      'hint says opens a card: the word is in a link (owner, 2026-12-02)', () {
    setLanguage(Language.enGb);
    final link = RegExp(r'\[\[([^|\[\]]+)\|([^\[\]]*)\]\]');
    var checked = 0;
    final seen = <String>{};
    for (final s in catalogue()) {
      if (!<String>{'statement', 'case', 'hint'}.contains(s.group)) continue;
      // The last line of a card on a wrong square is one bold notice, with
      // no links (APP-GAM-015).
      if (s.kind.startsWith('on a wrong square')) continue;
      // "How to play" is printed in the books only, where nothing opens.
      if (s.kind.startsWith('how to play')) continue;
      final line = s.say(words);
      // Every link, by the words it covers; a term is linked once in a
      // sentence, so a word said again is covered by the first.
      final linked = <String, String>{
        for (final Match m in link.allMatches(line))
          m.group(2)!.toLowerCase(): m.group(1)!,
      };
      final plain = plainText(line).toLowerCase();
      for (final word in <String>['area', 'grid']) {
        final said = RegExp('\\b$word\\b');
        if (!said.hasMatch(plain)) continue;
        checked++;
        final ids = <String>[
          for (final e in linked.entries)
            if (said.hasMatch(e.key)) e.value,
        ];
        expect(ids, isNotEmpty, reason: '${s.group} ${s.kind}: "$line"');
        seen.addAll(ids);
      }
    }
    expect(checked, greaterThan(100));
    // The plain words open their own cards; "same area" and the two grids
    // keep theirs.
    expect(seen, containsAll(<String>['area', 'grid', 'samearea', 'twogrids']));
  });

  test('APP-UX-004 "at Platform 2" and "in the Cloakroom" open one card, '
      '"In / on / at" (owner, 2026-12-12)', () {
    setLanguage(Language.enGb);
    const station = '''
case platform
setting train_vintage
area F Platform 2
area B Cloakroom
grid Station 4 4
F.. F.. B.. B..
F.. F.. B.. B..
F.. F.. B.. B..
F.. F.. B.. B..
person A Adam m
person B Ben m
silent V Vlad m
clue A is in F
clue B is in B
clue A is in F|B''';
    final c = parseCase(station);
    String said(int i) =>
        describeClue(c, c.clues[i], Mode.detective).replaceAll('**', '');
    expect(said(0), contains('was at Platform 2'));
    expect(said(1), contains('was in the Cloakroom'));
    expect(said(2), contains('at Platform 2 or in the Cloakroom'));
    for (var i = 0; i < 3; i++) {
      final linked = linkedClue(c, c.clues[i], Mode.detective)
          .where((ClueSpan s) => s.term == 'in')
          .map((ClueSpan s) => s.text)
          .toList();
      expect(linked, hasLength(1), reason: said(i));
      expect(linked.single, i == 1 ? 'in' : 'at', reason: said(i));
    }
    // "In / on / at" since the gameplay audit (owner, 2026-12-12, C-02).
    expect(termOf('in').title, 'In / on / at');
    expect(termText(termOf('in')), contains('at Platform 2'));
    expect(termText(termOf('in')), contains('on the Deck'));
  });

  test('APP-UX-004 the cards of "area" and "grid" have the words of the owner '
      'and pictures', () {
    setLanguage(Language.enGb);
    expect(termOf('area').title, 'Area');
    expect(
      termText(termOf('area')),
      // The last sentence dropped (owner, 2026-12-08).
      'An area is a part of the grid, inside thick walls, with its name on a '
      'tag.',
    );
    expect(termOf('grid').title, 'Grid');
    expect(
      termText(termOf('grid')),
      // Owner, 2026-12-04 (the Spanish review's note on the English); the
      // find's row and column since 2026-12-11 (batch 9, item 310).
      'The whole board of squares. No two people share a row or a column, '
      'and the lost thing has a row and a column of its own. Some cases '
      'have two grids, each with its own rows and columns.',
    );
    expect(termText(termOf('grid'), Mode.cat), contains('No two cats share'));
    expect(termOf('twogrids').title, 'Two grids');
    String squares(String id) {
      final p = TermPicture.of(termOf(id))!;
      final out = <String>[for (final x in p.yes) p.c.cellLabel(x)]..sort();
      return out.join(' ');
    }

    // The whole board (owner, 2026-12-08).
    expect(squares('grid'), 'A1 A2 A3 A4 B1 B2 B3 B4 C1 C2 C3 C4 D1 D2 D3 D4');
    expect(TermPicture.of(termOf('grid'))!.whole, isTrue);
    // Ben in the Kitchen and the silent piece in the Garden: only the Hall is
    // left, with Ben's row and column and the silent piece's taken.
    expect(squares('area'), 'B2 B3 C2');
    expect(TermPicture.of(termOf('area'))!.example(), contains('area'));
    expect(TermPicture.of(termOf('grid'))!.example(), contains('grid'));
  });
}
