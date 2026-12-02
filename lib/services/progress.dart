import 'package:flutter/foundation.dart';

import '../engine/lang/lang.dart' as lang show setLanguage;
import '../engine/model.dart' show isRandomId;
import '../engine/wording.dart';
import 'store.dart';

/// What the player has done and chosen: solved cases, the mode, heads or
/// letters, the numbers round the grid, the
/// language, and how many extra statements they have opened in each case. Saved through a
/// [KeyValueStore]; in memory until [init] is given a real one.
///
/// One per app, reached statically: the screens listen to [solved] and
/// [mode]. Tests call [init] with a fresh [MemoryStore] before each test;
/// that also puts the language back to English (UK), the one they read.
abstract final class Progress {
  static KeyValueStore _store = MemoryStore();

  static final ValueNotifier<Set<String>> solved = ValueNotifier<Set<String>>(
    <String>{},
  );

  static final ValueNotifier<Mode> mode = ValueNotifier<Mode>(Mode.detective);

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
    final ids = store.read('solved') ?? '';
    solved.value = <String>{
      for (final id in ids.split(','))
        if (id.isNotEmpty) id,
    };
    final saved = store.read('mode');
    mode.value = Mode.values.firstWhere(
      (Mode m) => m.name == saved,
      orElse: () => Mode.detective,
    );
    heads.value = store.read('tokens') != 'letters';
    gridNumbers.value = store.read('grid_numbers') != 'off';
    sound.value = store.read('sound') != 'off';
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

  /// Cases made on request have no place in the list, so no tick.
  static void markSolved(String caseId) {
    if (isRandomId(caseId) || solved.value.contains(caseId)) return;
    solved.value = <String>{...solved.value, caseId};
    _save('solved', solved.value.join(','));
  }

  static void setMode(Mode value) {
    mode.value = value;
    _save('mode', value.name);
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

  static void setGridNumbers({required bool value}) {
    gridNumbers.value = value;
    _save('grid_numbers', value ? 'on' : 'off');
  }

  static void setHeads({required bool value}) {
    heads.value = value;
    _save('tokens', value ? 'heads' : 'letters');
  }

  /// How many extra statements each person of [caseId] has open: one
  /// number per person, never negative, whatever was saved.
  static List<int> extrasShown(String caseId, int people) {
    final saved = (_store.read('extras.$caseId') ?? '').split(',');
    int at(int p) {
      final n = p < saved.length ? int.tryParse(saved[p]) ?? 0 : 0;
      return n < 0 ? 0 : n;
    }

    return List<int>.generate(people, at);
  }

  static void setExtrasShown(String caseId, List<int> shown) {
    if (isRandomId(caseId)) return;
    _save('extras.$caseId', shown.join(','));
  }
}
