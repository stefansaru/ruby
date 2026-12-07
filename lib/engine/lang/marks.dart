/// The marks a sentence carries: `**bold**`, and links to the glossary.
///
/// A wording writes a link itself, round the words that say a term:
///
///     She was [[beside|beside]] a **[[obj:block:table|table]]**.
///
/// `[[id|words]]` is a link: `id` is the glossary term ("beside") or an
/// object ("obj:sit:chair", "obj:block:table", always with the English
/// name of the object, which is its key), `words` is what the player
/// reads. A link is always drawn bold. With the links taken out
/// ([stripLinks]) the sentence is the plain one, where only `**` marks
/// bold: "She was beside a **table**."
///
/// (Until 2026-12-01 the links were found afterwards, by English regular
/// expressions per term. No other language could have used them.)
library;

/// A piece of a sentence: plain, bold, or bold and leading to a term.
class ClueSpan {
  const ClueSpan(this.text, {this.bold = false, this.term});
  final String text;
  final bool bold;

  /// The id of the glossary term or object this piece opens, or null.
  final String? term;
}

/// The start of the id a link to an object carries: `obj:sit:chair`,
/// `obj:block:table`. An object is explained by a card made from the object
/// itself, not by a written term.
const String objectLink = 'obj:';

/// The start of the id a link to an area of the case carries: `area:2` is
/// the case's third area (`CaseDef.areas`). A tap lights its squares on the
/// grid and opens a card with its name (owner, 2026-12-07, problem 111:
/// "Objects and areas"): its rule lines first, then, the same day
/// ("Everywhere tappable"), every area a statement, a hint, the cats' water
/// line or the solved line names.
const String areaLink = 'area:';

/// The start of the id the word for the water in the cats' water line
/// carries: `water:4` is the water of the case's fifth area, the closed
/// one (GEN-070). A tap lights only its bare squares, the water itself,
/// not the squares of a raft or a boat on it, and opens the area's card as
/// an `area:` link does (owner, 2026-12-07, problem 121: "we should
/// highlight only the water squares, not the raft squares"). Until that
/// ruling the line linked `area:4` and lit the whole area.
const String waterLink = 'water:';

final RegExp _link = RegExp(r'\[\[([^|\[\]]+)\|([^\[\]]*)\]\]');

/// [words] as a link to [id].
String link(String id, String words) => '[[$id|$words]]';

/// [marked] without its links: what is left has `**` marks only.
String stripLinks(String marked) =>
    marked.replaceAllMapped(_link, (Match m) => m.group(2)!);

/// [marked] without any mark: the words alone.
String plainText(String marked) => stripLinks(marked).replaceAll('**', '');

/// The ids [marked] links to, in reading order.
List<String> linksOf(String marked) => <String>[
  for (final Match m in _link.allMatches(marked)) m.group(1)!,
];

/// [marked] with only the first link to each term kept: a term is linked
/// once in a sentence, an object or an area every time it is named.
String firstLinks(String marked) {
  final seen = <String>{};
  return marked.replaceAllMapped(_link, (Match m) {
    final id = m.group(1)!;
    return id.startsWith(objectLink) ||
            id.startsWith(areaLink) ||
            id.startsWith(waterLink) ||
            seen.add(id)
        ? m.group(0)!
        : m.group(2)!;
  });
}

/// [marked] cut into pieces for the view.
List<ClueSpan> spansOf(String marked) {
  final out = <ClueSpan>[];
  final parts = marked.split('**');
  for (var i = 0; i < parts.length; i++) {
    final part = parts[i];
    var at = 0;
    for (final Match m in _link.allMatches(part)) {
      if (m.start > at) {
        out.add(ClueSpan(part.substring(at, m.start), bold: i.isOdd));
      }
      if (m.group(2)!.isNotEmpty) {
        out.add(ClueSpan(m.group(2)!, bold: true, term: m.group(1)));
      }
      at = m.end;
    }
    if (at < part.length) out.add(ClueSpan(part.substring(at), bold: i.isOdd));
  }
  return out;
}
