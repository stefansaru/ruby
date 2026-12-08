// The campaign of 2026-12-02 (TODO 172), part A: a machine sweep of every
// case and lesson. Run only when RUBY_CAMPAIGN is set; each
// sweep_shard_N_test.dart sweeps one share of the cases and writes its
// findings as JSON lines for the report (output/campaign_2026-12-02).
//
// Checked apart from the code that made the hints where it can be: a
// hint step's removals are set against what the player has been told
// before it (the board and the earlier steps), by the rule or statement
// the step cites, re-derived here.
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/atoms.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/clue.dart';
import 'package:ruby/engine/exact_solver.dart';
import 'package:ruby/engine/hint_story.dart';
import 'package:ruby/engine/logic_solver.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/session.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/engine/wrong_square.dart';
import 'package:ruby/lessons/lessons.dart';

const int sweepShards = 6;

/// Every case: (folder, text, story).
List<(String, String, Mode)> sweepCases() => <(String, String, Mode)>[
  for (final l in lessons) ('lessons', l.text, Mode.detective),
  for (final e in casePacks.entries)
    for (final t in e.value) (e.key, t, Mode.detective),
  for (final t in christmasPackCases) ('christmas', t, Mode.christmas),
  // The Cats pack (GEN-061), told as cats.
  for (final t in catPackCases) ('cat', t, Mode.cat),
];

String _plain(String s) => s.replaceAll('**', '');

final RegExp _bold = RegExp(r'\*\*(.+?)\*\*');
final RegExp _squareRe = RegExp(r'column (\d+), row (\d+)');
final RegExp _lineRe = RegExp(r'\b([Rr]ow|[Cc]olumn) (\d+)\b');

class _Sweep {
  _Sweep(this.out, this.allNames);
  final IOSink out;
  final Set<String> allNames;
  final Map<String, int> counts = <String, int>{};
  int walks = 0;
  int boards = 0;
  int wrongs = 0;
  int tickBoards = 0;

  void find(
    String sev,
    String kind,
    CaseDef c,
    String tier, {
    String board = '',
    String person = '',
    String text = '',
    String detail = '',
    int? step,
    int? of,
  }) {
    counts['$sev $kind'] = (counts['$sev $kind'] ?? 0) + 1;
    out.writeln(
      jsonEncode(<String, Object?>{
        'sev': sev,
        'kind': kind,
        'case': c.id,
        'tier': tier,
        'title': c.title,
        'board': board,
        'person': person,
        'step': step,
        'of': of,
        'text': text,
        'detail': detail,
      }),
    );
  }
}

String _board(CaseDef c, List<int> pos) => <String>[
  for (var p = 0; p < pos.length; p++)
    if (pos[p] >= 0) '${c.people[p].name}@${c.cellLabel(pos[p])}',
].join(' ');

/// The person a bold word names, or -1.
int _personOf(CaseDef c, Mode mode, String word) {
  final w = word.toLowerCase();
  for (var p = 0; p < c.people.length; p++) {
    if (pieceTitle(c, p, mode).toLowerCase() == w) return p;
  }
  return -1;
}

/// A full placement with everyone in [k], nobody clashing, [q] on [x],
/// for which [ok] holds. True: found; false: none; null: gave up.
bool? _witness(
  CaseDef c,
  List<Set<int>> k,
  int q,
  int x,
  bool Function(List<int>) ok, {
  int budget = 200000,
}) {
  final n = c.people.length;
  final pos = List<int>.filled(n, -1)..[q] = x;
  final order = <int>[
    for (var p = 0; p < n; p++)
      if (p != q) p,
  ]..sort((int a, int b) => k[a].length.compareTo(k[b].length));
  var left = budget;
  var gaveUp = false;
  bool go(int d) {
    if (left-- <= 0) {
      gaveUp = true;
      return false;
    }
    if (d == order.length) return ok(pos);
    final p = order[d];
    next:
    for (final y in k[p]) {
      for (var r = 0; r < n; r++) {
        if (pos[r] >= 0 && (pos[r] == y || c.clash(pos[r], y))) continue next;
      }
      pos[p] = y;
      if (go(d + 1)) return true;
      pos[p] = -1;
      if (gaveUp) return false;
    }
    return false;
  }

  if (!k[q].contains(x)) return false;
  final found = go(0);
  if (found) return true;
  return gaveUp ? null : false;
}

bool _inLine(CaseDef c, (int, bool, int) l, int x) {
  final cell = c.cells[x];
  return cell.grid == l.$1 && (l.$2 ? cell.row : cell.col) == l.$3;
}

