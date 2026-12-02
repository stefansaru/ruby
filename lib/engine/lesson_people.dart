/// Who and where a lesson step means by "A" and "B2". Kept apart from
/// lesson.dart so that a wording can ask without reading the lessons.
library;

import 'model.dart';

/// The person a step's letter means: "V" is the silent piece, "A" the
/// first suspect, "B" the second. -1 when the case has no such person.
int lessonPerson(CaseDef c, String letter) {
  if (letter == 'V') return c.silent;
  if (letter.length != 1) return -1;
  final n = letter.codeUnitAt(0) - 65;
  var seen = -1;
  for (var p = 0; p < c.people.length; p++) {
    if (p == c.silent) continue;
    if (++seen == n) return p;
  }
  return -1;
}

/// The square a step calls "B2", or "2:B2" on the second grid. -1 when the
/// case has no such square.
int lessonSquare(CaseDef c, String label) {
  var grid = 0;
  var rest = label;
  final colon = label.indexOf(':');
  if (colon > 0) {
    grid = (int.tryParse(label.substring(0, colon)) ?? 0) - 1;
    rest = label.substring(colon + 1);
  }
  if (rest.length < 2 || grid < 0 || grid >= c.grids.length) return -1;
  final col = rest.codeUnitAt(0) - 65;
  final row = (int.tryParse(rest.substring(1)) ?? 0) - 1;
  final g = c.grids[grid];
  if (row < 0 || col < 0 || row >= g.rows || col >= g.cols) return -1;
  return g.cellAt[row][col];
}
