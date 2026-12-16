/// Reading a book code as a player types it (docs/features/BookCodes.md;
/// GEN-082, APP-UX-035).
///
/// A case of a printed book carries a random 6-digit code, printed
/// `482-913`, at least [bookCodeMinDistance] digits different from every
/// code ever issued (owner, 2026-12-08 night, the approved concept v4).
/// This file knows nothing of which codes exist: it normalises what was
/// typed, measures how far two codes are, and sorts a typed code against
/// the codes it is given. Pure Dart, no data.
library;

/// The least number of positions in which two issued codes of one length
/// differ (owner, 2026-12-08 night, decision 3: "at least 3 digits"). So
/// one or two wrong digits, and any swap of two digits, never open another
/// case.
const int bookCodeMinDistance = 3;

/// The length of a book code today (owner, 2026-12-08 night: "6 digit
/// random number"); 7-digit codes come only once the 6-digit room runs
/// short (decision 4), and an app that knows none says so.
const int bookCodeLength = 6;

/// The example of the box's grey hint and of the docs, printed 482-913:
/// reserved, never issued (owner, 2026-12-08 night).
const String bookCodeExample = '482913';

/// Why what was typed is not (yet) a code.
enum BookCodeFault {
  /// A character that is neither a digit, a separator nor a letter read as
  /// a digit: "A book code has only digits."
  notDigit,

  /// More digits than [bookCodeLength]: never cut, answered as a code the
  /// app does not know.
  tooLong,
}

/// What was typed, read: the digits in order and, when there is one, the
/// fault. Fewer than [bookCodeLength] digits and no fault: not finished.
typedef TypedBookCode = ({String digits, BookCodeFault? fault});

/// How a finished code stands against the codes the app knows.
enum BookCodeMatch {
  /// One of the known codes.
  found,

  /// Within `bookCodeMinDistance - 1` digits of a known code: no code ever
  /// issued (every issued code is at least [bookCodeMinDistance] from every
  /// other), so a typing mistake. The app does not say which code it is
  /// near: that might show a case the reader did not mean.
  typo,

  /// At least [bookCodeMinDistance] digits from every known code: a code of
  /// a newer book, or a mistake of three digits or more.
  unknown,
}

/// The first code point of each run of ten decimal digits in Unicode
/// (general category Nd): a digit is read by its value, so a code typed on
/// an Arabic-Indic or a full-width keyboard opens the same case.
const List<int> _digitZeros = <int>[
  0x0030, 0x0660, 0x06F0, 0x07C0, 0x0966, 0x09E6, 0x0A66, 0x0AE6, //
  0x0B66, 0x0BE6, 0x0C66, 0x0CE6, 0x0D66, 0x0DE6, 0x0E50, 0x0ED0, //
  0x0F20, 0x1040, 0x1090, 0x17E0, 0x1810, 0x1946, 0x19D0, 0x1A80, //
  0x1A90, 0x1B50, 0x1BB0, 0x1C40, 0x1C50, 0xA620, 0xA8D0, 0xA900, //
  0xA9D0, 0xA9F0, 0xAA50, 0xABF0, 0xFF10, 0x104A0, 0x10D30, 0x11066, //
  0x110F0, 0x11136, 0x111D0, 0x112F0, 0x11450, 0x114D0, 0x11650, //
  0x116C0, 0x11730, 0x118E0, 0x11950, 0x11C50, 0x11D50, 0x11DA0, //
  0x16A60, 0x16AC0, 0x16B50, 0x1D7CE, 0x1D7D8, 0x1D7E2, 0x1D7EC, //
  0x1D7F6, 0x1E140, 0x1E2F0, 0x1E950, 0x1FBF0,
];

/// The value of [rune] when it is a decimal digit of any script, else
/// null.
int? digitValue(int rune) {
  for (final zero in _digitZeros) {
    if (rune >= zero && rune < zero + 10) return rune - zero;
  }
  return null;
}

/// The characters a code may be typed with between its digits and that
/// are dropped: spaces (also no-break and thin), hyphens and every Unicode
/// dash, the minus sign, dots and slashes.
const Set<int> _separators = <int>{
  0x0009, 0x0020, 0x00A0, 0x1680, 0x2000, 0x2001, 0x2002, 0x2003, //
  0x2004, 0x2005, 0x2006, 0x2007, 0x2008, 0x2009, 0x200A, 0x202F, //
  0x205F, 0x3000, // spaces
  0x002D, 0x00AD, 0x2010, 0x2011, 0x2012, 0x2013, 0x2014, 0x2015, //
  0x2043, 0x2212, 0xFE58, 0xFE63, 0xFF0D, // hyphens, dashes, minus
  0x002E, 0x00B7, 0x2024, 0x2027, 0x30FB, 0xFF0E, 0xFF65, // dots
  0x002F, 0x2044, 0x2215, 0xFF0F, // slashes
};

