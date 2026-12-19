import 'package:flutter/foundation.dart';

import '../engine/lang/lang.dart' as lang show setLanguage;
import '../engine/model.dart' show isLessonId, isRandomId;
import '../engine/wording.dart';
import 'list_filter.dart';
import 'recent.dart';
import 'saved_boards.dart';
import 'store.dart';

/// What the player has done and chosen: solved cases, the mode in use,
/// heads or letters, the numbers round the grid, the language, and how
/// many extra statements they have opened in each case. Saved through a
/// [KeyValueStore]; in memory until [init] is given a real one.
///
/// Progress is kept per mode (owner, 2026-12-02; APP-UX-017): the ticks
/// of each mode's cases under `solved.<mode>`, the ticks of the lessons,
/// which count in every mode, under `solved.lessons`.
///
/// One per app, reached statically: the screens listen to [solved] and
/// [mode]. Tests call [init] with a fresh [MemoryStore] before each test;
/// that also puts the language back to English (UK), the one they read.
abstract final class Progress {
  static KeyValueStore _store = MemoryStore();

  /// What is ticked in the list of the mode in use: its own cases and the
  /// lessons. Follows [mode].
  static final ValueNotifier<Set<String>> solved = ValueNotifier<Set<String>>(
    <String>{},
  );

  /// The cases solved in each mode, and the lessons solved in any.
  static final Map<Mode, Set<String>> _ticks = <Mode, Set<String>>{
    for (final m in Mode.values) m: <String>{},
  };
  static Set<String> _lessons = <String>{};

  /// The mode of the door in use (APP-UX-017): chosen on the main page
  /// only, and not saved, since the game always opens there.
  static final ValueNotifier<Mode> mode = ValueNotifier<Mode>(Mode.detective);

  /// What is ticked in the list of [m]: its cases and the lessons.
  static Set<String> solvedIn(Mode m) => <String>{..._ticks[m]!, ..._lessons};

  static String _ticksKey(Mode m) => 'solved.${m.name}';
  static const String _lessonsKey = 'solved.lessons';

  /// The ticks saved before progress was kept per mode (one list under
  /// `solved`), shared out (APP-UX-017): a lesson's to the lessons, a
  /// Christmas case's to Christmas, a cat case's to Cats and an everyday
  /// case's to Detective only. Until 2026-12-03 an everyday tick went to
  /// Cats too (the old list showed it ticked in both); since the Cats
  /// door lists the cats' own pack such a tick names a case that door
  /// does not have (owner, 2026-12-03: "Drop the old ticks").
  static (Map<Mode, Set<String>>, Set<String>) splitOldTicks(
    Iterable<String> ids,
  ) {
    final ticks = <Mode, Set<String>>{
      for (final m in Mode.values) m: <String>{},
    };
    final lessons = <String>{};
    for (final id in ids) {
      if (id.isEmpty || isRandomId(id)) continue;
      if (isLessonId(id)) {
        lessons.add(id);
      } else if (id.startsWith('christmas-')) {
        ticks[Mode.christmas]!.add(id);
      } else if (isCatId(id)) {
        ticks[Mode.cat]!.add(id);
      } else {
        ticks[Mode.detective]!.add(id);
      }
    }
    return (ticks, lessons);
  }

  /// A case of the cats' own pack ("cat-easy-003").
  static bool isCatId(String id) => id.startsWith('cat-');

  static Set<String> _ids(String? saved) => <String>{
    for (final id in (saved ?? '').split(','))
      if (id.isNotEmpty) id,
  };

  /// People are shown as heads (true) or as letters (false), never both
  /// (owner, 2026-12-01: a picture with a letter on it was hard to read).
  static final ValueNotifier<bool> heads = ValueNotifier<bool>(true);

  /// The language everything is said in (owner, 2026-12-01). Setting it
  /// here also sets the engine's active wording (`words`), which is where
  /// every sentence comes from; the screens listen to this to draw again.
  static final ValueNotifier<Language> language = ValueNotifier<Language>(
    Language.enGb,
  );

