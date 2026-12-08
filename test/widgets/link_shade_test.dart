// Problem 111 (owner, 2026-12-07): the rule lines under the grid link the
// areas and objects they name ("Objects and areas"); a tap on an area
// lights its squares and opens a card with its name; every tappable word,
// and only a tappable word, has a soft square shade behind it, the colour
// beneath 12% darker ("Everywhere tappable"; "Same color, only slightly
// darker"; "~12% darker, square"). APP-UX-004.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/base.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/person_card.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/clue_text.dart';
import 'package:ruby/widgets/spotlight.dart';
import 'package:ruby/widgets/term_picture.dart';


/// The leaves of the text [finder] draws, each with its style.
List<TextSpan> leaves(WidgetTester tester, Finder finder) {
  final rich = tester.widget<RichText>(
    find.descendant(of: finder, matching: find.byType(RichText)).first,
  );
  final out = <TextSpan>[];
  rich.text.visitChildren((InlineSpan s) {
    if (s is TextSpan && s.text != null) out.add(s);
    return true;
  });
  return out;
}

/// The first Christmas pack case with a barred line that names an area.
CaseDef barredCase() {
  for (final text in christmasPackCases) {
    final c = parseCase(text);
    if (c.grids.length != 1) continue;
    for (final b in c.barred) {
      final line = barredLine(c, b);
      if (line.areas.isNotEmpty && line.kinds.isNotEmpty) return c;
    }
  }
  throw StateError('no Christmas case with a barred line');
}

