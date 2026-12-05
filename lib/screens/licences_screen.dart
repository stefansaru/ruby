/// The page of licences, opened from the three-dots menu (owner,
/// 2026-12-05; APP-UX-024).
///
/// The owner's words: "add searchbar and checkboxes `[x] title` (default
/// checked) `[] content` (default unchecked) `[] case sensitive` (default
/// unchecked). Please remove Ruby detective Sudoku and 'Powered by
/// Flutter'". Flutter's own page (`showLicensePage`, until 2026-12-05)
/// heads its list with the game's name and "Powered by Flutter" and has no
/// search, so the game draws its own, on its paper and bar, from the same
/// registry (`LicenseRegistry`: the packages' licences and the four fonts'
/// of `fontLicences`, lib/main.dart).
library;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../engine/wording.dart' show words;
import '../theme/mode_look.dart';
import '../widgets/ui_art.dart';

/// One package or font and the text of its licences, each licence its own
/// entry of [texts] (a package can have several).
class Licence {
  const Licence(this.name, this.texts);

  final String name;
  final List<List<LicenseParagraph>> texts;

  /// The whole text as one string: what a search of the content reads.
  String get text => <String>[
    for (final t in texts) for (final p in t) p.text,
  ].join('\n');
}

/// The licences of [entries] by package, in the order of their names
/// (capitals not counted). An entry for several packages counts for each.
List<Licence> licencesOf(Iterable<LicenseEntry> entries) {
  final by = <String, List<List<LicenseParagraph>>>{};
  for (final entry in entries) {
    final paragraphs = entry.paragraphs.toList();
    for (final package in entry.packages) {
      by.putIfAbsent(package, () => <List<LicenseParagraph>>[]).add(paragraphs);
    }
  }
  final names = by.keys.toList()
    ..sort((String a, String b) => a.toLowerCase().compareTo(b.toLowerCase()));
  return <Licence>[for (final n in names) Licence(n, by[n]!)];
}

/// Whether [licence] is shown for the search [query] (owner, 2026-12-05;
/// APP-UX-024): every licence while the box is empty; else one whose name
/// holds the query when [title] is ticked, or whose text does when
/// [content] is; both ticked, either. Capitals count only when
/// [caseSensitive] is ticked. Neither ticked: nothing is searched, so
/// nothing is found.
bool licenceMatches(
  Licence licence,
  String query, {
  required bool title,
  required bool content,
  required bool caseSensitive,
}) {
  if (query.isEmpty) return true;
  String fold(String s) => caseSensitive ? s : s.toLowerCase();
  final q = fold(query);
  return (title && fold(licence.name).contains(q)) ||
      (content && fold(licence.text).contains(q));
}

/// The page: the thanks, the search box and its three ticks, and the list
/// of what matches; a row opens the text of its licences.
class LicencesScreen extends StatefulWidget {
  const LicencesScreen({this.source, super.key});

  /// Where the licences come from: the registry, or a test's own.
  final Stream<LicenseEntry> Function()? source;

  @override
  State<LicencesScreen> createState() => LicencesScreenState();
}

class LicencesScreenState extends State<LicencesScreen> {
  /// Null while the licences are gathered.
  List<Licence>? all;

  final TextEditingController search = TextEditingController();
  bool title = true;
  bool content = false;
  bool caseSensitive = false;

