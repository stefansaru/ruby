// The sentence a player reads against the clue the engine checks.
//
// The engine can be right about a clue and the sentence still say the
// opposite ("left" for "right", the two areas of "more ... than ..."
// swapped). The other tests cannot see that: they never read English.
//
// Rules explored here:
//   W1  Every sentence names what its clue names: the area, the object,
//       the row number, the column number, the other person.
//   W2  Direction words match the numbers: above/below, left/right, and
//       how many rows or columns.
//   W3  A sentence says "not" or "no" exactly when its clue is a denial.
//   W4  "He" and "his" for a man, "She" and "her" for a woman.
//   W5  Counts are the clue's counts, and "more in A than in B" keeps
//       its order.
//   W6  Each story counts its own folk (owner, 2026-12-01): people, men
//       and women for the detective; cats, males and females with the
//       cats; at Christmas characters, boys and girls; and the silent thing
//       (the ruby, the mouse, what is lost) named wherever anyone is
//       counted: "Counting the mouse, ..." (owner, 2026-12-03: "Cat cards
//       say it"; until then a cat statement left out the noun).
//   W7  "had a rug in his column" adds ", but was not on it" for an
//       object one can be on (owner, 2026-12-03, problem 54).
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/lang/en/en_gb.dart' show enGrids;
import 'package:ruby/engine/lang/en/en_statements.dart' show enBareAreas;
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';

import '../support/explore.dart';

/// The words a story counts by, kept by the witness itself (W6).
class Story {
  const Story(
    this.name, {
    required this.one,
    required this.ones,
    required this.man,
    required this.men,
    required this.woman,
    required this.women,
    this.thing = false,
    this.thingName,
  });

  final String name;

  /// "person", "character"; null when anyone counted has no noun (the cats
  /// with the mouse).
  final String? one;
  final String? ones;
  final String man;
  final String men;
  final String woman;
  final String women;

  /// True when the silent piece is a thing that a statement names where it
  /// is counted ("Counting the star, ...", "Counting the ruby, ...").
  final bool thing;

  /// The silent thing's name; null for what is lost, which the case says.
  final String? thingName;

  // Told about the ruby, a thing, since 2026-12-02 (GEN-059).
  static const Story detective = Story(
    'detective',
    one: 'person',
    ones: 'people',
    man: 'man',
    men: 'men',
    woman: 'woman',
    women: 'women',
    thing: true,
    thingName: 'ruby',
  );
  static const Story cats = Story(
    'cats, the mouse',
    one: 'cat',
    ones: 'cats',
    man: 'male',
    men: 'males',
    woman: 'female',
    women: 'females',
    thing: true,
    thingName: 'mouse',
  );
  static const Story christmas = Story(
    'Christmas',
    one: 'character',
    ones: 'characters',
    man: 'boy',
    men: 'boys',
    woman: 'girl',
    women: 'girls',
    thing: true,
  );
  static const List<Story> all = <Story>[detective, cats, christmas];

  /// The detective's words with nobody in the silent place: the checker's
  /// own test reads plain sentences with it.
  static const Story plain = Story(
    'detective',
    one: 'person',
    ones: 'people',
    man: 'man',
    men: 'men',
    woman: 'woman',
    women: 'women',
  );
}

