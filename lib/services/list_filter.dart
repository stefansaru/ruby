import 'package:flutter/foundation.dart';

import '../engine/case_text.dart' show CaseHeader;
import '../engine/wording.dart' show Mode;
import 'store.dart';

/// The filter of a mode's case list (owner, 2026-12-12: "Add a filter in
/// each window of the mode ... Please allow filtering by location,
/// difficulty and size"; APP-UX-040): the places and the grid sizes
/// chosen, each field a set of choices (multi-select). The level is the
/// list's tab: the tabs stay, and the filter works inside each. An empty
/// field lets every case through; a case shows when it passes every field.
/// Which cases of a mode list the Book field keeps (owner, 2026-12-13:
/// "From the book", "Not from the book", "Any"): the ones printed in the
/// books (the case bar's book icon), the others, or all.
enum BookOrigin {
  any('any'),
  printed('yes'),
  notPrinted('no');

  const BookOrigin(this.saved);

  /// As [CaseFilter.save] writes it.
  final String saved;

  /// What [saved] wrote; anything else is [any].
  static BookOrigin read(String? saved) => BookOrigin.values.firstWhere(
    (BookOrigin o) => o.saved == saved,
    orElse: () => BookOrigin.any,
  );

  /// A case printed or not, [printed], passes.
  bool passes({required bool printed}) => switch (this) {
    BookOrigin.any => true,
    BookOrigin.printed => printed,
    BookOrigin.notPrinted => !printed,
  };
}

@immutable
class CaseFilter {
  const CaseFilter({
    this.places = const <String>{},
    this.sizes = const <String>{},
    this.origin = BookOrigin.any,
  });

  /// Setting ids (`winter_town`).
  final Set<String> places;

  /// Sizes as a list row says them ("6x6", "6x6 + 6x6").
  final Set<String> sizes;

  /// The Book field: printed cases, the others, or any.
  final BookOrigin origin;

  static const CaseFilter none = CaseFilter();

  /// Anything chosen: the bar's icon wears its dot.
  bool get isOn =>
      places.isNotEmpty || sizes.isNotEmpty || origin != BookOrigin.any;

  /// [header], [printed] in a book or not, passes every field.
  bool passes(CaseHeader header, {bool printed = false}) =>
      (places.isEmpty || places.contains(header.setting)) &&
      (sizes.isEmpty || sizes.contains(sizeOf(header))) &&
      origin.passes(printed: printed);

  /// The size of a case as its row says it: its grids, "6x6 + 6x6".
  static String sizeOf(CaseHeader header) =>
      header.sizes.map(((int, int) g) => '${g.$1}x${g.$2}').join(' + ');

  CaseFilter copyWith({
    Set<String>? places,
    Set<String>? sizes,
    BookOrigin? origin,
  }) => CaseFilter(
    places: places ?? this.places,
    sizes: sizes ?? this.sizes,
    origin: origin ?? this.origin,
  );

  /// Saved as `places=a,b;sizes=6x6,7x7;book=yes` (no `book` for any).
  String save() => <String>[
    'places=${places.join(',')}',
    'sizes=${sizes.join(',')}',
    if (origin != BookOrigin.any) 'book=${origin.saved}',
  ].join(';');

