import 'dart:async';

import 'package:flutter/foundation.dart';

import '../engine/wording.dart' show Mode;
import 'store.dart';

/// The boards of the cases left half done, so that a case comes back as
/// it was left (owner, 2026-12-12, bravo, TODO 81; APP-GAM-012). The text
/// of each is the engine's (`CaseSession.toSaved`); this only keeps it.
///
/// One key per case, `board.<case>`, and the list of the cases under
/// `boards`, the one played last first: at most [cap] are kept, and the
/// oldest past it is forgotten, so the store stays small. A lesson is
/// never kept (it starts again from its beginning, APP-GAM-008).
abstract final class SavedBoards {
  static KeyValueStore _store = MemoryStore();

  /// The most kept: as many as the Recent door lists (APP-UX-042).
  static const int cap = 200;

  static const String _listKey = 'boards';
  static String _key(String which) => 'board.$which';

  /// The cases with a board kept, the one played last first.
  static List<String> _order = <String>[];

  /// The cases with a board kept, the one played last first.
  static List<String> get kept => List<String>.unmodifiable(_order);

  /// Counts every change of which cases have a board kept (not of a board
  /// itself, which changes on every move): the lists listen, to show a
  /// case left half done (owner, 2026-12-13; APP-GAM-012); and once more
  /// when a case is left with its board changed ([left]), so that its
  /// picture shows the pieces placed so far (owner, 2026-12-16, F2).
  static final ValueNotifier<int> changes = ValueNotifier<int>(0);

  /// A case was left with its board changed since it was opened: [changes]
  /// counts it once the frame that closed the case is over (the lists
  /// cannot be built again while the case screen is taken down).
  static void left() => scheduleMicrotask(() => changes.value++);

  /// Whether a board is kept for [which].
  static bool has(String which) => _order.contains(which);

  /// The name a case's board is kept under: by its book code when it was
  /// opened as a book case (APP-UX-035), else by its mode and id, as the
  /// Recent door tells cases apart.
  static String keyOf({required Mode mode, required String id, String? book}) =>
      book != null ? 'book:$book' : '${mode.name}:$id';

  /// Reads the list (from `Progress.init`); anything unreadable is nothing
  /// kept.
  static void init(KeyValueStore store) {
    _store = store;
    _order = <String>{
      for (final k in (store.read(_listKey) ?? '').split(','))
        if (k.isNotEmpty) k,
    }.take(cap).toList();
    changes.value++;
  }

  /// The board kept for [which], or null.
  static String? read(String which) =>
      _order.contains(which) ? _store.read(_key(which)) : null;

  /// Keeps [board] for [which], now the case played last.
  static void write(String which, String board) {
    unawaited(_save(() => _store.write(_key(which), board)));
    if (_order.isNotEmpty && _order.first == which) return;
    final now = <String>[which, ..._order.where((String k) => k != which)];
    for (final old in now.skip(cap)) {
      unawaited(_save(() => _store.remove(_key(old))));
    }
    final added = !_order.contains(which) || now.length > cap;
    _order = now.take(cap).toList();
    _saveOrder();
    if (added) changes.value++;
  }

  /// Forgets the board of [which]: solved, or started again.
  static void clear(String which) {
    if (!_order.remove(which)) return;
    unawaited(_save(() => _store.remove(_key(which))));
    _saveOrder();
    changes.value++;
  }

  static void _saveOrder() =>
      unawaited(_save(() => _store.write(_listKey, _order.join(','))));

  /// Saving must never break play: a failed write is dropped.
  static Future<void> _save(Future<void> Function() act) async {
    try {
      await act();
    } on Object catch (e) {
      debugPrint('could not save a board: $e');
    }
  }
}