/// What the case text says the codes stand for, read without the engine.
class Names {
  Names(String text) {
    final seen = <String>{};
    for (final line in text.split('\n')) {
      final t = line.trim().split(RegExp(r'\s+'));
      // A row of a grid: "Kc. Ld1 B..", an area, a kind and an instance per
      // square. The witness counts the objects of each kind itself: the
      // squares of one instance are one object, "." is an object alone
      // (GEN-074: one alone is "the stool").
      if (grids.isNotEmpty &&
          !_keywords.contains(t[0]) &&
          t.every((String x) => x.length == 3)) {
        for (final x in t) {
          if (x[1] == '.') continue;
          if (x[2] == '.' || seen.add('${grids.length}|${x[1]}|${x[2]}')) {
            objects[x[1]] = (objects[x[1]] ?? 0) + 1;
          }
        }
        continue;
      }
      switch (t[0]) {
        case 'area':
          // The areas English shows by another name than their key
          // (owner, 2026-12-04, problem 80: "Approve all"); the witness
          // keeps its own copy.
          final key = t.sublist(2).join(' ');
          area[t[1]] = switch (key) {
            'Dunes' => 'Hills',
            'Rocks' => 'Shore',
            'Sledge Hill' => 'Slope',
            'Snowy Yard' => 'Yard',
            'Snowy Garden' => 'Garden',
            'Snowy Lane' => 'Lane',
            'Snowy Lawn' => 'Lawn',
            'Snowy Path' => 'Path',
            'Snowy Park' => 'Park',
            'Fire Ring' => 'Fire Circle',
            'Tents' => 'Campsite',
            'Potting Shed' => 'Tool Shed',
            'Tulip Beds' => 'Tulip Garden',
            'Pines' => 'Evergreens',
            'Boat House' => 'Shed',
            // Problem 108 review (owner, 2026-12-06): Open Ice says itself;
            // the Flower Rows are the paths between the flowers.
            'Flower Rows' => 'Flower Paths',
            'Rose Garden' => 'Garden',
            'Kiosk Corner' => 'Pavement',
            'Pine Forest' => 'Woods',
            'Ski Lift' => 'Base Station',
            'Dining Car' => 'Restaurant',
            'Luggage Car' => 'Baggage Car',
            'Hay Loft' => 'Loft',
            'Pine Wood' => 'Woods',
            'Sleigh Shed' => 'Storehouse',
            'Ice Rink' => 'Skating Rink',
            'Clock Square' => 'Square',
            'Paint Room' => 'Art Room',
            'Toy Bench' => 'Toy Workshop',
            _ => key,
          };
        case 'kind':
          // The decorated tree is `fir tree` in the text and is read as
          // "Christmas tree" (owner, 2026-12-01); the witness keeps its
          // own copy of that one name.
          // The plant is a "potted plant" (owner, 2026-12-03, problem 49).
          final name = t.sublist(3).join(' ');
          kind[t[1]] = switch (name) {
            'fir tree' => 'Christmas tree',
            'plant' => 'potted plant',
            'bunk berth' => 'bunk bed',
            'seat pair table' => 'seat with a table',
            // The owner's names of 2026-12-04.
            'trunk stack' => 'pile of trunks',
            'mail sacks' => 'mail bags',
            // The modern Engine's seat (2026-12-04, problem 66; copy to approve).
            'driver seat' => "driver's seat",
            // No name inside another (owner, 2026-12-04, problems 73, 77).
            'bookshelf' => 'small bookshelf',
            // "tall bookcase" since 2026-12-07 (owner, problem 112).
            'bookcase' => 'tall bookcase',
            'bush' => 'berry bush',
            // The Ship's deck things (owner, 2026-12-04, problem 79).
            'deck hatch' => 'hatch',
            'anchor winch' => 'anchor',
            // "Toy rack" (owner, 2026-12-06, TODO 261).
            'drying rack' => 'toy rack',
            // Problem 80 (owner, 2026-12-04).
            'kitchen worktop' => 'worktop',
            'pool table' => 'billiard table',
            // The new26 objects (owner, 2026-12-05, "Approve renames").
            'corner cafe counter' => 'corner bar',
            'bank teller counter' => "cashier's desk",
            'shop counter' => 'cash desk',
            // "cake" (owner, 2026-12-08).
            'cake stand' => 'cake',
            'flower stall' => 'bouquet stall',
            // The English names to match the drawings (owner, 2026-12-06).
            'coffee bar' => 'espresso counter',
            'mat' => 'gym mat',
            'coffee sacks' => 'bean sacks',
            'chocolate fountain' => 'cocoa fountain',
            'toy counter' => 'teddy counter',
            'toy shelf' => 'teddy rack',
            'wrapping table' => 'parcel bench',
            'camp chair' => 'folding seat',
            'sweet jar shelf' => 'sweet jar rack',
            'ski lift' => 'chairlift',
            // A clock on a post (owner, 2026-12-05, problem 103).
            'clock' => 'street clock',
            _ => name,
          };
          if (t[2] != 'block') sit.add(t[1]);
          if (t[2] == 'behind') behind.add(t[1]);
        case 'grid':
          grids.add(t[1].replaceAll('_', ' '));
        case 'person' || 'silent' || 'victim':
          person[t[1]] = t[2].replaceAll('_', ' ');
          male[t[1]] = t[3] == 'm';
        case 'lost':
          // The witness's own names of what is lost.
          lost = switch (t[1]) {
            'bell' => 'sleigh bell',
            _ => t[1].replaceAll('_', ' '),
          };
      }
    }
  }
  static const Set<String> _keywords = <String>{
    'case', 'title', 'setting', 'area', 'kind', 'grid', 'person', 'silent',
    'victim', 'clue', 'extra', 'lost', 'liar', 'notouch', 'solution', //
    'closed', 'barred', 'climb', 'open', 'rule', 'seat',
  };

