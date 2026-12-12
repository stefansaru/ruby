import '../engine/session.dart';
import '../engine/wording.dart' show Mode;
import '../services/saved_boards.dart';

/// Keeps the board of one case on the device while it is left half done,
/// and puts it back when the case is opened again (owner, 2026-12-12,
/// bravo, TODO 81; APP-GAM-012). The engine writes and reads the text
/// (`CaseSession.toSaved`, `resume`); [SavedBoards] stores it. The board
/// comes back as it was left, with no word said (2026-12-13: the quietest
/// way, no new copy; listed for the owner).
class BoardKeeper {
  BoardKeeper(this.key, String caseText) : print = caseFingerprint(caseText);

  /// The keeper of case [id] whose text is [caseText], played in [mode],
  /// or as the book case of [book] (APP-UX-035).
  factory BoardKeeper.of(String id, Mode mode, String? book, String caseText) =>
      BoardKeeper(SavedBoards.keyOf(mode: mode, id: id, book: book), caseText);

  /// The name the board is kept under ([SavedBoards.keyOf]).
  final String key;

  /// The name of the case's text, which a kept board must carry: a board
  /// kept before the packs were made again is not put back.
  final String print;

  /// What was last kept, so that nothing is written twice.
  String? _kept;

  /// Puts the kept board on [session] and returns true; false when none
  /// is kept. A kept board that does not fit the case any more, or cannot
  /// be read, is forgotten without a word.
  bool resume(CaseSession session) {
    final saved = SavedBoards.read(key);
    if (saved == null) return false;
    if (session.resume(saved, print)) {
      _kept = saved;
      return true;
    }
    SavedBoards.clear(key);
    return false;
  }

  /// Keeps the board of [session] after a change, so that leaving the
  /// case, or the phone closing the app, loses nothing; forgets it once
  /// the case is solved or the board is empty again (Start again).
  void keep(CaseSession session) {
    final done = session.complete && session.solved;
    if (done || (session.empty && session.notes.isEmpty)) {
      if (_kept == null && SavedBoards.read(key) == null) return;
      _kept = null;
      SavedBoards.clear(key);
      return;
    }
    final now = session.toSaved(print);
    if (now == _kept) return;
    _kept = now;
    SavedBoards.write(key, now);
  }
}