  /// The language to start in when none is saved: [wanted] when the game
  /// can speak it, else American English. The app passes the phone's
  /// language, mapped by [Language.forLocale].
  static Language startLanguage(Language? wanted) =>
      wanted != null && availableLanguages.contains(wanted)
      ? wanted
      : Language.enUs;

  /// Reads what was saved. Called once at start, and by tests to start
  /// from nothing. Anything unreadable is taken as "nothing saved".
  ///
  /// [fallback] is the language when none is saved, or the saved one is
  /// not offered (any more): the app gives the phone's; a test leaves it,
  /// and reads English (UK).
  static void init(KeyValueStore store, {Language fallback = Language.enGb}) {
    _store = store;
    final spoken = Language.byCode(store.read('language'));
    language.value = spoken != null && availableLanguages.contains(spoken)
        ? spoken
        : fallback;
    lang.setLanguage(language.value);
    languageOrder.value = orderOf(store.read(_orderKey));
    final old = store.read('solved');
    if (old != null && store.read(_lessonsKey) == null) {
      // Saved before progress was kept per mode: shared out once and
      // saved the new way. The old list is left as it was.
      final (ticks, lessons) = splitOldTicks(_ids(old));
      for (final m in Mode.values) {
        _ticks[m] = ticks[m]!;
        _save(_ticksKey(m), ticks[m]!.join(','));
      }
      _lessons = lessons;
      _save(_lessonsKey, lessons.join(','));
    } else {
      for (final m in Mode.values) {
        _ticks[m] = _ids(store.read(_ticksKey(m)));
      }
      // Cats keeps only the cats' own cases: an everyday tick copied in
      // by the move of before (until 2026-12-03) is dropped, and saved so.
      final cats = _ticks[Mode.cat]!;
      final own = <String>{...cats.where(isCatId)};
      if (own.length != cats.length) {
        _ticks[Mode.cat] = own;
        _save(_ticksKey(Mode.cat), own.join(','));
      }
      _lessons = _ids(store.read(_lessonsKey));
    }
    // The game opens on the main page, in no mode's list.
    mode.value = Mode.detective;
    solved.value = solvedIn(mode.value);
    heads.value = store.read('tokens') != 'letters';
    gridNumbers.value = store.read('grid_numbers') != 'off';
    sound.value = store.read('sound') != 'off';
    vibration.value = store.read('vibration') != 'off';
    bookSolved.value = _ids(store.read(_booksKey));
    bookRecent.value = _ids(store.read(_recentKey)).take(recentBooks).toList();
    // The lists' filters, "Hide grids" and the cases played (APP-UX-040 to
    // APP-UX-042), on the same store, and the boards of the cases left
    // half done (APP-GAM-012).
    ListFilters.init(store);
    Recent.init(store);
    SavedBoards.init(store);
  }

  /// The book cases solved, by code (docs/features/BookCodes.md;
  /// APP-UX-035): under their own key, `solved.books`, so that a case
  /// reprinted unchanged, which keeps its code (GEN-082), is solved in
  /// every edition at once, and no door's list counts them.
  static final ValueNotifier<Set<String>> bookSolved =
      ValueNotifier<Set<String>>(<String>{});
  static const String _booksKey = 'solved.books';

  /// Ticks the book case of [code].
  static void markBookSolved(String code) {
    if (bookSolved.value.contains(code)) return;
    bookSolved.value = <String>{...bookSolved.value, code};
    _save(_booksKey, bookSolved.value.join(','));
  }

  /// The codes of the book cases opened last, the latest first: the Book
  /// door shows them under its empty box (owner, 2026-12-08 night: "the
  /// last three book cases under the box").
  static final ValueNotifier<List<String>> bookRecent =
      ValueNotifier<List<String>>(<String>[]);
  static const String _recentKey = 'book.recent';

  /// How many [bookRecent] keeps.
  static const int recentBooks = 3;

  /// [code] was opened: first of [bookRecent].
  static void openedBook(String code) {
    bookRecent.value = <String>[
      code,
      ...bookRecent.value.where((String c) => c != code),
    ].take(recentBooks).toList();
    _save(_recentKey, bookRecent.value.join(','));
  }

