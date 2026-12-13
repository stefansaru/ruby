import 'package:flutter/material.dart';

import '../engine/wording.dart';
import '../services/list_filter.dart';
import '../services/sounds.dart';
import '../theme/faces.dart';
import '../theme/mode_look.dart';
import '../widgets/ui_art.dart';

/// One choice of a field of the filter sheet: what it keeps (`key`) and
/// what its chip says (`label`).
typedef FilterChoice = ({String key, String label});

/// One field of the filter sheet (APP-UX-040, APP-UX-041): its heading,
/// its chips, the ones chosen, and what a tap on a chip does.
class FilterField {
  const FilterField({
    required this.id,
    required this.title,
    required this.choices,
    required this.chosen,
    required this.onToggle,
    this.none,
  });

  /// A field of one choice (the Book field of a mode list, owner,
  /// 2026-12-13): the key of its default chip, which counts as nothing
  /// chosen; a tap on a chip chooses it. Null: chips chosen freely.
  final String? none;

  /// Something is chosen in this field: Clear has work to do.
  bool get isChosen =>
      none == null ? chosen.isNotEmpty : !chosen.contains(none);

  /// For the keys of the chips: `filter-<id>-<key>`.
  final String id;
  final String title;
  final List<FilterChoice> choices;
  final Set<String> chosen;
  final ValueChanged<String> onToggle;
}

/// [set] with [key] in it, or out of it when it was in.
Set<T> toggled<T>(Set<T> set, T key) =>
    set.contains(key) ? (<T>{...set}..remove(key)) : <T>{...set, key};

/// The chips of a Location field for the places [ids], one per name in
/// the language in use, alphabetical: two places of one name (the
/// detectives' farm and the cats' farm on the Book page) are one chip,
/// whose key holds both ids, `farm|cat_farm` (found on the emulator,
/// 2026-12-12: "Farm" and "Home" stood twice).
List<FilterChoice> placeChoices(Iterable<String> ids) {
  final byName = <String, Set<String>>{};
  for (final id in ids) {
    byName
        .putIfAbsent(words.name(NameKind.place, id), () => <String>{})
        .add(id);
  }
  return <FilterChoice>[
    for (final MapEntry(:key, :value) in byName.entries)
      (key: (value.toList()..sort()).join('|'), label: key),
  ]..sort((a, b) => a.label.compareTo(b.label));
}

/// The keys of [choices] (from [placeChoices]) whose places are all in
/// [chosen].
Set<String> chosenPlaces(List<FilterChoice> choices, Set<String> chosen) =>
    <String>{
      for (final c in choices)
        if (c.key.split('|').every(chosen.contains)) c.key,
    };

/// [chosen] with the places of the chip [key] let go when all were in it,
/// else all put in.
Set<String> togglePlaces(Set<String> chosen, String key) {
  final ids = key.split('|');
  return ids.every(chosen.contains)
      ? chosen.difference(ids.toSet())
      : chosen.union(ids.toSet());
}

/// The filter icon on a list's bar (owner, 2026-12-12: "a filter icon in
/// the same style as the rest of our UI"; APP-UX-040): the drawn funnel,
/// with a dot of the mode's accent while a filter is on.
class FilterButton extends StatelessWidget {
  const FilterButton({required this.on, required this.onPressed, super.key});

  /// A filter is on: the dot shows.
  final bool on;
  final VoidCallback onPressed;

  /// The icon's size on the bar, as the menu's.
  static const double size = 28;

