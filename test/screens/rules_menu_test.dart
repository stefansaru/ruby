// The rules of each mode in the three-dots menu (owner, 2026-12-05, problem
// 87, "Three menu entries"; APP-UX-028): three entries before the glossary,
// each a card of the mode's rules with the head of whom each is about.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/rules_card.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';

import '../support/languages.dart';

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(dropTestWordings);

  for (final language in <Language>[Language.enGb, Language.ro]) {
    for (final screen in <Size>[const Size(411, 914), const Size(360, 780)]) {
      testWidgets('APP-UX-028 the menu has "Detective rules", "Cat rules" and '
          '"Christmas rules" before the glossary (${language.code}, $screen); '
          'each opens a card of every rule of its mode, a head beside each, '
          'the lines scrolling when they do not fit, and Close, always on the '
          'screen, shuts it', (tester) async {
        speak(language);
        Progress.language.value = language;
        addTearDown(() {
          speak(Language.enGb);
          Progress.language.value = Language.enGb;
        });
        tester.view.physicalSize = screen;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(const DetectiveSudokuApp());
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: 'the main page');
        for (final mode in Mode.values) {
          await tester.tap(find.byType(AppMenu));
          await tester.pumpAndSettle();
          final entry = find.text(words.rulesMenuLabel(mode));
          expect(entry, findsOneWidget, reason: mode.name);
          // Before the glossary, after the language.
          expect(
            tester.getRect(entry).top,
            lessThan(tester.getRect(find.text(words.glossaryLabel)).top),
          );
          expect(
            tester.getRect(entry).top,
            greaterThan(tester.getRect(find.text(words.languageLabel)).top),
          );
          await tester.tap(entry);
          await tester.pumpAndSettle();
          final card = find.byKey(ValueKey<String>('rules-card-${mode.name}'));
          expect(card, findsOneWidget);
          expect(tester.takeException(), isNull, reason: 'card ${mode.name}');
          final rules = words.modeRules(mode);
          expect(rules, isNotEmpty);
          for (var i = 0; i < rules.length; i++) {
            final row = find.byKey(ValueKey<String>('rule-${mode.name}-$i'));
            expect(
              find.descendant(of: row, matching: find.text(rules[i].$1)),
              findsOneWidget,
            );
            // A head (here the stand-in icon: no art is loaded) beside it,
            // on the left of the words.
            final head = find.descendant(
              of: row,
              matching: find.byKey(
                ValueKey<String>('rule-icon-${rules[i].$2}'),
              ),
            );
            expect(head, findsOneWidget, reason: rules[i].$1);
            expect(
              tester.getRect(head).right,
              lessThan(tester.getRect(find.text(rules[i].$1)).left),
            );
          }
          // Close is on the screen whatever the length of the lines.
          final close = find.byKey(const ValueKey<String>('rules-close'));
          expect(
            (Offset.zero & screen).contains(tester.getRect(close).bottomRight),
            isTrue,
            reason: '${mode.name} at $screen',
          );
          await tester.tap(close);
          await tester.pumpAndSettle();
          expect(card, findsNothing);
        }
        expect(tester.takeException(), isNull);
      });
    }
  }

  test('APP-UX-028 every rule of every mode is about somebody the card can '
      'draw, and the first drawing named for each is in assets/art/', () {
    const known = <String>{
      'person',
      'cat',
      'mouse',
      'reindeer',
      'frosty',
      'friend',
      'thing',
    };
    for (final mode in Mode.values) {
      for (final (String line, String about) in words.modeRules(mode)) {
        expect(known, contains(about), reason: line);
        final heads = rulesHeads(about, mode);
        expect(heads, isNotEmpty, reason: about);
        expect(
          File('assets/art/${heads.first}.png').existsSync(),
          isTrue,
          reason: '$about in ${mode.name}: ${heads.first}',
        );
      }
    }
    // The find of each mode: the ruby, the mouse, the present.
    expect(rulesHeads('thing', Mode.detective), <String>['things/ruby']);
    expect(rulesHeads('thing', Mode.cat), <String>['cats/victim']);
    expect(rulesHeads('thing', Mode.christmas), <String>[
      'christmas/lost_present',
    ]);
  });
}
