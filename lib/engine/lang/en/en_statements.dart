/// English: the statements. THE REFERENCE for every other language: one
/// fixed sentence per clue type, built from the same clue object the engine
/// checks, so a sentence always means exactly what `Clue.holds` tests.
///
/// Wording rules (docs/GameRules.md): columns and rows are numbered,
/// never "the right column"; directions are "above", "below",
/// "left" and "right", never compass points. `**` marks the key words the
/// view draws bold; `term(id, words)` marks the words of a glossary term
/// and `objectMark` an object's name (marks.dart).
///
/// How to read this file as a translator:
///
/// - `EnCommon` holds the small pieces English needs: "a" or "an", the
///   name of a person or of the thing the case is about.
/// - `EnStatements.phrase` says ONE fact about ONE square ("was in the
///   Kitchen"), for a subject it is not told: the caller puts "He", "She",
///   "Everyone", "Exactly 2 people" in front. English needs to know only
///   the possessive ("his", "her", "their", "its"), whether the verb is
///   plural, and whether the fact is denied. Another language will need
///   more (gender and number for agreement) and passes it the same way.
/// - `EnStatements.clue` says a whole statement: it switches on the clue
///   type and calls `phrase` where the clue holds a square test.
library;

import '../../clue.dart';
import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';

/// The objects whose English name is a plural. They take "some" and "any"
/// where the others take "a": "She was beside some reeds."
const Set<String> enPlurals = <String>{
  'reeds', 'mail bags', //
  // The new26 objects (2026-12-05).
  'larder shelves', 'bean sacks', 'spice sacks',
  // The steps' English name since 2026-12-12 (owner, the gameplay audit
  // C-05): "some stairs", never "a stairs".
  'stairs',
  // Their en-US names and two more plurals (the gameplay audit of
  // 2026-12-12, C-12, C-13, C-17: "was not on it", "a stalagmites").
  'mail sacks', 'coffee sacks', 'steps', 'stalagmites',
};

/// The English plurals [enPlural]'s endings cannot make: an irregular word, a name
/// with words after its noun, and a name with no plural (a mass noun).
/// Keyed by the name as shown, US names included.
const Map<String, String> enIrregularPlurals = <String, String>{
  'shelf': 'shelves',
  'small bookshelf': 'small bookshelves',
  'seat with a table': 'seats with a table',
  'beach grass': 'beach grass',
};

/// [name] (an object's name as shown) in the plural, as a rule line says
/// two or more of a kind ([severalOf]; owner, 2026-12-07, problem 127):
/// "potted plants", "benches", "berry bushes", "vanities". A name that is
/// a plural already ([enPlurals]) stays as it is.
String enPlural(String name) {
  if (enPlurals.contains(name)) return name;
  final irregular = enIrregularPlurals[name];
  if (irregular != null) return irregular;
  if (RegExp(r'(s|sh|ch|x|z)$').hasMatch(name)) return '${name}es';
  if (RegExp(r'[^aeiou]y$').hasMatch(name)) {
    return '${name.substring(0, name.length - 1)}ies';
  }
  return '${name}s';
}

/// The areas one is "on" and not "in": "on the **Terrace**" (tutorial
/// audit B8, owner 2026-12-03: a per-area preposition). Keyed by the
/// English (UK) name of the area, the key every case stores.
const Set<String> enOnAreas = <String>{
  'Terrace', 'Sun Terrace', 'Roof Terrace', 'Deck', 'Bridge', 'Bow', //
  'Jetty', 'Pier', 'Pine Point', 'Lawn', 'Snowy Lawn', 'Path', 'Snowy Path',
  'Piste', 'Summit', 'Shore', 'Rocks', 'Porch', 'Open Ice', 'Frozen Pond',
  'Sledge Hill', 'Ice Rink', 'Skating Rink',
  // On the ice of the frozen stream (GEN-094, 2026-12-11).
  'Frozen Stream',
  // Problem 80 (2026-12-04): on the Pavement. The Campsite moved to
  // [enAtAreas] on 2026-12-08. The Piste (owner, 2026-12-13: "on the
  // Piste", GEN-103) took the Slope's place at the Ski Slope.
  'Kiosk Corner',
  // Problem 108 (owner, 2026-12-05): the Fire Escape became the Balcony,
  // which one is "on", as in every other language ("pe balcon").
  'Balcony',
  // The Flower Paths (shown so since 2026-12-06, owner): on a path.
  'Flower Rows',
  // The owner's answers on the gameplay audit (2026-12-12, C-04, C-06,
  // C-07, C-08): "on the Roofs", "on the Landing", "on the Canal Side",
  // "on the Boulevard", "on the Avenue" ("in" until then).
  'Roofs', 'Landing', 'Canal Side', 'Boulevard', 'Avenue',
  // Owner, 2026-12-13 09:30 (input/morning_sand.png): "Can we say she was
  // "at the sand", instead of "in the sand"?", ruled by multiple choice "on
  // the Sand" and "on the Forecourt" ("in", which reads as buried, until
  // then; C-15 of 2026-12-12 had kept it).
  'Sand', 'Forecourt',
};

