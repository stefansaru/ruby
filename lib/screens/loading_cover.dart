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

import 'dart:async';

import 'package:flutter/material.dart';

import '../engine/wording.dart';
import '../widgets/art.dart';
import 'splash_screen.dart' show splashPaper;

/// The ink of the word: the dark brown of the game's wood.
const Color loadingInk = Color(0xFF4A2A1A);

/// [child] (the app's screens), with the paper and "Loading…" over it while
/// [Art.loading] is true and no art has loaded yet, [most] at most from
/// its first build; taps do not reach the page meanwhile.
class LoadingCover extends StatefulWidget {
  const LoadingCover({required this.child, super.key});

  final Widget child;

  /// The most the cover stands: a load that hangs never wedges the start
  /// (2026-12-13, stage 5: "a missing or broken asset never throws"); the
  /// page then shows undrawn, as it did before the cover. The art loads in
  /// a few seconds on a slow phone.
  static const Duration most = Duration(seconds: 20);

  /// Whether the drawings are still loading, none yet.
  static bool get waiting => Art.loading.value && Art.loaded.value == null;

  @override
  State<LoadingCover> createState() => _LoadingCoverState();
}

class _LoadingCoverState extends State<LoadingCover> {
  Timer? _cap;
  bool _over = false;

  @override
  void initState() {
    super.initState();
    if (LoadingCover.waiting) {
      _cap = Timer(LoadingCover.most, () {
        if (mounted) setState(() => _over = true);
      });
    }
  }

  @override
  void dispose() {
    _cap?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge(<Listenable>[Art.loading, Art.loaded]),
    child: widget.child,
    builder: (context, page) => Stack(
      children: <Widget>[
        page!,
        if (LoadingCover.waiting && !_over)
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
