/// What every language needs and none has to translate: joining a list,
/// the label of a square, cutting a title into its parts, the marks.
/// A language extends this (or implements [Wording] from nothing).
library;

import '../clue.dart';
import '../lesson_people.dart';
import '../model.dart';
import '../story.dart';
import 'marks.dart';
import 'words.dart';

/// The letters with a mark of the eight languages, each with the plain
/// letter a list is sorted by when the language's alphabet does not keep
/// the two apart (French "é" is an "e"; `WordingBase.sortKey`).
const Map<String, String> plainLetters = <String, String>{
  'à': 'a', 'á': 'a', 'â': 'a', 'ã': 'a', 'ä': 'a', 'ă': 'a', 'ą': 'a', //
  'æ': 'ae', 'ç': 'c', 'ć': 'c',
  'è': 'e', 'é': 'e', 'ê': 'e', 'ë': 'e', 'ę': 'e',
  'ì': 'i', 'í': 'i', 'î': 'i', 'ï': 'i',
  'ł': 'l', 'ñ': 'n', 'ń': 'n',
  'ò': 'o', 'ó': 'o', 'ô': 'o', 'õ': 'o', 'ö': 'o', 'œ': 'oe',
  'ś': 's', 'ș': 's', 'ş': 's', 'ț': 't', 'ţ': 't',
  'ù': 'u', 'ú': 'u', 'û': 'u', 'ü': 'u',
  'ÿ': 'y', 'ź': 'z', 'ż': 'z',
};

abstract class WordingBase extends Wording {
  const WordingBase();

  // ---- small tools --------------------------------------------------

