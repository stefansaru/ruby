/// Polish: the names of the people in a sentence. A name is never
/// translated, and the letter on the grid is the first letter of its
/// nominative; but Polish declines a name ("obok Anny", "z Benem",
/// "Zdejmij Corę").
///
/// One row per name: genitive, dative, accusative, instrumental,
/// locative. A name that is not in the table stays as it is in every
/// case: that is right for the women's names that do not end in -a (Zoe,
/// Faye, Jade, Vicky, Juniper), which Polish does not decline.
///
/// The rules followed: a woman's name in -a declines like "mama" (Anna,
/// Anny, Annie, Annę, Anną); a man's name ending in a consonant like
/// "pan" (Ben, Bena, Benowi, Bena, Benem, Benie); a man's name in -o
/// takes -on- when it has a Polish tradition (Hugo, Hugona; Otto, Ottona;
/// Bruno, Brunona) and declines plainly otherwise (Leo, Lea; Vito, Vita);
/// a man's name in -i or -y declines like an adjective (Eli, Eliego;
/// Frosty, Frosty'ego); a silent final -e takes an apostrophe (Vince,
/// Vince'a); x becomes ks before -ie (Max, o Maksie). Santa and Mrs
/// Claus are said in Polish since 2026-12-03 ([plLocalNames]); until
/// then "Santa" declined like Kuba (Santy, Santę) and "Mrs Claus" not.
library;

import '../../model.dart';
import 'pl_cat_names.dart';
import 'pl_grammar.dart';