  @override
  Widget build(BuildContext context) {
    final look = ModeLook.of(context);
    return IconButton(
      key: const ValueKey<String>('filter-button'),
      tooltip: words.filterButton,
      onPressed: onPressed,
      icon: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          const UiIcon(
            UiArt.filter,
            fallback: Icons.filter_alt_outlined,
            size: size,
          ),
          if (on)
            Positioned(
              right: -3,
              top: -3,
              child: Container(
                key: const ValueKey<String>('filter-dot'),
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: look.accent,
                  shape: BoxShape.circle,
                  border: Border.all(color: UiArt.ink, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Opens the filter sheet from the bottom, on the cards' paper with the
/// mode's ink (owner, 2026-12-12: "a bottom sheet with chips per field
/// (multi-select) and Clear"): [fields] built again whenever [listenable]
/// changes, a chip per choice, "Hide grids" when [hideGrids] (the mode
/// lists; the Book page's cards always show their map), and Clear, which
/// calls [onClear].
Future<void> showFilterSheet(
  BuildContext context, {
  required Listenable listenable,
  required List<FilterField> Function() fields,
  required VoidCallback onClear,
  bool hideGrids = false,
}) {
  Sounds.play(Sfx.menuOpen);
  final theme = Theme.of(context);
  final look = ModeLook.of(context);
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: hasPanel(UiArt.panelCard) ? UiArt.card : null,
    shape: RoundedRectangleBorder(
      side: BorderSide(color: look.ink, width: 2),
      borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
    ),
    builder: (_) => Theme(
      data: theme,
      child: ListenableBuilder(
        listenable: Listenable.merge(<Listenable>[
          listenable,
          ListFilters.hideGrids,
        ]),
        builder: (context, _) =>
            _Sheet(fields: fields(), onClear: onClear, hideGrids: hideGrids),
      ),
    ),
  );
}

class _Sheet extends StatelessWidget {
  const _Sheet({
    required this.fields,
    required this.onClear,
    required this.hideGrids,
  });

  final List<FilterField> fields;
  final VoidCallback onClear;
  final bool hideGrids;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final look = ModeLook.of(context);
    final heading = boldOf(theme.textTheme.titleMedium)
        .copyWith(color: look.ink);
    final anyChosen = fields.any((FilterField f) => f.isChosen);
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        child: SingleChildScrollView(
          key: const ValueKey<String>('filter-sheet'),
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      words.filterButton,
                      style: boldOf(theme.textTheme.titleLarge)
                          .copyWith(color: look.ink),
                    ),
                  ),
                  TextButton(
                    key: const ValueKey<String>('filter-clear'),
                    style: TextButton.styleFrom(foregroundColor: look.ink),
                    onPressed: anyChosen
                        ? () {
                            Sounds.play(Sfx.button);
                            onClear();
                          }
                        : null,
                    child: Text(words.filterClear),
                  ),
                ],
              ),
              if (hideGrids)
                SwitchListTile(
                  key: const ValueKey<String>('hide-grids'),
                  contentPadding: EdgeInsets.zero,
                  title: Text(words.hideGrids, style: heading),
                  value: ListFilters.hideGrids.value,
                  onChanged: (bool value) {
                    Sounds.play(value ? Sfx.toggleOn : Sfx.toggleOff);
                    ListFilters.setHideGrids(value: value);
                  },
                ),
              for (final field in fields)
                if (field.choices.isNotEmpty) ...<Widget>[
                  const SizedBox(height: 12),
                  Text(field.title, style: heading),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: <Widget>[
                      for (final choice in field.choices)
                        _Chip(
                          key: ValueKey<String>(
                            'filter-${field.id}-${choice.key}',
                          ),
                          label: choice.label,
                          chosen: field.chosen.contains(choice.key),
                          onTap: () {
                            final chosen = field.chosen.contains(choice.key);
                            // A field of one choice: its chosen chip stays.
                            if (chosen && field.none != null) return;
                            Sounds.play(chosen ? Sfx.toggleOff : Sfx.toggleOn);
                            field.onToggle(choice.key);
                          },
                        ),
                    ],
                  ),
                ],
            ],
          ),
        ),
      ),
    );
  }
}

/// A chip of the sheet: on the paper with the mode's ink round it; chosen,
/// on the mode's accent with a tick.
class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.chosen,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool chosen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final look = ModeLook.of(context);
    return FilterChip(
      label: Text(label),
      selected: chosen,
      onSelected: (_) => onTap(),
      showCheckmark: true,
      checkmarkColor: look.ink,
      labelStyle: TextStyle(color: look.ink),
      backgroundColor: UiArt.card,
      selectedColor: look.accent,
      side: BorderSide(color: look.ink, width: 2),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(3)),
      ),
    );
  }
}

/// What a list says when its filter leaves nothing (APP-UX-040): a short
/// line and Clear.
class NoMatch extends StatelessWidget {
  const NoMatch({required this.onClear, super.key});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final look = ModeLook.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          key: const ValueKey<String>('filter-no-match'),
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              words.filterNoMatch,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge
                  ?.copyWith(color: look.ink),
            ),
            const SizedBox(height: 12),
            PixelButton(
              key: const ValueKey<String>('filter-no-match-clear'),
              onPressed: () {
                Sounds.play(Sfx.button);
                onClear();
              },
              label: words.filterClear,
            ),
          ],
        ),
      ),
    );
  }
}