  /// How many objects of each kind code the grids hold.
  final Map<String, int> objects = <String, int>{};

  /// True when the sentences are the cats': a cat is on a vehicle, a
  /// person in it (GEN-078).
  bool cats = false;

  /// "the stool" when the case has one, else "a stool" (GEN-074).
  String an(String code, {bool denied = false}) => objects[code] == 1
      ? 'the ${kind[code]}'
      : _an(kind[code]!, denied: denied);

  String? lost;
  final Map<String, String> area = <String, String>{};
  final Map<String, String> kind = <String, String>{};

  /// The codes of the objects one can be on.
  final Set<String> sit = <String>{};

  /// The codes of the counters one stands behind (GEN-099).
  final Set<String> behind = <String>{};
  final Map<String, String> person = <String, String>{};
  final Map<String, bool> male = <String, bool>{};
  final List<String> grids = <String>[];
}

/// The vehicles, the witness's own list (GEN-078, owner 2026-12-05).
const Set<String> _vehicles = <String>{
  'car', 'bus', 'tractor', 'boat', 'canoe', 'lifeboat', 'rickshaw', //
  'wagon', 'sleigh', 'toboggan',
};

/// "a stool", "an armchair"; and for the objects whose name is a plural,
/// "some reeds", or "any reeds" after "not" (2026-12-01; the mail bags
/// since 2026-12-04). The witness keeps its own list of such names.
String _an(String noun, {bool denied = false}) {
  if (const <String>{
    'reeds', 'mail bags', 'larder shelves', 'bean sacks', 'spice sacks', //
  }.contains(noun)) {
    return '${denied ? 'any' : 'some'} $noun';
  }
  return 'aeiou'.contains(noun[0]) ? 'an $noun' : 'a $noun';
}