  /// What [save] wrote; anything unreadable is no filter.
  static CaseFilter read(String? saved) {
    final fields = readFields(saved);
    return CaseFilter(
      places: fields['places'] ?? const <String>{},
      sizes: fields['sizes'] ?? const <String>{},
      origin: BookOrigin.read(fields['book']?.firstOrNull),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is CaseFilter &&
      setEquals(other.places, places) &&
      setEquals(other.sizes, sizes) &&
      other.origin == origin;

  @override
  int get hashCode => Object.hash(
    Object.hashAllUnordered(places),
    Object.hashAllUnordered(sizes),
    origin,
  );
}

/// The filter of the Book page (owner, 2026-12-12: "The book page should
/// also have a filter, and allow you to filter by book, edition,
/// difficulty, location similar to how you filter in the modes";
/// APP-UX-041).
@immutable
class BookFilter {
  const BookFilter({
    this.books = const <int>{},
    this.editions = const <int>{},
    this.tiers = const <String>{},
    this.places = const <String>{},
  });

  /// Volumes (1 Detective, 2 Cats, 3 Christmas).
  final Set<int> books;
  final Set<int> editions;

  /// Level names (`easy`).
  final Set<String> tiers;

  /// Setting ids.
  final Set<String> places;

  static const BookFilter none = BookFilter();

  bool get isOn =>
      books.isNotEmpty ||
      editions.isNotEmpty ||
      tiers.isNotEmpty ||
      places.isNotEmpty;

  /// A case printed in [volume], [edition], of level [tier], at [place]
  /// passes every field.
  bool passes({
    required int volume,
    required int edition,
    required String tier,
    required String place,
  }) =>
      (books.isEmpty || books.contains(volume)) &&
      (editions.isEmpty || editions.contains(edition)) &&
      (tiers.isEmpty || tiers.contains(tier)) &&
      (places.isEmpty || places.contains(place));

  BookFilter copyWith({
    Set<int>? books,
    Set<int>? editions,
    Set<String>? tiers,
    Set<String>? places,
  }) => BookFilter(
    books: books ?? this.books,
    editions: editions ?? this.editions,
    tiers: tiers ?? this.tiers,
    places: places ?? this.places,
  );

  String save() => <String>[
    'books=${books.join(',')}',
    'editions=${editions.join(',')}',
    'tiers=${tiers.join(',')}',
    'places=${places.join(',')}',
  ].join(';');

  static BookFilter read(String? saved) {
    final fields = readFields(saved);
    Set<int> numbers(String key) => <int>{
      for (final s in fields[key] ?? const <String>{})
        if (int.tryParse(s) case final int n) n,
    };
    return BookFilter(
      books: numbers('books'),
      editions: numbers('editions'),
      tiers: fields['tiers'] ?? const <String>{},
      places: fields['places'] ?? const <String>{},
    );
  }

  @override
  bool operator ==(Object other) =>
      other is BookFilter &&
      setEquals(other.books, books) &&
      setEquals(other.editions, editions) &&
      setEquals(other.tiers, tiers) &&
      setEquals(other.places, places);

  @override
  int get hashCode => Object.hash(
    Object.hashAllUnordered(books),
    Object.hashAllUnordered(editions),
    Object.hashAllUnordered(tiers),
    Object.hashAllUnordered(places),
  );
}

/// `a=x,y;b=z` read into its fields; empty values dropped.
@visibleForTesting
Map<String, Set<String>> readFields(String? saved) {
  final fields = <String, Set<String>>{};
  if (saved == null) return fields;
  for (final part in saved.split(';')) {
    final eq = part.indexOf('=');
    if (eq <= 0) continue;
    fields[part.substring(0, eq)] = <String>{
      for (final v in part.substring(eq + 1).split(','))
        if (v.trim().isNotEmpty) v.trim(),
    };
  }
  return fields;
}

/// The filters of the lists and the "Hide grids" choice, remembered on
/// the device (owner, 2026-12-12; APP-UX-040, APP-UX-041): one filter per
/// mode under `filter.<mode>`, the Book page's under `filter.book`, and
/// `hide_grids` (`off` when the grids show; on by default, as the lists
/// were).
abstract final class ListFilters {
  static KeyValueStore _store = MemoryStore();

  static final Map<Mode, ValueNotifier<CaseFilter>> _modes =
      <Mode, ValueNotifier<CaseFilter>>{
        for (final m in Mode.values)
          m: ValueNotifier<CaseFilter>(CaseFilter.none),
      };

  /// The filter of [mode]'s list.
  static ValueNotifier<CaseFilter> of(Mode mode) => _modes[mode]!;

  /// The Book page's filter.
  static final ValueNotifier<BookFilter> book = ValueNotifier<BookFilter>(
    BookFilter.none,
  );

  /// The lists show no board picture (owner, 2026-12-12: "Add a button
  /// "Hide grids" that hides (default, currently) the maps").
  static final ValueNotifier<bool> hideGrids = ValueNotifier<bool>(true);

  static String _modeKey(Mode m) => 'filter.${m.name}';
  static const String _bookKey = 'filter.book';
  static const String _gridsKey = 'hide_grids';

  /// Reads what was saved (from `Progress.init`).
  static void init(KeyValueStore store) {
    _store = store;
    for (final m in Mode.values) {
      _modes[m]!.value = CaseFilter.read(store.read(_modeKey(m)));
    }
    book.value = BookFilter.read(store.read(_bookKey));
    hideGrids.value = store.read(_gridsKey) != 'off';
  }

  static void setFilter(Mode mode, CaseFilter filter) {
    if (_modes[mode]!.value == filter) return;
    _modes[mode]!.value = filter;
    _save(_modeKey(mode), filter.save());
  }

  static void setBookFilter(BookFilter filter) {
    if (book.value == filter) return;
    book.value = filter;
    _save(_bookKey, filter.save());
  }

  static void setHideGrids({required bool value}) {
    if (hideGrids.value == value) return;
    hideGrids.value = value;
    _save(_gridsKey, value ? 'on' : 'off');
  }

  static Future<void> _save(String key, String value) async {
    try {
      await _store.write(key, value);
    } on Object catch (e) {
      debugPrint('could not save $key: $e');
    }
  }
}
