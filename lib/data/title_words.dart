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

/// The adjectives of an everyday title (GEN-033). No pack draws from this
/// list by its index since 2026-12-03 (a title names its find with
/// [titleAdjectivesFor]); it is what every language must have. 'Stolen'
/// left it on 2026-12-07 (owner, problems 109 and 110: nothing is stolen).
const List<String> titleAdjectives = <String>[
  'Missing', 'Quiet', 'Broken', 'Last', 'Lost', 'Hidden', 'Second',
  'Borrowed', 'Wrong', 'Spare', 'Forgotten', 'Secret', 'Old',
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

/// Which adjectives fit which title noun (owner, 2026-12-03, problem46:
/// "some titles don't make sense ... make sure they make sense to what is
/// depicted"; ruling "Audit all titles"). Since then every title names the
/// case's find, in every mode (the lost thing, what the cats find, what
/// is lost at Christmas), and its adjective is one that fits that thing:
/// no "Broken Pillow", no "Sleepy Sock", no "Golden Gold Coin". Every word
/// here is already one of [titleAdjectives] or [christmasTitleAdjectives],
/// so every language has it. THE ORDER IS PART OF THE PACKS.
///
/// What fits any small thing one can lose, hide or take.
const List<String> anyThingAdjectives = <String>[
  'Missing', 'Lost', 'Hidden', 'Secret', 'Forgotten', 'Old', 'Little',
  'Tiny', 'Curious', 'Mysterious', 'Peculiar', 'Precious', 'Treasured',
  'Favourite', 'Beloved', 'Special', 'Wonderful', 'Lucky', 'Unlucky',
  'Enchanted', 'Magic', 'Vanishing', 'Midnight', 'Moonlit', 'Starlit',
  'Last', //
];

/// What fits an animal and not a thing: the mouse and the kitten.
const List<String> animalAdjectives = <String>[
  'Sleepy', 'Shy', 'Brave', 'Gentle', 'Cheerful', 'Jolly', 'Merry',
  'Wandering', 'Runaway', 'Stray', 'Travelling', 'Quiet', 'Silent', 'Cosy',
  'Smallest', //
];

/// The title nouns that are animals ([animalAdjectives]).
const Set<String> titleAnimals = <String>{'Mouse', 'Kitten'};

/// What fits one title noun besides [anyThingAdjectives]: a ruby sparkles,
/// a key can be the spare one, a toy train runs away, a bell falls silent.
const Map<String, List<String>> titleExtras = <String, List<String>>{
  // Detective: what is lost. Each list's first word was 'Stolen' until
  // 2026-12-07 (owner, problems 109 and 110: "This shifts the game
  // perspective over on a more positive side"); a word that fits the
  // thing took its place, so every other title keeps its turn ('Lost' is
  // already among [anyThingAdjectives]).
  'Ruby': <String>[
    'Bright',
    'Shiny',
    'Sparkling',
    'Glittering',
    'Shimmering',
    'Dazzling',
    'Splendid',
  ],
  'Wallet': <String>['Spare', 'Borrowed', 'Dusty'],
  'Necklace': <String>[
    'Dusty',
    'Borrowed',
    'Shiny',
    'Sparkling',
    'Glittering',
    'Shimmering',
    'Dazzling',
    'Golden',
    'Silver',
    'Splendid',
    'Charming',
  ],
  'Crown': <String>[
    'Bright',
    'Borrowed',
    'Shiny',
    'Sparkling',
    'Glittering',
    'Shimmering',
    'Dazzling',
    'Golden',
    'Silver',
    'Splendid',
    'Dusty',
  ],
  'Pocket Watch': <String>[
    'Glittering',
    'Borrowed',
    'Shiny',
    'Golden',
    'Silver',
    'Silent',
    'Dusty',
    'Charming',
  ],
  'Painting': <String>['Homemade', 'Borrowed', 'Dusty', 'Splendid', 'Charming'],
  'Gold Coin': <String>[
    'Borrowed',
    'Shiny',
    'Glittering',
    'Shimmering',
    'Dusty',
    'Spare',
  ],
  'Diamond Ring': <String>[
    'Golden',
    'Borrowed',
    'Shiny',
    'Sparkling',
    'Glittering',
    'Shimmering',
    'Dazzling',
    'Splendid',
    'Charming',
  ],
  'Key': <String>[
    'Bright',
    'Borrowed',
    'Spare',
    'Shiny',
    'Golden',
    'Silver',
    'Dusty',
  ],
  'Piggy Bank': <String>[
    'Homemade',
    'Borrowed',
    'Shiny',
    'Painted',
    'Dusty',
    'Charming',
  ],
  // Cats: the eight things (the mouse and the kitten are animals).
  'Fish': <String>['Silver', 'Shiny', 'Shimmering'],
  'Ball of Wool': <String>['Runaway', 'Cosy', 'Dusty', 'Borrowed'],
  'Toy Bird': <String>['Painted', 'Dusty', 'Borrowed'],
  'Collar Bell': <String>[
    'Shiny',
    'Golden',
    'Silver',
    'Twinkling',
    'Silent',
    'Quiet',
  ],
  'Feather Toy': <String>['Dusty', 'Borrowed'],
  'Cat Treat Bag': <String>['Spare'],
  'Sardine Tin': <String>['Shiny', 'Silver', 'Dusty', 'Spare'],
  'Sock': <String>['Odd', 'Spare', 'Cosy', 'Dusty', 'Borrowed', 'Runaway'],
  // Christmas: what is lost.
  'Present': <String>[
    'Festive',
    'Surprise',
    'Homemade',
    'Shiny',
    'Golden',
    'Silver',
    'Sparkling',
    'Glittering',
  ],
  'Star': <String>[
    'Festive',
    'Twinkling',
    'Sparkling',
    'Glittering',
    'Shimmering',
    'Dazzling',
    'Shiny',
    'Golden',
    'Silver',
    'Bright',
    'Wandering',
    'Homemade',
  ],
  'Sleigh Bell': <String>[
    'Festive',
    'Shiny',
    'Golden',
    'Silver',
    'Twinkling',
    'Silent',
    'Quiet',
    'Jolly',
    'Merry',
  ],
  'Mitten': <String>[
    'Festive',
    'Cosy',
    'Odd',
    'Spare',
    'Snowy',
    'Icy',
    'Frozen',
    'Wintry',
    'Homemade',
    'Borrowed',
  ],
  'Candy Cane': <String>['Festive', 'Shiny', 'Homemade', 'Spare'],
  'Snow Globe': <String>[
    'Festive',
    'Snowy',
    'Sparkling',
    'Glittering',
    'Shimmering',
    'Twinkling',
    'Wintry',
    'Dusty',
    'Shiny',
  ],
  'Stocking': <String>[
    'Festive',
    'Cosy',
    'Homemade',
    'Odd',
    'Spare',
    'Dusty',
    'Borrowed',
  ],
  'Wreath': <String>[
    'Festive',
    'Snowy',
    'Frozen',
    'Icy',
    'Wintry',
    'Golden',
    'Sparkling',
    'Homemade',
    'Dusty',
  ],
  'Toy Train': <String>[
    'Festive',
    'Runaway',
    'Travelling',
    'Wandering',
    'Painted',
    'Shiny',
    'Golden',
    'Silver',
    'Dusty',
    'Homemade',
    'Borrowed',
  ],
  'Toy Drum': <String>[
    'Festive',
    'Painted',
    'Shiny',
    'Dusty',
    'Homemade',
    'Golden',
    'Silent',
    'Quiet',
    'Jolly',
    'Merry',
    'Borrowed',
  ],
};

/// What [anyThingAdjectives] word does not fit one title noun: an old fish
/// reads as a fish gone off.
const Map<String, Set<String>> titleDrops = <String, Set<String>>{
  'Fish': <String>{'Old'},
};

/// The adjectives a title may give the title noun [noun] ("Ruby", "Ball
/// of Wool", "Sleigh Bell"), in the order the packs take them: the words
/// for any thing (for the mouse and the kitten the words of an animal
/// too), then the noun's own. Empty for a noun that is no find.
List<String> titleAdjectivesFor(String noun) {
  final extras = titleExtras[noun];
  if (extras == null && !titleAnimals.contains(noun)) return const <String>[];
  final drops = titleDrops[noun] ?? const <String>{};
  return <String>[
    for (final a in anyThingAdjectives)
      if (!drops.contains(a)) a,
    if (titleAnimals.contains(noun)) ...animalAdjectives,
    ...?extras,
  ];
}

/// "The Sparkling Ruby": a title names its find [noun] (a title noun) with
/// the adjective [index] of [titleAdjectivesFor] it, counted round.
String findTitle(String noun, int index) {
  final words = titleAdjectivesFor(noun);
  return 'The ${words[index % words.length]} $noun';
}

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
