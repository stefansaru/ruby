import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../engine/book_code.dart';
import '../engine/tier.dart';
import '../engine/wording.dart';
import '../services/book_cases.dart';
import '../services/list_filter.dart';
import '../services/progress.dart';
import '../services/sounds.dart';
import '../theme/faces.dart';
import '../theme/mode_look.dart';
import '../widgets/art.dart';
import '../widgets/case_picture.dart';
import '../widgets/side_bar.dart';
import '../widgets/ui_art.dart';
import 'app_menu.dart';
import 'app_theme.dart';
import 'case_bar.dart' show caseName;
import 'case_screen.dart';
import 'filter_sheet.dart';

/// The Book door's page (APP-UX-035; docs/features/BookCodes.md): a box the
/// code printed with a case of a printed book is typed in, with the number
/// pad. Nothing shows while fewer than six digits are in (a part of a code
/// would list hidden cases); at six, the case's card (its empty map, its
/// name "Case 26 · Easy", "Volume 1 · Detective · Case 48" and its app code;
/// its title until 2026-12-11, APP-UX-039), or one line saying why
/// there is none. Under the empty box, the last three book cases opened. A
/// card's tap plays the case in its own story, without changing the mode
/// of the doors.
///
/// In the main page's colours, the Detective look (owner, 2026-12-08
/// night: "the Book door uses the main page's colours").
class BookScreen extends StatefulWidget {
  const BookScreen({this.focus = false, super.key});

  /// The box takes the keyboard at once (from the menu's "Book code").
  final bool focus;

  /// The name of the page's route: the menu goes back to it when it is
  /// under the screen on show.
  static const String routeName = 'book';

  /// How many of these pages are open (one at most, but for a moment).
  static int _open = 0;

  /// Asks the open page's box to take the keyboard.
  static final ValueNotifier<int> _focusAsked = ValueNotifier<int>(0);

  /// The widest the page's column is drawn, as the doors of the main page.
  static const double width = 600;

  /// The side of a card's map.
  static const double mapSize = 112;

  /// Goes to the page: back to it when it is under the screen on show
  /// (a book case's "Book code" in the menu), else a new page on top, or
  /// in the place of the screen on show when [replace] (a case of a door
  /// left from the menu). [focus] puts the keyboard in the box.
  static Future<void> open(
    BuildContext context, {
    bool focus = false,
    bool replace = false,
  }) async {
    final navigator = Navigator.of(context);
    if (_open > 0) {
      navigator.popUntil(ModalRoute.withName(routeName));
      if (focus) _focusAsked.value++;
      return;
    }
    final route = MaterialPageRoute<void>(
      settings: const RouteSettings(name: routeName),
      builder: (_) => BookScreen(focus: focus),
    );
    await (replace ? navigator.pushReplacement(route) : navigator.push(route));
  }

  @override
  State<BookScreen> createState() => _BookScreenState();
}