  @override
  void initState() {
    super.initState();
    final source = widget.source ?? () => LicenseRegistry.licenses;
    source().toList().then((List<LicenseEntry> entries) {
      if (mounted) setState(() => all = licencesOf(entries));
    });
    search.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  List<Licence> get shown => <Licence>[
    for (final l in all ?? const <Licence>[])
      if (licenceMatches(
        l,
        search.text,
        title: title,
        content: content,
        caseSensitive: caseSensitive,
      ))
        l,
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final look = ModeLook.of(context);
    final loaded = all;
    final rows = shown;
    return PaperBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: PixelAppBar(look: look, title: Text(words.licensesLabel)),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: NineSlice(
                UiArt.panelCard,
                extra: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                fallback: (context, child) => Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: child,
                  ),
                ),
                child: Text(
                  words.licencesThanks,
                  key: const ValueKey<String>('licences-thanks'),
                  style: theme.textTheme.bodyLarge?.copyWith(color: look.ink),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: TextField(
                key: const ValueKey<String>('licences-search'),
                controller: search,
                style: theme.textTheme.bodyLarge?.copyWith(color: look.ink),
                decoration: InputDecoration(
                  hintText: words.licencesSearchHint,
                  prefixIcon: Icon(Icons.search, color: look.ink),
                  suffixIcon: search.text.isEmpty
                      ? null
                      : IconButton(
                          key: const ValueKey<String>('licences-clear'),
                          tooltip: words.closeButton,
                          icon: Icon(Icons.close, color: look.ink),
                          onPressed: search.clear,
                        ),
                  filled: true,
                  fillColor: UiArt.card,
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: const BorderRadius.all(Radius.circular(3)),
                    borderSide: BorderSide(color: look.ink, width: 2),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: const BorderRadius.all(Radius.circular(3)),
                    borderSide: BorderSide(color: look.ink, width: 2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: const BorderRadius.all(Radius.circular(3)),
                    borderSide: BorderSide(color: look.ink, width: 3),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
              child: Wrap(
                children: <Widget>[
                  _Tick(
                    key: const ValueKey<String>('licences-title'),
                    label: words.licencesTitleTick,
                    value: title,
                    onChanged: (bool v) => setState(() => title = v),
                  ),
                  _Tick(
                    key: const ValueKey<String>('licences-content'),
                    label: words.licencesContentTick,
                    value: content,
                    onChanged: (bool v) => setState(() => content = v),
                  ),
                  _Tick(
                    key: const ValueKey<String>('licences-case'),
                    label: words.licencesCaseTick,
                    value: caseSensitive,
                    onChanged: (bool v) => setState(() => caseSensitive = v),
                  ),
                ],
              ),
            ),
            Divider(height: 8, thickness: 2, color: look.ink),
            Expanded(
              child: loaded == null
                  ? const Center(child: CircularProgressIndicator())
                  : rows.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        words.licencesNothing,
                        key: const ValueKey<String>('licences-nothing'),
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: look.ink,
                        ),
                      ),
                    )
                  : ListView.builder(
                      key: const ValueKey<String>('licences-list'),
                      itemCount: rows.length,
                      itemBuilder: (context, i) => ListTile(
                        key: ValueKey<String>('licence-${rows[i].name}'),
                        title: Text(
                          rows[i].name,
                          style: TextStyle(color: look.ink),
                        ),
                        trailing: const UiIcon(
                          UiArt.next,
                          fallback: Icons.chevron_right,
                          size: 20,
                        ),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => LicenceTextScreen(rows[i]),
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A tick and its word, the whole of it tappable.
class _Tick extends StatelessWidget {
  const _Tick({
    required this.label,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final ink = ModeLook.of(context).ink;
    return InkWell(
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Checkbox(
              value: value,
              activeColor: ink,
              checkColor: UiArt.cream,
              side: BorderSide(color: ink, width: 2),
              onChanged: (bool? v) => onChanged(v ?? false),
            ),
            Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: ink),
            ),
          ],
        ),
      ),
    );
  }
}

/// The text of the licences of one package or font, on the game's paper.
class LicenceTextScreen extends StatelessWidget {
  const LicenceTextScreen(this.licence, {super.key});

  final Licence licence;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final look = ModeLook.of(context);
    final style = theme.textTheme.bodyMedium?.copyWith(color: look.ink);
    return PaperBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: PixelAppBar(look: look, title: Text(licence.name)),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: <Widget>[
            for (final (int i, List<LicenseParagraph> text)
                in licence.texts.indexed) ...<Widget>[
              if (i > 0) Divider(height: 32, thickness: 2, color: look.ink),
              for (final p in text)
                Padding(
                  padding: EdgeInsets.only(
                    top: 6,
                    left: p.indent == LicenseParagraph.centeredIndent
                        ? 0
                        : 12.0 * p.indent,
                  ),
                  child: Text(
                    p.text,
                    textAlign: p.indent == LicenseParagraph.centeredIndent
                        ? TextAlign.center
                        : TextAlign.start,
                    style: style,
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