/// The areas one is "at": "at the **Campsite**" (owner, 2026-12-08, the
/// en-US book review: "on the Campsite" read wrong to an American and a
/// British reader alike). The Tents show as "Campsite" (`enAreas`); the
/// Campsite of `more_settings.dart` is keyed so. "on" from 2026-12-04.
/// The station's platforms too (owner, 2026-12-12: "He was in the
/// Platform 2" is wrong; ruled "at Platform 2"), with no "the"
/// ([enBareAreas]).
/// The owner's answers on the gameplay audit (2026-12-12, C-03, C-09,
/// C-10): "at the Bus Stop", "at the Fire Circle" (the Fire Ring's); "in"
/// until then ("at the Base Station" too, until the Base Station became
/// the Car Park on 2026-12-13, GEN-103: "in the Car Park"). "at
/// the Market" (owner, 2026-12-13 09:30, by multiple choice; "in" until
/// then, kept by C-15 of 2026-12-12).
const Set<String> enAtAreas = <String>{
  'Tents', 'Campsite', 'Platform 1', 'Platform 2', 'Platform 3', //
  'Bus Stop', 'Fire Ring', 'Market',
};

/// The areas English names with no "the": "in **First Class**" (owner,
/// 2026-12-08, the en-US book review: "in the First Class" is not
/// English). Keyed by the English (UK) name of the area.
const Set<String> enBareAreas = <String>{
  'First Class',
  'Second Class',
  '1st Class',
  '2nd Class',
  // "at Platform 2" (owner, 2026-12-12), as a number names it.
  'Platform 1',
  'Platform 2',
  'Platform 3',
};

/// "at", "on" or "in" before the area keyed [key] ([enAtAreas],
/// [enOnAreas]).
String enAreaPrep(String key) => enAtAreas.contains(key)
    ? 'at'
    : enOnAreas.contains(key)
    ? 'on'
    : 'in';

/// "the " before the area keyed [key], or nothing ([enBareAreas]).
String enAreaThe(String key) => enBareAreas.contains(key) ? '' : 'the ';

/// The grids English names as a word of place with no "the":
/// "**Column 4** downstairs" (owner, 2026-12-12, the gameplay audit C-20;
/// "Column 4 of the Downstairs" until then).
const Set<String> enGridAdverbs = <String>{
  'Downstairs',
  'Upstairs',
  'Downtown',
};

/// The last words of the grids one is "on": "on the Ground Floor", "on
/// the Upper Deck", "on the Left Bank".
const Set<String> enOnGridWords = <String>{
  'Floor', 'Floors', 'Deck', 'Bank', 'Shore', 'Slope', 'Side', 'Beach', //
  'Level', 'Roofs', 'Hillside', 'Lakeside',
};

/// Where in the grid shown as [name] a line or a square is, after the
/// line: " downstairs", " on the Ground Floor", " in the Old Town"
/// (owner, 2026-12-12, the gameplay audit C-20: "Column 4 downstairs").
String enGridWhere(String name) {
  if (enGridAdverbs.contains(name)) return ' ${name.toLowerCase()}';
  final last = name.split(' ').last;
  return enOnGridWords.contains(last) ? ' on the $name' : ' in the $name';
}

/// The objects one is "in" and not "on": "She was in a **tree**" (owner,
/// 2026-12-04, GEN-070: "Yes, these six"). Only a cat can be on these
/// (the cat table, `catCanBeOn`; a cat bed stands only in places of Cats
/// mode), so only a Cats sentence ever says it. Keyed by the English (UK)
/// name of the kind, the key every case stores.
const Set<String> enInKinds = <String>{
  'tree', 'apple tree', 'cardboard box', 'basket', 'cat tunnel', 'cat bed', //
  // The bathtub, for everyone (owner, 2026-12-07, problem 118,
  // "Everyone, every mode"; `inObjectKinds`).
  'bathtub',
  // The tent (owner, 2026-12-09, R08: "She was in the tent."; "on" until
  // then; `inObjectKinds`).
  'tent',
};

/// The pieces every English sentence is made of.