/// The phrases a sentence must contain for the test [t], and whether the
/// test is a denial.
(List<String>, bool) testWords(Names n, List<String> t, {bool denied = false}) {
  if (t[0] == 'not') {
    final (words, inner) = testWords(n, t.sublist(1), denied: !denied);
    return (words, !inner);
  }
  switch (t[0]) {
    case 'in':
      return (
        // "in First Class": no "the" (owner, 2026-12-08).
        <String>[
          for (final a in t[1].split('|'))
            '${enBareAreas.contains(n.area[a]) ? '' : 'the '}${n.area[a]}',
        ],
        false,
      );
    case 'on':
      // A person or a character is in a vehicle, a cat on it (GEN-078).
      // Everyone is in the bathtub (owner, 2026-12-07, problem 118), and
      // in the tent (owner, 2026-12-09, R08).
      final inside =
          (_vehicles.contains(n.kind[t[1]]) && !n.cats) ||
          n.kind[t[1]] == 'bathtub' ||
          n.kind[t[1]] == 'tent';
      // Behind a counter where staff stand (GEN-099).
      final prep = n.behind.contains(t[1])
          ? 'behind'
          : inside
          ? 'in'
          : 'on';
      return (<String>['$prep ${n.an(t[1])}'], false);
    case 'beside':
      if (t.length == 3) {
        final sides = int.parse(t[2].substring(1));
        return (
          <String>[
            n.kind[t[1]]!,
            'on exactly $sides ${sides == 1 ? 'side' : 'sides'}',
          ],
          false,
        );
      }
      return (<String>['beside ${n.an(t[1], denied: denied)}'], false);
    case 'front':
      return (<String>['in front of a ${t[1]}'], false);
    case 'row':
      return (<String>['in row ${t[1]}'], false);
    case 'col':
      return (<String>['in column ${t[1]}'], false);
    case 'grid':
      // The English wording calls Winter City's upper grid the "Old Town"
      // (enGrids; owner, 2026-12-08).
      final grid = t[1].replaceAll('_', ' ');
      return (<String>['on the ${enGrids[grid] ?? grid} grid'], false);
    case 'border':
      return (<String>['on the edge of the grid'], false);
    case 'corner':
      return (<String>['in a corner of the grid'], false);
    case 'areacorner':
      return (<String>['in a corner of', 'area'], false);
    case 'sees':
      return (<String>['see ${n.an(t[1], denied: denied)}'], false);
    case 'line':
      final line = t[1] == 'row' ? ' row' : ' column';
      // W7: not on the one in the line.
      final notOn = n.sit.contains(t[2]) && !denied;
      return (<String>[n.kind[t[2]]!, line, if (notOn) ', but w'], false);
  }
  throw StateError('no words known for "${t.join(' ')}"');
}

bool denies(String sentence) => RegExp(r'\b(not|no)\b').hasMatch(sentence);

