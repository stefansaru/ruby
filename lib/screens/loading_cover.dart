/// "Loading…" over the screens while the drawings load (owner, 2026-12-13
/// evening, on output/scratch/more83/e_first_start.png: on a fresh install
/// the main page showed plain panels, empty doors and a black figure for
/// several seconds; "the first-time start shows a Loading… text while the
/// art loads ... once the art is ready the home page appears").
///
/// The phone's launch screen holds the first frame up to four seconds
/// (`firstFrameWait`, APP-UX-021); a first start that took longer showed
/// the page undrawn. Now the paper and the word stand over it until [Art.load] has ended,
/// loaded or failed. A start whose art is ready at once never shows it.
library;

import 'package:flutter/material.dart';

import '../engine/wording.dart';
import '../widgets/art.dart';
import 'splash_screen.dart' show splashPaper;

/// The ink of the word: the dark brown of the game's wood.
const Color loadingInk = Color(0xFF4A2A1A);

/// [child] (the app's screens), with the paper and "Loading…" over it while
/// [Art.loading] is true and no art has loaded yet; taps do not reach the
/// page meanwhile.
class LoadingCover extends StatelessWidget {
  const LoadingCover({required this.child, super.key});

  final Widget child;

  /// Whether the cover stands: the drawings still loading, none yet.
  static bool get up => Art.loading.value && Art.loaded.value == null;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge(<Listenable>[Art.loading, Art.loaded]),
    child: child,
    builder: (context, page) => Stack(
      children: <Widget>[
        page!,
        if (up)
          Positioned.fill(
            child: AbsorbPointer(
              key: const ValueKey<String>('loading'),
              child: ColoredBox(
                color: splashPaper,
                child: Center(
                  child: Text(
                    words.loadingArt,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: loadingInk,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}
