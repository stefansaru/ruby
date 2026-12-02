/// The words of the case titles that are not a place's own: the
/// adjectives ("The Curious Armchair"), and what a Christmas case is named
/// after. Hand-written data.
///
/// Here, and not in the generator, since 2026-12-01: the tables of a
/// language are checked against these lists, and nothing but the generator
/// may import the generator. THE ORDER IS PART OF THE PACKS: a title is
/// drawn by its index, so a word is never moved or removed, only added at
/// the end (and then the packs are made again).
library;

/// The adjectives of an everyday title (GEN-033).
const List<String> titleAdjectives = <String>[
  'Missing', 'Quiet', 'Broken', 'Last', 'Lost', 'Hidden', 'Second',
  'Borrowed', 'Wrong', 'Spare', 'Forgotten', 'Stolen', 'Secret', 'Old',
  'Silent', 'Odd', 'Crooked', 'Curious', 'Unlucky', 'Vanishing', 'Midnight',
  'Final', 'Third', 'Mysterious', //
];

/// Sixty since the evening of 2026-12-01 (fifty that morning, twenty-five
/// before): with the ten things that get lost they give the six hundred
/// cases six hundred titles. The last ten were added at the end, so the
/// first fifty name the cases they named. No name of the cast is among
/// them ("Frosty" is the snowman, "Ginger" the gingerbread man).
const List<String> christmasTitleAdjectives = <String>[
  'Lost', 'Missing', 'Hidden', 'Vanishing', 'Wandering', 'Runaway',
  'Little', 'Golden', 'Icy', 'Midnight', 'Secret', 'Snowy',
  'Silver', 'Tiny', 'Sleepy', 'Shy', 'Merry', 'Wintry', 'Sparkling',
  'Forgotten', 'Stray', 'Starlit', 'Quiet', 'Twinkling', 'Borrowed',
  'Jolly', 'Shiny', 'Glittering', 'Cosy', 'Magic', 'Festive', 'Precious',
  'Favourite', 'Wonderful', 'Curious', 'Mysterious', 'Surprise', 'Lucky',
  'Brave', 'Gentle', 'Bright', 'Shimmering', 'Dusty', 'Old', 'Smallest',
  'Last', 'Special', 'Cheerful', 'Moonlit', 'Travelling', //
  'Frozen', 'Painted', 'Enchanted', 'Dazzling', 'Treasured', 'Homemade',
  'Splendid', 'Charming', 'Beloved', 'Peculiar', //
];

/// What a Christmas title calls the lost thing [lost] (one of
/// `lostThings`, as the case text holds it: "candy_cane"): "Candy Cane",
/// "Sleigh Bell". The same words `lostName` gives, with capitals.
String lostTitleNoun(String lost) =>
    (lost == 'bell' ? 'sleigh bell' : lost.replaceAll('_', ' '))
        .split(' ')
        .map((String w) => w[0].toUpperCase() + w.substring(1))
        .join(' ');
