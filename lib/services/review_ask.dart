/// The store's own review card, asked for once (owner, 2026-12-19, on the
/// testers' report: "Once, after the 10th solve"; APP-UX-085).
///
/// After the player's tenth solved case, lessons not counted
/// ([Progress.solves]), Google's in-app review card is asked for once
/// ever, and only when the plugin says the phone can show it. It is asked
/// for when the player leaves a solved case, never on the win itself: the
/// solved board, its pulse and its card have had their moment by then
/// (the agent's choice, 2026-12-19). The store decides whether the card
/// really shows; the game never asks again, whatever it decided.
library;

import 'package:flutter/foundation.dart';
import 'package:in_app_review/in_app_review.dart';

import 'progress.dart';

abstract final class ReviewAsk {
  /// The solved cases after which the card is asked for.
  static const int afterSolves = 10;

  /// Whether the phone can show the card. Tests put their own in its
  /// place.
  static Future<bool> Function() available = InAppReview.instance.isAvailable;

  /// Asks the store for its card. Tests put their own in its place.
  static Future<void> Function() request = InAppReview.instance.requestReview;

  /// Asks for the card when it is due: [afterSolves] cases solved, never
  /// asked before, and the phone able to show it. Called when a solved
  /// case is left. True when it was asked for. Never throws: a plugin
  /// that fails leaves the game as it was, and the card is tried again
  /// after the next solved case.
  static Future<bool> leftSolvedCase() async {
    if (Progress.reviewAsked || Progress.solves < afterSolves) return false;
    try {
      if (!await available()) return false;
      Progress.setReviewAsked();
      await request();
      return true;
    } on Object catch (e) {
      debugPrint('no review card: $e');
      return false;
    }
  }
}
