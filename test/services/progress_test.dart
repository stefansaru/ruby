// Progress is kept per mode (owner, 2026-12-02; APP-UX-017): the ticks of
// each door's cases are its own, a lesson's tick counts behind every door,
// and the ticks saved before, without a mode, are shared out once.
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';

void main() {
  tearDown(() => Progress.init(MemoryStore()));

  test('APP-UX-017 a case ticked behind one door is not ticked behind '
      'another; a lesson ticked behind one door is ticked behind all', () {
    final store = MemoryStore();
    Progress.init(store);
    Progress.setMode(Mode.cat);
    Progress.markSolved('cat-easy-001');
    Progress.markSolved('lesson-03');
    expect(Progress.solved.value, <String>{'cat-easy-001', 'lesson-03'});
    Progress.setMode(Mode.detective);
    expect(Progress.solved.value, <String>{'lesson-03'});
    Progress.markSolved('easy-002');
    Progress.setMode(Mode.christmas);
    Progress.markSolved('christmas-easy-001');
    expect(Progress.solvedIn(Mode.detective), <String>{
      'easy-002',
      'lesson-03',
    });
    expect(Progress.solvedIn(Mode.cat), <String>{'cat-easy-001', 'lesson-03'});
    expect(Progress.solvedIn(Mode.christmas), <String>{
      'christmas-easy-001',
      'lesson-03',
    });
    // Saved per mode, and read back so.
    expect(store.read('solved.cat'), 'cat-easy-001');
    expect(store.read('solved.detective'), 'easy-002');
    expect(store.read('solved.christmas'), 'christmas-easy-001');
    expect(store.read('solved.lessons'), 'lesson-03');
    Progress.init(store);
    expect(Progress.solvedIn(Mode.cat), <String>{'cat-easy-001', 'lesson-03'});
    expect(Progress.solvedIn(Mode.detective), <String>{
      'easy-002',
      'lesson-03',
    });
    // A case made on request has no place in a list: no tick anywhere.
    Progress.markSolved('random-easy-7');
    expect(Progress.solvedIn(Mode.detective), isNot(contains('random-easy-7')));
  });

  test('APP-UX-017 the extra statements opened in a case are kept per mode; '
      'what Detective opened before the doors stays with it', () {
    final store = MemoryStore()..write('extras.easy-001', '1,0,2');
    Progress.init(store);
    expect(Progress.extrasShown('easy-001', 3), <int>[1, 0, 2]);
    Progress.setMode(Mode.cat);
    expect(Progress.extrasShown('easy-001', 3), <int>[0, 0, 0]);
    Progress.setExtrasShown('easy-001', <int>[0, 1, 0]);
    expect(Progress.extrasShown('easy-001', 3), <int>[0, 1, 0]);
    Progress.setMode(Mode.detective);
    expect(Progress.extrasShown('easy-001', 3), <int>[1, 0, 2]);
  });

  test('APP-UX-017 ticks saved before progress was per mode are shared out '
      'once: lessons to all, Christmas cases to Christmas, cat cases to '
      'Cats, everyday cases to Detective only (owner, 2026-12-03: "Drop '
      'the old ticks")', () {
    final (ticks, lessons) = Progress.splitOldTicks(<String>[
      'lesson-01',
      'easy-003',
      'christmas-hard-010',
      'cat-normal-007',
      'random-easy-4',
      '',
    ]);
    expect(lessons, <String>{'lesson-01'});
    expect(ticks[Mode.detective], <String>{'easy-003'});
    expect(ticks[Mode.cat], <String>{'cat-normal-007'});
    expect(ticks[Mode.christmas], <String>{'christmas-hard-010'});

    final store = MemoryStore()
      ..write('solved', 'lesson-01,easy-003,christmas-hard-010')
      ..write('mode', 'cat');
    Progress.init(store);
    // The game opens on the main page, whatever mode was saved.
    expect(Progress.mode.value, Mode.detective);
    expect(Progress.solved.value, <String>{'lesson-01', 'easy-003'});
    expect(store.read('solved.detective'), 'easy-003');
    expect(store.read('solved.cat'), '');
    expect(store.read('solved.christmas'), 'christmas-hard-010');
    expect(store.read('solved.lessons'), 'lesson-01');
    expect(Progress.solvedIn(Mode.cat), <String>{'lesson-01'});
    // The old list is left as it was, and not shared out again: a tick
    // taken after the move is not undone by the next start.
    expect(store.read('solved'), 'lesson-01,easy-003,christmas-hard-010');
    Progress.setMode(Mode.cat);
    Progress.markSolved('cat-easy-004');
    Progress.init(store);
    expect(Progress.solvedIn(Mode.cat), <String>{'lesson-01', 'cat-easy-004'});
  });

  test('APP-UX-017 everyday ticks the move of before copied into Cats '
      '(until 2026-12-03) are dropped at start, and saved so; the ticks of '
      'the cats\' own cases and of Detective stay (owner, 2026-12-03: "Drop '
      'the old ticks")', () {
    final store = MemoryStore()
      ..write('solved', 'easy-003,hard-001')
      ..write('solved.lessons', 'lesson-02')
      ..write('solved.detective', 'easy-003,hard-001')
      ..write('solved.cat', 'easy-003,cat-easy-001,hard-001');
    Progress.init(store);
    expect(Progress.solvedIn(Mode.cat), <String>{'lesson-02', 'cat-easy-001'});
    expect(Progress.solvedIn(Mode.detective), <String>{
      'lesson-02',
      'easy-003',
      'hard-001',
    });
    expect(store.read('solved.cat'), 'cat-easy-001');
    expect(store.read('solved.detective'), 'easy-003,hard-001');
  });
}
