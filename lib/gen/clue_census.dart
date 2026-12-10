/// The clue census (TODO 5, 2026-12-10, night): which families of
/// statement the engine can hold, and how often each is drawn over the
/// shipped packs. A family is a `Clue` subtype with the kind of its
/// `CellTest` (and, for a relation, its `RelKind` and axes), named as the
/// case text writes it. `tool/clue_census.dart` prints the table that
/// docs/testing/ClueCensus.md holds; test/gen/clue_census_test.dart holds
/// the classifier to every clue of every pack.
library;

import '../engine/case_text.dart';
import '../engine/clue.dart';
import '../engine/story.dart';
import 'gen_check.dart' show titleModeOf;

/// The kinds of test on one square, named as the case text writes them;
/// "in" is one area, "in|" two or more (`Family.eitherArea`).
const List<String> testKinds = <String>[
  'in', 'in|', 'on', 'beside', 'beside x1', 'beside x2', 'beside x3', //
  'front door', 'front window', 'row', 'col', 'grid', 'border', 'corner', //
  'areacorner', 'sees', 'line row', 'line col', //
];

/// The kind of [t]: one of [testKinds], "not " before it for a negated one.
String testKind(CellTest t) => switch (t) {
  Not(:final CellTest inner) => 'not ${testKind(inner)}',
  InArea(:final Set<int> areas) => areas.length == 1 ? 'in' : 'in|',
  OnKind() => 'on',
  BesideKind(:final int? exactly) =>
    exactly == null ? 'beside' : 'beside x$exactly',
  FrontOf(:final bool door) => door ? 'front door' : 'front window',
  InRow() => 'row',
  InCol() => 'col',
  InGrid() => 'grid',
  OnBorder() => 'border',
  GridCorner() => 'corner',
  AreaCorner() => 'areacorner',
  Sees() => 'sees',
  LineHas(:final bool row) => row ? 'line row' : 'line col',
};

/// The clue words that take a test, as the case text writes them.
const List<String> testClueWords = <String>[
  'is', 'only', 'allothers', 'count', 'group', //
];

/// The families without a test.
const List<String> plainFamilies = <String>[
  'dir (one axis)', 'dir (both axes)', //
  'offset (one axis)', 'offset (both axes)', //
  'diag', 'with', 'notwith', 'samegrid', 'samepos', 'dist', //
  'alone', 'alonewith', 'others any', 'others m|f', 'others look', 'more', //
];

/// Every family the engine can hold: each test word with each test kind,
/// plain and negated, then the plain families. "beside x1" and "beside x3"
/// stand for "on exactly 1 (3) sides" (`BesideKind.exactly`).
List<String> get everyFamily => <String>[
  for (final word in testClueWords)
    for (final kind in testKinds) ...<String>['$word $kind', '$word not $kind'],
  ...plainFamilies,
];

/// The family of [clue], one of [everyFamily]. A negated clue is never
/// stored in a case (the case text has no word for it) and is named by its
/// inner one.
String familyOf(Clue clue) => switch (clue) {
  Is(:final CellTest test) => 'is ${testKind(test)}',
  OnlyOne(:final CellTest test) => 'only ${testKind(test)}',
  AllOthers(:final CellTest test) => 'allothers ${testKind(test)}',
  Count(:final CellTest test) => 'count ${testKind(test)}',
  Group(:final CellTest test) => 'group ${testKind(test)}',
  Rel(:final RelKind kind, :final int? a, :final int? b) => switch (kind) {
    RelKind.direction => a != 0 && b != 0 ? 'dir (both axes)' : 'dir (one axis)',
    RelKind.offset =>
      a != null && b != null ? 'offset (both axes)' : 'offset (one axis)',
    RelKind.diagonal => 'diag',
    RelKind.sameArea => 'with',
    RelKind.notSameArea => 'notwith',
    RelKind.sameGrid => 'samegrid',
    RelKind.samePosition => 'samepos',
    RelKind.distance => 'dist',
  },
  Alone() => 'alone',
  AloneWith() => 'alonewith',
  Others(:final Selector who) => who.gender != null
      ? 'others m|f'
      : who.trait != null
      ? 'others look'
      : 'others any',
  More() => 'more',
  Negated(:final Clue inner) => familyOf(inner),
};