/// What one walk is checked for. [pos] is the board the hint was asked on.
void _checkWalk(
  _Sweep sw,
  CaseDef c,
  String tier,
  Mode mode,
  List<int> pos,
  Hint h,
  HintWalk walk,
  String origin,
) {
  final board = '$origin: ${_board(c, pos)}';
  final who = c.people[h.person].name;
  final n = c.people.length;
  void find(
    String sev,
    String kind,
    String detail, {
    int? step,
    String text = '',
  }) => sw.find(
    sev,
    kind,
    c,
    tier,
    board: board,
    person: who,
    text: text,
    detail: detail,
    step: step,
    of: walk.steps.length,
  );

  // Reaches exactly one square, the answer.
  final last = walk.steps.last.left;
  if (walk.fallback) {
    find(
      'S2',
      'walk ends on "Only this square is left" without a reason',
      'fallback; liar=${c.liar}',
    );
  } else if (last.length != 1 || last.first != c.solution![h.person]) {
    find('S1', 'walk does not end on the one square', 'left=${last.length}');
  }
  if (walk.steps.length > 12) {
    find('S3', 'walk longer than 12 steps', '${walk.steps.length} steps');
  }
  // A sentence said twice anywhere in the walk.
  final seen = <String, int>{};
  for (var i = 0; i < walk.steps.length; i++) {
    final t = walk.steps[i].text;
    if (seen.containsKey(t)) {
      find(
        'S3',
        'sentence repeated later in the same walk',
        'steps ${seen[t]! + 1} and ${i + 1}',
        step: i + 1,
        text: t,
      );
    }
    seen[t] = i;
  }

  // The player's knowledge: the board (crossed squares), then what each
  // step told. Strict: only removals told; lenient: also the marks shown
  // for somebody else with an earlier step.
  final placed = <int, int>{
    for (var q = 0; q < n; q++)
      if (pos[q] >= 0) q: pos[q],
  };
  List<Set<int>> start() => <Set<int>>[
    for (var q = 0; q < n; q++)
      if (placed.containsKey(q))
        <int>{placed[q]!}
      else
        <int>{
          for (var x = 0; x < c.cells.length; x++)
            if (c.canOccupy(x) &&
                !placed.containsValue(x) &&
                !placed.values.any((int y) => c.clash(x, y)))
              x,
        },
  ];
  _placedNow = placed.keys.toSet();
  final strict = start();
  final lenient = start();
  final lie = h.lie;
  Clue clueAt(int i) => i == lie ? negate(c.clues[i]) : c.clues[i];

  for (var i = 0; i < walk.steps.length; i++) {
    final s = walk.steps[i];
    final text = s.text;
    final plain = _plain(text);
    if (plain.length > 200) {
      find(
        'S4',
        'hint sentence over 200 characters',
        '${plain.length} chars',
        step: i + 1,
        text: text,
      );
    }
    // Bold words: people of the case, else a name from another case.
    final bolds = <String>[for (final m in _bold.allMatches(text)) m.group(1)!];
    for (final b in bolds) {
      if (_personOf(c, mode, b) >= 0) continue;
      if (sw.allNames.contains(b)) {
        final isArea = c.areas.any((AreaDef a) => a.name == b);
        final isKind = c.kinds.any((ObjectKind k) => k.name == b);
        if (!isArea && !isKind) {
          find(
            'S1',
            'hint names a person who is not in the case',
            b,
            step: i + 1,
            text: text,
          );
        }
      }
    }
    // Squares and lines named against squares and lines lit.
    final namedSquares = <(int, int)>{
      for (final m in _squareRe.allMatches(plain))
        (int.parse(m.group(1)!) - 1, int.parse(m.group(2)!) - 1),
    };
    final rest = plain.replaceAll(_squareRe, '#');
    final namedLines = <(bool, int)>{
      for (final m in _lineRe.allMatches(rest))
        (m.group(1)!.toLowerCase() == 'row', int.parse(m.group(2)!) - 1),
    };
    final litLines = <(bool, int)>{for (final l in s.lines) (l.$2, l.$3)};
    final litSquares = <(int, int)>{
      for (final x in s.squares) (c.cells[x].col, c.cells[x].row),
      if (s.spot != null) (c.cells[s.spot!].col, c.cells[s.spot!].row),
    };
    for (final l in namedLines) {
      if (!litLines.contains(l)) {
        find(
          'S3',
          'line named in the hint is not lit',
          '${l.$1 ? 'row' : 'column'} ${l.$2 + 1}; lit=$litLines',
          step: i + 1,
          text: text,
        );
      }
    }
    for (final sq in namedSquares) {
      if (!litSquares.contains(sq)) {
        find(
          'S3',
          'square named in the hint is not lit',
          'column ${sq.$1 + 1}, row ${sq.$2 + 1}',
          step: i + 1,
          text: text,
        );
      }
    }
    if (s.technique != Technique.subset && s.cause != WalkCause.words) {
      for (final l in litLines) {
        if (!namedLines.contains(l)) {
          find(
            'S4',
            'line lit but not named in the hint',
            '${l.$1 ? 'row' : 'column'} ${l.$2 + 1}',
            step: i + 1,
            text: text,
          );
        }
      }
    }
    // Areas named and lit.
    for (final a in s.areas) {
      final name = c.areas[a].name;
      if (!plain.contains(name)) {
        final that = plain.contains(' area');
        if (!that) {
          find(
            'S4',
            'area lit but not named in the hint',
            name,
            step: i + 1,
            text: text,
          );
        }
      }
    }
    for (var a = 0; a < c.areas.length; a++) {
      if (bolds.contains(c.areas[a].name) && !s.areas.contains(a)) {
        // A person's area statement lights it; others may name it in passing.
        find(
          'S4',
          'area named in bold in the hint is not lit',
          c.areas[a].name,
          step: i + 1,
          text: text,
        );
      }
    }
    if (plain.contains('that area') && s.areas.isEmpty) {
      find(
        'S3',
        '"that area" said with no area lit',
        '',
        step: i + 1,
        text: text,
      );
    }
    for (var k = 0; k < c.kinds.length && s.cause != WalkCause.words; k++) {
      final name = c.kinds[k].name;
      // The name or its plural: a bold word that only begins with it is
      // another thing ("seat pair table", "rock pool", "sleigh bell").
      if (bolds.any(
            (String b) => b == name || b == '${name}s' || b == '${name}es',
          ) &&
          !c.cells.any(
            (Cell x) => x.kind == k && s.objects.contains(x.index),
          )) {
        find(
          'S4',
          'object named in the hint is not lit',
          name,
          step: i + 1,
          text: text,
        );
      }
    }
    // Hard to follow, by technique.
    switch (s.technique) {
      // 2026-12-02: a group step names its people, a dead end its
      // contradiction; only the old general sentences are found.
      case Technique.subset when plain.startsWith('A few'):
        find(
          'S3',
          'subset step does not say who the few people are',
          'group not named; ${s.lines.length} lines lit',
          step: i + 1,
          text: text,
        );
      case Technique.whatIf when !plain.startsWith('If '):
        find(
          'S3',
          'dead-end step: the contradiction is not shown',
          'squares=${[for (final x in s.squares) c.cellLabel(x)]}',
          step: i + 1,
          text: text,
        );
      case Technique.intersection:
        if (namedSquares.length > 3) {
          find(
            'S4',
            'crossing step names more than three squares',
            '${namedSquares.length} squares',
            step: i + 1,
            text: text,
          );
        }
      default:
    }
    if (s.cause == WalkCause.solver &&
        s.removed.isEmpty &&
        s.gone.values.every((Set<int> g) => g.isEmpty) &&
        s.technique != Technique.single &&
        s.technique != Technique.lastInLine &&
        s.technique != Technique.oneFreeSquare &&
        s.technique != Technique.subset) {
      find(
        'S4',
        'step takes nothing away that is shown',
        '${s.technique?.name}',
        step: i + 1,
        text: text,
      );
    }
    // The person a solver step is about: the first bold word that is one.
    var about = -1;
    for (final b in bolds) {
      about = _personOf(c, mode, b);
      if (about >= 0) break;
    }
    if (s.cause == WalkCause.solver &&
        const <Technique?>{
          Technique.single,
          Technique.lastInLine,
          Technique.intersection,
          Technique.whatIf,
        }.contains(s.technique) &&
        about >= 0 &&
        about != h.person &&
        !placed.containsKey(about) &&
        !s.others.containsKey(about)) {
      find(
        'S3',
        'hint is about someone whose squares are not shown',
        c.people[about].name,
        step: i + 1,
        text: text,
      );
    }

    // The dependency check: does what this step takes away follow from
    // what was told before it, by the rule or statement it cites?
    if (s.cause == WalkCause.solver || s.cause == WalkCause.ownStatement) {
      String? check(List<Set<int>> k) {
        final kk = <Set<int>>[for (final x in k) Set<int>.of(x)];
        kk[h.person] = kk[h.person].intersection(s.before);
        return _justify(c, s, kk, h.person, about, clueAt);
      }

      final loose = check(lenient);
      if (loose != null) {
        find(
          'S1',
          'step rests on a fact never shown before it',
          loose,
          step: i + 1,
          text: text,
        );
      } else {
        final tight = check(strict);
        if (tight != null) {
          find(
            'S2',
            'step rests on marks shown for someone else, never explained',
            tight,
            step: i + 1,
            text: text,
          );
        }
      }
    }
    // Apply what the step told.
    for (final k in <List<Set<int>>>[strict, lenient]) {
      k[h.person].removeAll(s.removed);
      s.gone.forEach((int q, Set<int> xs) => k[q].removeAll(xs));
      _implied(c, s, k, about);
    }
    s.others.forEach((int q, Set<int> xs) {
      lenient[q] = lenient[q].intersection(xs);
    });
  }
}