  /// Saving must never break play: a failed write is dropped, and what
  /// the player did stays true until the app closes.
  static Future<void> _save(String key, String value) async {
    try {
      await _store.write(key, value);
    } on Object catch (e) {
      debugPrint('could not save $key: $e');
    }
  }

  /// Ticks [caseId] in the mode in use, or for every mode when it is a
  /// lesson. Cases made on request have no place in the list, so no tick.
  /// A case of a printed book is ticked by its [book] code instead, under
  /// its own key ([markBookSolved]; APP-UX-035).
  ///
  /// Each first solve of a case that is not a lesson, a case made on
  /// request too, is counted in [solves] (APP-UX-085).
  static void markSolved(String caseId, {String? book}) {
    if (book != null) {
      if (!bookSolved.value.contains(book)) _countSolve();
      return markBookSolved(book);
    }
    if (isRandomId(caseId)) return _countSolve();
    if (solved.value.contains(caseId)) return;
    if (isLessonId(caseId)) {
      _lessons = <String>{..._lessons, caseId};
      _save(_lessonsKey, _lessons.join(','));
    } else {
      _countSolve();
      final m = mode.value;
      _ticks[m] = <String>{..._ticks[m]!, caseId};
      _save(_ticksKey(m), _ticks[m]!.join(','));
    }
    solved.value = solvedIn(mode.value);
  }

  /// Goes through the door of [value] (APP-UX-017): its list, its ticks,
  /// its look. Not saved.
  static void setMode(Mode value) {
    mode.value = value;
    solved.value = solvedIn(value);
  }

  /// The tab last shown in [m]'s list, by its name (a level's, or
  /// `lessons`), or null before the first: the list opens on it (owner,
  /// 2026-12-03: "Easy, then remember"; APP-UX-017). Saved per mode under
  /// `tab.<mode>`, with the rest of the progress.
  static String? lastTab(Mode m) => _store.read('tab.${m.name}');

  static void setLastTab(Mode m, String tab) {
    if (lastTab(m) == tab) return;
    _save('tab.${m.name}', tab);
  }

  /// Whether the player is new to [m]: no tab of its list saved, no case
  /// of it solved and no lesson solved in any mode. Its door then opens
  /// its list on the Tutorial tab (owner, 2026-12-19, on the testers'
  /// report: "Tutorial first for new players"; APP-UX-017). Asked per
  /// mode, since each mode tells the lessons its own way.
  static bool isNewIn(Mode m) =>
      lastTab(m) == null && _ticks[m]!.isEmpty && _lessons.isEmpty;

  static const String _solvesKey = 'solves';
  static const String _reviewKey = 'review.asked';

  /// The cases solved in all modes, lessons left out (APP-UX-085): each
  /// first solve of a case of a list, a book case or a case made on
  /// request. Saved under `solves` since 2026-12-19; before the first
  /// count it is the ticks saved until then, so that a player who
  /// solved cases before the count existed is not counted from nothing.
  static int get solves =>
      int.tryParse(_store.read(_solvesKey) ?? '') ??
      _ticks.values.fold<int>(0, (int n, Set<String> t) => n + t.length) +
          bookSolved.value.length;

  static void _countSolve() => _save(_solvesKey, '${solves + 1}');

  /// Whether the store's review card has been asked for: at most once
  /// ever (owner, 2026-12-19; APP-UX-085).
  static bool get reviewAsked => _store.read(_reviewKey) != null;

  static void setReviewAsked() => _save(_reviewKey, 'yes');

  /// The order of the list of languages (owner, 2026-12-07, problem 115:
  /// "sort the languages alphabetically ... and make them sortable"; built
  /// like amethyst's): alphabetical by English name until the player drags
  /// a row, then the player's order, saved per device under
  /// `language_order` on every drop. APP-L10N-002.
  static final ValueNotifier<List<Language>> languageOrder =
      ValueNotifier<List<Language>>(availableLanguages);

  static const String _orderKey = 'language_order';

