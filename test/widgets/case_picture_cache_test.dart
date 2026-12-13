import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/wording.dart' show Mode;
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/case_picture.dart';
import 'package:ruby/widgets/case_picture_cache.dart';

/// A small image to keep, made at once.
ui.Image _image() {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawRect(
    const Rect.fromLTWH(0, 0, 4, 4),
    Paint()..color = const Color(0xFF336699),
  );
  final picture = recorder.endRecording();
  final image = picture.toImageSync(4, 4);
  picture.dispose();
  return image;
}

CasePictureKey _key(String text, {bool solved = false, double size = 80}) =>
    CasePictureKey(
      CasePictureSlot(
        text: text,
        mode: 'detective',
        width: size,
        height: size,
        dpr: 1,
      ),
      (solved, true),
    );

void main() {
  // The case list's pictures drawn once into images (owner, 2026-12-13:
  // "the case list scrolls very laggy"; APP-UX-040).
  group('the case picture cache', () {
    test('returns the same picture twice', () {
      final cache = CasePictureCache();
      final key = _key('a');
      final image = _image();
      cache.put(key, image);
      final first = cache.lookup(key)!;
      final second = cache.lookup(key)!;
      expect(first.isCloneOf(image), isTrue);
      expect(second.isCloneOf(first), isTrue);
      first.dispose();
      second.dispose();
      cache.clear();
    });

    test('lets the picture used longest ago go beyond its capacity', () {
      final cache = CasePictureCache(capacity: 3);
      for (final t in <String>['a', 'b', 'c']) {
        cache.put(_key(t), _image());
      }
      // 'a' used again: 'b' is now the one used longest ago.
      cache.lookup(_key('a'))!.dispose();
      cache.put(_key('d'), _image());
      expect(cache.length, 3);
      expect(cache.contains(_key('b')), isFalse);
      for (final t in <String>['a', 'c', 'd']) {
        expect(cache.contains(_key(t)), isTrue, reason: t);
      }
      cache.clear();
    });

    test('draws a case again once it is solved', () {
      final cache = CasePictureCache();
      final open = _key('a');
      cache.put(open, _image());
      // The row asks for the solved picture: the open one goes.
      final solved = _key('a', solved: true);
      cache.put(solved, _image());
      expect(cache.contains(open), isFalse);
      expect(cache.contains(solved), isTrue);
      expect(cache.length, 1);
      // Another size of the same case is another slot: it stays.
      cache.put(_key('a', size: 112), _image());
      expect(cache.length, 2);
      cache.invalidateCase('a');
      expect(cache.length, 0);
    });

    test('draws a request once, after the frame, and not a cancelled one', () {
      TestWidgetsFlutterBinding.ensureInitialized();
      final cache = CasePictureCache();
      var drawn = 0;
      var told = 0;
      void ready() => told++;
      expect(
        cache.request(_key('a'), () {
          drawn++;
          return _image();
        }, ready),
        isNull,
      );
      void never() {}
      cache
        ..request(_key('b'), () {
          drawn++;
          return _image();
        }, never)
        ..cancel(_key('b'), never);
      expect(cache.waiting, 1);
      cache.drawNext();
      expect((drawn, told, cache.waiting), (1, 1, 0));
      final image = cache.request(_key('a'), () => throw StateError(''), ready);
      expect(image, isNotNull);
      image!.dispose();
      cache.clear();
    });
  });

  testWidgets('a picture row builds no CaseGrid once its picture is made', (
    tester,
  ) async {
    CasePictureCache.instance.clear();
    final text = casePacks['easy']!.first;
    Widget row() => MaterialApp(
      home: Center(
        child: SizedBox.square(
          dimension: 80,
          child: CasePicture(text: text, mode: Mode.detective),
        ),
      ),
    );
    await tester.pumpWidget(row());
    expect(
      find.byKey(const ValueKey<String>('case-picture-waiting')),
      findsOne,
    );
    // Drawn after that first frame, shown on the next.
    expect(CasePictureCache.instance.waiting, 0);
    expect(CasePictureCache.instance.length, 1);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey<String>('case-picture-waiting')),
      findsNothing,
    );
    expect(find.byType(CaseGrid), findsNothing);
    // Built again (a row scrolled back): the picture is there at once.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(row());
    expect(
      find.byKey(const ValueKey<String>('case-picture-waiting')),
      findsNothing,
    );
    expect(find.byType(CaseGrid), findsNothing);
    expect(CasePictureCache.instance.waiting, 0);
    CasePictureCache.instance.clear();
  });
}