/// What a step says without marks: a placement takes its row and column
/// from everybody; a full line keeps its one person in it; a subset keeps
/// everybody else out of its lines.
void _implied(CaseDef c, WalkStep s, List<Set<int>> k, int about) {
  final n = c.people.length;
  switch (s.technique) {
    case Technique.single:
      if (about < 0 || s.squares.isEmpty) return;
      final x = s.squares.first;
      k[about] = <int>{x};
      for (var q = 0; q < n; q++) {
        if (q != about) k[q].removeWhere((int y) => y == x || c.clash(x, y));
      }
    case Technique.lastInLine:
      if (about < 0 || s.lines.isEmpty) return;
      k[about].removeWhere((int x) => !_inLine(c, s.lines.first, x));
    case Technique.oneFreeSquare:
      if (s.squares.length != 1) return;
      final x = s.squares.first;
      for (var q = 0; q < n; q++) {
        k[q].removeWhere((int y) => y != x && c.conflict(x, y));
      }
    case Technique.subset:
      final g = _group(c, s, k);
      if (g == null) return;
      for (var q = 0; q < n; q++) {
        if (g.contains(q)) continue;
        k[q].removeWhere(
          (int x) => s.lines.any(((int, bool, int) l) => _inLine(c, l, x)),
        );
      }
    default:
  }
}