/// Checks one sentence against its notation; returns what is wrong.
List<String> faults(
  Names n,
  String notation,
  String said, [
  Story story = Story.plain,
]) {
  final out = <String>[];
  // "the star": what is lost, named where anyone is counted (W6); "the
  // ruby", what the detective's classic telling is about (GEN-059).
  final thing = !story.thing ? null : 'the ${story.thingName ?? n.lost}';
  // What a statement adds of the lost thing ("; the star was not there",
  // ", and the star too,") is a clause of its own: the rest is read as
  // for the detective (finds_test.dart reads the clause).
  // W7's ", but was not on it" is read by the line test, and is no
  // denial of the statement.
  final sentence =
      (thing == null
              ? said
              : said
                    .replaceAll(RegExp('; $thing [^.]*'), '')
                    .replaceAll(', and $thing too,', ''))
          .replaceAll(
            RegExp(', but (was|were) not (on|in|behind) (it|them)'),
            ', but w',
          );
  void must(String phrase) {
    if (!sentence.contains(phrase)) out.add('lacks "$phrase"');
  }

  // W6: nobody is called by the words of another story.
  for (final other in Story.all) {
    if (other.name == story.name) continue;
    for (final word in <String?>[
      other.one,
      other.ones,
      other.man,
      other.men,
      other.woman,
      other.women,
    ]) {
      if (word == null || word == story.one || word == story.ones) continue;
      if (RegExp('\\b$word\\b').hasMatch(sentence)) out.add('says "$word"');
    }
  }
  if (story.one == null && RegExp(r'\bcats?\b').hasMatch(sentence)) {
    out.add('calls those counted cats');
  }

  void mustNot(String word) {
    if (RegExp('\\b$word\\b').hasMatch(sentence)) out.add('says "$word"');
  }

  void denial(bool expected) {
    if (denies(sentence) != expected) {
      out.add(expected ? 'does not deny' : 'denies');
    }
  }

  void test(List<String> t) {
    final (words, denied) = testWords(n, t);
    words.forEach(must);
    denial(denied);
  }

  final t = notation.split(' ');
  if (t[0] == '*') {
    switch (t[1]) {
      case 'count':
        final count = int.parse(t[2]);
        if (count == 0 && thing != null && t[3] != 'not') {
          // "No one was on a stool, and the ruby wasn't there either."
          // (owner, 2026-12-08, the en-US book review); "No cat" for the
          // cats (owner, 2026-12-09, R29).
          must(story.one == 'cat' ? 'No cat ' : 'No one ');
          must(thing);
          testWords(n, t.sublist(3)).$1.forEach(must);
          return out;
        }
        if (thing != null) {
          must('Counting $thing, exactly $count ');
        } else {
          must('Exactly $count ${count == 1 ? story.one : story.ones}');
        }
        test(t.sublist(3));
      case 'more':
        // The order is the meaning.
        // "on the Terrace" where one is on an area (2026-12-03); "at the
        // Campsite", "in First Class" (2026-12-08). Two sentences since
        // 2026-12-08 (owner, the en-US book review).
        final rest = RegExp(
          thing != null
              ? '(in|on|at) (the )?${n.area[t[2]]} was greater than the '
                    'total (in|on|at) (the )?${n.area[t[3]]}'
              : '(in|on|at) (the )?${n.area[t[2]]} than (in|on|at) (the )?'
                    '${n.area[t[3]]}',
        );
        final lead = thing != null
            ? 'Count the ${story.ones} and $thing. The total '
            : 'More ${story.ones} were ';
        if (!RegExp(RegExp.escape(lead) + rest.pattern).hasMatch(sentence)) {
          out.add('lacks "$lead${rest.pattern}"');
        }
      case 'group':
        if (t[3] == 'not' && t[4] != 'not') {
          // "Nobody wearing a scarf was on the edge of the grid." (owner,
          // 2026-12-08, the en-US book review).
          must(switch (t[2]) {
            'm' => 'No ${story.man}',
            'f' => 'No ${story.woman}',
            'any' => 'Nobody',
            _ => t[2].startsWith('!') ? 'Nobody without' : 'Nobody wearing',
          });
          if (t[2].length > 1 && t[2] != 'any') {
            must(t[2].replaceFirst('!', ''));
          }
          testWords(n, t.sublist(4)).$1.forEach(must);
          return out;
        }
        must(switch (t[2]) {
          'm' => 'Every ${story.man}',
          'f' => 'Every ${story.woman}',
          'any' => 'Everyone',
          _ => t[2].startsWith('!') ? 'Everyone without' : 'Everyone with',
        });
        if (t[2].length > 1 && t[2] != 'any') must(t[2].replaceFirst('!', ''));
        test(t.sublist(3));
    }
    return out;
  }

  // W4
  final he = n.male[t[0]]!;
  switch (t[1]) {
    case 'allothers':
      // Denied: "Nobody except him was ..., and neither was the ruby."
      // (owner, 2026-12-08).
      must(
        '${t[2] == 'not' ? 'Nobody' : 'Everyone'} except '
        '${he ? 'him' : 'her'}',
      );
    default:
      // "Counting the star, he had ..." (the capital after the comma was
      // fixed on 2026-12-02: the pronoun is lower case after the lead).
      final lead = thing == null ? '' : 'Counting $thing, ';
      final led = lead.isNotEmpty && sentence.startsWith(lead);
      final start = led ? sentence.substring(lead.length) : sentence;
      final pronoun = he ? 'He ' : 'She ';
      if (!start.startsWith(led ? pronoun.toLowerCase() : pronoun)) {
        out.add('starts with the wrong pronoun');
      }
  }
  mustNot(he ? 'her' : 'his');
  mustNot(he ? 'She' : 'He');

  String other() => n.person[t[2]]!;
  switch (t[1]) {
    case 'is':
      test(t.sublist(2));
    case 'only':
      must('the only ${story.one} who');
      test(t.sublist(2));
    case 'allothers':
      if (t[2] == 'not' && t[3] != 'not') {
        // "Nobody except him was in the Kitchen, and neither was ...": the
        // denial is in "Nobody" and "neither".
        testWords(n, t.sublist(3)).$1.forEach(must);
        must('and neither');
      } else {
        test(t.sublist(2));
      }
    case 'dir':
      must(other());
      final a = int.parse(t[3]);
      final b = int.parse(t[4]);
      for (final (word, wanted) in <(String, bool)>[
        ('above', a == -1),
        ('below', a == 1),
        ('left', b == -1),
        ('right', b == 1),
      ]) {
        if (wanted) {
          must(word);
        } else {
          mustNot(word);
        }
      }
      denial(false);
    case 'offset':
      must(other());
      must('exactly');
      if (t[3] != '*') {
        final a = int.parse(t[3]);
        must(
          '${a.abs()} ${a.abs() == 1 ? 'row' : 'rows'} ${a < 0 ? 'above' : 'below'}',
        );
        mustNot(a < 0 ? 'below' : 'above');
      } else {
        mustNot('above');
        mustNot('below');
      }
      if (t[4] != '*') {
        final b = int.parse(t[4]);
        must(
          '${b.abs()} ${b.abs() == 1 ? 'column' : 'columns'} to the '
          '${b < 0 ? 'left' : 'right'}',
        );
        mustNot(b < 0 ? 'right' : 'left');
      } else {
        mustNot('left');
        mustNot('right');
      }
    case 'diag':
      must(other());
      must('same diagonal');
    case 'dist':
      final steps = int.parse(t[3]);
      must(other());
      must('exactly $steps ${steps == 1 ? 'step' : 'steps'} from');
    case 'with':
      must(other());
      must('in the same area as');
      denial(false);
    case 'notwith':
      must(other());
      must('not in the same area as');
    case 'samegrid':
      must(other());
      must('on the same grid as');
    case 'samepos':
      must(other());
      must('same position');
      must('another grid');
    case 'alone':
      must('alone in');
      mustNot('with');
    case 'alonewith':
      must('alone with');
      for (final id in t.sublist(2)) {
        must(n.person[id]!);
      }
      // Nobody is named who is not in the clue.
      for (final entry in n.person.entries) {
        if (!t.sublist(2).contains(entry.key) && entry.key != t[0]) {
          mustNot(entry.value);
        }
      }
    case 'others':
      final count = int.parse(t[3]);
      final one = count <= 1;
      final gendered = t[2] == 'm' || t[2] == 'f';
      // Anyone, when the thing may be among them, has no noun: "had
      // exactly 2 others", "had nobody else".
      final bare = !gendered && thing != null && t[2] == 'any';
      if (bare) {
        must(count == 0 ? 'had nobody else' : 'had exactly $count other');
        if (count > 0) must('Counting $thing, ');
      } else {
        must(count == 0 ? 'had no other' : 'had exactly $count other');
        must(switch (t[2]) {
          'm' => one ? story.man : story.men,
          'f' => one ? story.woman : story.women,
          _ => one ? story.one! : story.ones!,
        });
      }
      if (t[2].startsWith('!')) {
        must('without');
        must(t[2].substring(1));
      } else if (t[2].length > 1 && t[2] != 'any') {
        must('with ');
        mustNot('without');
        must(t[2]);
      }
    default:
      out.add('no words known for "${t[1]}"');
  }
  return out;
}

