// The cats' names (owner, 2026-12-14, input/21.jpeg: "cats get common cat
// names in each language, matched to the heads").
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/cat_names.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/lessons/lessons.dart';

/// The first letter of [name] without its accent (Ámbar: A).
String letterOf(String name) {
  const plain = <String, String>{'Á': 'A', 'Í': 'I', 'É': 'E', 'Ó': 'O'};
  final first = name.substring(0, 1);
  return plain[first] ?? first;
}

void main() {
  test('a cat is named by its letter and sex, the letter first', () {
    for (var n = 0; n < 12; n++) {
      final id = String.fromCharCode(65 + n);
      expect(catNameOf(id, Gender.female)![0], id);
      expect(catNameOf(id, Gender.male)![0], id);
    }
    expect(catNameOf('A', Gender.female), 'Amber', reason: 'the ginger');
    expect(catNameOf('M', Gender.male), isNull);
    expect(catNames.toSet(), hasLength(24));
  });

  test('no cat has the name of a person of any mode', () {
    final people = <String>{};
    for (final pack in <List<String>>[
      ...casePacks.values,
      christmasPackCases,
      catPackCases,
      for (final l in lessons) <String>[l.text],
    ]) {
      for (final text in pack) {
        for (final p in parseCase(text).people) {
          people.add(p.name);
        }
      }
    }
    expect(people.intersection(catNames.toSet()), isEmpty);
  });

  test('a cat case opened in Cats mode shows the cats, the mouse its own', () {
    final c = parseCase(catPackCases.first);
    final cats = catCast(c);
    expect(cats.solution, c.solution);
    for (var p = 0; p < c.people.length; p++) {
      final was = c.people[p];
      final now = cats.people[p];
      expect(now.id, was.id);
      expect(now.gender, was.gender);
      expect(now.traits, was.traits);
      expect(now.name, was.isSilent ? was.name : catNameOf(was.id, was.gender));
    }
  });

  test('the Romanian cats drop the names the owner rejected (2026-12-14)', () {
    const rejected = <String>{
      'Bianca', 'Ema', 'Ionuț', 'Iris', 'Jasmina', 'Jimmy', //
    };
    final ro = wordings[Language.ro]!;
    final said = <String>{
      for (final english in catNames)
        ro.personName(
          Person(
            id: english[0],
            name: english,
            gender: catWomen.contains(english) ? Gender.female : Gender.male,
          ),
        ),
    };
    expect(said.intersection(rejected), isEmpty);
    expect(said, containsAll(<String>['Alună', 'Bomboană', 'Isteț', 'Leuț']));
  });

  test('every language names every cat, from its letter, all different', () {
    for (final MapEntry(key: language, value: w) in wordings.entries) {
      final said = <String>{};
      for (final english in catNames) {
        final id = english[0];
        final cat = Person(
          id: id,
          name: english,
          gender: catWomen.contains(english) ? Gender.female : Gender.male,
        );
        final name = w.personName(cat);
        expect(letterOf(name), id, reason: '${language.name} $english');
        said.add(name);
      }
      expect(said, hasLength(24), reason: language.name);
    }
  });
}
