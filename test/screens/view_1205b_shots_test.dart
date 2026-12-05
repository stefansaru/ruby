// Pictures of the view round of 2026-12-05 evening (output/round_1205b/
// spec.md, sections P, M and V4): a Cats case with the mouse waiting on its
// card, no edge round it (APP-UX-014, problem 90); a Detective case with
// Cora's and Ben's cards centred (APP-UX-029, problems 91 and 94); each
// mode's rules card from the menu in English and Romanian (APP-UX-028,
// problem 87); the card of an object in each mode (V4). Written only when
// RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/round_1205b/view flutter test test/screens/view_1205b_shots_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/glossary.dart';
import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/story.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/rules_card.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/shape_centre.dart';
import 'package:ruby/widgets/term_picture.dart';

import '../support/fonts.dart';
import '../support/languages.dart';

final GlobalKey _boundary = GlobalKey();

void main() {
  tearDown(dropTestWordings);

  testWidgets('pictures of the cards, the rules cards and the object cards '
      'of the evening of 2026-12-05, when RUBY_SHOTS is set', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    if (dir == null) return;
    await tester.runAsync(Art.load);
    await loadGameFonts(tester);
    addTearDown(tester.view.reset);

    Future<void> save(String name) async {
      await tester.runAsync(() async {
        final boundary =
            _boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: 2);
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$dir/$name.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }

    Future<void> show(Widget screen, Language language) async {
      const size = Size(411, 914);
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(
        RepaintBoundary(
          key: _boundary,
          child: MaterialApp(
            key: UniqueKey(),
            debugShowCheckedModeBanner: false,
            theme: themeFor(),
            locale: Locale(language.languageCode, language.countryCode),
            supportedLocales: <Locale>[
              for (final l in Language.values)
                Locale(l.languageCode, l.countryCode),
            ],
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            home: screen,
          ),
        ),
      );
      await tester.pumpAndSettle();
      // The heads' shapes are measured outside the test's clock.
      await tester.runAsync(ShapeCentres.settle);
      await tester.pumpAndSettle();
    }

    int first(List<String> pack, bool Function(CaseDef c) want) {
      for (var i = 0; i < pack.length; i++) {
        if (want(parseCase(pack[i]))) return i;
      }
      return -1;
    }

    Progress.init(MemoryStore());
    Progress.heads.value = true;

    // A Cats case about the mouse: its card waits with nothing round it.
    final mouse = first(
      catPackCases,
      (CaseDef c) =>
          c.grids.length == 1 &&
          c.people.length <= 5 &&
          findOf(c, Mode.cat).key == 'mouse',
    );
    Progress.setMode(Mode.cat);
    await show(CaseScreen(pack: catPackCases, index: mouse), Language.enGb);
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -2000));
    await tester.pumpAndSettle();
    await save('cats_mouse_card');

    // A Detective case with Cora and Ben, English and Romanian.
    final detective = <String>[for (final p in casePacks.values) ...p];
    final coraBen = first(detective, (CaseDef c) {
      final names = <String>{for (final p in c.people) p.name};
      return c.grids.length == 1 &&
          c.people.length <= 5 &&
          names.contains('Cora') &&
          names.contains('Ben');
    });
    Progress.setMode(Mode.detective);
    for (final language in <Language>[Language.enGb, Language.ro]) {
      speak(language);
      Progress.language.value = language;
      await show(CaseScreen(pack: detective, index: coraBen), language);
      await tester.drag(find.byType(Scrollable).last, const Offset(0, -2000));
      await tester.pumpAndSettle();
      await save('${language.code}_detective_cora_ben');
    }

    // Each rules card, English and Romanian.
    for (final language in <Language>[Language.enGb, Language.ro]) {
      speak(language);
      Progress.language.value = language;
      for (final mode in Mode.values) {
        Progress.setMode(mode);
        await show(
          Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: TextButton(
                  onPressed: () => showRules(context, mode),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
          language,
        );
        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();
        await save('${language.code}_rules_${mode.name}');
      }
    }

    // The card of an object opened from a case, in each mode: a car in
    // Detective and at Christmas, a table (a furniture top) in Cats, the
    // tractor where there is one.
    Future<void> objectCard(
      String name,
      Mode mode,
      List<String> pack,
      String kind,
      Language language,
    ) async {
      final i = first(
        pack,
        (CaseDef c) => c.kinds.any((ObjectKind k) => k.name == kind),
      );
      if (i < 0) return;
      final c = parseCase(pack[i]);
      final k = c.kinds.firstWhere((ObjectKind k) => k.name == kind);
      Progress.setMode(mode);
      await show(
        Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => showTerm(context, objectLinkOf(k), mode, c: c),
                child: const Text('open'),
              ),
            ),
          ),
        ),
        language,
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      if (find.byType(ObjectCard).evaluate().isEmpty) return;
      expect(k.name, kind);
      await save('${language.code}_object_${name}_${c.id}');
    }

    for (final language in <Language>[Language.enGb, Language.ro]) {
      speak(language);
      Progress.language.value = language;
      await objectCard('car', Mode.detective, detective, 'car', language);
      await objectCard(
        'tractor',
        Mode.detective,
        detective,
        'tractor',
        language,
      );
      await objectCard(
        'car_christmas',
        Mode.christmas,
        christmasPackCases,
        'car',
        language,
      );
      await objectCard('table_cats', Mode.cat, catPackCases, 'table', language);
    }
    speak(Language.enGb);
    Progress.language.value = Language.enGb;
    Progress.setMode(Mode.detective);
  });
}
