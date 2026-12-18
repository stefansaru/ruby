// The cases whose boards the owner or an audit looked at, kept as text as
// the packs had them before the regeneration of 2026-12-18 (no window on the
// board's bottom edge, GEN-107): the tests that read those boards keep
// reading them, not whatever the packs now hold under the same id.
import 'dart:io';

import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';

/// The kept text of the case [id] (`test/support/audited_cases.txt`).
String auditedText(String id) {
  // A Windows checkout may give the file CRLF line ends.
  for (final t in File(
    'test/support/audited_cases.txt',
  ).readAsStringSync().replaceAll('\r\n', '\n').split('\n=====\n')) {
    if (t.startsWith('case $id\n')) return t;
  }
  throw StateError('$id is not in test/support/audited_cases.txt');
}

/// The kept case [id], parsed.
CaseDef auditedCase(String id) => parseCase(auditedText(id));