  /// [s] with a capital first letter.
  String capital(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

  /// "a", "a and b", "a, b and c" with this language's [joiner]; nothing
  /// for no items.
  String joined(List<String> items, String joiner) => switch (items.length) {
    0 => '',
    1 => items.first,
    _ =>
      '${items.sublist(0, items.length - 1).join(', ')} $joiner '
          '${items.last}',
  };

  /// [words] as a link to glossary term [id] (marks.dart).
  String term(String id, String words) => link(id, words);

  /// [words], which name object [kind], as a link to that object's card.
  /// The id carries the English name: it is the key of the card.
  String objectMark(ObjectKind kind, String words) => link(
    '$objectLink${kind.canOccupy ? 'sit' : 'block'}:${kind.name}',
    words,
  );

  /// A finished sentence: a term is linked where it is first said.
  String finish(String marked) => firstLinks(marked);

  /// A square by its column and row, both from 0, as this language says
  /// it inside a sentence: "column 2, row 3" for (1, 2).
  String squareName(int col, int row);

  @override
  String square(CaseDef c, int cell) {
    final x = c.cells[cell];
    final named = squareName(x.col, x.row);
    return c.grids.length > 1
        ? '$named (${name(NameKind.grid, c.grids[x.grid].label)})'
        : named;
  }

  /// What the lesson placeholder `{sq:D3}` stands for: the name of that
  /// square of [c], or null when the case has no such square.
  String? lessonSquareWord(CaseDef c, String? key) {
    final cell = key == null ? -1 : lessonSquare(c, key);
    return cell < 0 ? null : square(c, cell);
  }

  /// The lost bell of Christmas is shown as "Sleigh bell" (owner, 2026-12-03,
  /// the tutorial audit B8). The data keeps "Bell": it is the key by which
  /// the art (lost_bell.png) and the other languages' tables find the thing.
  @override
  String personName(Person person) =>
      person.isLost && person.name == 'Bell' ? 'Sleigh bell' : person.name;

  /// Statement [clue] of case [c] denied, as the middle of a sentence:
  /// its own sentence for the opposite ([negate]), without its full stop
  /// and with a small first letter ("she was not beside a **fence**").
  /// Null for a statement that is not about the speaker's own square
  /// alone (not an [Is]): its denial is no plain sentence. Used by
  /// [Wording.wrongSquare] (owner, 2026-12-02).
  String? denied(CaseDef c, Clue clue, Mode mode) {
    if (clue is! Is) return null;
    var said = stripLinks(this.clue(c, negate(clue), mode)).trim();
    if (said.endsWith('.')) said = said.substring(0, said.length - 1);
    final first = said.indexOf(RegExp('[^*]'));
    if (first < 0) return said;
    return said.substring(0, first) +
        said[first].toLowerCase() +
        said.substring(first + 1);
  }

  // ---- names that depend on the place --------------------------------

  /// The entry of [table] for [key] as it is said in [place]: the entry
  /// keyed "place|key" ("ship|Cabin") when the table has one, else the
  /// entry for the key wherever it stands; null when it has neither.
  ///
  /// This is how a language gives an area its own word in one place
  /// (2026-12-01): a "Cabin" is a hut in the forest and a room on the
  /// ship, and one word for both is wrong in one of them. The general
  /// entry stays: it is what a name without a place gets, and what
  /// [Wording.knows] looks for.
  T? placed<T>(Map<String, T> table, String key, String? place) =>
      (place == null ? null : table['$place|$key']) ?? table[key];

  // ---- sorting -------------------------------------------------------

  /// Letters this language's alphabet keeps apart from their base letter,
  /// each with what it sorts as: Spanish `'ñ': 'n~'` puts "ñ" after every
  /// "n". A letter that is not here loses its mark ([plainLetters]).
  Map<String, String> get sortLetters => const <String, String>{};

  @override
  String sortKey(String name) {
    final out = StringBuffer();
    for (final rune in name.toLowerCase().runes) {
      final letter = String.fromCharCode(rune);
      out.write(sortLetters[letter] ?? plainLetters[letter] ?? letter);
    }
    return out.toString();
  }

  // ---- titles -------------------------------------------------------

  /// "The Curious Coffee Mug" cut into ("Curious", "Coffee Mug"); null for
  /// a title that is not "The", one word, and a noun.
  (String, String)? titleParts(String stored) {
    if (!stored.startsWith('The ')) return null;
    final rest = stored.substring(4);
    final space = rest.indexOf(' ');
    if (space <= 0 || space == rest.length - 1) return null;
    return (rest.substring(0, space), rest.substring(space + 1));
  }

  /// A title from its parts in this language; called only when both are
  /// known ([knows]). English: "The Curious Coffee Mug".
  String titleFrom(String adjective, String noun);

  /// [title] (made by [titleFrom]) followed by "in" the area [area] in this
  /// language: "The Peculiar Ruby in the Bakery" (GEN-033 as amended on
  /// 2026-12-03; owner: "Keep, but add a place word"). Called only when
  /// the area is known ([knows]).
  String titleIn(String title, String area);

  @override
  String caseTitle(String caseId, String stored) {
    if (isLessonId(caseId)) return lessonString(stored, caseId);
    // "The Peculiar Ruby in the Bakery": the area after the last " in the ".
    final at = stored.lastIndexOf(' in the ');
    final head = at < 0 ? stored : stored.substring(0, at);
    final area = at < 0 ? null : stored.substring(at + 8);
    final parts = titleParts(head);
    if (parts == null ||
        !knows(NameKind.titleAdjective, parts.$1) ||
        !knows(NameKind.titleNoun, parts.$2) ||
        (area != null && !knows(NameKind.area, area))) {
      return stored;
    }
    final title = titleFrom(parts.$1, parts.$2);
    return area == null ? title : titleIn(title, area);
  }

  // ---- lessons ------------------------------------------------------

  /// The text of [table] for the lesson line [english]: the entry for
  /// that line in that lesson ("lesson-03|Place {A}") when there is one,
  /// else the entry for the line wherever it stands; null when the table
  /// has neither. A table is keyed by the English line, so a line that
  /// changes in English loses its translation, and a test says so.
  String? lessonEntry(
    Map<String, String> table,
    String english,
    String? lessonId,
  ) =>
      (lessonId == null ? null : table['$lessonId|$english']) ?? table[english];

  /// The person behind a lesson placeholder's letter, or null.
  Person? lessonPersonOf(CaseDef c, String key) {
    final p = key.length == 1 ? lessonPerson(c, key) : -1;
    return p < 0 || p == c.silent ? null : c.people[p];
  }

  /// A name of a lesson's cast in [form]; the name itself unless a
  /// language declines names.
  String personForm(Person person, String? form) => personName(person);

  @override
  Set<String> get sameAsEnglish => const <String>{};

  // ---- finds --------------------------------------------------------

  /// The key and kind of what [find] is called by: a lost thing at
  /// Christmas, one of the twenty finds of the detective and the cats
  /// otherwise.
  NameKind findKind(Find find) =>
      lostThings.contains(find.key) ? NameKind.lost : NameKind.find;
}