mixin EnCommon on WordingBase {
  /// The object [kind] of case [c] as English says it: "chair".
  String objectName(CaseDef c, int kind) =>
      name(NameKind.object, c.kinds[kind].name);

  /// The name of object [kind] as a rule line says it: in the plural when
  /// the case has two or more ([severalOf]; owner, 2026-12-07, problem
  /// 127): "except the potted plants".
  String ruleObjectName(CaseDef c, int kind) =>
      severalOf(c, kind) ? enPlural(objectName(c, kind)) : objectName(c, kind);

  /// The area [a] of case [c]: "Kitchen". Asked for with the case's place,
  /// as every area is (English has one word for every place).
  String areaName(CaseDef c, int a) =>
      name(NameKind.area, c.areas[a].name, place: c.setting);

  /// "on" or "in" before the object [kind] of case [c] ([enInKinds]).
  String objectPrep(CaseDef c, int kind, [Mode mode = Mode.detective]) =>
      enInKinds.contains(c.kinds[kind].name) || insideVehicle(c, kind, mode)
      ? 'in'
      : 'on';

  /// "in", "on" or "at" before the area [a] of case [c] ([enAreaPrep]).
  String areaPrep(CaseDef c, int a) => enAreaPrep(c.areas[a].name);

  /// "the **Kitchen**", or "**First Class**" with no article
  /// ([enBareAreas]; owner, 2026-12-08).
  String theArea(CaseDef c, int a) =>
      '${enAreaThe(c.areas[a].name)}${boldArea(c, a)}';

  /// "**Kitchen**", bold and linked to area [a]: a tap lights its squares
  /// (owner, 2026-12-07, problem 111: "Everywhere tappable"; plain bold
  /// until then).
  String boldArea(CaseDef c, int a) => '**${areaMark(a, areaName(c, a))}**';

  /// "column 2, row 3": the column first, as the owner ruled
  /// (2026-12-01, APP-GAM-014).
  @override
  String squareName(int col, int row) => 'column ${col + 1}, row ${row + 1}';

  /// The grid [g] of case [c]: "Upstairs".
  String gridName(CaseDef c, int g) => name(NameKind.grid, c.grids[g].label);

  /// What the case is about, as a sentence says it: "wallet", "ball of
  /// wool", "sleigh bell".
  String findName(Find find) => name(findKind(find), find.key);

  /// "a" or "an" for [noun]; "some" for an object whose name is a plural
  /// ("some reeds": one clump of them is one object, 2026-12-01).
  String article(String noun) => enPlurals.contains(noun)
      ? 'some'
      : ('aeiou'.contains(noun[0].toLowerCase()) ? 'an' : 'a');

  /// "the" before object [kind] of [c] when the board has only one of it,
  /// else its "a", "an" or "some" (GEN-074; owner, 2026-12-13: the solved
  /// line and the hints as the statements, "found the ring on a hatch").
  String theOrA(CaseDef c, int kind) =>
      onlyOne(c, kind) ? 'the' : article(objectName(c, kind));

  /// "a **chair**", "an **armchair**": [noun] bold behind its article.
  String a(String noun) => '${article(noun)} **$noun**';

  /// "a **chair**" with the chair linked to its card. [denied] after
  /// "not": "could not see any reeds", where "some" would be wrong. "the
  /// **chair**" when the case has only one (GEN-074; owner, 2026-12-05).
  String aObject(CaseDef c, int kind, {bool denied = false}) {
    final noun = objectName(c, kind);
    final a = onlyOne(c, kind)
        ? 'the'
        : denied && enPlurals.contains(noun)
        ? 'any'
        : article(noun);
    return '$a **${objectMark(c.kinds[kind], noun)}**';
  }

  /// "a **hat**", "**glasses**": what somebody wears.
  String worn(String trait) {
    final noun = name(NameKind.trait, trait);
    return noun.endsWith('s') ? '**$noun**' : a(noun);
  }

  // ---- who a statement counts, in each story -------------------------
  //
  // Owner, 2026-12-01: the detective's people are a person, a man and a
  // woman; the cats are a cat, a male and a female; the Christmas cast
  // are a character, a boy and a girl (an elf, a snowman, a penguin and a
  // reindeer are no men and women, and "male" of them reads like a label
  // in a zoo). Until then English said "person", "man" and "woman" in
  // every story. The cast was "friend(s)" from 2026-12-01 until the
  // owner's ruling of 2026-12-08 ("character(s)", game and books, every
  // language).

  /// "person", "cat" or "character": one of those who make statements.
  String one(CaseDef c, Mode mode) =>
      c.lost != null ? 'character' : (mode == Mode.cat ? 'cat' : 'person');

  /// "people", "cats" or "characters".
  String ones(CaseDef c, Mode mode) =>
      c.lost != null ? 'characters' : (mode == Mode.cat ? 'cats' : 'people');

  /// "man" / "men", "male" / "males", "boy" / "boys".
  String man(CaseDef c, Mode mode, {bool plural = false}) => c.lost != null
      ? (plural ? 'boys' : 'boy')
      : mode == Mode.cat
      ? (plural ? 'males' : 'male')
      : (plural ? 'men' : 'man');

  /// "woman" / "women", "female" / "females", "girl" / "girls".
  String woman(CaseDef c, Mode mode, {bool plural = false}) => c.lost != null
      ? (plural ? 'girls' : 'girl')
      : mode == Mode.cat
      ? (plural ? 'females' : 'female')
      : (plural ? 'women' : 'woman');

  /// "**Ben**", or "the **wallet**" for the silent piece. [first] at the
  /// start of a sentence: "The **wallet**".
  ///
  /// The mouse and the kitten are called "the mouse" too, not by the name
  /// of the silent piece (tutorial audit B1, owner 2026-12-03: "Cora was
  /// the only cat in the Hall with the mouse"); until then they were
  /// "Vera", and a counting statement left out the noun ("Exactly 3 were
  /// in the Hall") where now it says "Counting the mouse, ..." like the
  /// other finds (owner, 2026-12-03: "Cat cards say it").
  String piece(CaseDef c, int p, Mode mode, {bool first = false}) {
    if (p != c.silent) return '**${personName(c.people[p])}**';
    return '${first ? 'The' : 'the'} **${findName(findOf(c, mode))}**';
  }
}

