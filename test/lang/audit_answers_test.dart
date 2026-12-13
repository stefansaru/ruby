// The owner's answers on the gameplay audit of 2026-12-12 (TODO.md, "go
// ahead with the findings", "Owner's answers"; the findings in
// output/audit_2026-12-12/audit_report.md and C_words.md): the English
// prepositions, the card line "People can be on it.", the stairs, the
// Parcels Office, the en-US cafeteria counter, "Statement:", "Column 4
// downstairs", the joined Christmas rule, and the proposed fixes of the
// other languages.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/lang/base.dart';
import 'package:ruby/engine/lang/en/en_statements.dart'
    show enGridWhere, enPlural;
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/lang/ro/ro_names.dart' show roGridAt, roGrids;
import 'package:ruby/engine/story.dart';

String form(
  Language l,
  NameKind kind,
  String key,
  String which, {
  String? place,
}) => wordings[l]!.forms(kind, key, place: place)[which]!;

void main() {
  group('English (owner, 2026-12-12)', () {
    test('the areas one is "at" or "on": the Bus Stop, the Roofs, the '
        'Landing, the Canal Side, the Boulevard, the Avenue, the Base '
        'Station, the Fire Circle; on the Sand and the Forecourt, at the '
        'Market (owner, 2026-12-13)', () {
      for (final l in <Language>[Language.enGb, Language.enUs]) {
        String at(String key) => form(l, NameKind.area, key, 'in');
        expect(at('Bus Stop'), 'at the Bus Stop');
        expect(at('Roofs'), 'on the Roofs');
        expect(at('Landing'), 'on the Landing');
        expect(at('Canal Side'), 'on the Canal Side');
        expect(at('Boulevard'), 'on the Boulevard');
        expect(at('Avenue'), 'on the Avenue');
        // The Base Station is the Car Park since 2026-12-13 (GEN-103).
        expect(
          at('Car Park'),
          l == Language.enGb ? 'in the Car Park' : 'in the Parking Lot',
        );
        expect(at('Piste'), 'on the Piste');
        expect(at('Fire Ring'), 'at the Fire Circle');
        expect(at('Forecourt'), 'on the Forecourt');
        expect(at('Sand'), 'on the Sand');
        expect(at('Market'), 'at the Market');
        expect(at('Parcels'), 'in the Parcels Office');
      }
    });

    test('German says "auf dem Sand", not "im Sand" (2026-12-13)', () {
      expect(form(Language.de, NameKind.area, 'Sand', 'in'), 'auf dem Sand');
    });

    test('the steps object is the "stairs", a plural; its id stays', () {
      for (final l in <Language>[Language.enGb, Language.enUs]) {
        expect(wordings[l]!.name(NameKind.object, 'steps'), 'stairs');
        expect(form(l, NameKind.object, 'steps', 'a'), 'some stairs');
      }
      expect(enPlural('stairs'), 'stairs');
    });

    test('en-US: the Cafeteria and its cafeteria counter', () {
      final us = wordings[Language.enUs]!;
      expect(us.name(NameKind.area, 'Canteen'), 'Cafeteria');
      expect(us.name(NameKind.object, 'canteen counter'), 'cafeteria counter');
      expect(
        wordings[Language.enGb]!.name(NameKind.object, 'canteen counter'),
        'canteen counter',
      );
    });

    test('a line of a grid: "downstairs", "on the Ground Floor", "in the Old '
        'Town"', () {
      expect(enGridWhere('Downstairs'), ' downstairs');
      expect(enGridWhere('Upstairs'), ' upstairs');
      expect(enGridWhere('Downtown'), ' downtown');
      expect(enGridWhere('Ground Floor'), ' on the Ground Floor');
      expect(enGridWhere('Upper Deck'), ' on the Upper Deck');
      expect(enGridWhere('Old Town'), ' in the Old Town');
      expect(enGridWhere('Front Cars'), ' in the Front Cars');
    });
  });

  test('the card line says "be on it", not "stand", in every language', () {
    const stand = <String>['stand', 'ponerse', 'se tenir', 'stać'];
    for (final l in Language.values) {
      final line = (wordings[l]! as WordingBase).objectUse(
        ObjectUse.standOn,
        Mode.detective,
        'stool',
      );
      for (final word in stand) {
        expect(line, isNot(contains(word)), reason: '${l.code}: $line');
      }
    }
    String on(Language l) => (wordings[l]! as WordingBase).objectUse(
      ObjectUse.standOn,
      Mode.detective,
      'stool',
    );
    expect(on(Language.enGb), 'People can be on it.');
    expect(on(Language.es), 'Las personas pueden estar encima.');
    expect(on(Language.fr), 'Les personnes peuvent être dessus.');
    expect(on(Language.pl), 'Ludzie mogą być na nim.');
  });

  group('the other languages (owner, 2026-12-12: every proposed fix)', () {
    test('French and Italian: on the Landing; Italian on the quay and "in '
        'Strada"; French on the Sea', () {
      expect(
        form(Language.fr, NameKind.area, 'Landing', 'dans'),
        'sur le Palier',
      );
      expect(form(Language.fr, NameKind.area, 'Sea', 'dans'), 'sur la Mer');
      expect(
        form(Language.it, NameKind.area, 'Landing', 'dove'),
        'sul Pianerottolo',
      );
      expect(
        form(Language.it, NameKind.area, 'Loading Bay', 'dove'),
        'sulla Banchina',
      );
      expect(form(Language.it, NameKind.area, 'Street', 'dove'), 'in Strada');
    });

    test('Spanish: the Muelle de carga and the Círculo del fuego', () {
      expect(
        form(Language.es, NameKind.area, 'Loading Bay', 'en'),
        'en el Muelle de carga',
      );
      expect(
        form(Language.es, NameKind.area, 'Fire Ring', 'en'),
        'en el Círculo del fuego',
      );
    });

    test('German: the Serviceschalter; at the pond and the lake (ChatGPT and '
        'Gemini agreed)', () {
      expect(
        wordings[Language.de]!.name(NameKind.object, 'service desk'),
        'Serviceschalter',
      );
      expect(form(Language.de, NameKind.area, 'Pond', 'in'), 'am Teich');
      expect(form(Language.de, NameKind.area, 'Lake', 'in'), 'am See');
    });

    test('Portugal: the Bistro and the Cais (ChatGPT and Gemini agreed)', () {
      expect(
        form(Language.ptPt, NameKind.area, 'Bistro', 'em', place: 'paris'),
        'no Bistro',
      );
      expect(
        form(Language.ptPt, NameKind.area, 'Platform 2', 'em'),
        'no Cais 2',
      );
      expect(
        form(Language.ptBr, NameKind.area, 'Platform 2', 'em'),
        'na Plataforma 2',
      );
    });

    test('Romanian: the tab and the sentence say one name; the art room; '
        'the kitchen counter; a grid said with no "grila"', () {
      String said(String key) =>
          form(Language.ro, NameKind.area, key, 'în propoziție');
      expect(said('Sleeper'), 'în **cușete**');
      expect(said('Clock Square'), 'în **piață**');
      expect(said('Back Yard'), 'în **curte**');
      expect(said('Paint Room'), 'în **atelierul de pictură**');
      expect(said('Second Class'), 'în **clasa a doua**');
      expect(
        form(Language.ro, NameKind.area, 'Waiting Room', 'etichetă'),
        'Sală de așteptare',
      );
      expect(
        wordings[Language.ro]!.name(NameKind.object, 'kitchen corner counter'),
        'tejghea de bucătărie',
      );
      expect(
        form(Language.ro, NameKind.grid, 'Front Cars', 'pe'),
        'în vagoanele din față',
      );
      expect(
        form(Language.ro, NameKind.grid, 'Downstairs', 'de pe'),
        'de la parter',
      );
      // Every grid the Romanian names has its place words.
      expect(roGridAt.keys.toSet(), containsAll(roGrids.keys));
    });

    test('the glossary card of "in" names "on" too', () {
      final titles = <Language, String>{
        Language.enGb: 'In / on / at',
        Language.de: 'In / auf / an',
        Language.fr: 'Dans / sur / à',
        Language.it: 'In / su / a',
        Language.ro: 'În / pe / la',
      };
      for (final MapEntry(:key, :value) in titles.entries) {
        expect(wordings[key]!.termTitle('in'), value, reason: key.code);
      }
    });
  });
}