class _BookScreenState extends State<BookScreen> {
  final TextEditingController box = TextEditingController();
  final FocusNode boxFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    BookScreen._open++;
    box.addListener(_typed);
    BookScreen._focusAsked.addListener(_focus);
  }

  @override
  void dispose() {
    BookScreen._open--;
    BookScreen._focusAsked.removeListener(_focus);
    box.dispose();
    boxFocus.dispose();
    super.dispose();
  }

  /// What the box said last, so that a card shown is heard once.
  BookLookup? _last;

  void _typed() {
    final now = BookCases.lookup(box.text);
    final was = _last;
    _last = now;
    if (was != null && was.match == null && now.match != null) {
      Sounds.play(
        now.match == BookCodeMatch.found ? Sfx.right : Sfx.errorBlocked,
      );
    } else if (was?.fault == null && now.fault != null) {
      Sounds.play(Sfx.errorBlocked);
    }
    setState(() {});
  }

  void _focus() {
    if (mounted) boxFocus.requestFocus();
  }

  Future<void> _play(BookCase book) async {
    Sounds.play(Sfx.button);
    Progress.openedBook(book.code);
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            CaseScreen(pack: <String>[book.text], index: 0, book: book),
      ),
    );
  }

  /// The filter sheet of the page (owner, 2026-12-12: "filter by book,
  /// edition, difficulty, location"; APP-UX-041): every book, edition,
  /// level and place the printed cases have.
  void _openFilter(BuildContext context) {
    final filter = ListFilters.book;
    showFilterSheet(
      context,
      listenable: filter,
      onClear: () => ListFilters.setBookFilter(BookFilter.none),
      fields: () {
        final now = filter.value;
        final books = <int, Mode>{
          for (final p in BookCases.printed) p.book.volume: p.book.mode,
        };
        final editions = <int>{
          for (final p in BookCases.printed) p.book.edition,
        };
        final tiers = <String>{for (final p in BookCases.printed) p.tier};
        final places = <String>{
          for (final p in BookCases.printed)
            CasePicture.headerOf(p.book.text).setting,
        };
        final placeChips = placeChoices(places);
        return <FilterField>[
          FilterField(
            id: 'book',
            title: words.filterBook,
            choices: <FilterChoice>[
              for (final v in books.keys.toList()..sort())
                (key: '$v', label: words.bookFilterName(v, books[v]!)),
            ],
            chosen: <String>{for (final v in now.books) '$v'},
            onToggle: (key) => ListFilters.setBookFilter(
              now.copyWith(books: toggled(now.books, int.parse(key))),
            ),
          ),
          FilterField(
            id: 'edition',
            title: words.filterEdition,
            choices: <FilterChoice>[
              for (final e in editions.toList()..sort())
                (key: '$e', label: words.bookEdition(e)),
            ],
            chosen: <String>{for (final e in now.editions) '$e'},
            onToggle: (key) => ListFilters.setBookFilter(
              now.copyWith(editions: toggled(now.editions, int.parse(key))),
            ),
          ),
          FilterField(
            id: 'tier',
            title: words.filterDifficulty,
            choices: <FilterChoice>[
              for (final t in Tier.values)
                if (tiers.contains(t.name)) (key: t.name, label: tierLabel(t)),
            ],
            chosen: now.tiers,
            onToggle: (key) => ListFilters.setBookFilter(
              now.copyWith(tiers: toggled(now.tiers, key)),
            ),
          ),
          FilterField(
            id: 'place',
            title: words.filterLocation,
            choices: placeChips,
            chosen: chosenPlaces(placeChips, now.places),
            onToggle: (key) => ListFilters.setBookFilter(
              now.copyWith(places: togglePlaces(now.places, key)),
            ),
          ),
        ];
      },
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge(<Listenable>[
      Progress.language,
      Progress.bookSolved,
      Progress.bookRecent,
      ListFilters.book,
      Art.loaded,
    ]),
    builder: (context, _) => Theme(
      data: themeFor(lookFor(Mode.detective, Art.loaded.value)),
      child: Builder(builder: _page),
    ),
  );

  Widget _page(BuildContext context) {
    final theme = Theme.of(context);
    final look = ModeLook.of(context);
    final ink = theme.textTheme.bodyLarge?.copyWith(color: look.ink);
    final border = OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(3)),
      borderSide: BorderSide(color: look.ink, width: 2),
    );
    final found = BookCases.lookup(box.text);
    // More than six digits are a code of no book this game knows (a 7-digit
    // code of a later book, docs/features/BookCodes.md).
    final message = found.fault == BookCodeFault.notDigit
        ? words.bookCodeNotDigit
        : found.fault == BookCodeFault.tooLong
        ? words.bookCodeUnknown
        : found.match == BookCodeMatch.typo
        ? words.bookCodeTypo
        : found.match == BookCodeMatch.unknown
        ? words.bookCodeUnknown
        : null;
    final recent = <BookCase>[
      for (final code in Progress.bookRecent.value)
        if (BookCases.of(code) case final BookCase b) b,
    ];
    final empty = found.digits.isEmpty && found.fault == null;
    final filter = ListFilters.book.value;
    // Nothing typed: every printed case under the box until a filter is
    // set, then those it lets through (owner, 2026-12-13 morning; until
    // then listed only while a filter was on, APP-UX-041).
    final matches = empty
        ? <BookCase>[
            for (final p in BookCases.printed)
              if (filter.passes(
                volume: p.book.volume,
                edition: p.book.edition,
                tier: p.tier,
                place: CasePicture.headerOf(p.book.text).setting,
              ))
                p.book,
          ]
        : const <BookCase>[];
    final children = <Widget>[
      Text(
        words.bookCodePrompt,
        key: const ValueKey<String>('book-prompt'),
        style: ink,
      ),
      const SizedBox(height: 12),
      TextField(
        key: const ValueKey<String>('book-code-box'),
        controller: box,
        focusNode: boxFocus,
        autofocus: widget.focus,
        keyboardType: TextInputType.number,
        // The hyphen comes as the digits are typed (owner, 2026-12-16, F7).
        inputFormatters: const <TextInputFormatter>[BookCodeFormatter()],
        textAlign: TextAlign.center,
        autocorrect: false,
        enableSuggestions: false,
        style: theme.textTheme.headlineMedium?.copyWith(
          color: look.ink,
          letterSpacing: 4,
        ),
        decoration: InputDecoration(
          // The example, reserved: never a code (GEN-082).
          hintText: formatBookCode(bookCodeExample),
          hintStyle: theme.textTheme.headlineMedium?.copyWith(
            color: look.ink.withValues(alpha: 0.35),
            letterSpacing: 4,
          ),
          suffixIcon: box.text.isEmpty
              ? null
              : IconButton(
                  key: const ValueKey<String>('book-code-clear'),
                  tooltip: words.closeButton,
                  icon: Icon(Icons.close, color: look.ink),
                  onPressed: box.clear,
                ),
          filled: true,
          fillColor: UiArt.card,
          border: border,
          enabledBorder: border,
          focusedBorder: border.copyWith(
            borderSide: BorderSide(color: look.ink, width: 3),
          ),
        ),
      ),
      const SizedBox(height: 16),
      if (message != null)
        Text(
          message,
          key: const ValueKey<String>('book-code-message'),
          style: ink,
        )
      else if (found.found case final BookCase book)
        BookCaseCard(
          book: book,
          solved: Progress.bookSolved.value.contains(book.code),
          onTap: () => _play(book),
        )
      // A filter on and nothing typed: the cases it lets through, under
      // the box (owner, 2026-12-12; APP-UX-041). Built as they scroll in.
      else if (empty && filter.isOn)
        if (matches.isEmpty)
          NoMatch(onClear: () => ListFilters.setBookFilter(BookFilter.none))
        else
          const SizedBox.shrink()
      else if (empty && recent.isNotEmpty) ...<Widget>[
        Text(
          words.bookRecentHeading,
          key: const ValueKey<String>('book-recent'),
          style: boldOf(theme.textTheme.titleMedium).copyWith(color: look.ink),
        ),
        const SizedBox(height: 8),
        for (final book in recent)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: BookCaseCard(
              book: book,
              solved: Progress.bookSolved.value.contains(book.code),
              onTap: () => _play(book),
            ),
          ),
      ],
    ];
    return PaperBackground(
      child: BarScaffold(
        bar: PixelAppBar(
          look: look,
          title: Text(words.bookPageTitle),
          actions: <Widget>[
            FilterButton(
              on: filter.isOn,
              onPressed: () => _openFilter(context),
            ),
            const AppMenu(story: Mode.detective),
          ],
        ),
        body: SafeArea(
          // The column, then the cases the filter lets through, one card
          // each, built as they scroll in.
          child: ListView.builder(
            key: const ValueKey<String>('book-scroll'),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            itemCount: 1 + matches.length,
            itemBuilder: (context, i) => Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: BookScreen.width),
                child: i == 0
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: children,
                      )
                    : Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: BookCaseCard(
                          book: matches[i - 1],
                          solved: Progress.bookSolved.value.contains(
                            matches[i - 1].code,
                          ),
                          onTap: () => _play(matches[i - 1]),
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The card of a book case (APP-UX-035): its empty map, its name "Case 26 ·
/// Easy" (its title until 2026-12-11, APP-UX-039), "Volume 1 · Detective ·
/// Case 48", "App code 482-913", and the tick once solved. A tap plays it.
class BookCaseCard extends StatelessWidget {
  const BookCaseCard({
    required this.book,
    required this.solved,
    required this.onTap,
    super.key,
  });

  final BookCase book;
  final bool solved;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final look = ModeLook.of(context);
    final c = CasePicture.caseOf(book.text);
    // The map as the book prints it: nobody placed, the first grid.
    final map = CasePicture(text: book.text, mode: book.mode);
    return Semantics(
      button: true,
      child: GestureDetector(
        key: ValueKey<String>('book-card-${book.code}'),
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: NineSlice(
          UiArt.panelCard,
          extra: const EdgeInsets.fromLTRB(4, 4, 4, 4),
          fallback: (context, child) => Card(
            child: Padding(padding: const EdgeInsets.all(8), child: child),
          ),
          child: Row(
            children: <Widget>[
              SizedBox(width: BookScreen.mapSize, child: map),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    // "Case 26 · Easy", never the case's title (owner,
                    // 2026-12-11; APP-UX-039).
                    Text(
                      caseName(c, 0, lesson: false),
                      key: ValueKey<String>('book-card-name-${book.code}'),
                      style: boldOf(theme.textTheme.titleMedium)
                          .copyWith(color: look.ink),
                    ),
                    const SizedBox(height: 4),
                    for (final line in <String>[
                      book.cardLine,
                      words.appCodeLine(formatBookCode(book.code)),
                    ])
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          line,
                          maxLines: 1,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: look.ink,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              if (solved)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: UiIcon(
                    UiArt.markSolved,
                    key: const ValueKey<String>('book-card-solved'),
                    fallback: Icons.check_circle,
                    color: Colors.green,
                    size: 32,
                    semanticLabel: words.solvedMark,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Shows a book code as the book prints it while it is typed: the engine
/// says what the box holds (`bookCodeAsTyped`; owner, 2026-12-16, the
/// player audit's F7: "904855" showed without its hyphen).
class BookCodeFormatter extends TextInputFormatter {
  const BookCodeFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // While a word is being composed (an IME), nothing is changed.
    if (newValue.composing.isValid && !newValue.composing.isCollapsed) {
      return newValue;
    }
    final shown = bookCodeAsTyped(
      oldValue.text,
      newValue.text,
      newValue.selection.isValid
          ? newValue.selection.extentOffset
          : newValue.text.length,
    );
    if (shown.text == newValue.text &&
        shown.cursor == newValue.selection.extentOffset) {
      return newValue;
    }
    return TextEditingValue(
      text: shown.text,
      selection: TextSelection.collapsed(offset: shown.cursor),
    );
  }
}