/// genitive, dative, accusative, instrumental, locative.
const Map<String, List<String>> plNames = <String, List<String>>{
  // ---- women, the generator's list ----
  'Anna': <String>['Anny', 'Annie', 'Annę', 'Anną', 'Annie'],
  'Bea': <String>['Bei', 'Bei', 'Beę', 'Beą', 'Bei'],
  'Cora': <String>['Cory', 'Corze', 'Corę', 'Corą', 'Corze'],
  'Dana': <String>['Dany', 'Danie', 'Danę', 'Daną', 'Danie'],
  'Eva': <String>['Evy', 'Evie', 'Evę', 'Evą', 'Evie'],
  'Gina': <String>['Giny', 'Ginie', 'Ginę', 'Giną', 'Ginie'],
  'Hana': <String>['Hany', 'Hanie', 'Hanę', 'Haną', 'Hanie'],
  'Ida': <String>['Idy', 'Idzie', 'Idę', 'Idą', 'Idzie'],
  'Kira': <String>['Kiry', 'Kirze', 'Kirę', 'Kirą', 'Kirze'],
  'Lena': <String>['Leny', 'Lenie', 'Lenę', 'Leną', 'Lenie'],
  'Mia': <String>['Mii', 'Mii', 'Mię', 'Mią', 'Mii'],
  'Nora': <String>['Nory', 'Norze', 'Norę', 'Norą', 'Norze'],
  'Olga': <String>['Olgi', 'Oldze', 'Olgę', 'Olgą', 'Oldze'],
  'Pia': <String>['Pii', 'Pii', 'Pię', 'Pią', 'Pii'],
  'Rosa': <String>['Rosy', 'Rosie', 'Rosę', 'Rosą', 'Rosie'],
  'Sara': <String>['Sary', 'Sarze', 'Sarę', 'Sarą', 'Sarze'],
  'Tina': <String>['Tiny', 'Tinie', 'Tinę', 'Tiną', 'Tinie'],
  'Uma': <String>['Umy', 'Umie', 'Umę', 'Umą', 'Umie'],
  'Wanda': <String>['Wandy', 'Wandzie', 'Wandę', 'Wandą', 'Wandzie'],
  'Vera': <String>['Very', 'Verze', 'Verę', 'Verą', 'Verze'],
  'Viola': <String>['Violi', 'Violi', 'Violę', 'Violą', 'Violi'],
  'Vanda': <String>['Vandy', 'Vandzie', 'Vandę', 'Vandą', 'Vandzie'],
  // Faye, Jade, Zoe, Vicky: not declined.

  // ---- men, the generator's list ----
  'Adam': <String>['Adama', 'Adamowi', 'Adama', 'Adamem', 'Adamie'],
  'Ben': <String>['Bena', 'Benowi', 'Bena', 'Benem', 'Benie'],
  'Carl': <String>['Carla', 'Carlowi', 'Carla', 'Carlem', 'Carlu'],
  'Dan': <String>['Dana', 'Danowi', 'Dana', 'Danem', 'Danie'],
  'Eli': <String>['Eliego', 'Eliemu', 'Eliego', 'Elim', 'Elim'],
  'Finn': <String>['Finna', 'Finnowi', 'Finna', 'Finnem', 'Finnie'],
  'Gus': <String>['Gusa', 'Gusowi', 'Gusa', 'Gusem', 'Gusie'],
  'Hugo': <String>['Hugona', 'Hugonowi', 'Hugona', 'Hugonem', 'Hugonie'],
  'Ivan': <String>['Ivana', 'Ivanowi', 'Ivana', 'Ivanem', 'Ivanie'],
  'Jack': <String>['Jacka', 'Jackowi', 'Jacka', 'Jackiem', 'Jacku'],
  'Karl': <String>['Karla', 'Karlowi', 'Karla', 'Karlem', 'Karlu'],
  'Leo': <String>['Lea', 'Leowi', 'Lea', 'Leem', 'Leu'],
  'Max': <String>['Maxa', 'Maxowi', 'Maxa', 'Maxem', 'Maksie'],
  'Ned': <String>['Neda', 'Nedowi', 'Neda', 'Nedem', 'Nedzie'],
  'Otto': <String>['Ottona', 'Ottonowi', 'Ottona', 'Ottonem', 'Ottonie'],
  'Paul': <String>['Paula', 'Paulowi', 'Paula', 'Paulem', 'Paulu'],
  'Rex': <String>['Rexa', 'Rexowi', 'Rexa', 'Rexem', 'Reksie'],
  'Sam': <String>['Sama', 'Samowi', 'Sama', 'Samem', 'Samie'],
  'Tom': <String>['Toma', 'Tomowi', 'Toma', 'Tomem', 'Tomie'],
  'Uri': <String>['Uriego', 'Uriemu', 'Uriego', 'Urim', 'Urim'],
  'Will': <String>['Willa', 'Willowi', 'Willa', 'Willem', 'Willu'],
  'Zak': <String>['Zaka', 'Zakowi', 'Zaka', 'Zakiem', 'Zaku'],
  'Victor': <String>['Victora', 'Victorowi', 'Victora', 'Victorem', 'Victorze'],
  'Vince': <String>["Vince'a", "Vince'owi", "Vince'a", "Vince'em", 'Vinsie'],
  'Vlad': <String>['Vlada', 'Vladowi', 'Vlada', 'Vladem', 'Vladzie'],
  // "Val" is a woman's name and a man's: only the man's is declined.
  'Val|m': <String>['Vala', 'Valowi', 'Vala', 'Valem', 'Valu'],

  // ---- the lessons' casts ----
  'Abe': <String>["Abe'a", "Abe'owi", "Abe'a", "Abe'em", 'Abie'],
  'Abel': <String>['Abla', 'Ablowi', 'Abla', 'Ablem', 'Ablu'],
  'Ada': <String>['Ady', 'Adzie', 'Adę', 'Adą', 'Adzie'],
  'Alex': <String>['Alexa', 'Alexowi', 'Alexa', 'Alexem', 'Aleksie'],
  'Ali': <String>['Alego', 'Alemu', 'Alego', 'Alim', 'Alim'],
  'Alma': <String>['Almy', 'Almie', 'Almę', 'Almą', 'Almie'],
  'Aron': <String>['Arona', 'Aronowi', 'Arona', 'Aronem', 'Aronie'],
  'Ava': <String>['Avy', 'Avie', 'Avę', 'Avą', 'Avie'],
  'Bella': <String>['Belli', 'Belli', 'Bellę', 'Bellą', 'Belli'],
  'Bill': <String>['Billa', 'Billowi', 'Billa', 'Billem', 'Billu'],
  'Bruno': <String>['Brunona', 'Brunonowi', 'Brunona', 'Brunonem', 'Brunonie'],
  'Cal': <String>['Cala', 'Calowi', 'Cala', 'Calem', 'Calu'],
  'Cara': <String>['Cary', 'Carze', 'Carę', 'Carą', 'Carze'],
  'Clara': <String>['Clary', 'Clarze', 'Clarę', 'Clarą', 'Clarze'],
  'Dev': <String>['Deva', 'Devowi', 'Deva', 'Devem', 'Devie'],
  'Dino': <String>['Dina', 'Dinowi', 'Dina', 'Dinem', 'Dinie'],
  'Dora': <String>['Dory', 'Dorze', 'Dorę', 'Dorą', 'Dorze'],
  'Vern': <String>['Verna', 'Vernowi', 'Verna', 'Vernem', 'Vernie'],
  'Vic': <String>['Vica', 'Vicowi', 'Vica', 'Vikiem', 'Vicu'],
  'Vik': <String>['Vika', 'Vikowi', 'Vika', 'Vikiem', 'Viku'],
  'Viktor': <String>['Viktora', 'Viktorowi', 'Viktora', 'Viktorem', 'Viktorze'],
  'Vito': <String>['Vita', 'Vitowi', 'Vita', 'Vitem', 'Vicie'],
  // Amy, Beth, Bree, Cass, Cleo, Dee, Dot, Viv (women) and Bo, Cy (men,
  // too short and too foreign to take an ending): not declined.

  // ---- the Christmas cast ----
  // ---- the cats' names (plCatNames; owner, 2026-12-14; the ChatGPT review
  // of 2026-12-14 gave the forms of the new ones) ----
  'Aksamitka|f': <String>[
    'Aksamitki',
    'Aksamitce',
    'Aksamitkę',
    'Aksamitką',
    'Aksamitce',
  ],
  'Bułka|f': <String>['Bułki', 'Bułce', 'Bułkę', 'Bułką', 'Bułce'],
  'Czarnulka|f': <String>[
    'Czarnulki',
    'Czarnulce',
    'Czarnulkę',
    'Czarnulką',
    'Czarnulce',
  ],
  'Drobinka|f': <String>[
    'Drobinki',
    'Drobince',
    'Drobinkę',
    'Drobinką',
    'Drobince',
  ],
  'Eklerka|f': <String>['Eklerki', 'Eklerce', 'Eklerkę', 'Eklerką', 'Eklerce'],
  'Figa|f': <String>['Figi', 'Fidze', 'Figę', 'Figą', 'Fidze'],
  'Gwiazdka|f': <String>[
    'Gwiazdki',
    'Gwiazdce',
    'Gwiazdkę',
    'Gwiazdką',
    'Gwiazdce',
  ],
  'Herbatka|f': <String>[
    'Herbatki',
    'Herbatce',
    'Herbatkę',
    'Herbatką',
    'Herbatce',
  ],
  'Inka|f': <String>['Inki', 'Ince', 'Inkę', 'Inką', 'Ince'],
  'Jagódka|f': <String>['Jagódki', 'Jagódce', 'Jagódkę', 'Jagódką', 'Jagódce'],
  'Kicia|f': <String>['Kici', 'Kici', 'Kicię', 'Kicią', 'Kici'],
  'Luna|f': <String>['Luny', 'Lunie', 'Lunę', 'Luną', 'Lunie'],
  'Apsik|m': <String>['Apsika', 'Apsikowi', 'Apsika', 'Apsikiem', 'Apsiku'],
  'Bąbel|m': <String>['Bąbla', 'Bąblowi', 'Bąbla', 'Bąblem', 'Bąblu'],
  'Cezar|m': <String>['Cezara', 'Cezarowi', 'Cezara', 'Cezarem', 'Cezarze'],
  'Drops|m': <String>['Dropsa', 'Dropsowi', 'Dropsa', 'Dropsem', 'Dropsie'],
  'Elf|m': <String>['Elfa', 'Elfowi', 'Elfa', 'Elfem', 'Elfie'],
  'Filemon|m': <String>[
    'Filemona',
    'Filemonowi',
    'Filemona',
    'Filemonem',
    'Filemonie',
  ],
  'Gacek|m': <String>['Gacka', 'Gackowi', 'Gacka', 'Gackiem', 'Gacku'],
  'Hektor|m': <String>[
    'Hektora',
    'Hektorowi',
    'Hektora',
    'Hektorem',
    'Hektorze',
  ],
  'Imbir|m': <String>['Imbira', 'Imbirowi', 'Imbira', 'Imbirem', 'Imbirze'],
  'Jeżyk|m': <String>['Jeżyka', 'Jeżykowi', 'Jeżyka', 'Jeżykiem', 'Jeżyku'],
  'Karmel|m': <String>[
    'Karmela',
    'Karmelowi',
    'Karmela',
    'Karmelem',
    'Karmelu',
  ],
  'Lukier|m': <String>['Lukra', 'Lukrowi', 'Lukra', 'Lukrem', 'Lukrze'],
  // Santa and Mrs Claus: see [plLocalNames].
  'Tinsel': <String>['Tinsela', 'Tinselowi', 'Tinsela', 'Tinselem', 'Tinselu'],
  'Frosty': <String>[
    "Frosty'ego",
    "Frosty'emu",
    "Frosty'ego",
    'Frostym',
    'Frostym',
  ],
  'Ginger': <String>['Gingera', 'Gingerowi', 'Gingera', 'Gingerem', 'Gingerze'],
  'Noel': <String>['Noela', 'Noelowi', 'Noela', 'Noelem', 'Noelu'],
  'Dasher': <String>['Dashera', 'Dasherowi', 'Dashera', 'Dasherem', 'Dasherze'],
  'Comet': <String>['Cometa', 'Cometowi', 'Cometa', 'Cometem', 'Comecie'],
  'Blitzen': <String>[
    'Blitzena',
    'Blitzenowi',
    'Blitzena',
    'Blitzenem',
    'Blitzenie',
  ],
  // Juniper, Pebble, Vixen (she): not declined.
};