/// The people whose squares all lie in the lines of a subset step, when
/// there are as many of them as lines of one kind.
// 2026-12-02 (hint order round): somebody not placed with one square left
// (a victim waiting to be placed last) is one of a group too; the first
// sweep left them out and so called some honest subset steps leaps.
Set<int> _placedNow = <int>{};

Set<int>? _group(CaseDef c, WalkStep s, List<Set<int>> k) {
  for (final rows in <bool>[true, false]) {
    final lines = [
      for (final l in s.lines)
        if (l.$2 == rows) l,
    ];
    if (lines.isEmpty) continue;
    final g = <int>{
      for (var q = 0; q < c.people.length; q++)
        if (!_placedNow.contains(q) &&
            k[q].isNotEmpty &&
            k[q].every(
              (int x) => lines.any(((int, bool, int) l) => _inLine(c, l, x)),
            ))
          q,
    };
    if (g.length == lines.length) return g;
  }
  return null;
}

/// Null when every square [s] takes away follows from [k] by what it
/// cites; else why not.
String? _justify(
  CaseDef c,
  WalkStep s,
  List<Set<int>> k,
  int p,
  int about,
  Clue Function(int) clueAt,
) {
  final pairs = <(int, int)>[
    for (final x in s.removed) (p, x),
    for (final e in s.gone.entries)
      for (final x in e.value) (e.key, x),
  ];
  String label((int, int) r) =>
      '${c.people[r.$1].name} off ${c.cellLabel(r.$2)}';
  // What the step takes away, one square at a time, until nothing more
  // follows: a square may rest on another the same step takes away.
  String? settle(
    bool Function((int, int) r) follows,
    String Function((int, int)) why,
  ) {
    var open = List<(int, int)>.of(pairs);
    var moved = true;
    while (open.isNotEmpty && moved) {
      moved = false;
      final still = <(int, int)>[];
      for (final r in open) {
        if (follows(r)) {
          k[r.$1].remove(r.$2);
          moved = true;
        } else {
          still.add(r);
        }
      }
      open = still;
    }
    return open.isEmpty ? null : why(open.first);
  }

  Atoms? atoms() {
    final i = s.clue;
    return i == null || i < 0
        ? null
        : Atoms(c, <Clue>[clueAt(i)], rules: false);
  }

  bool unaryOut(Atoms a, (int, int) r) =>
      a.unary.any((UnaryAtom u) => u.person == r.$1 && !u.test.test(c, r.$2));

  switch (s.technique) {
    case null:
    case Technique.clue:
      final a = atoms();
      if (a == null) return null;
      return settle(
        (r) => unaryOut(a, r),
        (r) => 'the statement does not rule out ${label(r)}',
      );
    case Technique.single:
      if (about < 0 || s.squares.isEmpty) return 'placement of whom?';
      final x = s.squares.first;
      if (k[about].length != 1 || k[about].first != x) {
        return '${c.people[about].name} still had ${k[about].length} squares '
            'as told (${[for (final y in k[about].take(6)) c.cellLabel(y)]})';
      }
      return null;
    case Technique.lastInLine:
      if (s.lines.isEmpty || about < 0) return 'line or person not given';
      final l = s.lines.first;
      final also = <String>[
        for (var q = 0; q < c.people.length; q++)
          if (q != about && k[q].any((int x) => _inLine(c, l, x)))
            c.people[q].name,
      ];
      if (also.isNotEmpty) {
        return 'as told, ${also.join(', ')} could still be in that line';
      }
      return null;
    case Technique.oneFreeSquare:
      if (s.lines.isEmpty || s.squares.length != 1) {
        return 'line or square not given';
      }
      final l = s.lines.first;
      final x = s.squares.first;
      final also = <String>[
        for (var q = 0; q < c.people.length; q++)
          if (k[q].any((int y) => y != x && _inLine(c, l, y))) c.people[q].name,
      ];
      if (also.isNotEmpty) {
        return 'as told, ${also.join(', ')} could still be on another '
            'square of that line';
      }
      return settle(
        (r) => r.$2 != x && c.conflict(r.$2, x),
        (r) => '${label(r)} is not in line with the free square',
      );
    case Technique.intersection:
      if (about < 0) return 'person not named';
      final mine = k[about];
      return settle(
        (r) => r.$1 != about && mine.every((int y) => c.conflict(r.$2, y)),
        (r) =>
            'as told, ${c.people[about].name} had ${mine.length} squares, '
            'not all in line with ${c.cellLabel(r.$2)} '
            '(${[for (final y in mine.take(6)) c.cellLabel(y)]})',
      );
    case Technique.pair:
      final a = atoms();
      if (a == null) return null;
      return settle((r) {
        if (unaryOut(a, r)) return true;
        for (final b in a.binary) {
          if (b.p == r.$1 &&
              !k[b.q].any((int y) => !c.conflict(r.$2, y) && b.ok(r.$2, y))) {
            return true;
          }
          if (b.q == r.$1 &&
              !k[b.p].any((int y) => !c.conflict(y, r.$2) && b.ok(y, r.$2))) {
            return true;
          }
        }
        return false;
      }, (r) => 'as told, ${label(r)} still has a partner square');
    case Technique.subset:
      if (_group(c, s, k) == null) {
        return 'as told, no group fills exactly the lit lines';
      }
      return null;
    case Technique.counting:
      final i = s.clue;
      bool ok(List<int> pos) {
        if (i == silentRule) return c.answerIn(pos) >= 0;
        if (i == null || i < 0) return true;
        return clueAt(i).holds(c, pos);
      }

      return settle(
        (r) => _witness(c, k, r.$1, r.$2, ok) != true,
        (r) =>
            'as told, a full placement with ${label(r)} keeps the rule '
            'or statement cited',
      );
    case Technique.whatIf:
    case Technique.liarSplit:
      return null;
  }
}

