/// The rules of a mode on a card, opened from the three-dots menu (owner,
/// 2026-12-05, problem 87, ruling "Three menu entries"; APP-UX-028):
/// "Detective rules", "Cat rules", "Christmas rules", each a card with one
/// line per rule and beside each line the head of whom it is about.
library;

import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../engine/model.dart';
import '../engine/story.dart';
import '../engine/wording.dart' show words;
import '../theme/mode_look.dart';
import '../widgets/art.dart';
import '../widgets/ui_art.dart';

/// Shows the rules of [mode] over the screen.
Future<void> showRules(BuildContext context, Mode mode) => showDialog<void>(
  context: context,
  builder: (context) => RulesCard(mode: mode),
);

/// The drawings that may stand for [about] (a `modeRules` row's second
/// half) in [mode], the first one drawn wins: a detective's head for
/// 'person', a cat's for 'cat', the mouse, the reindeer and Frosty by their
/// own heads, a Christmas friend's for 'friend', and the mode's first find
/// for 'thing' (the ruby, the mouse, the present). The heads are those of
/// the doors of the main page where they can be (APP-UX-017), so a player
/// meets faces they know.
List<String> rulesHeads(String about, Mode mode) => switch (about) {
  'person' => const <String>['people_heads/anna', 'people_heads/ben'],
  'cat' => const <String>['cats_heads/woman_01', 'cats_heads/man_01'],
  'mouse' => <String>['cats_heads/$silentFigure', 'cats/$silentFigure'],
  'reindeer' => const <String>['christmas_heads/dasher'],
  'frosty' => const <String>['christmas_heads/frosty'],
  'friend' => const <String>[
    'christmas_heads/juniper',
    'christmas_heads/santa',
  ],
  'thing' => <String>[findDrawing(firstFind(mode), mode)],
  _ => const <String>[],
};

/// The first find of [mode]: what its lessons are about.
Find firstFind(Mode mode) => switch (mode) {
  Mode.detective => detectiveFinds.first,
  Mode.cat => catFinds.first,
  Mode.christmas => lostFind(lostThings.first),
};

/// The card itself: on the drawn paper card when the art is there (as the
/// list of languages and About are, APP-UX-012), else a plain dialog.
class RulesCard extends StatelessWidget {
  const RulesCard({required this.mode, super.key});

  final Mode mode;

  /// The side of a head beside a rule, in logical pixels.
  static const double headSize = 40;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = ModeLook.of(context).ink;
    final rules = words.modeRules(mode);
    final body = ValueListenableBuilder<Art?>(
      valueListenable: Art.loaded,
      builder: (context, art, _) => Column(
        key: ValueKey<String>('rules-card-${mode.name}'),
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            words.rulesMenuLabel(mode),
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(color: ink),
          ),
          const SizedBox(height: 10),
          // The lines scroll when they do not fit; the title and Close
          // always show (a Romanian Christmas card did not fit at 411 by
          // 914, 2026-12-05).
          Flexible(
            child: SingleChildScrollView(
              key: const ValueKey<String>('rules-lines'),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  for (var i = 0; i < rules.length; i++)
                    Padding(
                      key: ValueKey<String>('rule-${mode.name}-$i'),
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        children: <Widget>[
                          SizedBox.square(
                            dimension: headSize,
                            child: _head(art, rules[i].$2),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              rules[i].$1,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: ink,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: PixelButton(
              key: const ValueKey<String>('rules-close'),
              onPressed: () => Navigator.of(context).pop(),
              label: words.closeButton,
            ),
          ),
        ],
      ),
    );
    if (!hasPanel(UiArt.panelCard)) {
      return Dialog(
        child: Padding(padding: const EdgeInsets.all(20), child: body),
      );
    }
    return Dialog(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      elevation: 0,
      child: NineSlice(
        UiArt.panelCard,
        extra: const EdgeInsets.fromLTRB(16, 14, 16, 12),
        child: body,
      ),
    );
  }

  /// The drawing of [about], or a plain icon while the art is not there.
  Widget _head(Art? art, String about) {
    for (final key in rulesHeads(about, mode)) {
      final image = art?.drawing(key);
      if (image != null) return _Drawing(image, key: ValueKey<String>(key));
    }
    return Icon(
      switch (about) {
        'thing' || 'mouse' => Icons.search,
        'reindeer' || 'cat' => Icons.pets,
        'frosty' => Icons.ac_unit,
        _ => Icons.person,
      },
      key: ValueKey<String>('rule-icon-$about'),
      size: headSize * 0.7,
    );
  }
}

class _Drawing extends StatelessWidget {
  const _Drawing(this.image, {super.key});

  final ui.Image image;

  @override
  Widget build(BuildContext context) => RawImage(
    image: image,
    width: RulesCard.headSize,
    height: RulesCard.headSize,
    filterQuality: artFilter,
  );
}
