// Writes the review prompt of a language: everything the game says in it,
// beside its English source, with a brief for a native reader
// (docs/features/Translation.md).
//
//   dart run tool/write_review.dart <code>     output/translation/review_<code>.md
//                                              and review_<code>_forms.md
//   dart run tool/write_review.dart all        one pair per language the
//                                              game offers, and review_all.md
//   dart run tool/write_review.dart ai         review_all_languages.md (for
//                                              Gemini) and review_ai_<code>.md
//                                              (one per language, for
//                                              ChatGPT): a sample with a
//                                              prompt for an AI reviewer
//   dart run tool/write_review.dart prompts    output/prompts/
//                                              all_translation_review_prompts/:
//                                              00_context.md (the primer),
//                                              <code>.md for each reviewed
//                                              language and README.md (the
//                                              order of use), every string
//                                              with where it is shown, its
//                                              limit and a real example
//                                              (2026-12-04), and a file
//                                              over 100 KB also in parts,
//                                              <code>_part<N>.md
//                                              (2026-12-07); the pictures
//                                              are rendered by
//                                              test/screens/review_shots_test.dart
//   dart run tool/write_review.dart template <code>
//                                              output/translation/lessons_<code>.dart.txt:
//                                              the lesson table of a new
//                                              language, ready to fill
//
// A language that is not offered yet (its `ready` is false) can be written
// by its code: that is how its translator makes the prompt before the
// language goes on the menu. English (US) gets the list of its differences
// from English (UK) instead.
//
// All the logic is in lib/services/translation.dart; this file only reads
// its arguments and writes files.

import 'dart:io';

import 'package:ruby/engine/lang/lang.dart';
import 'package:ruby/services/review_prompts.dart';
import 'package:ruby/services/translation.dart';

const String _dir = 'output/translation';

void _write(String name, String text) {
  final file = File('$_dir/$name')..createSync(recursive: true);
  file.writeAsStringSync(text);
  stdout.writeln(
    'wrote ${file.path}: ${'\n'.allMatches(text).length} lines, '
    '${(text.length / 1024).round()} KB',
  );
}

/// Writes the files of [language] and returns their names.
List<String> _review(Language language) {
  final code = language.code;
  if (language == Language.enUs) {
    _write('review_$code.md', englishDifferences());
    return <String>['review_$code.md'];
  }
  // A language under way is not on the menu, but it can be read.
  useTestWording(wordings[language]!);
  _write('review_$code.md', reviewPrompt(language));
  _write('review_${code}_forms.md', reviewForms(language));
  dropTestWordings();
  // European Portuguese also gets what it says differently from the
  // Brazilian (2026-12-01), as English (US) does from English (UK).
  if (language == Language.ptPt) {
    _write('review_${code}_differences.md', portugueseDifferences());
    return <String>[
      'review_$code.md',
      'review_${code}_forms.md',
      'review_${code}_differences.md',
    ];
  }
  return <String>['review_$code.md', 'review_${code}_forms.md'];
}

/// The source files whose top comment holds a language's terminology
/// table, and the line that table starts at (null: the whole top comment).
const Map<Language, List<(String, String?)>> _terminologyFiles =
    <Language, List<(String, String?)>>{
      Language.ro: <(String, String?)>[('ro/ro.dart', 'THE TERMINOLOGY')],
      Language.fr: <(String, String?)>[('fr/fr.dart', 'THE TERMINOLOGY')],
      Language.es: <(String, String?)>[('es/es.dart', 'THE TERMINOLOGY')],
      Language.it: <(String, String?)>[('it/it.dart', 'THE TERMINOLOGY')],
      Language.de: <(String, String?)>[('de/de.dart', 'THE TERMINOLOGY')],
      Language.ptBr: <(String, String?)>[('pt/pt_br.dart', 'THE TERMINOLOGY')],
      Language.ptPt: <(String, String?)>[
        ('pt/pt_br.dart', 'THE TERMINOLOGY'),
        ('pt/pt_pt.dart', null),
      ],
      Language.pl: <(String, String?)>[('pl/pl.dart', 'THE TERMINOLOGY')],
    };

