// Every string the review prompts print has its place: the screen and the
// spot where a player reads it, and how much fits there
// (lib/engine/lang/where_seen.dart; docs/features/Translation.md, "The
// review prompts", owner, 2026-12-04).
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/lang/catalogue.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lang/where_seen.dart';
import 'package:ruby/services/translation.dart';

void main() {
  test('every entry of the catalogue has a screen, a spot and a limit', () {
    for (final s in catalogue()) {
      final where = whereOf(s);
      expect(where, isNotNull, reason: '${s.group}: ${s.kind} ${s.form}');
      expect(where!.screen, isNotEmpty);
      expect(where.spot, isNotEmpty);
      expect(where.place, '${where.screen} > ${where.spot}');
      expect(where.limit, isNotEmpty);
    }
  });

  test('every word of the screens has its own entry, and no entry is '
      'left over', () {
    final getters = <String>{
      for (final key in screenWords.keys) screenWordGetter(key),
    };
    expect(getters, screenWordWhere.keys.toSet());
    expect(screenWordGetter('tierLabel easy'), 'tierLabel');
    expect(screenWordGetter('packLine 2, cat'), 'packLine');
  });

  test('a button, a tab, a title and a door label have a character '
      'budget; running text wraps', () {
    for (final key in <String>[
      'modeLabel',
      'tierLabel',
      'lessonsLabel',
      'headsLabel',
      'randomLabel',
      'nextCase',
      'walkNext',
      'hintLastButton',
      'caseSolved',
    ]) {
      expect(screenWordWhere[key]!.chars, isNotNull, reason: key);
      expect(screenWordWhere[key]!.limit, startsWith('about '));
    }
    final statement = catalogue().firstWhere(
      (Saying s) => s.group == 'statement',
    );
    expect(whereOf(statement)!.chars, isNull);
    expect(whereOf(statement)!.limit, 'wraps freely');
    expect(whereOf(const Saying('nothing', 'x', '', _nothing)), isNull);
    expect(
      whereOf(const Saying('case', 'a line no case has', '', _nothing)),
      isNull,
    );
  });

  test('every kind of name, the case titles and every lesson line have '
      'their place', () {
    expect(nameWhere.keys.toSet(), NameKind.values.toSet());
    expect(caseTitleWhere.chars, isNotNull);
    final seen = <String>{};
    for (final line in lessonLines()) {
      final where = lessonLineWhere(line.what);
      seen.add(where.spot);
      if (line.what == 'title' || line.what.endsWith(' title')) {
        expect(where.chars, isNotNull, reason: line.what);
      }
    }
    // The title and the line under it in the list, a step's title, its
    // text.
    expect(seen, hasLength(4));
  });
}

String _nothing(Wording w) => '';
