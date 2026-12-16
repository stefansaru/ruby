import '../engine/model.dart' show CaseDef;
import '../engine/session.dart';
import '../engine/tier.dart';
import '../engine/wording.dart' show Mode;
import '../services/recent.dart';
import '../services/saved_boards.dart';

/// Keeps the board of one case on the device while it is left half done,
/// and puts it back when the case is opened again (owner, 2026-12-12,
/// bravo, TODO 81; APP-GAM-012). The engine writes and reads the text
/// (`CaseSession.toSaved`, `resume`); [SavedBoards] stores it. The board
/// comes back as it was left, with no word said (2026-12-13: the quietest
/// way, no new copy; listed for the owner).
class BoardKeeper {
  BoardKeeper(this.key, String caseText, {this.moved})
    : print = caseFingerprint(caseText);

  /// The keeper of case [c] whose text is [caseText], played in [mode],
  /// or as the book case of [book] (APP-UX-035); [tier] is a random
  /// case's level. At the first move the case enters Recent ([moved]).
  factory BoardKeeper.of(
    CaseDef c,
    Mode mode,
    String? book,
    String caseText, {
    Tier? tier,
  }) => BoardKeeper(
    SavedBoards.keyOf(mode: mode, id: c.id, book: book),
    caseText,
    moved: () => Recent.note(c, caseText, mode, book: book, tier: tier),
  );

  /// Called once, at the first [keep] that follows a move of the player's
  /// ([CaseSession.moves]): the case enters the Recent list then, not when
  /// it is opened or a solved one looked at (owner, 2026-12-16, audit F1:
  /// "Only after a move"; superseded "opening a map should push it to the
  /// last played queue", 2026-12-13; APP-UX-042). What it returns is
  /// ticked solved when the case is solved ([played]).
  final RecentCase? Function()? moved;

  /// This case in the Recent list, once moved in.
  RecentCase? played;
  bool _told = false;

  /// The name the board is kept under ([SavedBoards.keyOf]).
  final String key;

  /// The name of the case's text, which a kept board must carry: a board
  /// kept before the packs were made again is not put back.
  final String print;

  /// What was last kept, so that nothing is written twice.
  String? _kept;

  /// Whether this visit wrote a board ([leave]).
  bool _wrote = false;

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
    // ignore: avoid_print
    final done = session.complete && session.solved;
    if (!_told && session.moves > 0) {
      _told = true;
      played = moved?.call();
    }
    if (done && played != null) Recent.solved(played!);
    if (done || (session.empty && session.notes.isEmpty)) {
      if (_kept == null && SavedBoards.read(key) == null) return;
      _kept = null;
      SavedBoards.clear(key);
      return;
    }
    final now = session.toSaved(print);
    if (now == _kept) return;
    _kept = now;
    _wrote = true;
    SavedBoards.write(key, now);
  }

  /// The case is left: its board kept ([keep]), and when this visit wrote
  /// one, the lists told ([SavedBoards.left]) so that its picture shows
  /// the pieces placed so far (owner, 2026-12-16, audit F2).
  void leave(CaseSession session) {
    keep(session);
    if (_wrote) SavedBoards.left();
  }
}
