/// The languages the game can be played in (owner, 2026-12-01).
library;

/// The eight languages, in the order the menu lists them: alphabetical by
/// their English name, as the owner listed them.
enum Language {
  enGb('en-GB', 'English (UK)', 'English (UK)', '\u{1F1EC}\u{1F1E7}'),
  enUs('en-US', 'English (US)', 'English (US)', '\u{1F1FA}\u{1F1F8}'),
  fr('fr', 'French', 'Français', '\u{1F1EB}\u{1F1F7}'),
  de('de', 'German', 'Deutsch', '\u{1F1E9}\u{1F1EA}'),
  it('it', 'Italian', 'Italiano', '\u{1F1EE}\u{1F1F9}'),
  pl('pl', 'Polish', 'Polski', '\u{1F1F5}\u{1F1F1}'),
  ptBr(
    'pt-BR',
    'Portuguese (Brazil)',
    'Português (Brasil)',
    '\u{1F1E7}\u{1F1F7}',
  ),
  ptPt(
    'pt-PT',
    'Portuguese (Portugal)',
    'Português (Portugal)',
    '\u{1F1F5}\u{1F1F9}',
  ),
  ro('ro', 'Romanian', 'Română', '\u{1F1F7}\u{1F1F4}'),
  es('es', 'Spanish', 'Español', '\u{1F1EA}\u{1F1F8}');

  const Language(this.code, this.englishName, this.ownName, this.flag);

  /// BCP 47: "en-GB", "fr". What is saved, and what names its files.
  final String code;

  /// "Portuguese (Brazil)": what the list is sorted by.
  final String englishName;

  /// "Português (Brasil)": what the menu shows.
  final String ownName;

  /// The flag as an emoji (two regional-indicator letters).
  final String flag;

  /// "pt" of "pt-BR".
  String get languageCode => code.split('-').first;

  /// "BR" of "pt-BR"; null for a language told one way only.
  String? get countryCode => code.contains('-') ? code.split('-').last : null;

  /// The language saved as [code]; null when there is none.
  static Language? byCode(String? code) {
    for (final l in values) {
      if (l.code == code) return l;
    }
    return null;
  }

  /// The nearest of the eight to a device set to [languageCode] and
  /// [countryCode]: American English for "en-US", British for any other
  /// English; Brazilian Portuguese for "pt-BR", European for any other;
  /// null for a language the game does not speak.
  static Language? forLocale(String languageCode, [String? countryCode]) {
    final country = countryCode?.toUpperCase();
    return switch (languageCode.toLowerCase()) {
      'en' => country == 'US' ? enUs : enGb,
      'pt' => country == 'BR' ? ptBr : ptPt,
      'fr' => fr,
      'de' => de,
      'it' => it,
      'pl' => pl,
      'ro' => ro,
      'es' => es,
      _ => null,
    };
  }
}
