// The doors of the main page (APP-UX-017): a test that starts the app
// goes through one to reach a list.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/wording.dart';

/// The door of [mode] on the main page.
Finder door(Mode mode) => find.byKey(ValueKey<String>('door-${mode.name}'));

/// Taps the door of [mode] and waits for its list. With [settle] false it
/// only pumps the route's way in (for a test whose timers never settle).
Future<void> openDoor(
  WidgetTester tester,
  Mode mode, {
  bool settle = true,
}) async {
  // The page scrolls since the rules stand on the doors (2026-12-08): the
  // door is brought into view first.
  await tester.ensureVisible(door(mode));
  await tester.pump();
  await tester.tap(door(mode));
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }
}
