/// The story a case is told as, and what it is about. No sentence is made
/// here: the words are the active wording's (lang/lang.dart).
library;

import 'clue.dart';
import 'model.dart';

/// The story the same case is told as. Only words change with the mode:
/// the rules, the clues and the answer are the same (docs/features/Modes.md).
enum Mode {
  /// A victim and a murderer.
  detective,

  /// A hidden mouse and the cat who found it.
  cat,

  /// Something is lost at Christmas, and one of the cast found it. Told
  /// only on the Christmas cases, which name what is lost ([CaseDef.lost]).
  christmas,
}

/// What a case is about in one story: the silent piece that makes no
/// statement, and what the one who shares its area did.
///
/// [name], [what] and [did] are the English (UK) words. Another language
/// reads [key] and says it from its own tables (lang/words.dart).
class Find {
  const Find(this.key, this.name, this.what, this.did, {this.named = false});

  /// "wallet", "wool", "candy_cane": the name of its drawing, and what a
  /// language's tables are keyed by.
  final String key;

  /// How an English sentence says it: "ball of wool".
  final String name;

  /// "stolen": its English card reads "The stolen wallet."
  final String what;

  /// "took": the English solved line reads "Ben took the wallet."
  final String did;

  /// Somebody, not something: it keeps the name and the "he" or "she" of
  /// the person in the case, and statements count it like anyone else.
  final bool named;
}

/// What a detective case can be about. The first is the classic one.
const List<Find> detectiveFinds = <Find>[
  Find('victim', 'victim', '', '', named: true),
  Find('wallet', 'wallet', 'stolen', 'took'),
  Find('gun', 'gun', 'hidden', 'hid'),
  Find('necklace', 'necklace', 'stolen', 'took'),
];

/// What the cats can find.
const List<Find> catFinds = <Find>[
  Find('mouse', 'mouse', 'hidden', 'found', named: true),
  Find('kitten', 'kitten', 'lost', 'found', named: true),
  Find('fish', 'fish', 'hidden', 'found'),
  Find('wool', 'ball of wool', 'lost', 'found'),
];

/// What a Christmas case about [lost] is about.
Find lostFind(String lost) => Find(lost, lostName(lost), 'lost', 'found');

final RegExp _lastNumber = RegExp(r'(\d+)$');

/// True when a statement of [c] counts the silent piece as a man, a woman
/// or somebody with a hat. Such a case cannot be told about a thing.
bool countsVictimAsSomebody(CaseDef c) {
  final v = c.people[c.victim];
  bool counts(Clue clue) => switch (clue) {
    Others(:final Selector who) || Group(:final Selector who) =>
      (who.gender != null || who.trait != null) && who.matches(v),
    Negated(:final Clue inner) => counts(inner),
    _ => false,
  };
  return c.clues.any(counts) || c.extras.any(counts);
}

/// What [c] is about when told in [mode]. A Christmas case says so itself
/// ([CaseDef.lost]). Every other case takes its turn by its number, so
/// the same case is always about the same thing; a case whose statements
/// count the silent piece as a man or a woman stays with somebody.
Find findOf(CaseDef c, [Mode mode = Mode.detective]) {
  final lost = c.lost;
  if (lost != null) return lostFind(lost);
  final finds = mode == Mode.cat ? catFinds : detectiveFinds;
  // A lesson speaks of "the victim" and "the mouse" in its steps.
  if (isLessonId(c.id)) return finds.first;
  final digits = _lastNumber.firstMatch(c.id)?.group(1);
  final turn = ((digits == null ? 1 : int.tryParse(digits) ?? 1) - 1).abs();
  final find = finds[turn % finds.length];
  if (find.named || !countsVictimAsSomebody(c)) return find;
  final somebody = <Find>[
    for (final Find f in finds)
      if (f.named) f,
  ];
  return somebody[turn % somebody.length];
}