/// Letters read as the digit they are mistaken for: O and o as 0, I, i,
/// L and l as 1.
const Map<int, int> _lookalikes = <int, int>{
  0x4F: 0, 0x6F: 0, // O o
  0x49: 1, 0x69: 1, 0x4C: 1, 0x6C: 1, // I i L l
};

/// Reads what was typed: every digit by its value, separators dropped,
/// look-alike letters read as digits. Any other character is a fault
/// ([BookCodeFault.notDigit]); more than [bookCodeLength] digits are a
/// fault too ([BookCodeFault.tooLong]), never cut. Empty or separators
/// only: no digits and no fault.
TypedBookCode normaliseBookCode(String typed) {
  final out = StringBuffer();
  var count = 0;
  for (final rune in typed.runes) {
    if (_separators.contains(rune)) continue;
    final value = digitValue(rune) ?? _lookalikes[rune];
    if (value == null) {
      return (digits: out.toString(), fault: BookCodeFault.notDigit);
    }
    out.write(value);
    count++;
  }
  return (
    digits: out.toString(),
    fault: count > bookCodeLength ? BookCodeFault.tooLong : null,
  );
}

/// The number of positions in which [a] and [b] differ (the Hamming
/// distance). Codes of different lengths are not compared by it: the
/// distance is then the longer length.
int digitDistance(String a, String b) {
  if (a.length != b.length) return a.length > b.length ? a.length : b.length;
  var d = 0;
  for (var i = 0; i < a.length; i++) {
    if (a.codeUnitAt(i) != b.codeUnitAt(i)) d++;
  }
  return d;
}

/// How the finished [code] stands against [known] (GEN-082): found, a
/// typing mistake (closer than [bookCodeMinDistance] to a known code of
/// its length), or unknown.
BookCodeMatch classifyBookCode(String code, Iterable<String> known) {
  var typo = false;
  for (final k in known) {
    if (k.length != code.length) continue;
    final d = digitDistance(code, k);
    if (d == 0) return BookCodeMatch.found;
    if (d < bookCodeMinDistance) typo = true;
  }
  return typo ? BookCodeMatch.typo : BookCodeMatch.unknown;
}

/// A code as the book prints it and the box shows it: the first three
/// digits, a hyphen, the rest ("482-913"; a 7-digit code "482-9137").
String formatBookCode(String code) =>
    code.length <= 3 ? code : '${code.substring(0, 3)}-${code.substring(3)}';

/// What the box shows while a code is typed (owner, 2026-12-16, the player
/// audit's F7, ruled "Dash while typing"): the digits with the hyphen of
/// [formatBookCode] put in once a fourth digit comes ("904" then
/// "904-8"), whatever separators were typed or pasted. [before] is the box
/// before the edit, [after] after it with the cursor at [cursor]. Deleting
/// the hyphen alone deletes the digit before it, so that the hyphen does
/// not come straight back. Text with anything but ASCII digits and
/// separators is left as typed: the box then says that a code has only
/// digits ([normaliseBookCode]). The cursor stays after the same digits.
({String text, int cursor}) bookCodeAsTyped(
  String before,
  String after,
  int cursor,
) {
  var at = cursor.clamp(0, after.length);
  var digits = StringBuffer();
  var digitsBefore = 0;
  for (var i = 0; i < after.length; i++) {
    final unit = after.codeUnitAt(i);
    if (unit >= 0x30 && unit <= 0x39) {
      digits.write(after[i]);
      if (i < at) digitsBefore++;
    } else if (!_separators.contains(unit)) {
      return (text: after, cursor: at);
    }
  }
  // Only the hyphen went, by a backspace or a delete: the digit before it
  // goes instead.
  if (after.length == before.length - 1 &&
      at < before.length &&
      before[at] == '-' &&
      after == before.substring(0, at) + before.substring(at + 1) &&
      digitsBefore > 0) {
    final d = digits.toString();
    digits = StringBuffer()
      ..write(d.substring(0, digitsBefore - 1))
      ..write(d.substring(digitsBefore));
    digitsBefore--;
  }
  final text = formatBookCode(digits.toString());
  // After the same number of digits; never just after the hyphen.
  at = 0;
  for (var seen = 0; at < text.length && seen < digitsBefore; at++) {
    if (text[at] != '-') seen++;
  }
  return (text: text, cursor: at);
}