/// The witness reads the sentences of the classic telling, of the cats
/// about the mouse, and of Christmas about what is lost; what a thing
/// adds to the everyday sentences is checked in
/// test/engine/finds_test.dart.
final Find classic = detectiveFinds.first;
final Find mouse = catFinds.first;

void main() {
  for (final (Story story, Mode mode, Find? about) in <(Story, Mode, Find?)>[
    (Story.detective, Mode.detective, classic),
    (Story.cats, Mode.cat, mouse),
    (Story.christmas, Mode.christmas, null),
  ]) {
    test('GEN-041 W1 to W6 every shipped sentence says what its clue means '
        '(${story.name})', () {
      _readAll(
        story == Story.christmas
            ? <Shipped>[
                for (final text in christmasPackCases) Shipped(Tier.hard, text),
              ]
            : shipped(),
        story,
        mode,
        about,
        everyday: story != Story.christmas,
      );
    });
  }

  test('GEN-041 W1 on two grids a row or column says "of her grid"', () {
    var seen = 0;
    for (final s in shipped()) {
      if (s.c.grids.length < 2) continue;
      for (var i = 0; i < s.c.clues.length; i++) {
        final notation = s.oracle.clueLines[i];
        if (!RegExp(r' is (not )?(row|col) \d').hasMatch(notation)) continue;
        final plain = describeClue(s.c, s.c.clues[i]).replaceAll('**', '');
        expect(plain, matches(RegExp(r'of (his|her) grid\.$')), reason: '$s');
        seen++;
      }
    }
    expect(seen, greaterThan(0));
  });

  _checkerTest();
}

