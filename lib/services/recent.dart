import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../engine/model.dart' show CaseDef, isRandomId;
import '../engine/tier.dart';
import '../engine/wording.dart' show Mode;
import 'packs.dart' show casePlace;
import 'store.dart';

/// One case played, as the Recent door lists it (APP-UX-042).
@immutable
class RecentCase {
  const RecentCase({
    required this.mode,
    required this.id,
    required this.place,
    this.tier,
    this.book,
    this.text,
    this.solved = false,
  });

  /// The story it was told in (Christmas for a Christmas case, the book's
  /// for a book case).
  final Mode mode;

  /// The case's id, as its text says it.
  final String id;

  /// Its setting id (`winter_town`).
  final String place;

  /// Its level, when it has one (a random case's, a pack case's).
  final Tier? tier;

  /// The code of the printed book's case, when it was opened from the Book
  /// page (it is then played as a book case, APP-UX-035).
  final String? book;

  /// The whole text of a case made on request: no pack holds it.
  final String? text;

  /// Solved while played (a random case has no tick of its own elsewhere).
  final bool solved;

  /// The same case: by its book code when it has one, else by mode and id.
  bool sameAs(RecentCase other) => book != null || other.book != null
      ? book == other.book
      : mode == other.mode && id == other.id;

  RecentCase solvedNow() => RecentCase(
    mode: mode,
    id: id,
    place: place,
    tier: tier,
    book: book,
    text: text,
    solved: true,
  );

  Map<String, Object?> toJson() => <String, Object?>{
    'm': mode.name,
    'id': id,
    'p': place,
    if (tier != null) 't': tier!.name,
    if (book != null) 'b': book,
    if (text != null) 'x': text,
    if (solved) 's': true,
  };

  /// What [toJson] wrote, or null when it cannot be read.
  static RecentCase? fromJson(Object? json) {
    if (json is! Map) return null;
    final mode = Mode.values.asNameMap()[json['m']];
    final id = json['id'];
    final place = json['p'];
    if (mode == null || id is! String || place is! String) return null;
    final text = json['x'];
    final book = json['b'];
    return RecentCase(
      mode: mode,
      id: id,
      place: place,
      tier: Tier.values.asNameMap()[json['t']],
      book: book is String ? book : null,
      text: text is String ? text : null,
      solved: json['s'] == true,
    );
  }
}

/// The last cases played in any mode, newest first (owner, 2026-12-12:
/// "add a history / last played mode at the beginning before the
/// detective mode, that shows you a list of the last played 200 games";
/// the door named "Recent"; APP-UX-042). A case counts as played once it
/// is opened (owner, 2026-12-13 morning: "opening a map should push it to
/// the last played queue"; before, once a piece was placed); played
/// again, it moves to the top. Lessons are not listed: they have their own
/// tab. Kept on the device under `recent.cases`.
abstract final class Recent {
  static KeyValueStore _store = MemoryStore();

  /// The most kept.
  static const int cap = 200;

  static const String _key = 'recent.cases';

  /// The cases, newest first.
  static final ValueNotifier<List<RecentCase>> cases =
      ValueNotifier<List<RecentCase>>(<RecentCase>[]);

  /// The case [id] of [mode], played from its list (no book code), is the
  /// one played last (owner, 2026-12-16: its row's mark is the magnifying
  /// glass).
  static bool isLast(Mode mode, String id) {
    final first = cases.value.firstOrNull;
    return first != null &&
        first.book == null &&
        first.mode == mode &&
        first.id == id;
  }

  /// Reads what was saved (from `Progress.init`); anything unreadable is
  /// nothing played.
  static void init(KeyValueStore store) {
    _store = store;
    var read = <RecentCase>[];
    final saved = store.read(_key);
    if (saved != null) {
      try {
        final list = jsonDecode(saved);
        if (list is List) {
          read = <RecentCase>[
            for (final e in list)
              if (RecentCase.fromJson(e) case final RecentCase c) c,
          ];
        }
      } on FormatException catch (e) {
        debugPrint('could not read $_key: $e');
      }
    }
    cases.value = read.take(cap).toList();
  }

  /// [played] was played: first of the list, once; the oldest past [cap]
  /// dropped. A case solved before stays solved.
  static void played(RecentCase played) {
    final had = cases.value.where(played.sameAs).firstOrNull;
    final now = had != null && had.solved ? played.solvedNow() : played;
    cases.value = <RecentCase>[
      now,
      ...cases.value.where((RecentCase c) => !c.sameAs(played)),
    ].take(cap).toList();
    _save();
  }

  /// [c], whose text is [text], was played in [mode] (opened, since 2026-12-13): put
  /// first ([played]) and returned. Its level is [tier] (a random case's)
  /// or its list's; [book] the code of a book case opened from the Book
  /// page. A random case keeps its text: no pack holds it.
  static RecentCase note(
    CaseDef c,
    String text,
    Mode mode, {
    String? book,
    Tier? tier,
  }) {
    final entry = RecentCase(
      mode: mode,
      id: c.id,
      place: c.setting,
      tier: tier ?? casePlace(c.id)?.tier ?? tierInId(c.id),
      book: book,
      text: isRandomId(c.id) ? text : null,
    );
    played(entry);
    return entry;
  }

  /// A case just opened, as [opened] says once the build that opened it is
  /// over (null: the screen is gone): [note]d then, not during the build of
  /// a list that shows it (owner, 2026-12-13 morning: "opening a map
  /// should push it to the last played queue"); [then] is given its row.
  static void noteOpened(
    (CaseDef, String, Mode)? Function() opened, {
    required void Function(RecentCase) then,
    String? book,
    Tier? tier,
  }) {
    scheduleMicrotask(() {
      if (opened() case (final c, final text, final mode)) {
        then(note(c, text, mode, book: book, tier: tier));
      }
    });
  }

  /// The case like [which] was solved: its row is ticked. Nothing when it
  /// is not listed.
  static void solved(RecentCase which) {
    final list = cases.value;
    final at = list.indexWhere(which.sameAs);
    if (at < 0 || list[at].solved) return;
    cases.value = <RecentCase>[...list]..[at] = list[at].solvedNow();
    _save();
  }

  static Future<void> _save() async {
    try {
      await _store.write(
        _key,
        jsonEncode(<Object?>[for (final c in cases.value) c.toJson()]),
      );
    } on Object catch (e) {
      debugPrint('could not save $_key: $e');
    }
  }
}