/// One shard of the sweep.
void sweepShard(int shard) {
  test('campaign sweep, shard $shard of $sweepShards, when RUBY_CAMPAIGN is '
      'set', () async {
    final root = Platform.environment['RUBY_CAMPAIGN'];
    if (root == null) return;
    final limit =
        int.tryParse(Platform.environment['RUBY_CAMPAIGN_LIMIT'] ?? '') ??
        1 << 30;
    final watch = Stopwatch()..start();
    final dir = Directory('$root/sweep')..createSync(recursive: true);
    final findings = File('${dir.path}/findings_$shard.jsonl').openWrite();
    final perCase = File('${dir.path}/cases_$shard.jsonl').openWrite();
    final firstWalks = File('${dir.path}/first_hints_$shard.txt').openWrite();
    final all = sweepCases();
    final parsed = <(String, CaseDef, Mode)>[
      for (final (t, text, m) in all) (t, parseCase(text), m),
    ];
    final allNames = <String>{
      for (final (_, c, _) in parsed)
        for (final p in c.people) p.name,
    };
    final sw = _Sweep(findings, allNames);
    var done = 0;
    for (
      var ci = shard;
      ci < parsed.length && done < limit;
      ci += sweepShards
    ) {
      done++;
      final (folder, c, mode) = parsed[ci];
      final tierName = folder == 'christmas' || folder == 'cat'
          ? c.id.split('-')[1]
          : folder;
      _sweepCase(sw, folder, tierName, c, mode, perCase, firstWalks, ci);
    }
    findings.writeln(
      jsonEncode(<String, Object?>{
        'summary': true,
        'shard': shard,
        'cases': done,
        'boards': sw.boards,
        'walks': sw.walks,
        'wrongs': sw.wrongs,
        'tickBoards': sw.tickBoards,
        'counts': sw.counts,
        'seconds': watch.elapsed.inSeconds,
      }),
    );
    await findings.close();
    await perCase.close();
    await firstWalks.close();
  }, timeout: const Timeout(Duration(hours: 3)));
}

