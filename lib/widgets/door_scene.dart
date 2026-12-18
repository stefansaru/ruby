/// The scene on a mode's door of the main page (owner, 2026-12-14; APP-UX-017):
/// a tiny piece of board in the game's own art, drawn by the board itself
/// ([CaseGrid] with [CaseGrid.scene]) from a small case of
/// `data/door_scenes.dart`, showing the rule printed under it. Its floors,
/// walls, objects, heads and depth order are the board's; it lives as the
/// board does (water ripples, falling snow, a lamp's flicker) and is still
/// with reduced motion (APP-UX-020). It takes no tap: the door does.
library;

import 'package:flutter/material.dart';

import '../data/door_scenes.dart';
import '../engine/case_text.dart';
import '../engine/model.dart' show CaseDef;
import '../engine/session.dart';
import '../engine/wording.dart' show Mode;
import 'art.dart';
import 'board_life.dart';
import 'case_grid.dart';
import 'motion.dart';

class DoorScene extends StatefulWidget {
  const DoorScene({required this.mode, this.heads = true, super.key});

  final Mode mode;

  /// People as heads (true) or as letters, as the menu says.
  final bool heads;

  /// The text of [mode]'s scene.
  static String textOf(Mode mode) => switch (mode) {
    Mode.detective => detectiveScene,
    Mode.cat => catScene,
    Mode.christmas => christmasScene,
  };

  /// [mode]'s scene read once.
  static final Map<Mode, CaseDef> _cases = <Mode, CaseDef>{};
  static CaseDef caseOf(Mode mode) =>
      _cases.putIfAbsent(mode, () => parseCase(textOf(mode)));

  /// A board of [mode]'s scene with its people where its solution puts
  /// them, the silent piece left out ([doorSceneShown]).
  static CaseSession sessionOf(Mode mode) {
    final c = caseOf(mode);
    final session = CaseSession(c);
    final shown = doorSceneShown[c.id] ?? const <String>[];
    for (final (int p, int cell) in c.solution!.indexed) {
      if (shown.contains(c.people[p].id)) session.place(p, cell);
    }
    return session;
  }

  /// The faint wash on the Detective scene's lines: each person's row and
  /// column in a colour of their own (owner, 2026-12-14: "the two people's
  /// row and column faintly tinted").
  static const List<Color> tintColours = <Color>[
    Color(0x38FFD54F),
    Color(0x3064B5F6),
  ];

  /// The rows and columns washed on [mode]'s scene: the Detective's people's.
  static List<(bool, int, Color)> tintsOf(Mode mode, CaseSession session) {
    if (mode != Mode.detective) return const <(bool, int, Color)>[];
    final c = session.c;
    return <(bool, int, Color)>[
      for (final (int p, int at) in session.pos.indexed)
        if (at >= 0) ...<(bool, int, Color)>[
          (true, c.cells[at].row, tintColours[p % tintColours.length]),
          (false, c.cells[at].col, tintColours[p % tintColours.length]),
        ],
    ];
  }

  /// Whether the scene may show: its drawings are in, or their load has
  /// ended without them (the drawn-in-code board of before). While they
  /// load the door's own panel shows in the scene's place, nothing on it
  /// (smoke test 2026-12-18: grey boxes with labels for 5 s on a first
  /// start; APP-UX-021).
  static bool get artReady => Art.loaded.value != null || !Art.loading.value;

  @override
  State<DoorScene> createState() => _DoorSceneState();
}

class _DoorSceneState extends State<DoorScene>
    with SingleTickerProviderStateMixin {
  late CaseSession session = DoorScene.sessionOf(widget.mode);
  BoardClock? _life;
  bool _still = true;

  @override
  void initState() {
    super.initState();
    BoardLife.allowed.addListener(_changed);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = stillAt(context);
    _live();
  }

  /// Alive as a board is on the case screen; still with reduced motion
  /// (APP-UX-020) or while boards may not live ([BoardLife.allowed], the
  /// tests), followed as either changes.
  void _live() {
    final step = lifeStep(session.c, widget.mode);
    final alive = !_still && BoardLife.allowed.value && step != null;
    if (alive == (_life != null)) return;
    if (alive) {
      _life = BoardClock(this, step)..start();
    } else {
      _life?.dispose();
      _life = null;
    }
  }

  void _changed() {
    if (mounted) setState(_live);
  }

  @override
  void didUpdateWidget(DoorScene old) {
    super.didUpdateWidget(old);
    if (old.mode != widget.mode) session = DoorScene.sessionOf(widget.mode);
  }

  @override
  void dispose() {
    BoardLife.allowed.removeListener(_changed);
    _life?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: ExcludeSemantics(
      child: ClipRect(
        child: Center(
          child: ListenableBuilder(
            listenable: Listenable.merge(<Listenable>[Art.loading, Art.loaded]),
            // Laid out all along, so that the door keeps its height.
            builder: (context, grid) => Visibility.maintain(
              key: const ValueKey<String>('door-scene-shown'),
              visible: DoorScene.artReady,
              child: grid!,
            ),
            child: CaseGrid(
              key: ValueKey<String>('door-scene-${widget.mode.name}'),
              session: session,
              gridIndex: 0,
              onTapCell: (_) {},
              mode: widget.mode,
              heads: widget.heads,
              numbers: false,
              scene: true,
              tints: DoorScene.tintsOf(widget.mode, session),
              life: _life,
            ),
          ),
        ),
      ),
    ),
  );
}