/// The `///` lines of [path] from the one holding [from] (or from the
/// first) to the end of that comment, without their slashes.
String _comment(String path, String? from) {
  final file = File('lib/engine/lang/$path');
  if (!file.existsSync()) return '';
  final out = <String>[];
  var on = from == null;
  for (final line in file.readAsLinesSync()) {
    final doc = line.startsWith('///');
    if (!on && doc && line.contains(from!)) on = true;
    if (!on) continue;
    if (!doc) {
      if (out.isNotEmpty) break;
      continue;
    }
    out.add(line.length > 4 ? line.substring(4) : '');
  }
  return out.join('\n');
}

/// The review prompts with context (2026-12-04): the primer, a file per
/// reviewed language, the index.
void _prompts() {
  void write(String name, String text) {
    final file = File('$reviewPromptsDir/$name')..createSync(recursive: true);
    file.writeAsStringSync(text);
    stdout.writeln(
      'wrote ${file.path}: ${'\n'.allMatches(text).length} lines, '
      '${(text.length / 1024).round()} KB, about '
      '${(text.length / 4 / 1000).round()}k tokens',
    );
  }

  write('00_context.md', reviewPrimer());
  for (final language in reviewedLanguages) {
    final terminology =
        (_terminologyFiles[language] ?? const <(String, String?)>[])
            .map(((String, String?) f) => _comment(f.$1, f.$2))
            .where((String s) => s.isNotEmpty)
            .join('\n\n');
    final text = reviewLanguageFile(language, terminology: terminology);
    write('${language.code}.md', text);
    // A file over 100 KB is also written in parts for ChatGPT, which gave
    // no answer to a whole file in 1800 s (2026-12-07).
    if (text.length > 100000) {
      reviewParts(text, language.code).forEach(write);
    }
  }
  write('README.md', reviewIndex());
}

/// The AI review: one file of all languages and one per language
/// (docs/features/Translation.md).
void _aiReview() {
  final terminology = <Language, String>{
    for (final MapEntry(key: language, value: files)
        in _terminologyFiles.entries)
      language: files
          .map(((String, String?) f) => _comment(f.$1, f.$2))
          .where((String s) => s.isNotEmpty)
          .join('\n\n'),
  };
  void report(String name, String text) {
    _write(name, text);
    stdout.writeln(
      '  about ${(text.length / 4 / 1000).round()}k tokens '
      '(${text.length} characters / 4)',
    );
  }

  report(
    'review_all_languages.md',
    aiReviewFile(aiReviewLanguages, terminology: terminology),
  );
  for (final language in aiReviewLanguages) {
    report(
      'review_ai_${language.code}.md',
      aiReviewFile(<Language>[language], terminology: terminology),
    );
  }
}

void main(List<String> args) {
  final codes = Language.values.map((Language l) => l.code).join(', ');
  if (args.length == 1 && args.single == 'prompts') {
    _prompts();
    return;
  }
  if (args.length == 1 && args.single == 'ai') {
    _aiReview();
    return;
  }
  if (args.length == 2 && args.first == 'template') {
    final language = Language.byCode(args[1]);
    if (language == null) {
      stderr.writeln('no language "${args[1]}"; the languages are: $codes');
      exitCode = 64;
      return;
    }
    final name = '${language.code.replaceAll('-', '').toLowerCase()}Lessons';
    _write('lessons_${language.code}.dart.txt', lessonTemplate(name));
    return;
  }
  if (args.length != 1) {
    stderr.writeln(
      'usage: write_review <code> | all | ai | prompts | template <code>\n'
      'languages: $codes',
    );
    exitCode = 64;
    return;
  }
  if (args.single == 'all') {
    final index = StringBuffer()
      ..writeln('# Translation review prompts\n')
      ..writeln(
        'One prompt per language the game offers. Give a prompt (and its '
        '"forms" part) to a native reader, a person or an assistant; the '
        'answer comes back as corrections quoted against the English '
        'source.\n',
      );
    for (final language in Language.values) {
      if (!wordings[language]!.ready) {
        index.writeln(
          '- ${language.englishName} (${language.code}): not written yet.',
        );
        continue;
      }
      final files = _review(language);
      index.writeln(
        '- ${language.englishName} (${language.code}): '
        '${files.map((String f) => '`$f`').join(', ')}',
      );
    }
    _write('review_all.md', index.toString());
    return;
  }
  final language = Language.byCode(args.single);
  if (language == null) {
    stderr.writeln('no language "${args.single}"; the languages are: $codes');
    exitCode = 64;
    return;
  }
  try {
    _review(language);
  } on UnimplementedError catch (e) {
    stderr.writeln('${language.code} cannot be written out yet: $e');
    exitCode = 1;
  }
}