/// The names Polish says in its own words, in the six cases (nominative,
/// genitive, dative, accusative, instrumental, locative): Santa is
/// "Mikołaj" and Mrs Claus "Pani Mikołajowa" (owner, 2026-12-03,
/// decisions.md: local names in every language; until then "Santa", "Mrs
/// Claus"). "Pani Mikołajowa" is tied by a no-break space, so a line
/// never splits it (tutorial audit A6). Keyed by `Person.name`, which
/// stays English: the heads are found by it.
const Map<String, List<String>> plLocalNames = <String, List<String>>{
  'Santa': <String>[
    'Mikołaj',
    'Mikołaja',
    'Mikołajowi',
    'Mikołaja',
    'Mikołajem',
    'Mikołaju',
  ],
  'Mrs Claus': <String>[
    'Pani Mikołajowa',
    'Pani Mikołajowej',
    'Pani Mikołajowej',
    'Panią Mikołajową',
    'Panią Mikołajową',
    'Pani Mikołajowej',
  ],
};

/// [name] of a [male] or female person in [kase].
String declineName(String name, bool male, Case kase) {
  if (kase == Case.nom) return name;
  final row =
      plNames['$name|${male ? 'm' : 'f'}'] ??
      (plNames.containsKey('$name|${male ? 'f' : 'm'}') ? null : plNames[name]);
  if (row == null) return name;
  return row[kase.index - 1];
}

/// The name of [person] in [kase].
String personIn(Person person, Case kase) {
  final local = plLocalNames[person.name];
  if (local != null) return local[kase.index];
  // A cat's name is said in Polish (plCatNames), then declined.
  final name = plCatNames[person.name] ?? person.name;
  return declineName(name, person.gender == Gender.male, kase);
}

/// The agreement a person's verbs take: "był" or "była".
G genderOf(Person person) => person.gender == Gender.male ? G.m : G.f;
