// The four fonts of the game, loaded for a test that makes pictures: a
// test has no fonts of its own and draws every letter as a box.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/theme/faces.dart';

/// The file of each face, as `pubspec.yaml` declares them.
const Map<String, String> gameFontFiles = <String, String>{
  textFace: 'assets/fonts/VT323-Regular.ttf',
  boldFace: 'assets/fonts/Jersey15-Regular.ttf',
  tinyFace: 'assets/fonts/Tiny5.ttf',
  gridFace: 'assets/fonts/GeistPixel-Square.ttf',
};

/// Loads the game's fonts, so that pictures show the real faces. Icons
/// stay boxes: the icon font is not loaded.
Future<void> loadGameFonts(WidgetTester tester) async {
  for (final MapEntry<String, String>(key: family, value: file)
      in gameFontFiles.entries) {
    final loader = FontLoader(family)
      ..addFont(
        Future<ByteData>.value(
          File(file).readAsBytesSync().buffer.asByteData(),
        ),
      );
    await tester.runAsync(loader.load);
  }
}
