import 'dart:collection';
import 'dart:ui' as ui;

import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// Where a case's still picture is shown: one case at one size in one
/// story. A slot holds one picture at a time ([CasePictureKey.look] says
/// which): a case solved, or the heads turned to letters, draws its slot
/// again and the old picture goes (owner, 2026-12-13: "the case list
/// scrolls very laggy"; APP-UX-040).
@immutable
class CasePictureSlot {
  const CasePictureSlot({
    required this.text,
    required this.mode,
    required this.width,
    required this.height,
    required this.dpr,
  });

  /// The case, in the text format.
  final String text;

  /// The story's name (`Mode.name`).
  final String mode;

  /// The picture's box in logical pixels, and the device pixels to one.
  final double width;
  final double height;
  final double dpr;

  @override
  bool operator ==(Object other) =>
      other is CasePictureSlot &&
      other.text == text &&
      other.mode == mode &&
      other.width == width &&
      other.height == height &&
      other.dpr == dpr;

  @override
  int get hashCode => Object.hash(text, mode, width, height, dpr);
}

/// A slot and how its picture looks: solved or not, heads or letters, the
/// ink, the language of the area names and whether the art was loaded.
@immutable
class CasePictureKey {
  const CasePictureKey(this.slot, this.look);

  final CasePictureSlot slot;

  /// Everything else the picture shows, as one value that compares.
  final Object look;

  @override
  bool operator ==(Object other) =>
      other is CasePictureKey && other.slot == slot && other.look == look;

  @override
  int get hashCode => Object.hash(slot, look);
}

/// The still pictures of the cases, each drawn once into an image and kept
/// while it is among the [capacity] used last (owner, 2026-12-13: with
/// "Hide grids" off, each row built a whole live board; APP-UX-040).
///
/// A picture is asked for with [request]: an image already made is
/// returned at once; else the drawing joins a short queue that is drawn
/// after a frame, one picture to a frame, and the asker is told when it
/// is ready. (A picture asks only once its list moves slowly enough,
/// [Scrollable.recommendDeferredLoadingForContext]: a fling runs on with
/// placeholders and the pictures follow once it slows.) A scheduler task
/// at idle priority was tried first: while an animation runs the
/// scheduler polls it again at once, which never ends in a widget test. A request no longer wanted (its row scrolled away) is
/// [cancel]led, so only the rows near the screen are drawn.
///
/// An image handed out is a clone ([ui.Image.clone]): its holder disposes
/// it, and the cache disposes its own when it lets the picture go.
class CasePictureCache {
  CasePictureCache({this.capacity = 150});

  /// The pictures of the app's lists and book page.
  static final CasePictureCache instance = CasePictureCache();

  /// The most pictures kept.
  final int capacity;

  /// The pictures by key, the one used last at the end.
  final LinkedHashMap<CasePictureKey, ui.Image> _images =
      LinkedHashMap<CasePictureKey, ui.Image>();

  /// The key of each slot's picture.
  final Map<CasePictureSlot, CasePictureKey> _slots =
      <CasePictureSlot, CasePictureKey>{};

  /// The drawings waiting, in the order asked.
  final LinkedHashMap<CasePictureKey, _Waiting> _queue =
      LinkedHashMap<CasePictureKey, _Waiting>();

  bool _scheduled = false;

  /// How many pictures are kept.
  int get length => _images.length;

  /// How many drawings wait.
  int get waiting => _queue.length;

  /// The keys of the pictures kept, the one used longest ago first.
  Iterable<CasePictureKey> get keys => _images.keys;

  /// Whether [key]'s picture is kept.
  bool contains(CasePictureKey key) => _images.containsKey(key);

  /// [key]'s picture as a clone the caller disposes, or null when it is
  /// not made yet; it becomes the one used last.
  ui.Image? lookup(CasePictureKey key) {
    final image = _images.remove(key);
    if (image == null) return null;
    _images[key] = image;
    return image.clone();
  }

  /// [key]'s picture at once when kept (a clone the caller disposes);
  /// else null, and [draw] is queued to make it, [ready] told once it is.
  ui.Image? request(
    CasePictureKey key,
    ui.Image Function() draw,
    VoidCallback ready,
  ) {
    final kept = lookup(key);
    if (kept != null) return kept;
    (_queue[key] ??= _Waiting(draw)).ready.add(ready);
    _schedule();
    return null;
  }

  /// [ready] no longer waits for [key]: when nobody does, it is not drawn.
  void cancel(CasePictureKey key, VoidCallback ready) {
    final waiting = _queue[key];
    if (waiting == null) return;
    waiting.ready.remove(ready);
    if (waiting.ready.isEmpty) _queue.remove(key);
  }

  /// Keeps [image] as [key]'s picture: the slot's picture before it goes
  /// (a case just solved, the heads turned to letters), and the one used
  /// longest ago goes when there are more than [capacity].
  void put(CasePictureKey key, ui.Image image) {
    final before = _slots[key.slot];
    if (before != null && before != key) _drop(before);
    _images.remove(key)?.dispose();
    _images[key] = image;
    _slots[key.slot] = key;
    while (_images.length > capacity) {
      _drop(_images.keys.first);
    }
  }

  /// Lets every picture of the case [text] go (a case solved).
  void invalidateCase(String text) {
    for (final key in _images.keys.where((k) => k.slot.text == text).toList()) {
      _drop(key);
    }
  }

  /// Lets every picture go.
  void clear() {
    for (final key in _images.keys.toList()) {
      _drop(key);
    }
    _queue.clear();
  }

  void _drop(CasePictureKey key) {
    _images.remove(key)?.dispose();
    if (_slots[key.slot] == key) _slots.remove(key.slot);
  }

  void _schedule() {
    if (_scheduled || _queue.isEmpty) return;
    _scheduled = true;
    SchedulerBinding.instance
      ..addPostFrameCallback((_) => drawNext())
      ..ensureVisualUpdate();
  }

  /// Draws the first picture of the queue and tells its askers; the rest
  /// wait for the next frame.
  void drawNext() {
    _scheduled = false;
    if (_queue.isEmpty) return;
    final key = _queue.keys.first;
    final waiting = _queue.remove(key)!;
    put(key, waiting.draw());
    for (final ready in waiting.ready) {
      ready();
    }
    _schedule();
  }
}

class _Waiting {
  _Waiting(this.draw);

  final ui.Image Function() draw;
  final List<VoidCallback> ready = <VoidCallback>[];
}
