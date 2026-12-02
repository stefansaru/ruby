/// A language nobody has written yet. Its file exists so that the list of
/// languages (lang.dart) never changes when one is added: the translator
/// rewrites their own file and nothing else.
library;

import 'words.dart';

/// Stands in for a language until it is written: it is never offered
/// ([ready] is false) and answers nothing.
///
/// A translator replaces `extends WordingTodo` by `extends WordingBase`
/// (base.dart) in their own file; the analyser then lists every member
/// that is still missing.
abstract class WordingTodo implements Wording {
  const WordingTodo();

  @override
  bool get ready => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError(
    '${language.code} is not written yet: ${invocation.memberName}',
  );
}
