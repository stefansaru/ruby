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

/// "Leave this case? The people you placed will be lost." with "Stay" and
/// "Leave" (owner, 2026-12-08 night, approved; APP-UX-035): asked before
/// the menu's "Book code" leaves an unsolved case with someone placed. True
/// when the player chose Leave, or at once when [session] is solved or has
/// nobody placed: nothing is lost.
Future<bool> askLeaveCase(BuildContext context, CaseSession session) async {
  if ((session.complete && session.solved) || session.empty) return true;
  return askTwo(
    context,
    key: 'case-leave',
    question: words.caseLeaveAsk,
    no: words.lessonStay,
    yes: words.lessonLeave,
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
