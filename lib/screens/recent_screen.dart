import 'package:flutter/material.dart';

import '../engine/wording.dart';
import '../services/book_cases.dart';
import '../services/packs.dart';
import '../services/progress.dart';
import '../services/recent.dart';
import '../services/saved_boards.dart';
import '../services/sounds.dart';
import '../theme/faces.dart';
import '../theme/mode_look.dart';
import '../widgets/art.dart';
import '../widgets/case_picture.dart';
import '../widgets/side_bar.dart';
import '../widgets/ui_art.dart';
import 'app_menu.dart';
import 'app_theme.dart';
import 'book_screen.dart' show BookScreen;
import 'case_screen.dart';
import 'home_screen.dart' show HomeScreen, caseRowEnd;

/// The Recent door's page (owner, 2026-12-12: "a history / last played
/// mode at the beginning before the detective mode, that shows you a list
/// of the last played 200 games"; APP-UX-042): the cases played last in
/// any mode, newest first, each with its name ("Case 26 · Easy"), its mode
/// and place, and its find once solved. A tap opens the case in its mode.
/// In the main page's colours, the Detective look, as the Book page.
class RecentScreen extends StatelessWidget {
  const RecentScreen({super.key});

  static Future<void> open(BuildContext context) =>
      Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (_) => const RecentScreen()));

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge(<Listenable>[
      Progress.language,
      Progress.solved,
      Progress.bookSolved,
      Recent.cases,
      SavedBoards.changes,
      Progress.heads,
      Art.loaded,
    ]),
    builder: (context, _) => Theme(
      data: themeFor(lookFor(Mode.detective, Art.loaded.value)),
      child: Builder(builder: _page),
    ),
  );

  Widget _page(BuildContext context) {
    final look = ModeLook.of(context);
    final rows = <_Row>[
      for (final c in Recent.cases.value)
        if (_Row.of(c) case final _Row row) row,
    ];
    return PaperBackground(
      child: BarScaffold(
        bar: PixelAppBar(
          look: look,
          title: Text(words.recentDoorLabel),
          actions: const <Widget>[AppMenu(story: Mode.detective)],
        ),
        body: SafeArea(
          child: rows.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      words.recentEmpty,
                      key: const ValueKey<String>('recent-empty'),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(color: look.ink),
                    ),
                  ),
                )
              : ListView.builder(
                  key: const ValueKey<String>('recent-list'),
                  // As the Book page's cards (APP-UX-035).
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  itemCount: rows.length,
                  itemBuilder: (context, i) => Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: HomeScreen.doorWidth,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: rows[i].build(context),
                      ),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

/// The side of a row's board picture on the Recent page: the Book page's
/// map (`BookScreen.mapSize`), whatever "Hide grids" says (owner,
/// 2026-12-14: the rows as the book page's, with the board picture).
const double recentPictureSize = BookScreen.mapSize;

/// A row of the Recent page: the case played, found again (in its pack,
/// by its book code, or from the text a random case keeps).
class _Row {
  _Row(this.entry, this.text, this.open);

  final RecentCase entry;

  /// The case's text.
  final String text;

  /// Opens the case.
  final Widget Function() open;

  /// The row of [entry], or null when its case is gone (a pack made again
  /// without it, a book code no longer known) or its kept text cannot be
  /// read as a case any more (a format changed since, a damaged store;
  /// 2026-12-13, stage 5: the page would not open).
  static _Row? of(RecentCase entry) {
    if (entry.book case final String code) {
      final book = BookCases.of(code);
      if (book == null) return null;
      return _Row(
        entry,
        book.text,
        () => CaseScreen(pack: <String>[book.text], index: 0, book: book),
      );
    }
    if (entry.text case final String text) {
      if (!readable(text)) return null;
      final tier = entry.tier;
      return _Row(
        entry,
        text,
        () => CaseScreen(
          pack: <String>[text],
          index: 0,
          random: tier == null ? null : (tier: tier, mode: entry.mode),
        ),
      );
    }
    final at = findInPacks(entry.mode, entry.id);
    if (at == null) return null;
    return _Row(
      entry,
      at.pack[at.index],
      () => CaseScreen(pack: at.pack, index: at.index),
    );
  }

  /// [text] reads as a case with its solution ([CasePicture.caseOf],
  /// which keeps it read).
  static bool readable(String text) {
    try {
      // A case is played from its certified solution (CaseSession).
      return CasePicture.caseOf(text).solution != null;
    } on Object catch (e) {
      debugPrint('a recent case cannot be read: $e');
      return false;
    }
  }

  bool get solved => entry.book != null
      ? Progress.bookSolved.value.contains(entry.book)
      : entry.solved || Progress.solvedIn(entry.mode).contains(entry.id);

  /// "Case 26 · Easy", a random case its level alone ("Easy"); a book
  /// case opened from the Book page as its card says it.
  String get name {
    if (entry.book case final String code) {
      return BookCases.of(code)!.cardLine;
    }
    if (casePlace(entry.id) case final place?) {
      return words.caseLine(place.number, place.tier);
    }
    final tier = entry.tier;
    return tier == null
        ? words.modeLabel(entry.mode)
        : words.caseLine(null, tier);
  }

  /// The name its board is kept under ([SavedBoards.keyOf]).
  String get keyOf =>
      SavedBoards.keyOf(mode: entry.mode, id: entry.id, book: entry.book);

  /// A board is kept for it, left half done (APP-GAM-012).
  bool get started => SavedBoards.has(keyOf);

  /// The row as the Book page's card (owner, 2026-12-14: "Recent's rows
  /// look like the book page's rows, with the small board picture";
  /// APP-UX-042): the board on the left (solved when solved, from the
  /// picture cache, `CasePicture`), its name in bold over its mode and
  /// place, and at the end the find once solved or the hourglass of a case
  /// left half done, as the lists end their rows (APP-UX-025, APP-GAM-012).
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = ModeLook.of(context).ink;
    final mode = entry.mode;
    final header = CasePicture.headerOf(text);
    final isSolved = solved;
    final end = caseRowEnd(
      solved: isSolved,
      find: findFor(entry.id, header.lost, mode),
      mode: mode,
      started: started,
      // The first row is the case played last (owner, 2026-12-16).
      last: Recent.cases.value.firstOrNull?.sameAs(entry) ?? false,
    );
    return Semantics(
      button: true,
      child: GestureDetector(
        key: ValueKey<String>('recent-${entry.mode.name}-${entry.id}'),
        behavior: HitTestBehavior.opaque,
        onTap: () async {
          Sounds.play(Sfx.button);
          // The case is played in its own mode: its ticks go there
          // (APP-UX-017); a book case keeps the doors' mode (APP-UX-035).
          if (entry.book == null) Progress.setMode(mode);
          await Navigator.of(context)
              .push(MaterialPageRoute<void>(builder: (_) => open()));
        },
        child: NineSlice(
          UiArt.panelCard,
          extra: const EdgeInsets.fromLTRB(4, 4, 4, 4),
          fallback: (context, child) => Card(
            child: Padding(padding: const EdgeInsets.all(8), child: child),
          ),
          child: Row(
            children: <Widget>[
              SizedBox.square(
                dimension: recentPictureSize,
                child: CasePicture(
                  key: ValueKey<String>('recent-picture-${entry.id}'),
                  text: text,
                  mode: mode,
                  solved: isSolved,
                  // The pieces placed so far (owner, 2026-12-16, F2).
                  board: SavedBoards.read(keyOf),
                  heads: Progress.heads.value,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      name,
                      key: ValueKey<String>('recent-name-${entry.id}'),
                      style: boldOf(theme.textTheme.titleMedium)
                          .copyWith(color: ink),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      words.recentLine(mode, entry.place),
                      style: theme.textTheme.bodyMedium?.copyWith(color: ink),
                    ),
                  ],
                ),
              ),
              if (end != null)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: KeyedSubtree(
                    key: ValueKey<String>(
                      isSolved ? 'recent-solved' : 'recent-started',
                    ),
                    child: end,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