/// Reads every statement of [cases] told in [mode] (about [about]) with
/// the words of [story].
void _readAll(
  List<Shipped> cases,
  Story story,
  Mode mode,
  Find? about, {
  required bool everyday,
}) {
  final kinds = <String>{};
  var read = 0;
  for (final s in cases) {
    final names = Names(s.text)..cats = story == Story.cats;
    final clues = <(String, String)>[
      for (var i = 0; i < s.c.clues.length; i++)
        (s.oracle.clueLines[i], describeClue(s.c, s.c.clues[i], mode, about)),
      for (var i = 0; i < s.c.extras.length; i++)
        (s.oracle.extraLines[i], describeClue(s.c, s.c.extras[i], mode, about)),
    ];
    for (final (notation, sentence) in clues) {
      final plain = sentence.replaceAll('**', '');
      // The two-grid tail "of her grid" is checked on its own below.
      expect(
        faults(names, notation, plain, story),
        isEmpty,
        reason: '$s: "$notation" reads "$plain"',
      );
      // One sentence, ending in a full stop, with balanced bold marks.
      expect(plain, endsWith('.'), reason: '$s');
      expect('**'.allMatches(sentence).length.isEven, isTrue, reason: '$s');
      final t = notation.split(' ');
      kinds.add(t[0] == '*' ? '* ${t[1]}' : t[1]);
      read++;
    }
  }
  expect(read, greaterThan(everyday ? 4000 : 1000));
  // Every family the generator draws was read (at Christmas, those that
  // need no second grid).
  expect(
    kinds,
    containsAll(<String>[
      if (everyday) ...<String>['samegrid', 'samepos'],
      'is',
      'dir',
      'offset',
      'diag',
      'dist',
      'with',
      'notwith',
      'alone',
      'alonewith',
      'others',
      'only',
      '* count',
      '* more',
      '* group',
    ]),
  );
}

