// A frame-time check of a level's list with its board pictures shown
// (owner, 2026-12-13: "the case list scrolls very laggy"). Not part of the
// gates (no `_test` in its name): run it by hand with
//
//   flutter test test/support/picture_scroll_bench.dart
//
// It loads the real art, lays out the Very hard level's 200 cases as rows
// of an 80 px picture, and scrolls the list 40 px a frame. What it times is
// the UI thread's part of each frame (build, layout, paint and the queue of
// pictures): the test binding rasterises nothing to a screen.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/wording.dart' show Mode;
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_picture.dart';

void main() {
  testWidgets('scrolling a level with pictures shown', (tester) async {
    await tester.runAsync(Art.load);
    final pack = casePacks['huge']!;
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ListView.builder(
            itemCount: pack.length,
            itemBuilder: (context, i) => Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: <Widget>[
                  SizedBox.square(
                    dimension: 80,
                    child: CasePicture(text: pack[i], mode: Mode.detective),
                  ),
                  Text('Case ${i + 1}'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    // The first screen drawn, as the list opened, before the timing.
    await tester.pumpAndSettle();
    final list = find.byType(Scrollable);
    final times = <int>[];
    for (var pass = 0; pass < 2; pass++) {
      for (var f = 0; f < 150; f++) {
        await tester.drag(list, Offset(0, pass == 0 ? -40 : 40));
        final watch = Stopwatch()..start();
        await tester.pump(const Duration(milliseconds: 16));
        watch.stop();
        times.add(watch.elapsedMicroseconds);
      }
    }

    String stats(List<int> times) {
      final sorted = List<int>.of(times)..sort();
      final mean = times.reduce((a, b) => a + b) / times.length;
      final p90 = sorted[(sorted.length * 0.9).floor()];
      final over = times.where((t) => t > 16000).length;
      return 'frames ${times.length}: '
          'mean ${(mean / 1000).toStringAsFixed(2)} ms, '
          'p90 ${(p90 / 1000).toStringAsFixed(2)} ms, '
          'worst ${(sorted.last / 1000).toStringAsFixed(2)} ms, '
          'over 16 ms: $over';
    }

    // ignore: avoid_print
    print('down (first sight): ${stats(times.sublist(0, 150))}');
    // ignore: avoid_print
    print('back up (seen before): ${stats(times.sublist(150))}');
  });
}