  /// The languages on offer in the order [saved] (codes joined by commas)
  /// gives: a code the game does not know, does not offer (any more) or
  /// has already placed is skipped; an offered language the saved order
  /// does not name (one added since) comes after, in the default order.
  static List<Language> orderOf(String? saved) {
    final offered = availableLanguages;
    final out = <Language>[];
    for (final code in (saved ?? '').split(',')) {
      final l = Language.byCode(code.trim());
      if (l != null && offered.contains(l) && !out.contains(l)) out.add(l);
    }
    return <Language>[
      ...out,
      for (final l in offered)
        if (!out.contains(l)) l,
    ];
  }

  /// The languages on offer now, in the player's order: [languageOrder]
  /// read again through [orderOf], so a language offered or withdrawn since
  /// it was saved is placed or dropped.
  static List<Language> get orderedLanguages =>
      orderOf(languageOrder.value.map((Language l) => l.code).join(','));

  /// Saves [order] as the list's order. Only the languages on offer are
  /// kept, and any left out are put at the end ([orderOf]).
  static void setLanguageOrder(List<Language> order) {
    final saved = order.map((Language l) => l.code).join(',');
    languageOrder.value = orderOf(saved);
    _save(_orderKey, languageOrder.value.map((Language l) => l.code).join(','));
  }

  /// Switches the whole game to [value] at once. A language that is not
  /// offered is refused.
  static void setLanguage(Language value) {
    if (!availableLanguages.contains(value)) return;
    lang.setLanguage(value);
    language.value = value;
    _save('language', value.code);
  }

  /// The numbers of the columns and rows are shown round every grid
  /// (true), or the grid has no numbers and no margin (owner, 2026-12-01;
  /// APP-UX-010). A lesson shows them whatever this says.
  static final ValueNotifier<bool> gridNumbers = ValueNotifier<bool>(true);

  /// The sound effects are on (owner, 2026-12-01; APP-UX-011). The
  /// phone's own silent mode is the platform's to honour.
  static final ValueNotifier<bool> sound = ValueNotifier<bool>(true);

  static void setSound({required bool value}) {
    sound.value = value;
    _save('sound', value ? 'on' : 'off');
  }

  /// The phone buzzes on taps and placements (owner, 2026-12-03:
  /// "'Vibration' in the menu, on" by default, next to Sound; APP-UX-018).
  static final ValueNotifier<bool> vibration = ValueNotifier<bool>(true);

  static void setVibration({required bool value}) {
    vibration.value = value;
    _save('vibration', value ? 'on' : 'off');
  }

  static void setGridNumbers({required bool value}) {
    gridNumbers.value = value;
    _save('grid_numbers', value ? 'on' : 'off');
  }

  static void setHeads({required bool value}) {
    heads.value = value;
    _save('tokens', value ? 'heads' : 'letters');
  }

  /// Where the extra statements of [caseId] are kept in the mode in use:
  /// per mode (APP-UX-017). The cats have keys of their own, since they
  /// tell the everyday cases too; Detective keeps the keys of before, so
  /// what was opened before the doors stays with it, and a Christmas
  /// case's id is its own.
  /// A book case's id is its own whatever door is in use (2026-12-09).
  static String _extrasKey(String caseId) =>
      mode.value == Mode.cat && !caseId.startsWith('book-')
      ? 'extras.cat.$caseId'
      : 'extras.$caseId';

  /// How many extra statements each person of [caseId] has open in the
  /// mode in use: one number per person, never negative, whatever was
  /// saved.
  static List<int> extrasShown(String caseId, int people) {
    final saved = (_store.read(_extrasKey(caseId)) ?? '').split(',');
    int at(int p) {
      final n = p < saved.length ? int.tryParse(saved[p]) ?? 0 : 0;
      return n < 0 ? 0 : n;
    }

    return List<int>.generate(people, at);
  }

  static void setExtrasShown(String caseId, List<int> shown) {
    if (isRandomId(caseId)) return;
    _save(_extrasKey(caseId), shown.join(','));
  }
}
