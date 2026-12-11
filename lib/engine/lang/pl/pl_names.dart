/// Polish: the names (objects, areas, places, grids, looks, finds, lost
/// things, title words) and the small pieces every sentence is made of.
/// The tables are in pl_objects.dart, pl_areas.dart, pl_titles.dart and
/// pl_people.dart; the grammar in pl_grammar.dart.
library;

import '../../model.dart';
import '../../objects.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';
import 'pl_areas.dart';
import 'pl_grammar.dart';
import 'pl_objects.dart';
import 'pl_people.dart';
import 'pl_titles.dart';

/// Who makes the statements of a story, as Polish counts them: people,
/// cats, or the cast of Christmas (a snowman and a reindeer are no
/// "osoby": they are "postacie").
enum Folk { people, cats, cast }

/// The vehicles a Polish speaker sits "na", not "w": "na drewnianych
/// sankach" (owner, 2026-12-06 (review walkthrough), GEN-078 exception for
/// Polish; as Romanian's `roInKinds`, the other way round). Everyone else
/// is "w" a vehicle and a cat "na" it ([PlNames.onPrep]).
const Set<String> plOnVehicles = <String>{'toboggan'};

mixin PlNames on WordingBase {
  @override
  bool knows(NameKind kind, String key) => switch (kind) {
    NameKind.object => plObjects.containsKey(key),
    NameKind.area => plAreas.containsKey(key),
    NameKind.place => plPlaces.containsKey(key),
    NameKind.grid => plGrids.containsKey(key),
    NameKind.trait => plLooks.containsKey(key),
    NameKind.find => plFinds.containsKey(key),
    NameKind.lost => plLost.containsKey(key),
    NameKind.opening => plOpenings.containsKey(key),
    NameKind.titleNoun => plTitleNouns.containsKey(key),
    NameKind.titleAdjective => plTitleAdjectives.containsKey(key),
  };

  @override
  String name(NameKind kind, String key, {String? place}) => switch (kind) {
    NameKind.object => plObjects[key]?.nom ?? key,
    NameKind.area => placed(plAreas, key, place)?.nom ?? key,
    NameKind.place => plPlaces[key] ?? key,
    NameKind.grid => plGrids[key] ?? key,
    NameKind.trait => plLooks[key]?.nom ?? key,
    NameKind.find => plFinds[key]?.nom ?? key,
    NameKind.lost => plLost[key]?.nom ?? key,
    NameKind.opening => plOpenings[key]?.$1 ?? key,
    NameKind.titleNoun =>
      plTitleNouns[key] == null ? key : capital(plTitleNouns[key]!.$1),
    NameKind.titleAdjective =>
      plTitleAdjectives[key] == null
          ? key
          : capital(plTitleAdjectives[key]!.trim()),
  };

  static String _gender(G g) => switch (g) {
    G.m => 'męski',
    G.f => 'żeński',
    G.n => 'nijaki',
    G.pv || G.pn => 'tylko liczba mnoga',
  };

  @override
  Map<String, String> forms(NameKind kind, String key, {String? place}) {
    if (!knows(kind, key)) return <String, String>{'name': key};
    switch (kind) {
      case NameKind.object:
        final o = plObjects[key]!;
        return <String, String>{
          'rodzaj': _gender(o.g),
          'mianownik': o.nom,
          'obok (dopełniacz)': 'obok ${o.gen}',
          'widział (biernik)': 'widział ${o.acc}',
          'nie widział (dopełniacz)': 'nie widział ${o.gen}',
          if (o.prep != null) 'na / w (miejscownik)': '${o.prep} ${o.loc}',
        };
      case NameKind.area:
        final a = placed(plAreas, key, place)!;
        return <String, String>{
          'na ścianie': a.nom,
          'w zdaniu': '${a.prep} ${a.where}',
        };
      case NameKind.grid:
        return <String, String>{
          'nad planszą': plGrids[key]!,
          'w zdaniu': 'na planszy ${plGrids[key]!}',
        };
      case NameKind.place:
        return <String, String>{'nazwa': plPlaces[key]!};
      case NameKind.trait:
        final l = plLooks[key]!;
        return <String, String>{
          'na karcie': l.nom,
          'w': 'w ${l.inIt}',
          'bez': 'bez ${l.without}',
          'w (kilka osób)': 'w ${l.inThem}',
          'bez (kilka osób)': 'bez ${l.withoutThem}',
        };
      case NameKind.find || NameKind.lost:
        final n = (kind == NameKind.find ? plFinds : plLost)[key]!;
        return <String, String>{
          'rodzaj': _gender(n.g),
          'mianownik': n.nom,
          'dopełniacz (dla, od, obok)': n.gen,
          'celownik': n.dat,
          'biernik (znalazł)': n.acc,
          'narzędnik (z)': '${zPrep(n.ins)} ${n.ins}',
          'miejscownik': n.loc,
          'na karcie': capital(n.nom),
        };
      case NameKind.opening:
        final o = plOpenings[key]!;
        return <String, String>{'mianownik': o.$1, 'przed': 'przed ${o.$2}'};
      case NameKind.titleNoun:
        final n = plTitleNouns[key]!;
        return <String, String>{
          'rodzaj': _gender(n.$2),
          'w tytule': titleFrom('Curious', key),
        };
      case NameKind.titleAdjective:
        final a = plTitleAdjectives[key]!;
        if (a.startsWith(' ')) {
          return <String, String>{'po rzeczowniku': a.trim()};
        }
        return <String, String>{
          'męski': adjectiveFor(a, G.m),
          'żeński': adjectiveFor(a, G.f),
          'nijaki i liczba mnoga': adjectiveFor(a, G.n),
        };
    }
  }

  /// "Ciekawski fotel", "Zagubiona gwiazdka", "Ostatnie kajdanki",
  /// "Fotel o północy".
  @override
  String titleFrom(String adjective, String noun) {
    final known = plTitleNouns[noun];
    final a = plTitleAdjectives[adjective];
    if (known == null || a == null) return 'The $adjective $noun';
    final (String n, G g) = known;
    if (a.startsWith(' ')) return '${capital(n)}$a';
    return '${capital(adjectiveFor(a, g))} $n';
  }

  /// "Tajemniczy rubin w piekarni" (GEN-033; draft, TODO 142).
  @override
  String titleIn(String title, String area) {
    final p = plAreas[area];
    return p == null ? '$title ($area)' : '$title ${p.prep} ${p.where}';
  }

  // ---- the pieces of a sentence -------------------------------------

  /// "kolumna 2, rząd 3": the column first (APP-GAM-014). It stands in
  /// the nominative wherever it is said, after "na polu" or after a name
  /// on a card.
  @override
  String squareName(int col, int row) => 'kolumna ${col + 1}, rząd ${row + 1}';

  /// The object [kind] of case [c]; one the tables do not know keeps its
  /// English name in every form.
  Thing objectOf(CaseDef c, int kind) {
    final key = c.kinds[kind].name;
    return plObjects[key] ??
        Thing(G.m, key, key, key, c.canBeOnKind(kind) ? 'na' : null, key);
  }

  /// Object [kind] as a rule line names it: the plural of [plPlurals]
  /// when the case has two or more ([severalOf]; owner, 2026-12-07,
  /// problem 127): "oprócz roślin doniczkowych". The preposition stays
  /// the singular's ("na krzesłach", "w łódkach").
  Thing ruleThing(CaseDef c, int kind) {
    final one = objectOf(c, kind);
    final many = severalOf(c, kind) ? plPlurals[c.kinds[kind].name] : null;
    if (many == null) return one;
    return Thing(many.g, many.nom, many.gen, many.acc, one.prep, many.loc);
  }

  /// The area [a] of case [c].
  Place areaOf(CaseDef c, int a) {
    final key = c.areas[a].name;
    return placed(plAreas, key, c.setting) ?? Place(key, 'w', key);
  }

  /// "na" or "w" before object [kind] of [c]: the object's own word, but
  /// a vehicle is "w" for a person or a Christmas friend and "na" for a cat
  /// (GEN-078; owner, 2026-12-05; agent draft, TODO 142). Polish has no
  /// article, so the one object of its kind needs nothing (GEN-074).
  String onPrep(CaseDef c, int kind, Mode mode) {
    // "za ladą": a counter where staff stand (GEN-099).
    if (c.kinds[kind].behind) return 'za';
    // owner, 2026-12-06 (review walkthrough), GEN-078 exception for
    // Polish: one sits "na sankach", so the vehicles of [plOnVehicles]
    // keep their own "na" for everyone (TODO 260 b).
    if (plOnVehicles.contains(c.kinds[kind].name)) return 'na';
    if (isVehicle(c, kind)) return insideVehicle(c, kind, mode) ? 'w' : 'na';
    return objectOf(c, kind).prep ?? 'na';
  }

  /// Object [kind] as it stands after [onPrep]: "krześle" after "na",
  /// "ladą" after "za" ([plBehind], GEN-099); null for one nobody is on.
  String? onForm(CaseDef c, int kind) {
    final o = objectOf(c, kind);
    if (c.kinds[kind].behind) return plBehind[c.kinds[kind].name] ?? o.nom;
    return o.loc;
  }

  /// "w **kuchni**", "na **pokładzie**": in area [a], the preposition with
  /// no link, the name linked to the area (owner, 2026-12-07, problem 111:
  /// "Everywhere tappable").
  String inArea(CaseDef c, int a) {
    final place = areaOf(c, a);
    return '${place.prep} ${boldArea(c, a)}';
  }

  /// "**kuchni**": the name of area [a] as "w" asks for it, bold and
  /// linked to the area.
  String boldArea(CaseDef c, int a) => '**${areaMark(a, areaOf(c, a).where)}**';

  /// The grid [g] of case [c]: "Piętro".
  String gridName(CaseDef c, int g) => name(NameKind.grid, c.grids[g].label);

  /// What the case is about, with its cases and its gender.
  Noun findNoun(Find find) {
    final key = find.key;
    return plLost[key] ??
        plFinds[key] ??
        Noun(
          G.m,
          find.name,
          find.name,
          find.name,
          find.name,
          find.name,
          find.name,
        );
  }

  /// Who the statements of [c] are made by in the story of [mode].
  Folk folkOf(CaseDef c, Mode mode) =>
      c.lost != null ? Folk.cast : (mode == Mode.cat ? Folk.cats : Folk.people);

  /// The rule of a case that no two were next to each other: "nikt z
  /// nikim" in every story. It binds the silent piece too (the mouse, the
  /// lost star), so it names no cat (2026-12-01; until then the cats'
  /// rule said "żaden kot nie sąsiadował z innym"). [folk] is kept for
  /// the callers.
  String noTouchWords(Folk folk, {bool first = true}) =>
      '${first ? 'Nikt' : 'nikt'} z nikim nie sąsiadował';

  /// One of those a statement of [c] counts: as [oneOf], but "zwierzak"
  /// with the cats when [find] is the mouse or the kitten, who is counted
  /// and is no cat (2026-12-01; kept on 2026-12-03, when the statement
  /// began to say "Licząc też myszkę, ...").
  Counted countedOf(CaseDef c, Mode mode, Find find) {
    final folk = folkOf(c, mode);
    return folk == Folk.cats && find.named ? zwierzak : oneOf(folk);
  }

  /// One of those who make statements: "osoba", "kot", "postać".
  Counted oneOf(Folk folk) => switch (folk) {
    Folk.people => osoba,
    Folk.cats => kot,
    Folk.cast => postac,
  };

  /// The men or the women among them: "mężczyzna" and "kobieta", "kocur"
  /// and "kotka" (owner, 2026-12-03; were "samiec" and "samica"), "pan"
  /// and "pani" (the snowman and the reindeer of
  /// Christmas are no "mężczyźni").
  Counted genderOne(Folk folk, Gender gender) => switch (folk) {
    Folk.people => gender == Gender.male ? mezczyzna : kobieta,
    Folk.cats => gender == Gender.male ? kocur : kotka,
    Folk.cast => gender == Gender.male ? pan : pani,
  };

  /// True when person [p] of [c] is a thing in the story of [mode]: the
  /// silent piece, whatever the case is about. The mouse and the kitten
  /// are things to the wording too since 2026-12-03 ("myszka", never the
  /// name of the silent piece; tutorial audit B1, owner).
  bool isThing(CaseDef c, int p, Mode mode) => p == c.silent;

  /// "jest", or "są" of a plural noun: the verb "to be" in the
  /// present for piece [p].
  String jestOf(CaseDef c, int p, Mode mode) {
    final g = pieceGender(c, p, mode);
    return g == G.pn || g == G.pv ? 'są' : 'jest';
  }

  /// "**Bena**", or "**portfela**" for a silent piece that is a thing:
  /// piece [p] in [kase]. [first] at the start of a sentence gives a
  /// thing its capital: "**Portfel**".
  String piece(
    CaseDef c,
    int p,
    Mode mode, {
    Case kase = Case.nom,
    bool first = false,
  }) {
    if (!isThing(c, p, mode)) return '**${personIn(c.people[p], kase)}**';
    final said = findNoun(findOf(c, mode)).of(kase);
    return '**${first ? capital(said) : said}**';
  }

  /// What the words about piece [p] agree with: the person's "he" or
  /// "she", or the gender of the thing's noun.
  G pieceGender(CaseDef c, int p, Mode mode) =>
      isThing(c, p, mode) ? findNoun(findOf(c, mode)).g : genderOf(c.people[p]);

  /// Santa and Mrs Claus go by their Polish names, "Mikołaj" and "Pani
  /// Mikołajowa" (owner, 2026-12-03, decisions.md); everybody else keeps
  /// the name. `Person.name` and the disc letter (S, M) stay.
  @override
  String personName(Person person) => personIn(person, Case.nom);

  @override
  String personForm(Person person, String? form) {
    final kase = switch (form) {
      'gen' => Case.gen,
      'dat' => Case.dat,
      'acc' => Case.acc,
      'ins' => Case.ins,
      'loc' => Case.loc,
      _ => Case.nom,
    };
    return personIn(person, kase);
  }
}
