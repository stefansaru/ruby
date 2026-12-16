import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../engine/case_text.dart';
import '../engine/model.dart' show CaseDef;
import '../engine/session.dart';
import '../engine/wording.dart' show Mode, words;
import 'art.dart';
import 'case_grid.dart';
import 'case_picture_cache.dart';

/// A case's board as a small still picture: its first grid without the
/// numbers round it, nobody placed, or, when [solved], everyone where the
/// certified solution puts them (owner, 2026-12-12: "grids shown = a small
/// board picture beside each case's name, as on the book page (solved ones
/// solved)"; APP-UX-040), or, for a case left half done, the [board] kept
/// for it: the pieces placed so far (owner, 2026-12-16, audit F2; before,
/// the bare board). The Book page's cards (APP-UX-035), the Recent page
/// (APP-UX-042) and the rows of a list with "Hide grids" off draw it. It
/// takes no tap.
class CasePicture extends StatefulWidget {
  const CasePicture({
    required this.text,
    required this.mode,
    this.solved = false,
    this.board,
    this.heads = true,
    super.key,
  });

  /// The case, in the text format.
  final String text;
  final Mode mode;
  final bool solved;

  /// The board kept for the case left half done (`SavedBoards`, the
  /// engine's `CaseSession.toSaved`), or null; not read when [solved].
  final String? board;

  /// Heads or letters, as the menu says.
  final bool heads;

  /// The cases read so far, by their text: a list scrolls back and forth.
  static final Map<String, CaseDef> _cases = <String, CaseDef>{};

  /// [text] read once.
  static CaseDef caseOf(String text) =>
      _cases.putIfAbsent(text, () => parseCase(text));

  /// The headers read so far, by their text.
  static final Map<String, CaseHeader> _headers = <String, CaseHeader>{};

  /// [text]'s header, read once.
  static CaseHeader headerOf(String text) =>
      _headers.putIfAbsent(text, () => readHeader(text));

  /// A board of [c] (whose text is [text]), solved when [solved], else as
  /// [board] left it when it fits the case (`CaseSession.resume`), else
  /// empty.
  static CaseSession sessionOf(
    CaseDef c, {
    required bool solved,
    String? board,
    String? text,
  }) {
    final session = CaseSession(c);
    if (solved) {
      for (final (person, cell) in c.solution!.indexed) {
        session.place(person, cell);
      }
    } else if (board != null && text != null) {
      session.resume(board, caseFingerprint(text));
    }
    return session;
  }

  /// How far the still picture reaches past the grid's box, in squares: a
  /// tall drawing of the first row rises over its top (as on the board,
  /// two squares at most), and a little round the other sides.
  static const double riseSquares = 2;
  static const double sideSquares = 0.5;

  /// [text]'s first grid drawn still into an image of [size] logical
  /// pixels at [dpr], with the room round it of [riseSquares] and
  /// [sideSquares] (`case_picture_cache.dart`).
  static ui.Image draw({
    required String text,
    required Mode mode,
    required bool solved,
    required bool heads,
    required Size size,
    required double dpr,
    required Color ink,
    String? board,
  }) {
    final c = caseOf(text);
    final geometry = GridGeometry(c.grids[0], size, numbers: false);
    final room = _room(geometry);
    final whole = room.inflateSize(geometry.size);
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder)
      ..scale(dpr)
      ..translate(room.left, room.top);
    paintStillBoard(
      canvas,
      sessionOf(c, solved: solved, board: board, text: text),
      0,
      geometry,
      ink,
      Art.loaded.value,
      mode,
      heads: heads,
      dpr: dpr,
    );
    final picture = recorder.endRecording();
    final image = picture.toImageSync(
      (whole.width * dpr).ceil(),
      (whole.height * dpr).ceil(),
    );
    picture.dispose();
    return image;
  }

  /// The room round [geometry]'s box that the picture holds.
  static EdgeInsets _room(GridGeometry geometry) => EdgeInsets.fromLTRB(
    sideSquares * geometry.cell,
    riseSquares * geometry.cell,
    sideSquares * geometry.cell,
    sideSquares * geometry.cell,
  );

  @override
  State<CasePicture> createState() => _CasePictureState();
}

class _CasePictureState extends State<CasePicture> {
  CasePictureKey? _key;
  ui.Image? _image;