/// How often one family is drawn: on the cards and as extras, by mode.
class FamilyCount {
  int clues = 0;
  int extras = 0;
  final Map<Mode, int> byMode = <Mode, int>{};
  int get total => clues + extras;
}

/// The census over the case texts it is given: a count per family of
/// [everyFamily] (zero for a family never drawn) and the whole.
class ClueCensus {
  ClueCensus(Iterable<String> texts) {
    for (final f in everyFamily) {
      counts[f] = FamilyCount();
    }
    for (final text in texts) {
      final c = parseCase(text);
      final mode = titleModeOf(c.id);
      cases++;
      void add(Clue clue, {required bool extra}) {
        final n = counts.putIfAbsent(familyOf(clue), FamilyCount.new);
        if (extra) {
          n.extras++;
        } else {
          n.clues++;
        }
        if (mode != null) n.byMode[mode] = (n.byMode[mode] ?? 0) + 1;
        statements++;
      }

      for (final clue in c.clues) {
        add(clue, extra: false);
      }
      for (final clue in c.extras) {
        add(clue, extra: true);
      }
    }
  }

  final Map<String, FamilyCount> counts = <String, FamilyCount>{};
  int cases = 0;
  int statements = 0;

  /// The families never drawn.
  List<String> get neverDrawn => <String>[
    for (final MapEntry(:key, :value) in counts.entries)
      if (value.total == 0) key,
  ];

  /// The families drawn, but in fewer than one statement in a hundred.
  List<String> get rare => <String>[
    for (final MapEntry(:key, :value) in counts.entries)
      if (value.total > 0 && value.total * 100 < statements) key,
  ];

  /// The share of [family] in every statement, in percent.
  double share(String family) =>
      statements == 0 ? 0 : counts[family]!.total * 100 / statements;
}

/// The census as a Markdown table, the families drawn most first, then
/// the ones never drawn grouped by their clue word.
String renderCensus(ClueCensus census) {
  final b = StringBuffer();
  final drawn = census.counts.entries
      .where((MapEntry<String, FamilyCount> e) => e.value.total > 0)
      .toList()
    ..sort(
      (MapEntry<String, FamilyCount> x, MapEntry<String, FamilyCount> y) =>
          y.value.total.compareTo(x.value.total),
    );
  b
    ..writeln(
      '| Family | Detective | Cats | Christmas | Cards | Extras | All | Share |',
    )
    ..writeln('|---|---:|---:|---:|---:|---:|---:|---:|');
  for (final MapEntry(:key, :value) in drawn) {
    final share = census.share(key).toStringAsFixed(2);
    b.writeln(
      '| `$key` | ${value.byMode[Mode.detective] ?? 0} | '
      '${value.byMode[Mode.cat] ?? 0} | ${value.byMode[Mode.christmas] ?? 0} '
      '| ${value.clues} | ${value.extras} | ${value.total} | $share% |',
    );
  }
  b
    ..writeln()
    ..writeln(
      '${census.cases} cases, ${census.statements} statements '
      '(${drawn.length} families drawn of ${census.counts.length}).',
    )
    ..writeln()
    ..writeln('Drawn in fewer than one statement in a hundred:')
    ..writeln();
  for (final f in census.rare) {
    b.writeln(
      '- `$f`: ${census.counts[f]!.total} '
      '(${census.share(f).toStringAsFixed(2)}%)',
    );
  }
  b
    ..writeln()
    ..writeln('Never drawn, by clue word:')
    ..writeln();
  final never = census.neverDrawn;
  for (final word in <String>[...testClueWords, '']) {
    final mine = <String>[
      if (word.isEmpty)
        for (final f in never)
          if (!testClueWords.any((String w) => f.startsWith('$w '))) f,
      if (word.isNotEmpty)
        for (final f in never)
          if (f.startsWith('$word ')) f.substring(word.length + 1),
    ];
    if (mine.isEmpty) continue;
    b.writeln(
      '- ${word.isEmpty ? 'without a test' : '`$word`'}: '
      '${mine.map((String f) => '`$f`').join(', ')}',
    );
  }
  return b.toString();
}