void main() {
  tearDown(dropTestWordings);

  test('APP-UX-004 every rule line of a barred rule links each area and '
      'object it names, in every language, its words unchanged', () {
    var seen = 0;
    for (final language in Language.values) {
      final w = wordings[language]!;
      for (final text in christmasPackCases) {
        final c = parseCase(text);
        for (final b in c.barred) {
          final line = barredLine(c, b);
          if (line.isEmpty) continue;
          final marked = w.barredRule(c, b, Mode.christmas);
          final want = <String>{
            for (final a in line.areas) areaLinkOf(a),
            for (final k in line.kinds) objectLinkOf(c.kinds[k]),
          };
          // Frosty's line names its areas once for each person it keeps
          // out, the reindeer's once.
          expect(
            linksOf(marked).toSet(),
            want,
            reason: '${language.code} ${c.id}: "$marked"',
          );
          // Only marks were added: no word is in a link's id.
          expect(plainText(marked), isNot(contains('[[')));
          expect(plainText(marked), isNot(contains(areaLink)));
          for (final span in spansOf(marked)) {
            if (span.term == null) continue;
            expect(span.text.trim(), span.text, reason: '${c.id} $marked');
            expect(span.text, isNotEmpty);
          }
          seen++;
        }
      }
    }
    expect(seen, greaterThan(0));
  });

  test('APP-UX-004 an area link names its squares; any other id none', () {
    final c = barredCase();
    for (var a = 0; a < c.areas.length; a++) {
      expect(areaOfLink(areaLinkOf(a)), a);
      expect(areaSquares(c, areaLinkOf(a)), <int>{
        for (final x in c.cells)
          if (x.area == a) x.index,
      });
    }
    expect(areaSquares(c, 'area'), isEmpty);
    expect(areaSquares(c, '${areaLink}99'), isEmpty);
    expect(areaSquares(c, '${areaLink}x'), isEmpty);
    expect(objectSquares(c, areaLinkOf(0)), isEmpty);
    expect(areaOfLink('obj:sit:chair'), isNull);
  });

  testWidgets('APP-UX-004 a tap on an area of a rule line lights its squares '
      'and opens its card, with the glossary words of an area', (tester) async {
    Progress.init(MemoryStore());
    Progress.setMode(Mode.christmas);
    addTearDown(() => Progress.setMode(Mode.detective));
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final c = barredCase();
    final text = christmasPackCases.firstWhere(
      (String t) => t.contains('case ${c.id}\n'),
    );
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen(pack: <String>[text], index: 0)),
    );
    await tester.pumpAndSettle();
    final rule = find.byType(RuleLine).last;
    await tester.ensureVisible(rule);
    await tester.pumpAndSettle();
    expect(tester.widget<RuleLine>(rule).onTerm, isNotNull);
    final b = c.barred.firstWhere((Barred b) => !barredLine(c, b).isEmpty);
    final a = barredLine(c, b).areas.first;
    final marked = words.barredRule(c, b, Mode.christmas);
    final name = spansOf(marked)
        .firstWhere((ClueSpan s) => s.term == areaLinkOf(a))
        .text;
    await tester.tapOnText(
      find.textRange
          .ofSubstring(
            name,
            descendentOf: find.descendant(
              of: rule,
              matching: find.byType(ClueText),
            ),
          )
          .first,
    );
    await tester.pumpAndSettle();
    final spot = tester.widget<ObjectSpotlight>(
      find.byKey(const ValueKey<String>('object-spotlight')),
    );
    expect(spot.lit, areaSquares(c, areaLinkOf(a)));
    expect(find.byKey(ValueKey<String>('area-card-$a')), findsOneWidget);
    // Headed "Area: <name>" (owner, 2026-12-08, input/6).
    expect(
      find.descendant(
        of: find.byType(AreaCard),
        matching: find.text(
          words.areaCardTitle(
            words.name(NameKind.area, c.areas[a].name, place: c.setting),
          ),
        ),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byType(AreaCard),
        matching: find.byWidgetPredicate(
          (Widget w) =>
              w is RichText &&
              w.text.toPlainText() ==
                  plainText(words.termText('area', Mode.christmas)),
        ),
      ),
      findsOneWidget,
    );
    Navigator.of(tester.element(find.byType(BottomSheet))).pop();
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey<String>('object-spotlight')),
      findsNothing,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-UX-004 an area named in a statement is shaded and a tap '
      'on it lights its squares and opens its card (afternoon of '
      '2026-12-07)', (tester) async {
    Progress.init(MemoryStore());
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final pack = <String>[for (final p in casePacks.values) ...p];
    // The first one-grid case whose first card names an area.
    late CaseDef c;
    late int a;
    late String text;
    for (final t in pack) {
      final x = parseCase(t);
      if (x.grids.length != 1) continue;
      final said = <int>[
        for (final clue in x.clues)
          if (clue.subject == 0) ...areasOfClue(clue),
      ];
      if (said.isEmpty) continue;
      (c, a, text) = (x, said.first, t);
      break;
    }
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen(pack: <String>[text], index: 0)),
    );
    await tester.pumpAndSettle();
    final card = find.byType(PersonCard).first;
    final name = words.name(NameKind.area, c.areas[a].name, place: c.setting);
    final texts = find.descendant(of: card, matching: find.byType(ClueText));
    final shaded = <String>[
      for (var i = 0; i < texts.evaluate().length; i++)
        for (final s in leaves(tester, texts.at(i)))
          if (s.style?.background != null) s.text!,
    ];
    expect(shaded, contains('${ClueText.linkPad}$name${ClueText.linkPad}'));
    await tester.tapOnText(
      find.textRange
          .ofSubstring(
            name,
            descendentOf: find.descendant(
              of: card,
              matching: find.byType(ClueText),
            ),
          )
          .first,
    );
    await tester.pumpAndSettle();
    final spot = tester.widget<ObjectSpotlight>(
      find.byKey(const ValueKey<String>('object-spotlight')),
    );
    expect(spot.lit, areaSquares(c, areaLinkOf(a)));
    expect(find.byKey(ValueKey<String>('area-card-$a')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-UX-004 the shade is drawn behind tappable words only: a '
      'link with a tap, not a bold word, not a link without one', (
    tester,
  ) async {
    const marked =
        'She was [[beside|beside]] a **[[obj:sit:chair|chair]]** in '
        'the **Kitchen**, [[${areaLink}0|Hall]].';
    Future<List<TextSpan>> show(ValueChanged<String>? onTerm) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ClueText(marked, onTerm: onTerm, key: const Key('t')),
          ),
        ),
      );
      return leaves(tester, find.byKey(const Key('t')));
    }

    final tapped = <String>[];
    var spans = await show(tapped.add);
    final shaded = <String>[
      for (final s in spans)
        if (s.style?.background != null) s.text!,
    ];
    // Each with one space either side inside its shade (problem 117).
    expect(shaded, <String>[
      ' beside ',
      ' chair ',
      ' Hall ',
    ]);
    for (final s in spans) {
      if (s.style?.background == null) continue;
      expect(
        s.style!.background!.color.toARGB32(),
        ClueText.linkShade.toARGB32(),
      );
      expect(s.recognizer, isNotNull);
    }
    // Black at 12%: any colour beneath is made 12% darker, its hue kept.
    expect(ClueText.linkShade.a, closeTo(0.12, 0.003));
    expect(ClueText.linkShade.r + ClueText.linkShade.g, 0);
    // Without a tap (a lesson's walkthrough) nothing is shaded.
    spans = await show(null);
    expect(spans.where((TextSpan s) => s.style?.background != null), isEmpty);
    // The same height with the shade as without it.
    await show(tapped.add);
    final withShade = tester.getSize(find.byKey(const Key('t'))).height;
    await show(null);
    expect(tester.getSize(find.byKey(const Key('t'))).height, withShade);
  });

  testWidgets('APP-UX-004 a tappable word has one space either side inside '
      'its shade and its tap; a word without a tap reads as before '
      '(problem 117)', (tester) async {
    const marked =
        'Era [[in|în]] [[${areaLink}0|baie]]. **Ana** [[beside|lângă]]';
    final tapped = <String>[];
    Future<String> show(ValueChanged<String>? onTerm) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ClueText(marked, onTerm: onTerm, key: const Key('t')),
          ),
        ),
      );
      return tester
          .widget<RichText>(
            find.descendant(
              of: find.byKey(const Key('t')),
              matching: find.byType(RichText),
            ),
          )
          .text
          .toPlainText();
    }

    // The ordinary spaces kept; the full stop right after "baie"'s shade.
    expect(
      await show(tapped.add),
      'Era  în   baie . Ana  lângă ',
    );
    // Every padding space belongs to its word's shade and tap.
    for (final s in leaves(tester, find.byKey(const Key('t')))) {
      if (!s.text!.contains(' ')) continue;
      expect(s.text, startsWith(' '));
      expect(s.text, endsWith(' '));
      expect(s.style?.background, isNotNull);
      expect(s.recognizer, isNotNull);
    }
    // A tap on the space before "în", and on the one after "baie", opens
    // the word's card.
    final pads = find.textRange.ofSubstring(
      ' ',
      descendentOf: find.byKey(const Key('t')),
    );
    await tester.tapOnText(pads.at(0));
    await tester.tapOnText(pads.at(3));
    expect(tapped, <String>['in', '${areaLink}0']);
    // Without a tap (a lesson's walkthrough) the sentence reads as before.
    expect(await show(null), 'Era în baie. Ana lângă');
  });
}
