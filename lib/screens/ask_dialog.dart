import 'package:flutter/material.dart';

import '../engine/session.dart';
import '../engine/wording.dart';
import '../theme/mode_look.dart';
import '../widgets/ui_art.dart';

/// "Leave the lesson? You will start it again from the beginning." with
/// "Stay" and "Leave" (owner, 2026-12-02; APP-GAM-008): true when the
/// player chose Leave. On the card of the art as the language list is
/// drawn (APP-UX-012), else Material's dialog.
Future<bool> askLeaveLesson(BuildContext context) => askTwo(
  context,
  key: 'lesson-leave',
  question: words.lessonLeaveAsk,
  no: words.lessonStay,
  yes: words.lessonLeave,
);

/// "Quit the current case?" with "No" and "Yes" (owner, 2026-12-11: "a
/// button 'Play a grid from a book' which would ask you if you want to
/// quit the current game. If so, then navigate to the page where you input
/// the book code"; APP-UX-039): true when the player chose Yes, or at once
/// when [session] is solved: there is no game left to quit. Asked even with
/// nobody placed, as the owner's words have it. From 2026-12-09 until then
/// the menu's "Book code" left the case for the page itself, asking "Leave
/// this case? The people you placed will be lost." (Stay / Leave) only with
/// someone placed (`caseLeaveAsk`, dropped from every language on
/// 2026-12-11: owner, batch 6).
Future<bool> askQuitCase(BuildContext context, CaseSession session) async {
  if (session.complete && session.solved) return true;
  return askTwo(
    context,
    key: 'case-quit',
    question: words.bookQuitAsk,
    no: words.noButton,
    yes: words.yesButton,
  );
}

/// A small question with two answers, on the card of the art when there is
/// one (APP-UX-012), else Material's dialog: true when the player chose
/// [yes]. The dialog's key is `<key>-ask`; its buttons' keys are [noKey]
/// and [yesKey], `<key>-no` and `<key>-yes` when not given.
Future<bool> askTwo(
  BuildContext context, {
  required String key,
  required String question,
  required String no,
  required String yes,
  String? noKey,
  String? yesKey,
}) async {
  final answer = await showDialog<bool>(
    context: context,
    builder: (context) {
      void answer(bool chosen) => Navigator.of(context).pop(chosen);
      final drawn = hasPanel(UiArt.panelCard);
      final cancel = TextButton(
        key: ValueKey<String>(noKey ?? '$key-no'),
        style: drawn
            ? TextButton.styleFrom(foregroundColor: ModeLook.of(context).ink)
            : null,
        onPressed: () => answer(false),
        child: Text(no),
      );
      final confirm = PixelButton(
        key: ValueKey<String>(yesKey ?? '$key-yes'),
        label: yes,
        onPressed: () => answer(true),
      );
      final title = Text(question);
      if (!drawn) {
        return AlertDialog(
          key: ValueKey<String>('$key-ask'),
          title: title,
          actions: <Widget>[cancel, confirm],
        );
      }
      return Dialog(
        key: ValueKey<String>('$key-ask'),
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        elevation: 0,
        child: NineSlice(
          UiArt.panelCard,
          extra: const EdgeInsets.fromLTRB(12, 12, 12, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              DefaultTextStyle(
                style: Theme.of(context).textTheme.headlineSmall!
                    .copyWith(color: ModeLook.of(context).ink),
                child: title,
              ),
              const SizedBox(height: 16),
              Wrap(
                alignment: WrapAlignment.end,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: <Widget>[cancel, confirm],
              ),
            ],
          ),
        ),
      );
    },
  );
  return answer ?? false;
}