mixin EnStatements on WordingBase, EnCommon {
  /// A verb phrase for [t]: "was in the **Kitchen**". [his] is "his",
  /// "her", "their" or "its"; [plural] switches "was" to "were"; [neg]
  /// denies it. [now] says it of a square in the present ("is in the
  /// **Kitchen**", "has **no** chair"): the subject is "this square"
  /// (tutorial audit B6, owner 2026-12-03).
  String phrase(
    CaseDef c,
    CellTest t,
    String his, {
    bool neg = false,
    bool plural = false,
    bool now = false,
    Mode mode = Mode.detective,
  }) {
    final was = now ? 'is' : (plural ? 'were' : 'was');
    final be = neg ? '$was **not**' : was;
    final had = now ? 'has' : 'had';
    // With two grids a row or column number means the speaker's own grid.
    final ofGrid = c.grids.length > 1
        ? ' of $his ${term('twogrids', 'grid')}'
        : '';
    switch (t) {
      case Not(:final CellTest inner):
        return phrase(
          c,
          inner,
          his,
          neg: !neg,
          plural: plural,
          now: now,
          mode: mode,
        );
      case InArea(:final Set<int> areas):
        // "in the Kitchen", "in the Kitchen or the Hall", "in the Kitchen
        // or on the Terrace": the word is said again only when it changes,
        // or when an area has no "the" ("in First Class or in the
        // Restaurant", owner 2026-12-08); the first opens its card.
        final list = areas.toList();
        bool bare(int i) => enBareAreas.contains(c.areas[list[i]].name);
        String at(int i) {
          final prep = areaPrep(c, list[i]);
          final the = theArea(c, list[i]);
          if (i == 0) return '${term('in', prep)} $the';
          return prep == areaPrep(c, list[i - 1]) && !bare(i) && !bare(i - 1)
              ? the
              : '$prep $the';
        }

        return '$be ${joined(<String>[for (var i = 0; i < list.length; i++) at(i)], 'or')}';
      case OnKind(:final int kind):
        // Of a square: "has a **chair**", "has **no** chair".
        if (now) {
          return neg
              ? 'has **no** ${objectName(c, kind)}'
              : 'has ${aObject(c, kind)}';
        }
        return '$be ${term('on', objectPrep(c, kind, mode))} '
            '${aObject(c, kind)}';
      case BesideKind(:final int kind, :final int? exactly):
        // ", in the same area as the plank bridge" where an object of the
        // kind borders another area one can stand in (GEN-106); a
        // statement only, not a square's line.
        final area = !now && besideCrossesAreas(c, kind)
            ? besideSameArea(c, kind)
            : '';
        if (exactly == null) {
          return '$be ${term('beside', 'beside')} '
              '${aObject(c, kind, denied: neg)}$area';
        }
        // "had a table on exactly 2 sides".
        final sides = term('sides', exactly == 1 ? 'side' : 'sides');
        return neg
            ? '${now ? 'does' : 'did'} **not** have '
                  '${aObject(c, kind, denied: true)} on exactly **$exactly** '
                  '$sides$area'
            : '$had ${aObject(c, kind)} on exactly **$exactly** $sides$area';
      case FrontOf(:final bool door):
        // The door or window a term too (owner, 2026-12-18, APP-UX-004).
        final opening = name(NameKind.opening, door ? 'door' : 'window');
        return '$be ${term('front', 'in front of')} ${article(opening)} '
            '**${term(door ? 'door' : 'window', opening)}**';
      case InRow(:final row):
        return '$be in **${term('rowcol', 'row ${row + 1}')}**$ofGrid';
      case InCol(:final col):
        return '$be in **${term('rowcol', 'column ${col + 1}')}**'
            '$ofGrid';
      case InGrid(:final grid):
        return '$be on the **${gridName(c, grid)}** ${term('twogrids', 'grid')}';
      case OnBorder():
        return '$be on the **${term('edge', 'edge')}** of the '
            '${term('grid', 'grid')}';
      case GridCorner():
        return '$be in a **${term('corner', 'corner')}** of the '
            '${term('grid', 'grid')}';
      case AreaCorner():
        return '$be in a **${term('areacorner', 'corner')}** of $his '
            '${term('area', 'area')}';
      case Sees(:final int kind):
        // Of a square: "has **no** view of a fountain".
        if (now) {
          return 'has ${neg ? '**no**' : 'a'} **${term('see', 'view')}** of '
              '${aObject(c, kind, denied: neg)}';
        }
        return 'could ${neg ? '**not** ' : ''}**${term('see', 'see')}** '
            '${aObject(c, kind, denied: neg)}';
      case LineHas(kind: final int k, :final bool row):
        // "had a table in his row"; denied: "had no table in his row". One
        // can be on a rug: the rug someone is on is not counted (GEN-047),
        // and the sentence says so (owner, 2026-12-03, problem 54): "He had
        // a rug in his column, but was not on it."
        final line = term('line', row ? 'row' : 'column');
        if (neg) return '$had **no** ${objectName(c, k)} in $his **$line**';
        final noun = objectName(c, k);
        final it = enPlurals.contains(noun) ? 'them' : 'it';
        final notOn = c.canBeOnKind(k) && !now
            ? ', but $was **not** ${objectPrep(c, k, mode)} $it'
            : '';
        return '$had ${aObject(c, k)} in $his **$line**$notOn';
    }
  }

  /// "man", "men", "person with a **hat**": who a statement counts, in
  /// the story of [mode] ("male", "cat with a **hat**"; "boy", "character
  /// with a **scarf**").
  String who(Selector s, int count, CaseDef c, Mode mode) {
    final single = count == 1;
    if (s.gender == Gender.male) return man(c, mode, plural: !single);
    if (s.gender == Gender.female) return woman(c, mode, plural: !single);
    final base = single ? one(c, mode) : ones(c, mode);
    if (s.trait == null) return base;
    return '$base ${s.negate ? 'without' : 'with'} ${worn(s.trait!)}';
  }

  /// "Every **man**", "**Everyone**", "Everyone **with** a **hat**": the
  /// start of a statement about a group ("Every **male**", "Every
  /// **boy**").
  String everyone(Selector s, CaseDef c, Mode mode) {
    if (s.gender == Gender.male) {
      return 'Every **${term('general', man(c, mode))}**';
    }
    if (s.gender == Gender.female) {
      return 'Every **${term('general', woman(c, mode))}**';
    }
    if (s.trait == null) return '**${term('general', 'Everyone')}**';
    return 'Everyone **${term('general', s.negate ? 'without' : 'with')}** '
        '${worn(s.trait!)}';
  }

  /// "**Nobody** wearing a **scarf**", "No **man**", "**Nobody**": the
  /// start of a denied statement about a group (owner, 2026-12-08, the
  /// en-US book review: "Nobody wearing a scarf was on the edge of the
  /// grid." for "Everyone with a scarf was not on the edge of the grid.").
  String nobody(Selector s, CaseDef c, Mode mode) {
    if (s.gender == Gender.male) {
      return 'No **${term('general', man(c, mode))}**';
    }
    if (s.gender == Gender.female) {
      return 'No **${term('general', woman(c, mode))}**';
    }
    if (s.trait == null) return '**${term('general', 'Nobody')}**';
    return '**${term('general', 'Nobody')}** '
        '${s.negate ? '**without**' : 'wearing'} ${worn(s.trait!)}';
  }

  /// The word a denied [test] repeats after "neither": "was", "could",
  /// "did" ("and neither could the ruby").
  String _auxOf(CellTest test) => switch (test) {
    Sees() => 'could',
    LineHas() => 'did',
    BesideKind(:final int? exactly) when exactly != null => 'did',
    _ => 'was',
  };

  /// The sentence shown to the player for [clue], in the story of [mode].
  ///
  /// When the silent piece is a thing (a wallet, a star) and not somebody,
  /// every statement that counts it says so: "alone", "the only person" and
  /// "exactly two people" would otherwise leave the thing out, while
  /// `Clue.holds` counts it.
  @override
  String clue(CaseDef c, Clue clue, Mode mode, [Find? about]) =>
      finish(sentence(c, clue, mode, about));

  /// [clue] as a sentence, every term marked wherever it is said;
  /// [finish] keeps the first mark of each.
  String sentence(CaseDef c, Clue clue, Mode mode, Find? about) {
    final find = about ?? findOf(c, mode);
    // "the wallet", "the mouse": the silent piece is a thing to every
    // sentence (GEN-059; the mouse too since 2026-12-03, [piece]).
    final thing = 'the ${findName(find)}';
    String named(int p) => p == c.silent
        ? 'the **${findName(find)}**'
        : '**${personName(c.people[p])}**';
    final s = clue.subject;
    final male = s != null && c.people[s].gender == Gender.male;
    final he = male ? 'He' : 'She';
    final his = male ? 'his' : 'her';
    final him = male ? 'him' : 'her';
    // "her area": the word opens the card of an area (owner, 2026-12-02).
    final area = term('area', 'area');
    String steps(int n, String unit) => '$n $unit${n == 1 ? '' : 's'}';
    switch (clue) {
      case Is(:final CellTest test):
        return '$he ${phrase(c, test, his, mode: mode)}.';
      case Rel(
        :final int other,
        :final RelKind kind,
        :final int? a,
        :final int? b,
      ):
        final o = named(other);
        switch (kind) {
          case RelKind.direction:
            // One word for each way; "above and to the right" is a term
            // of its own ("both").
            final both = a != 0 && b != 0;
            final v =
                '**${term(both ? 'both' : 'above', a == -1 ? 'above' : 'below')}**';
            final h = both
                ? '**${b == -1 ? 'left' : 'right'}**'
                : '**${term('left', b == -1 ? 'left' : 'right')}**';
            if (b == 0) return '$he was in a row $v $o.';
            if (a == 0) return '$he was in a column to the $h of $o.';
            return '$he was $v and to the $h of $o.';
          case RelKind.offset:
            final rows = a == null
                ? ''
                : '**${term('exactly', '${steps(a.abs(), 'row')} ${a < 0 ? 'above' : 'below'}')}**';
            final cols = b == null
                ? ''
                : '**${term('exactly', '${steps(b.abs(), 'column')} to the ${b < 0 ? 'left' : 'right'}')}** of';
            if (b == null) return '$he was exactly $rows $o.';
            if (a == null) return '$he was exactly $cols $o.';
            return '$he was exactly $rows and $cols $o.';
          case RelKind.diagonal:
            return '$he was on the same **${term('diagonal', 'diagonal')}** '
                'as $o.';
          case RelKind.sameArea:
            return '$he was in the **${term('samearea', 'same area')}** '
                'as $o.';
          case RelKind.notSameArea:
            return '$he was **not** in the ${term('samearea', 'same area')} '
                'as $o.';
          case RelKind.sameGrid:
            return '$he was on the **${term('twogrids', 'same grid')}** as $o.';
          case RelKind.samePosition:
            return '$he was in the '
                '**${term('position', 'same position')}** as $o, on another '
                '${term('twogrids', 'grid')}.';
          case RelKind.distance:
            return '$he was exactly '
                '**${term('steps', steps(a!, 'step'))}** from $o '
                '(rows plus columns).';
        }
      case Alone():
        final alone = '**${term('alone', 'alone')}**';
        return '$he was $alone in $his $area; $thing was not there.';
      case AloneWith(:final List<int> others):
        final gone = others.contains(c.silent)
            ? '.'
            : '; $thing was not there.';
        return '$he was **${term('alonewith', 'alone with')}** '
            '${joined(others.map(named).toList(), 'and')} in $his $area$gone';
      case Others(who: final Selector sel, :final int count):
        // Only "other people" counts the thing: it is no man and no woman.
        if (sel.gender == null && sel.trait == null) {
          return count == 0
              ? '$he had **${term('others', 'nobody')}** else in $his $area; '
                    '$thing was not there.'
              : 'Counting $thing, ${he.toLowerCase()} had exactly **$count** '
                    '${term('others', count == 1 ? 'other' : 'others')} '
                    'in $his $area.';
        }
        final other = term('others', 'other');
        return count == 0
            ? '$he had **no** $other ${who(sel, 1, c, mode)} in $his $area.'
            : '$he had exactly **$count** $other '
                  '${who(sel, count, c, mode)} in $his $area.';
      case OnlyOne(:final CellTest test):
        final only =
            '$he was the **${term('only', 'only')}** ${one(c, mode)} who '
            '${phrase(c, test, 'their', mode: mode)}';
        return '$only; $thing ${phrase(c, test, 'its', neg: true, mode: mode)}.';
      case AllOthers(:final CellTest test):
        // Denied: "Nobody except him was in the Kitchen, and neither was
        // the ruby." (owner, 2026-12-08, the German and Italian walkthrough:
        // "Everyone except him, and the ruby too, were not in ..." until
        // then; the same meaning, said as every other language says it).
        if (test case Not(:final CellTest inner) when inner is! Not) {
          final aux = _auxOf(inner);
          return '**${term('except', 'Nobody except')}** $him '
              '${phrase(c, inner, 'their', mode: mode)}, and neither $aux '
              '$thing.';
        }
        return '**${term('except', 'Everyone except')}** $him, and $thing '
            'too, ${phrase(c, test, 'their', mode: mode)}.';
      case Count(:final CellTest test, :final int count)
          when count == 0 && test is! Not:
        // "No one was in the canoe, and the wallet wasn't there either."
        // (owner, 2026-12-08, the en-US book review; "Counting the wallet,
        // exactly 0 were in the canoe." until then). A test that is no
        // place says it as the denied "except" does: "and neither could
        // the wallet". A denied test keeps the counting form ("No one was
        // not ..." is no English).
        // "No cat" for the cats (owner, 2026-12-09, R29; "No one" until
        // then, which spoke of people).
        final none =
            '**${term('general', mode == Mode.cat && c.lost == null ? 'No cat' : 'No one')}**';
        final said = '$none ${phrase(c, test, 'their', mode: mode)}';
        final aux = _auxOf(test);
        // "No one was beside a table, and neither was the wallet": "there"
        // would not say beside what.
        return aux == 'was' && test is! BesideKind
            ? "$said, and $thing wasn't there either."
            : '$said, and neither $aux $thing.';
      case Count(:final CellTest test, :final int count):
        final they =
            'Counting $thing, ${term('general', 'exactly')} **$count**';
        return '$they ${phrase(c, test, 'their', plural: count != 1, mode: mode)}.';
      case More(:final int more, :final int fewer):
        // Two sentences (owner, 2026-12-08, the en-US book review;
        // "Counting the piggy bank, more were in the Pool than in the Bar."
        // until then): what is counted, then the comparison.
        return 'Count the ${ones(c, mode)} and $thing. The total '
            '${areaPrep(c, more)} ${theArea(c, more)} was '
            '**${term('general', 'greater')}** than the total '
            '${areaPrep(c, fewer)} ${theArea(c, fewer)}.';
      case Group(who: final Selector sel, :final CellTest test)
          when test is Not && test.inner is! Not:
        // "Nobody wearing a scarf was on the edge of the grid." (owner,
        // 2026-12-08, the en-US book review; "Everyone with a scarf was
        // not on the edge of the grid." until then).
        return '${nobody(sel, c, mode)} '
            '${phrase(c, test.inner, 'their', mode: mode)}.';
      case Group(who: final Selector sel, :final CellTest test):
        return '${everyone(sel, c, mode)} ${phrase(c, test, 'their', mode: mode)}.';
      case Negated(:final Clue inner):
        return 'This is **false**: ${sentence(c, inner, mode, about)}';
    }
  }

  @override
  List<String> rules(CaseDef c, Mode mode) {
    final out = <String>[];
    if (c.isFull) {
      for (var g = 0; g < c.grids.length; g++) {
        final grid = c.grids[g];
        final where = c.grids.length > 1 ? enGridWhere(gridName(c, g)) : '';
        // "1 column stays empty", "2 columns stay empty" (2026-12-02).
        String empty(int n, String line) => n == 1
            ? '**1** $line$where stays empty.'
            : '**$n** ${line}s$where stay empty.';
        if (grid.rows > grid.cols) {
          out.add(empty(grid.rows - grid.cols, 'row'));
        } else if (grid.cols > grid.rows) {
          out.add(empty(grid.cols - grid.rows, 'column'));
        }
      }
    }
    if (c.noTouch) {
      // The rule binds the silent piece too, and a mouse is no cat, a star
      // no character and a ruby no person: it names nobody. (Until 2026-12-02
      // the detective's said "No two people", when the silent piece could
      // be a victim; GEN-059.)
      out.add(noTouchLine(c, mode));
    }
    // Owner, 2026-12-08 (the en-US book review, "Clearer, game and
    // books"): which statements, and that the others are true. "Exactly
    // **one** statement is **false**." until then.
    if (c.liar) {
      out.add(
        'Exactly **one** statement on the ${_whose(ones(c, mode))} cards is '
        '**false**; all the others are true.',
      );
    }
    // The closed water of a Cats case (GEN-070; owner, 2026-12-04, "Approve
    // all"). Plain since 2026-12-05 (owner, problem 86: "instead of 'Regula:
    // Nicio pisica nu intra in apa' we should have simply 'Pisicile nu intra
    // in apa'"; "Cats don't go in the water." approved).
    // A cat may sit on furniture that blocks a person (GEN-073; owner,
    // 2026-12-05, approved).
    // Since 2026-12-05 (problem 102) it names the case's own objects.
    if (mode == Mode.cat) {
      final climb = catsClimbLine(c);
      if (climb.isNotEmpty) out.add(climb);
    }
    // Also with a bathtub on the grid, with the bath (GEN-081, 2026-12-08).
    if (mode == Mode.cat && catsWaterSaid(c)) {
      out.add(catsWaterLine(c));
    }
    // Who is kept out of which areas (GEN-071; owner, 2026-12-05), named
    // since problem 102; a rule that bars nothing here says nothing.
    for (final b in c.barred) {
      final line = barredRule(c, b, mode);
      if (line.isNotEmpty) out.add(line);
    }
    return out;
  }

  /// "people's", "cats'", "characters'".
  String _whose(String plural) =>
      plural.endsWith('s') ? "$plural'" : "$plural's";

  /// The no-touching rule of [c]: "No two people were next to each other,
  /// **not even diagonally**, and the ruby was next to nobody." (owner,
  /// 2026-12-08, the en-US book review, "Clearer, game and books": the
  /// rule binds the find too, and now says so; "No two were next to each
  /// other, not even diagonally." from 2026-12-02 until then, naming
  /// nobody because the silent piece is no person).
  String noTouchLine(CaseDef c, Mode mode) =>
      'No two ${ones(c, mode)} were next to each other, '
      '**not even diagonally**, and the ${findName(findOf(c, mode))} was '
      'next to nobody.';

  /// The cats' sitting line of [c] (GEN-102; owner, 2026-12-12, input/10:
  /// "Cats can sit on every object except the planter and the bicycle.").
  /// Empty when every object allows a cat. Proposed in every language; the English is the owner's.
  @override
  String catsClimbLine(CaseDef c) {
    final kinds = catsNoSitKinds(c);
    if (kinds.isEmpty) return '';
    // Each object named is a link to its card (owner, 2026-12-07, problem
    // 111: "Everywhere tappable"); the words read the same.
    final named = <String>[
      for (final k in kinds)
        'the ${objectMark(c.kinds[k], ruleObjectName(c, k))}',
    ];
    return 'Cats can sit on every object except ${joined(named, 'and')}.';
  }

  /// The vehicles one rides on top of, "on" in the barred line where the
  /// statements say "in" (owner's approved English of 2026-12-05, problem
  /// 102: "never on the sleigh").
  static const Set<String> onVehicles = <String>{'sleigh', 'toboggan'};

  /// "in the Saddlery or the Shed", "on the Frozen Pond and in the
  /// Paddock": each item a preposition and a name, the preposition said
  /// again only when it changes (as the statements do).
  /// Each name comes with its "the" ("the chair", "First Class"): the
  /// preposition is said again before a name with none (owner, 2026-12-08).
  String places(List<(String, String)> items, String joiner) {
    bool bare(int i) => !items[i].$2.startsWith('the ');
    String at(int i) =>
        i == 0 || items[i].$1 != items[i - 1].$1 || bare(i) || bare(i - 1)
        ? '${items[i].$1} ${items[i].$2}'
        : items[i].$2;
    return joined(<String>[
      for (var i = 0; i < items.length; i++) at(i),
    ], joiner);
  }

  /// Approved by the owner on 2026-12-05 (GEN-071; problem 102, "Shorter
  /// list"): the case's own areas, and the objects of the rule's kinds
  /// (vehicles; for the reindeer seats too, problem 106). Until that day the
  /// line was general ("Reindeer stay out of houses, shops and halls.",
  /// "Frosty never goes indoors.").
  @override
  String barredRule(CaseDef c, Barred rule, Mode mode) {
    final line = barredLine(c, rule);
    if (line.isEmpty) return '';
    // Each area and object named is a link (owner, 2026-12-07, problem
    // 111: "Objects and areas"); the words read the same.
    final areas = <(String, String)>[
      for (final a in line.areas)
        (
          areaPrep(c, a),
          '${enAreaThe(c.areas[a].name)}${areaMark(a, areaName(c, a))}',
        ),
    ];
    // The objects it keeps them off, each with its own word: "on the
    // chair", "in the car", "on the sleigh" (problems 105 and 106).
    final kinds = <(String, String)>[
      for (final k in line.kinds)
        (
          onVehicles.contains(c.kinds[k].name)
              ? 'on'
              : objectPrep(c, k, Mode.christmas),
          'the ${objectMark(c.kinds[k], ruleObjectName(c, k))}',
        ),
    ];
    final never = kinds.isEmpty ? '' : ', never ${places(kinds, 'or')}';
    String say(String who, {required bool one}) {
      if (line.only && areas.isNotEmpty) {
        return '$who ${one ? 'stays' : 'stay'} only '
            '${places(areas, 'and')}$never.';
      }
      // The areas and the objects in one list: "Frosty never goes in the
      // Bakery or on the toboggan." (owner, 2026-12-12, the gameplay audit
      // C-21; "Frosty doesn't go in the Bakery, never on the toboggan."
      // until then). Kept off objects only: "Reindeer never go on the
      // chair."
      return '$who never ${one ? 'goes' : 'go'} '
          '${places(<(String, String)>[...areas, ...kinds], 'or')}.';
    }

    return switch (rule.rule) {
      BarredRule.animals => say('Reindeer', one: false),
      BarredRule.outdoors => <String>[
        for (final p in rule.people) say(personName(c.people[p]), one: true),
      ].join(' '),
    };
  }

  /// Approved by the owner on 2026-12-05 (GEN-071).
  @override
  String barredHere(CaseDef c, Barred rule, Mode mode) => switch (rule.rule) {
    BarredRule.animals => 'No reindeer can be here.',
    BarredRule.outdoors => <String>[
      for (final p in rule.people) '${personName(c.people[p])} cannot be here.',
    ].join(' '),
  };
}