void _checkerTest() {
  test('GEN-041 the checker itself notices a wrong sentence', () {
    // A guard on the test: each of these must be reported.
    final n = Names('''
area K Kitchen
area G Garden
kind c sit stool
kind t block small table
person A Anna f
person B Ben m
silent V Vera f
''');
    void wrong(String notation, String sentence) => expect(
      faults(n, notation, sentence),
      isNotEmpty,
      reason: '"$sentence" was accepted for "$notation"',
    );
    void right(String notation, String sentence) => expect(
      faults(n, notation, sentence),
      isEmpty,
      reason: '"$sentence" was refused for "$notation"',
    );
    right('A dir B -1 0', 'She was in a row above Ben.');
    wrong('A dir B -1 0', 'She was in a row below Ben.');
    wrong('A dir B 1 0', 'She was in a row above Ben.');
    right('A dir B 0 -1', 'She was in a column to the left of Ben.');
    wrong('A dir B 0 1', 'She was in a column to the left of Ben.');
    wrong('A dir B -1 -1', 'She was above and to the right of Ben.');
    right('B offset A 2 *', 'He was exactly 2 rows below Anna.');
    wrong('B offset A -2 *', 'He was exactly 2 rows below Anna.');
    wrong('B offset A 2 *', 'He was exactly 1 row below Anna.');
    wrong('B offset A * 1', 'He was exactly 1 column to the left of Anna.');
    right('A is in K', 'She was in the Kitchen.');
    wrong('A is in K', 'She was in the Garden.');
    wrong('A is in K', 'She was not in the Kitchen.');
    wrong('A is not in K', 'She was in the Kitchen.');
    wrong('A is in K', 'He was in the Kitchen.');
    wrong('B is in K', 'She was in the Kitchen.');
    right('A is col 3', 'She was in column 3.');
    wrong('A is col 3', 'She was in column 2.');
    wrong('A is col 3', 'She was in column C.');
    wrong('A is row 3', 'She was in row 2.');
    wrong('A is on c', 'She was beside a stool.');
    wrong('A is beside t', 'She was beside a stool.');
    right('* more K G', 'More people were in the Kitchen than in the Garden.');
    wrong('* more G K', 'More people were in the Kitchen than in the Garden.');
    wrong('* count 2 on c', 'Exactly 3 people were on a stool.');
    right('A others m 0', 'She had no other man in her area.');
    wrong('A others m 1', 'She had no other man in her area.');
    wrong('A others f 2', 'She had exactly 2 other men in her area.');
    wrong('A with B', 'She was not in the same area as Ben.');
    wrong('A notwith B', 'She was in the same area as Ben.');
    wrong('A alonewith B', 'She was alone with Ben and Vera in her area.');
    wrong(
      'A dist B 3',
      'She was exactly 2 steps from Ben (rows plus columns).',
    );
    wrong('A alone', 'She was alone with Ben in her area.');
    // W6: each story's own folk.
    void story(Story s, String notation, String sentence, {bool ok = true}) {
      // The lost star is read only by the Christmas story.
      final found = faults(_withStar(n), notation, sentence, s);
      expect(found.isEmpty, ok, reason: '${s.name}: "$sentence" $found');
    }

    story(Story.cats, 'A others m 0', 'She had no other male in her area.');
    story(
      Story.cats,
      'A others m 0',
      'She had no other man in her area.',
      ok: false,
    );
    story(
      Story.cats,
      '* count 2 on c',
      'Counting the mouse, exactly 2 were on a stool.',
    );
    story(
      Story.cats,
      '* count 2 on c',
      'Exactly 2 cats were on a stool.',
      ok: false,
    );
    story(
      Story.cats,
      'A is line row c',
      'She had a stool in her row, but was not on it.',
    );
    story(
      Story.cats,
      'A is line row c',
      'She had a stool in her row.',
      ok: false,
    );
    story(Story.cats, 'A is line row t', 'She had a small table in her row.');
    story(Story.cats, '* group f on c', 'Every female was on a stool.');
    story(Story.christmas, '* group m on c', 'Every boy was on a stool.');
    story(
      Story.christmas,
      '* group m on c',
      'Every man was on a stool.',
      ok: false,
    );
    story(
      Story.christmas,
      '* count 2 on c',
      'Counting the star, exactly 2 were on a stool.',
    );
    story(
      Story.christmas,
      'A only on c',
      'She was the only character who was on a stool; the star was not on a '
          'stool.',
    );
    story(
      Story.christmas,
      'A only on c',
      'She was the only person who was on a stool.',
      ok: false,
    );
  });
}

/// The checker's little case, losing a star at Christmas.
Names _withStar(Names n) => n..lost = 'star';
