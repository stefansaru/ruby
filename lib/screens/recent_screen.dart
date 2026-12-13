import 'package:flutter/material.dart';

import '../engine/wording.dart';
import '../services/book_cases.dart';
import '../services/list_filter.dart';
import '../services/packs.dart';
import '../services/progress.dart';
import '../services/recent.dart';
import '../services/sounds.dart';
import '../theme/mode_look.dart';
import '../widgets/art.dart';
import '../widgets/case_picture.dart';
import '../widgets/side_bar.dart';
import '../widgets/ui_art.dart';
import 'app_menu.dart';
import 'app_theme.dart';
import 'case_screen.dart';
import 'home_screen.dart' show HomeScreen, findRowSize;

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
      ListFilters.hideGrids,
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
                  itemCount: rows.length,
                  itemBuilder: (context, i) => Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: HomeScreen.doorWidth,
                      ),
                      child: rows[i].build(context),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

/// The side of a row's board picture on the Recent page, "Hide grids" off:
/// within a list tile's leading room.
const double recentPictureSize = 56;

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

  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = ModeLook.of(context).ink;
    final mode = entry.mode;
    final header = CasePicture.headerOf(text);
    final isSolved = solved;
    return ListTile(
      key: ValueKey<String>('recent-${entry.mode.name}-${entry.id}'),
      // With "Hide grids" off, the board as the lists show it (APP-UX-040).
      leading: ListFilters.hideGrids.value
          ? null
          : SizedBox.square(
              dimension: recentPictureSize,
              child: CasePicture(
                text: text,
                mode: mode,
                solved: isSolved,
                heads: Progress.heads.value,
              ),
            ),
      title: Text(
        name,
        style: theme.textTheme.titleMedium?.copyWith(color: ink),
      ),
      subtitle: Text(
        words.recentLine(mode, entry.place),
        style: theme.textTheme.bodyMedium?.copyWith(color: ink),
      ),
      trailing: isSolved
          ? _Find(name: findDrawing(findFor(entry.id, header.lost, mode), mode))
          : null,
      onTap: () async {
        Sounds.play(Sfx.button);
        // The case is played in its own mode: its ticks go there
        // (APP-UX-017); a book case keeps the doors' mode (APP-UX-035).
        if (entry.book == null) Progress.setMode(mode);
        await Navigator.of(context)
            .push(MaterialPageRoute<void>(builder: (_) => open()));
      },
    );
  }
}

/// The find of a solved row, as the lists end a solved row (APP-UX-025).
class _Find extends StatelessWidget {
  const _Find({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Art?>(
    valueListenable: Art.loaded,
    builder: (context, art, _) {
      final image = art?.drawing(name);
      if (image == null) {
        return UiIcon(
          UiArt.markSolved,
          key: const ValueKey<String>('recent-solved'),
          fallback: Icons.check_circle,
          color: Colors.green,
          size: 32,
          semanticLabel: words.solvedMark,
        );
      }
      return Semantics(
        label: words.solvedMark,
        image: true,
        child: RawImage(
          key: const ValueKey<String>('recent-solved'),
          image: image,
          width: findRowSize,
          height: findRowSize,
          filterQuality: artFilter,
        ),
      );
    },
  );
}
