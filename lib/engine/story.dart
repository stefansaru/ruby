/// The story a case is told as, and what it is about. No sentence is made
/// here: the words are the active wording's (lang/lang.dart).
library;

import 'model.dart';

/// The story the same case is told as. Only words change with the mode:
/// the rules, the clues and the answer are the same (docs/features/Modes.md).
enum Mode {
  /// Something is lost, and the one person in its area found it (owner,
  /// 2026-12-07, problems 109 and 110: "This shifts the game perspective
  /// over on a more positive side"; from 2026-12-02 until then something
  /// was stolen, and the one person in its area took it).
  detective,

  /// Something is hidden or lost, and the one cat in its area found it.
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

  /// "lost": its English card reads "The lost wallet."
  final String what;

  /// "found": the English solved line reads "Ben found the wallet."
  final String did;

  /// An animal with a name (the mouse, the kitten): it keeps the name and
  /// the "he" or "she" of the silent piece in the case text. To the rules
  /// it is a thing like any find (GEN-059): only a statement about anyone
  /// counts it.
  final bool named;
}

/// What a detective case can be about: ten lost things, in equal turn
/// (owner, 2026-12-02: "Ruby, wallet, necklace plus other things that are
/// typically stolen and are family friendly"; "All things in equal turn").
/// Lost and found since 2026-12-07 (owner, problems 109 and 110; stolen and
/// taken until then). The ruby is first: the game is "Ruby Detective
/// Sudoku", and a lesson is about the first. Until 2026-12-02 the first was
/// a victim, and a gun was one of four (GEN-059).
const List<Find> detectiveFinds = <Find>[
  Find('ruby', 'ruby', 'lost', 'found'),
  Find('wallet', 'wallet', 'lost', 'found'),
  Find('necklace', 'necklace', 'lost', 'found'),
  Find('crown', 'crown', 'lost', 'found'),
  Find('pocket_watch', 'pocket watch', 'lost', 'found'),
  Find('painting', 'painting', 'lost', 'found'),
  Find('gold_coin', 'gold coin', 'lost', 'found'),
  Find('diamond_ring', 'diamond ring', 'lost', 'found'),
  // One old key (owner, 2026-12-02: "A key (singular)"; "keys" for some
  // hours that day).
  Find('key', 'key', 'lost', 'found'),
  Find('piggy_bank', 'piggy bank', 'lost', 'found'),
];

/// What the cats can find: ten, in equal turn (owner, 2026-12-02). The
/// mouse is first, and a lesson is about it.
const List<Find> catFinds = <Find>[
  Find('mouse', 'mouse', 'hidden', 'found', named: true),
  Find('kitten', 'kitten', 'lost', 'found', named: true),
  Find('fish', 'fish', 'hidden', 'found'),
  Find('wool', 'ball of wool', 'lost', 'found'),
  Find('toy_bird', 'toy bird', 'hidden', 'found'),
  Find('collar_bell', 'collar bell', 'lost', 'found'),
  Find('feather_toy', 'feather toy', 'hidden', 'found'),
  Find('treat_bag', 'cat treat bag', 'hidden', 'found'),
  Find('sardine_tin', 'sardine tin', 'hidden', 'found'),
  Find('sock', 'sock', 'lost', 'found'),
];

/// What a Christmas case about [lost] is about.
Find lostFind(String lost) => Find(lost, lostName(lost), 'lost', 'found');

final RegExp _lastNumber = RegExp(r'(\d+)$');

/// Whether the card of person [p] of [c], told in [mode], shows what they
/// wear: somebody with a look does, a thing does not, and the silent piece
/// is a thing unless its find is named, as the mouse and the kitten are
/// ([Find.named]). The engine decides it, the card draws it (TODO 156;
/// owner, 2026-12-11, night, batch 10: "move both decisions into the
/// engine"; until then `PersonCard` decided it itself).
bool showsLooks(CaseDef c, int p, [Mode mode = Mode.detective]) {
  final person = c.people[p];
  return person.traits.isNotEmpty &&
      (!person.isSilent || findOf(c, mode).named);
}

/// What [c] is about when told in [mode]. A Christmas case says so itself
/// ([CaseDef.lost]). A lesson is about the first find of its mode. Every
/// other case takes its turn by its number, so the same case is always
/// about the same thing, and a pack of a hundred has each of the ten ten
/// times (GEN-043, GEN-059). No case falls back to somebody: no statement
/// counts the silent piece as a man, a woman or a look (GEN-059).
Find findOf(CaseDef c, [Mode mode = Mode.detective]) =>
    findFor(c.id, c.lost, mode);

/// [findOf] from the case's id and its `lost` line alone, as the list of
/// cases reads them from a case's header (`readHeader`): the list shows
/// the find of a solved case in place of a title (owner, 2026-12-05;
/// APP-UX-025).
Find findFor(String id, String? lost, [Mode mode = Mode.detective]) {
  if (lost != null) return lostFind(lost);
  final finds = mode == Mode.cat ? catFinds : detectiveFinds;
  // A lesson speaks of "the ruby" and "the mouse" in its steps.
  if (isLessonId(id)) return finds.first;
  final digits = _lastNumber.firstMatch(id)?.group(1);
  final turn = ((digits == null ? 1 : int.tryParse(digits) ?? 1) - 1).abs();
  return finds[turn % finds.length];
}
