// The card of an object opened from a case says who can be on it in the
// mode being played, and only that mode (owner, 2026-12-05, V4, "This mode
// only"; APP-UX-028). The card of the glossary, opened from no case, keeps
// its one sentence.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/widgets/term_picture.dart';

import '../support/languages.dart';

final CaseDef _case = parseCase('''
case usecard
title Use card
setting home
area L Living Room
kind a sit stool
kind b block small table
grid Home 4 4
La. Lb. L.. L..
L.. L.. L.. L..
L.. L.. L.. L..
L.. L.. L.. L..
person A Anna f
person B Ben m
person C Cora f
victim V Vera f
''');

void main() {
  tearDown(dropTestWordings);

  for (final language in <Language>[Language.enGb, Language.ro]) {
    for (final mode in <Mode>[Mode.detective, Mode.christmas]) {
      testWidgets('APP-UX-028 the card of an object opened from a case shows '
          'the lines of its mode under the name, and the glossary card its '
          'one sentence (${language.code}, ${mode.name})', (tester) async {
        speak(language);
        addTearDown(() => speak(Language.enGb));
        for (final (int kind, bool sit) in <(int, bool)>[
          (0, true),
          (1, false),
        ]) {
          final name = _case.kinds[kind].name;
          final lines = words.objectUseLines(_case, kind, mode);
          expect(lines, isNotEmpty, reason: name);
          await tester.pumpWidget(
            MaterialApp(
              home: Scaffold(
                body: ObjectCard(name: name, sit: sit, c: _case, mode: mode),
              ),
            ),
          );
          for (var i = 0; i < lines.length; i++) {
            final line = find.byKey(ValueKey<String>('object-$name-use-$i'));
            expect(line, findsOneWidget, reason: '$name $i');
            expect(tester.widget<Text>(line).data, lines[i]);
          }
          // Not the sentence of before, nor any other mode's lines.
          final before = sit
              ? words.objectSits(name, mode: mode)
              : words.objectBlocks(name, mode: mode);
          expect(find.text(before), findsNothing, reason: name);
          for (final other in Mode.values) {
            if (other == mode) continue;
            for (final l in words.objectUseLines(_case, kind, other)) {
              if (lines.contains(l)) continue;
              expect(find.text(l), findsNothing, reason: '$name ${other.name}');
            }
          }
          // The glossary's card: no case, the sentence of before.
          await tester.pumpWidget(
            MaterialApp(
              home: Scaffold(
                body: ObjectCard(name: name, sit: sit, mode: mode),
              ),
            ),
          );
          expect(find.text(before), findsOneWidget, reason: name);
          expect(
            find.byKey(ValueKey<String>('object-$name-use-0')),
            findsNothing,
          );
        }
      });
    }
  }
}
