// Pictures of the Book door and its flow (APP-UX-035), to be looked at:
// written only when RUBY_SHOTS names a folder, upright (412x915) and on its
// side (915x412), in English (UK) and Romanian.
//
//   RUBY_SHOTS=output/shots/book_codes flutter test test/screens/book_shots_test.dart
//
// writes <folder>/<lang>_<size>/01_home_book_door.png ... : the main page
// scrolled to the Book door, the empty page, a card at six digits, a
// typing mistake, a letter, the last three opened, a book case with its bar
// line, the question when leaving it, and the solved case with "Back".
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/books/books.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/services/book_cases.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

String codeOf(int volume, int number) => bookAppearances
    .firstWhere(
      (BookAppearance a) =>
          a.volume == volume && a.edition == 1 && a.number == number,
    )
    .code;

void main() {
  for (final language in <Language>[Language.enGb, Language.ro]) {
    for (final size in <Size>[const Size(412, 915), const Size(915, 412)]) {
      final tag =
          '${language.code}_${size.width.toInt()}x${size.height.toInt()}';
      testWidgets('pictures of the Book door, $tag, when RUBY_SHOTS is set', (
        WidgetTester tester,
      ) async {
        final root = Platform.environment['RUBY_SHOTS'];
        if (root == null) return;
        await tester.runAsync(Art.load);
        await loadGameFonts(tester);
        tester.view.physicalSize = size * 2.625;
        tester.view.devicePixelRatio = 2.625;
        addTearDown(tester.view.reset);
        Progress.init(MemoryStore());
        Progress.setLanguage(language);
        addTearDown(() => setLanguage(Language.enGb));

        var number = 0;
        Future<void> save(String name) async {
          number++;
          await tester.runAsync(() async {
            final boundary =
                _boundary.currentContext!.findRenderObject()!
                    as RenderRepaintBoundary;
            final image = await boundary.toImage(pixelRatio: 1);
            final bytes = await image.toByteData(
              format: ui.ImageByteFormat.png,
            );
            File('$root/$tag/${'$number'.padLeft(2, '0')}_$name.png')
              ..createSync(recursive: true)
              ..writeAsBytesSync(bytes!.buffer.asUint8List());
          });
        }

        final box = find.byKey(const ValueKey<String>('book-code-box'));
        Finder card(String code) =>
            find.byKey(ValueKey<String>('book-card-$code'));

        await tester.pumpWidget(
          RepaintBoundary(key: _boundary, child: const DetectiveSudokuApp()),
        );
        await tester.pumpAndSettle();
        final door = find.byKey(const ValueKey<String>('door-book'));
        await tester.ensureVisible(door);
        await tester.pumpAndSettle();
        await save('home_book_door');
        await tester.tap(door);
        await tester.pumpAndSettle();
        await save('book_page_empty');

        final code = codeOf(1, 48);
        await tester.enterText(box, formatted(code));
        await tester.pump();
        await save('card_detective_48');
        final typo = '${code.substring(0, 5)}${(int.parse(code[5]) + 1) % 10}';
        await tester.enterText(box, typo);
        await tester.pump();
        await save('typing_mistake');
        var n = 100003;
        while (BookCases.lookup('$n').found != null ||
            BookCases.lookup('$n').match?.name != 'unknown') {
          n += 7919;
        }
        await tester.enterText(box, '$n');
        await tester.pump();
        await save('unknown_code');
        await tester.enterText(box, '48A');
        await tester.pump();
        await save('not_a_digit');

        // Three cases opened, one of each story; the last a Cats case.
        for (final c in <String>[codeOf(3, 48), code, codeOf(2, 1)]) {
          await tester.enterText(box, c);
          await tester.pump();
          await tester.tap(card(c));
          await tester.pumpAndSettle();
          if (c != codeOf(2, 1)) {
            await tester
                .state<NavigatorState>(find.byType(Navigator).first)
                .maybePop();
            await tester.pumpAndSettle();
          }
        }
        // The Cats case, its bar line shown.
        final restart = tester.getRect(
          find.ancestor(
            of: find.byTooltip(words.restartButton),
            matching: find.byType(IconButton),
          ),
        );
        final x = tester.getRect(xButton);
        if (size.width < size.height) {
          await tester.tapAt(Offset((restart.right + x.left) / 2, x.center.dy));
        } else {
          await tester.tapAt(Offset(x.center.dx, (restart.bottom + x.top) / 2));
        }
        await tester.pump();
        await save('book_case_bar_line');
        await tester.pumpAndSettle();
        final c = parseCase(BookCases.of(codeOf(2, 1))!.text);
        final first = find.byKey(ValueKey<String>('person-${c.people[0].id}'));
        await tester.tapAt(tester.getTopLeft(first) + const Offset(30, 30));
        await tester.pump();
        await tapSquare(tester, c, c.solution![0]);
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip(words.menuLabel).last);
        await tester.pumpAndSettle();
        await save('menu_book_code');
        await tester.ensureVisible(find.text(words.bookCodeMenu).last);
        await tester.pumpAndSettle();
        await tester.tap(find.text(words.bookCodeMenu).last);
        await tester.pumpAndSettle();
        await save('leave_question');
        await tester.tap(find.byKey(const ValueKey<String>('case-leave-no')));
        await tester.pumpAndSettle();
        for (var p = 1; p < c.people.length; p++) {
          final person = find.byKey(
            ValueKey<String>('person-${c.people[p].id}'),
          );
          await tester.ensureVisible(person);
          await tester.pumpAndSettle();
          await tester.tapAt(tester.getTopLeft(person) + const Offset(30, 30));
          await tester.pumpAndSettle();
          await tapSquare(tester, c, c.solution![p]);
          await tester.pumpAndSettle();
        }
        await save('solved_back');
        final back = find.byKey(const ValueKey<String>('solved-back'));
        await tester.ensureVisible(back);
        await tester.pumpAndSettle();
        await tester.tap(back);
        await tester.pumpAndSettle();
        await save('back_to_box_ticked');
        await tester.enterText(box, '');
        await tester.pump();
        await save('opened_before');
      });
    }
  }
}

String formatted(String code) => '${code.substring(0, 3)}-${code.substring(3)}';