void _sweepCase(
  _Sweep sw,
  String folder,
  String tierName,
  CaseDef c,
  Mode mode,
  IOSink perCase,
  IOSink firstWalks,
  int seed,
) {
  final rnd = Random(20261202 + seed);
  final answer = c.solution!;
  final n = c.people.length;

  // (1) Solved by logic from the empty board, no guess, one solution.
  final r = solveLogic(c);
  final exact = solveExact(c).length;
  final techniques = <String, int>{};
  for (final s in r.steps) {
    techniques[s.technique.name] = (techniques[s.technique.name] ?? 0) + 1;
  }
  if (!r.solved || r.pos.join(',') != answer.join(',')) {
    sw.find(
      'S1',
      'not solved by logic from the empty board (guess needed)',
      c,
      folder,
      detail: 'solved=${r.solved}',
    );
  }
  if (exact != 1) {
    sw.find('S1', 'not exactly one solution', c, folder, detail: '$exact');
  }
  Tier? tier;
  for (final t in Tier.values) {
    if (t.name == tierName) tier = t;
  }
  if (tier != null && !tier.accepts(r.hardest)) {
    sw.find(
      'S2',
      'hardest technique does not fit the tier',
      c,
      folder,
      detail: '${r.hardest.name} in $tierName',
    );
  }
  perCase.writeln(
    jsonEncode(<String, Object?>{
      'case': c.id,
      'folder': folder,
      'tier': tierName,
      'title': c.title,
      'people': n,
      'grids': [for (final g in c.grids) '${g.cols}x${g.rows}'],
      'liar': c.liar,
      'noTouch': c.noTouch,
      'solved': r.solved,
      'exact': exact,
      'hardest': r.hardest.name,
      'steps': r.steps.length,
      'techniques': techniques,
    }),
  );

  // (5) Statements: never used, saying nothing, two alike, extras.
  if (!c.liar) {
    final cited = <int>{for (final s in r.steps) ?s.clue};
    for (var i = 0; i < c.clues.length; i++) {
      if (!cited.contains(i)) {
        sw.find(
          'S4',
          'statement never used by the solver (redundant)',
          c,
          folder,
          text: describeClue(c, c.clues[i], mode),
        );
      }
    }
  }
  final free = <int>{
    for (var x = 0; x < c.cells.length; x++)
      if (c.canOccupy(x)) x,
  };
  Set<int> passing(Clue clue, int p) {
    final a = Atoms(c, <Clue>[
      clue,
    ], rules: false).unary.where((UnaryAtom u) => u.person == p);
    return <int>{
      for (final x in free)
        if (a.every((UnaryAtom u) => u.test.test(c, x))) x,
    };
  }

  for (var i = 0; i < c.clues.length; i++) {
    final clue = c.clues[i];
    final p = clue.subject;
    if (clue is! Is || p == null) continue;
    final pass = passing(clue, p);
    if (pass.length == free.length) {
      sw.find(
        'S3',
        'statement true on every square (says nothing)',
        c,
        folder,
        text: describeClue(c, clue, mode),
      );
    }
    // Implied by the speaker's other statements about their own square.
    final others = <int>{...free};
    var any = false;
    for (var j = 0; j < c.clues.length; j++) {
      if (j == i || c.clues[j].subject != p || c.clues[j] is! Is) continue;
      any = true;
      others.retainAll(passing(c.clues[j], p));
    }
    if (any && pass.containsAll(others) && !c.liar) {
      sw.find(
        'S4',
        "statement implied by the speaker's other statements",
        c,
        folder,
        text: describeClue(c, clue, mode),
      );
    }
  }
  final texts = <String, List<int>>{};
  for (var i = 0; i < c.clues.length; i++) {
    final p = c.clues[i].subject;
    if (p == null) continue;
    final t = _plain(describeClue(c, c.clues[i], mode))
        .replaceAll(c.people[p].name, 'X')
        .replaceAll(RegExp(r'\b(He|She|he|she|him|her|his|It|it|its)\b'), 'T');
    (texts[t] ??= <int>[]).add(i);
  }
  texts.forEach((String t, List<int> idx) {
    final speakers = <int?>{for (final i in idx) c.clues[i].subject};
    if (speakers.length > 1) {
      sw.find(
        'S4',
        'two people make the same statement',
        c,
        folder,
        text: t,
        detail: [for (final i in idx) c.people[c.clues[i].subject!].name]
            .join(', '),
      );
    } else if (idx.length > 1) {
      sw.find(
        'S3',
        'one person makes the same statement twice',
        c,
        folder,
        text: t,
      );
    }
  });
  for (final x in c.extras) {
    final t = describeClue(c, x, mode);
    if (!x.holds(c, answer)) {
      sw.find('S1', 'extra statement is false', c, folder, text: t);
    }
    final p = x.subject;
    if (c.clues.any(
      (Clue y) => y.subject == p && describeClue(c, y, mode) == t,
    )) {
      sw.find(
        'S3',
        'extra repeats a statement on the card',
        c,
        folder,
        text: t,
      );
    }
    if (x is Is && p != null) {
      final pass = passing(x, p);
      if (pass.length == 1) {
        sw.find('S4', 'extra alone gives the square away', c, folder, text: t);
      }
      var own = <int>{...free};
      for (final y in c.clues) {
        if (y.subject == p && y is Is) own = own.intersection(passing(y, p));
      }
      if (pass.containsAll(own) && !c.liar) {
        sw.find(
          'S4',
          "extra adds nothing to the speaker's own statements",
          c,
          folder,
          text: t,
        );
      }
    }
  }
  for (final clue in <Clue>[...c.clues, ...c.extras]) {
    final t = _plain(describeClue(c, clue, mode));
    if (t.length > 110) {
      sw.find(
        'S4',
        'statement over 110 characters',
        c,
        folder,
        text: t,
        detail: '${t.length} chars',
      );
    }
  }

  // (2) Hint walks along several orders.
  final solverOrder = <int>[];
  for (final s in r.steps) {
    if (s.technique == Technique.single && !solverOrder.contains(s.person)) {
      solverOrder.add(s.person!);
    }
  }
  final cardOrder = <int>[
    for (var p = 0; p < n; p++)
      if (p != c.silent) p,
    c.silent,
  ];
  final orders = <(String, List<int>)>[
    ('solver order', solverOrder),
    ('card order', cardOrder),
    for (var k = 0; k < 6; k++)
      ('random order', List<int>.of(cardOrder)..shuffle(rnd)),
  ];
  final walked = <String>{};
  var firstDone = false;
  for (final (name, order) in orders) {
    for (var k = 0; k < order.length; k++) {
      final s = CaseSession(c);
      for (final p in order.take(k)) {
        s.place(p, answer[p]);
      }
      final key = s.pos.join(',');
      if (!walked.add(key)) continue;
      sw.boards++;
      final h = s.hint();
      if (h == null) continue;
      if (h.wrong) {
        sw.find(
          'S1',
          'hint on a correct board says a placement is wrong',
          c,
          folder,
          board: _board(c, s.pos),
        );
        continue;
      }
      if (h.cell != answer[h.person]) {
        sw.find(
          'S1',
          'hint names a wrong square',
          c,
          folder,
          board: _board(c, s.pos),
        );
      }
      final HintWalk walk;
      try {
        walk = hintWalk(c, s.pos, h, mode: mode);
      } on Object catch (e) {
        sw.find(
          'S1',
          'hint walk throws',
          c,
          folder,
          board: _board(c, s.pos),
          detail: '$e',
        );
        continue;
      }
      sw.walks++;
      // GEN-065: a step cites a statement on a card or a rule, never an
      // extra.
      for (final st in walk.steps) {
        final cited = st.clue;
        if (cited != null && cited >= c.clues.length) {
          sw.find(
            'S1',
            'hint step cites an extra',
            c,
            folder,
            board: _board(c, s.pos),
            text: _plain(st.text),
          );
        }
      }
      _checkWalk(sw, c, folder, mode, s.pos, h, walk, '$name, first $k');
      if (!firstDone && k == 0) {
        firstDone = true;
        firstWalks.writeln(
          '## ${c.id} (${c.title}), hint for '
          '${c.people[h.person].name}',
        );
        for (final (i, st) in walk.steps.indexed) {
          firstWalks.writeln(
            '${i + 1}. [${st.cause.name}${st.technique == null ? '' : '/${st.technique!.name}'}] ${_plain(st.text)}',
          );
        }
        firstWalks.writeln('-> ${_plain(walk.closing)}');
        firstWalks.writeln();
        // An easy tier whose first hint already needs more than a statement.
        if ((tierName == 'tutorial' || tierName == 'easy') &&
            walk.steps.any(
              (WalkStep st) =>
                  st.technique != null &&
                  st.technique!.index > Technique.lastInLine.index,
            )) {
          sw.find(
            'S3',
            'first hint of an easy case uses a hard technique',
            c,
            folder,
          );
        }
      }
    }
  }

  // (3) Wrong placements: the card's line and the hint.
  for (var round = 0; round < 6; round++) {
    final s = CaseSession(c);
    final p = rnd.nextInt(n);
    for (var q = 0; q < n; q++) {
      if (q != p && rnd.nextBool()) s.place(q, answer[q]);
    }
    final spots = <int>[
      for (final x in free)
        if (!s.pos.contains(x) && x != answer[p]) x,
    ];
    if (spots.isEmpty) continue;
    final at = spots[rnd.nextInt(spots.length)];
    s.place(p, at);
    sw.wrongs++;
    final line = noticeWrongSquare(c, s.pos, p, mode);
    final why = wrongWhyOf(c, s.pos, p)!;
    final board = _board(c, s.pos);
    final who = c.people[p].name;
    switch (why.reason) {
      case WrongReason.statement:
        final truth = List<int>.of(answer)..[p] = at;
        if (why.said!.holds(c, truth)) {
          sw.find(
            'S1',
            'wrong-square reason is not true',
            c,
            folder,
            board: board,
            person: who,
            text: line,
          );
        }
        // "Wrong square: the hint shows why." is the walk's line since
        // 2026-12-08 (owner), "Wrong square." until then.
        if (line.endsWith('Wrong square.') ||
            line.endsWith('the hint shows why.')) {
          sw.find(
            'S3',
            'wrong square broke a statement but the card gives no reason',
            c,
            folder,
            board: board,
            person: who,
            text: line,
            detail: _plain(describeClue(c, why.said!, mode)),
          );
        }
      case WrongReason.clash:
        final q = why.other!;
        final there = s.pos[q];
        if (there != answer[q] || !c.clash(at, there)) {
          sw.find(
            'S1',
            'wrong-square clash is not true',
            c,
            folder,
            board: board,
            person: who,
            text: line,
          );
        }
        final cell = c.cells[there];
        final number = why.clash == Clash.row ? cell.row + 1 : cell.col + 1;
        if (why.clash != Clash.touch && !line.contains(' $number ')) {
          sw.find(
            'S1',
            'wrong-square line number is wrong',
            c,
            folder,
            board: board,
            person: who,
            text: line,
          );
        }
      case WrongReason.walk:
        sw.find(
          'S4',
          'wrong square with no reason on the card',
          c,
          folder,
          board: board,
          person: who,
          text: line,
        );
    }
    final h = s.hint()!;
    final walk = hintWalk(c, s.pos, h, mode: mode);
    if (walk.reason != why.reason) {
      sw.find(
        'S2',
        'card reason and hint reason differ',
        c,
        folder,
        board: board,
        person: who,
        detail: '${why.reason.name} vs ${walk.reason?.name}',
      );
    }
    if (walk.reason == WrongReason.walk && walk.steps.length == 1) {
      sw.find(
        'S3',
        'wrong-square hint says only "take off", no reason',
        c,
        folder,
        board: board,
        person: who,
        text: walk.steps.first.text,
      );
    }
    if (walk.steps.length > 12) {
      sw.find(
        'S3',
        'wrong-square hint longer than 12 steps',
        c,
        folder,
        board: board,
        person: who,
        detail: '${walk.steps.length}',
      );
    }
  }

  // (4) Ticks: no cross on a correct partial board.
  for (var round = 0; round < 20; round++) {
    final s = CaseSession(c);
    for (var q = 0; q < n; q++) {
      if (rnd.nextInt(3) > 0) s.place(q, answer[q]);
    }
    sw.tickBoards++;
    for (final (i, clue) in <Clue>[...c.clues, ...c.extras].indexed) {
      // In a liar case the false statement is meant to be crossed.
      if (i == r.lie) continue;
      if (s.markOf(clue) == ClueMark.broken) {
        sw.find(
          'S1',
          'cross on a correct board',
          c,
          folder,
          board: _board(c, s.pos),
          text: describeClue(c, clue, mode),
        );
      }
    }
    if (s.silentMark == ClueMark.broken) {
      sw.find(
        'S1',
        'victim rule crossed on a correct board',
        c,
        folder,
        board: _board(c, s.pos),
      );
    }
  }
}
