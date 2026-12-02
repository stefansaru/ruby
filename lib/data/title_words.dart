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

/// The adjectives of a Cats title ("The Sleepy Mouse"): a Cats case is
/// named after its find, as a Christmas case is (owner, 2026-12-02, places
/// spec C6; GEN-061). Sixty, so that the ten finds in turn give the six
/// hundred cases six hundred titles. Every one is already a word of the
/// two lists above, so every language has it; none speaks of winter or a
/// theft, and each reads with a mouse and with a sock. Like the lists
/// above, a word is only ever added at the end.
const List<String> catTitleAdjectives = <String>[
  'Missing', 'Hidden', 'Lost', 'Quiet', 'Secret', 'Silent', 'Curious',
  'Vanishing', 'Midnight', 'Mysterious', 'Forgotten', 'Borrowed',
  'Wandering', 'Runaway', 'Little', 'Tiny', 'Sleepy', 'Shy', 'Stray',
  'Starlit', 'Cosy', 'Magic', 'Precious', 'Favourite', 'Wonderful',
  'Surprise', 'Lucky', 'Brave', 'Gentle', 'Bright', 'Moonlit',
  'Travelling', 'Treasured', 'Splendid', 'Charming', 'Beloved', 'Peculiar',
  'Special', 'Cheerful', 'Smallest', 'Dusty', 'Shiny', 'Golden', 'Silver',
  'Sparkling', 'Glittering', 'Shimmering', 'Dazzling', 'Enchanted', 'Odd',
  'Spare', 'Old', 'Last', 'Jolly', 'Second', 'Final', 'Third', 'Merry',
  'Unlucky', 'Twinkling', //
];

/// What a Cats title calls the find whose English name is [name] ("ball
/// of wool"): "Ball of Wool", "Cat Treat Bag".
String findTitleNoun(String name) => name
    .split(' ')
    .map((String w) => w == 'of' ? w : w[0].toUpperCase() + w.substring(1))
    .join(' ');

/// What a Christmas title calls the lost thing [lost] (one of
/// `lostThings`, as the case text holds it: "candy_cane"): "Candy Cane",
/// "Sleigh Bell". The same words `lostName` gives, with capitals.
String lostTitleNoun(String lost) =>
    (lost == 'bell' ? 'sleigh bell' : lost.replaceAll('_', ' '))
        .split(' ')
        .map((String w) => w[0].toUpperCase() + w.substring(1))
        .join(' ');