  /// Whether the picture came after the row was built (it fades in), or
  /// was there at once (it does not).
  bool _late = false;

  CasePictureCache get _cache => CasePictureCache.instance;

  @override
  void dispose() {
    _forget();
    super.dispose();
  }

  void _forget() {
    final key = _key;
    if (key != null) _cache.cancel(key, _ready);
    _image?.dispose();
    _image = null;
    _key = null;
  }

  void _ready() {
    final key = _key;
    if (!mounted || key == null) return;
    final image = _cache.lookup(key);
    if (image == null) return;
    setState(() {
      _image?.dispose();
      _image = image;
      _late = true;
    });
  }

  bool _calmAsked = false;

  /// Builds again after the next frame, to see whether the list has
  /// slowed enough to draw.
  void _waitForCalm() {
    if (_calmAsked) return;
    _calmAsked = true;
    SchedulerBinding.instance
      ..addPostFrameCallback((_) {
        _calmAsked = false;
        if (mounted) setState(() {});
      })
      ..ensureVisualUpdate();
  }

  /// Asks for the picture of [key] when it is not the one held.
  void _want(CasePictureKey key, Size size, double dpr, Color ink) {
    if (key == _key) return;
    _forget();
    _key = key;
    final w = widget;
    _image = _cache.request(
      key,
      () => CasePicture.draw(
        text: w.text,
        mode: w.mode,
        solved: w.solved,
        heads: w.heads,
        size: size,
        board: w.board,
        dpr: dpr,
        ink: ink,
      ),
      _ready,
    );
    _late = false;
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Art?>(
    valueListenable: Art.loaded,
    builder: (context, art, _) => LayoutBuilder(
      builder: (context, box) {
        final w = widget;
        final grid = CasePicture.caseOf(w.text).grids[0];
        final geometry = GridGeometry(grid, box.biggest, numbers: false);
        final dpr = MediaQuery.maybeDevicePixelRatioOf(context) ?? 1;
        final ink = Theme.of(context).colorScheme.onSurface;
        final size = box.biggest;
        final key = CasePictureKey(
          CasePictureSlot(
            text: w.text,
            mode: w.mode.name,
            width: size.width,
            height: size.height,
            dpr: dpr,
          ),
          (
            w.solved,
            // A move changes the picture of a case left half done.
            w.solved ? null : w.board,
            w.heads,
            ink.toARGB32(),
            identityHashCode(words),
            identityHashCode(art),
          ),
        );
        if (key != _key &&
            !_cache.contains(key) &&
            Scrollable.recommendDeferredLoadingForContext(context)) {
          // A fling: no drawing yet; asked again after the next frame.
          _forget();
          _waitForCalm();
        } else {
          _want(key, size, dpr, ink);
        }
        final image = _image;
        final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
        return SizedBox.fromSize(
          size: geometry.size,
          child: image == null
              ? DecoratedBox(
                  key: const ValueKey<String>('case-picture-waiting'),
                  decoration: BoxDecoration(
                    color: ink.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(2),
                  ),
                )
              : TweenAnimationBuilder<double>(
                  key: ValueKey<CasePictureKey>(key),
                  tween: Tween<double>(begin: _late && !still ? 0 : 1, end: 1),
                  duration: const Duration(milliseconds: 180),
                  builder: (context, opacity, _) => CustomPaint(
                    size: geometry.size,
                    painter: _StillPainter(
                      image,
                      CasePicture._room(geometry),
                      dpr,
                      opacity,
                    ),
                  ),
                ),
        );
      },
    ),
  );
}

/// Lays a case's still picture over its box, the room round it outside.
class _StillPainter extends CustomPainter {
  _StillPainter(this.image, this.room, this.dpr, this.opacity);

  final ui.Image image;
  final EdgeInsets room;
  final double dpr;
  final double opacity;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..filterQuality = FilterQuality.none
      ..color = Color.fromRGBO(0, 0, 0, opacity);
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      Rect.fromLTWH(
        -room.left,
        -room.top,
        image.width / dpr,
        image.height / dpr,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(_StillPainter old) =>
      !identical(old.image, image) ||
      old.opacity != opacity ||
      old.room != room ||
      old.dpr != dpr;
}
