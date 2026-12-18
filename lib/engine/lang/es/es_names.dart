/// Spanish: the noun type and the tables of names (objects, areas, grids,
/// places, looks, finds, lost things, door and window).
///
/// The key of every table is the English name exactly as the game stores
/// it. An area's name is written with a capital, in a sentence too: it is
/// the label on the area's tab ("Estaba en la **Cocina**."), as board
/// games in Spanish write the rooms of their map. An object's name is a
/// common noun, in lower case.
library;

import '../../model.dart';
import '../../story.dart';
import '../base.dart';
import '../words.dart';

/// A Spanish noun: its word, gender and number, and what its articles
/// need to know.
class EsNoun {
  /// Masculine singular: "el sillón".
  const EsNoun.m(this.word)
    : fem = false,
      plural = false,
      tonicA = false,
      bare = false;

  /// Feminine singular: "la silla".
  const EsNoun.f(this.word)
    : fem = true,
      plural = false,
      tonicA = false,
      bare = false;

  /// Feminine singular that begins with a stressed "a": "el aula", "un
  /// hacha", but "la última hacha" and "el aula vacía" (still feminine).
  const EsNoun.fa(this.word)
    : fem = true,
      plural = false,
      tonicA = true,
      bare = false;

  /// Masculine plural: "los juncos".
  const EsNoun.mp(this.word)
    : fem = false,
      plural = true,
      tonicA = false,
      bare = false;

  /// Feminine plural: "las gafas".
  const EsNoun.fp(this.word)
    : fem = true,
      plural = true,
      tonicA = false,
      bare = false;

  /// An area that takes no article, like a section or a counter with a
  /// sign: "en Primera clase", "en Correos".
  const EsNoun.bare(this.word, {this.fem = false, this.plural = false})
    : tonicA = false,
      bare = true;

  final String word;
  final bool fem;
  final bool plural;
  final bool tonicA;
  final bool bare;

  /// "el", "la", "los", "las" ("el" before a stressed "a").
  String get el =>
      plural ? (fem ? 'las' : 'los') : (fem && !tonicA ? 'la' : 'el');

  /// "un", "una", "unos", "unas" ("un" before a stressed "a").
  String get un =>
      plural ? (fem ? 'unas' : 'unos') : (fem && !tonicA ? 'una' : 'un');

  /// "ningún", "ninguna": said of one only.
  String get ningun => fem ? 'ninguna' : 'ningún';

  /// "del", "de la", "de los", "de las".
  String get del => el == 'el' ? 'del' : 'de $el';

  /// "al", "a la", "a los", "a las".
  String get al => el == 'el' ? 'al' : 'a $el';

  /// "o" or "a": the ending of an adjective or participle that agrees.
  String get o => fem ? 'a' : 'o';

  /// "la silla", "el aula"; the word alone for a [bare] one.
  String get withEl => bare ? word : '$el $word';

  /// "de la silla", "del sillón"; "de Correos".
  String get withDel => bare ? 'de $word' : '$del $word';

  /// "una silla", "unos juncos".
  String get withUn => '$un $word';
}

/// The plurals of the objects a rule line can name (the cats' furniture
/// and every object closed to a cat, the seats and vehicles of the
/// Christmas rules), said when a case has two or more of the kind (owner,
/// 2026-12-07, problem 127: "Should use plural if more than one"; agent
/// draft, TODO 142). A mass noun keeps its singular.
const Map<String, EsNoun> esPlurals = <String, EsNoun>{
  'air mattress': EsNoun.fp('colchonetas hinchables'),
  'anchor winch': EsNoun.fp('anclas'),
  'armchair': EsNoun.mp('sillones'),
  'ball basket': EsNoun.mp('carros de balones'),
  'bank teller counter': EsNoun.mp('puestos del cajero'),
  'bathtub': EsNoun.fp('bañeras'),
  'beach ball': EsNoun.fp('pelotas de playa'),
  'beach grass': EsNoun.f('hierba de duna'),
  'bed': EsNoun.fp('camas'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'garden bench': EsNoun.mp('bancos de jardín'),
  'bicycle': EsNoun.fp('bicicletas'),
  'bin': EsNoun.fp('papeleras'),
  'blackboard': EsNoun.fp('pizarras'),
  'boat': EsNoun.fp('barcas'),
  'bookcase': EsNoun.fp('estanterías grandes'),
  'bookshelf': EsNoun.fp('estanterías pequeñas'),
  'bread oven': EsNoun.mp('hornos de pan'),
  'bread rack': EsNoun.mp('estantes de pan'),
  'bunk berth': EsNoun.fp('literas de tren'),
  'bus': EsNoun.mp('autobuses'),
  'bush': EsNoun.mp('arbustos de bayas'),
  'canoe': EsNoun.fp('canoas'),
  'car': EsNoun.mp('coches'),
  'cardboard box': EsNoun.fp('cajas de cartón'),
  'cargo net': EsNoun.fp('redes de carga'),
  'cart': EsNoun.mp('carros'),
  'chimney': EsNoun.fp('chimeneas exteriores'),
  'rope coil': EsNoun.mp('rollos de cuerda'),
  'life ring': EsNoun.mp('salvavidas'),
  'ventilator': EsNoun.mp('ventiladores navales'),
  'wine rack': EsNoun.mp('botelleros'),
  'aerial': EsNoun.fp('antenas de televisión'),
  'satellite dish': EsNoun.fp('antenas parabólicas'),
  'clothes rack': EsNoun.mp('percheros'),
  'corner bench': EsNoun.mp('bancos de esquina'),
  'corner cafe counter': EsNoun.fp('barras de esquina'),
  'kitchen corner counter': EsNoun.mp('mostradores de esquina'),
  'corner desk': EsNoun.mp('escritorios de esquina'),
  'corner sofa': EsNoun.mp('sofás de esquina'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'till counter': EsNoun.mp('mostradores de venta'),
  'cow': EsNoun.fp('vacas'),
  'crate': EsNoun.mp('cajones de madera'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'school desk': EsNoun.mp('pupitres'),
  'driver seat': EsNoun.mp('asientos del maquinista'),
  'duck': EsNoun.mp('patos'),
  'flower bed': EsNoun.mp('parterres'),
  'flower stall': EsNoun.mp('puestos de ramos'),
  'food bowl': EsNoun.mp('comederos'),
  'fountain': EsNoun.fp('fuentes'),
  'haystack': EsNoun.mp('montones de heno'),
  'hedge': EsNoun.mp('setos'),
  'kiosk': EsNoun.mp('quioscos'),
  'kitchen worktop': EsNoun.fp('encimeras'),
  'ladder': EsNoun.fp('escaleras'),
  'street lamp': EsNoun.fp('farolas'),
  // The lamps indoors (TODO 328, night of 2026-12-10): agent drafts.
  'floor lamp': EsNoun.fp('lámparas de pie'),
  'plank bridge': EsNoun.fp('pasarelas'),
  // The objects placed on 2026-12-11 (owner, by multiple choice): agent
  // drafts. Not "del parque": the Playground is a "Parque infantil".
  'park bench': EsNoun.mp('bancos de listones'),
  'waterfall': EsNoun.fp('cascadas'),
  'bamboo': EsNoun.mp('bambúes'),
  'long desk': EsNoun.mp('escritorios largos'),
  'fallen pillar': EsNoun.fp('columnas caídas'),
  'lifeboat': EsNoun.mp('botes salvavidas'),
  'reading lamp': EsNoun.fp('lámparas de lectura'),
  'candle': EsNoun.fp('velas'),
  'long bench': EsNoun.mp('bancos largos'),
  'long sofa': EsNoun.mp('sofás largos'),
  'long table': EsNoun.fp('mesas largas'),
  'mat': EsNoun.fp('colchonetas'),
  'palm': EsNoun.fp('palmeras'),
  'pastry case': EsNoun.mp('expositores de pasteles'),
  'pig': EsNoun.mp('cerdos'),
  'plant': EsNoun.fp('plantas en maceta'),
  'planter': EsNoun.fp('jardineras'),
  'rock pool': EsNoun.fp('charcas entre rocas'),
  'flower bush': EsNoun.mp('arbustos de flores'),
  'safe': EsNoun.fp('cajas fuertes'),
  'scratching post': EsNoun.mp('rascadores'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'train seat': EsNoun.mp('asientos de tren'),
  'seat pair table': EsNoun.mp('asientos con mesita'),
  'seesaw': EsNoun.mp('balancines'),
  'service desk': EsNoun.fp('ventanillas'),
  'canteen counter': EsNoun.mp('mostradores de comida'),
  'shelf': EsNoun.mp('estantes'),
  'ship wheel': EsNoun.mp('timones'),
  'shop counter': EsNoun.fp('cajas registradoras'),
  'skylight': EsNoun.fp('claraboyas'),
  'sledge': EsNoun.mp('trineos pequeños'),
  'ski chair': EsNoun.fp('sillas del telesilla'),
  'pylon': EsNoun.fp('torres del telesilla'),
  'sleigh': EsNoun.mp('trineos grandes'),
  'slide': EsNoun.mp('toboganes'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'two-seat sofa': EsNoun.mp('sofás de dos plazas'),
  'stool': EsNoun.mp('taburetes'),
  'swim ring': EsNoun.mp('flotadores'),
  'swing': EsNoun.mp('columpios'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small table': EsNoun.fp('mesas pequeñas'),
  'toboggan': EsNoun.mp('trineos de madera'),
  'tool bench': EsNoun.mp('bancos de herramientas'),
  'trough': EsNoun.mp('abrevaderos'),
  'trunk': EsNoun.mp('baúles'),
  'umbrella': EsNoun.fp('sombrillas'),
  'vanity unit': EsNoun.mp('muebles de lavabo'),
  'volleyball net': EsNoun.fp('redes de voleibol'),
  'wagon': EsNoun.fp('carretas'),
  'wardrobe': EsNoun.mp('armarios'),
  'washer': EsNoun.fp('lavadoras'),
  'washing line': EsNoun.mp('tendederos'),
  // The kinds the Steam Train and the Grand Hotel bring to Cats mode
  // (2026-12-11; agent draft, TODO 142).
  'dining table': EsNoun.fp('mesas de comedor'),
  'trunk stack': EsNoun.fp('pilas de baúles'),
  'bar counter': EsNoun.fp('barras de bar'),
  'pool table': EsNoun.fp('mesas de billar'),
  'serving trolley': EsNoun.mp('carritos de servicio'),
  'coal heap': EsNoun.mp('montones de carbón'),
  'diving board': EsNoun.mp('trampolines'),
  'lane rope': EsNoun.fp('corcheras'),
  'reception desk': EsNoun.mp('mostradores de recepción'),
};

/// Objects (`NameKind.object`). Short where a short word exists: with no
/// drawing the name is written on the square.
const Map<String, EsNoun> esObjects = <String, EsNoun>{
  'air mattress': EsNoun.f('colchoneta hinchable'),
  'apple tree': EsNoun.m('manzano'),
  'armchair': EsNoun.m('sillón'),
  'barrel': EsNoun.m('barril'),
  'wine rack': EsNoun.m('botellero'),
  'bathtub': EsNoun.f('bañera'),
  'beach ball': EsNoun.f('pelota de playa'),
  'beanbag': EsNoun.m('puf'),
  'bed': EsNoun.f('cama'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'garden bench': EsNoun.m('banco de jardín'),
  'bicycle': EsNoun.f('bicicleta'),
  'big rock': EsNoun.f('roca grande'),
  'bin': EsNoun.f('papelera'),
  'blackboard': EsNoun.f('pizarra'),
  'boat': EsNoun.f('barca'),
  // No name inside another (owner, 2026-12-04, problems 73 and 77: small
  // bookshelf / wide bookcase, flower bush / berry bush; GEN-069). Agent draft.
  // "Tall" since 2026-12-07 (owner, problem 112: the bookcase is drawn
  // standing up, "Every language"); "wide" until then. Agent draft.
  // Large since 2026-12-18 (owner: "a person looking at the map could tell that one is small and the other big"); "grande".
  'bookcase': EsNoun.f('estantería grande'),
  'bunk': EsNoun.f('litera'),
  'bus': EsNoun.m('autobús'),
  'bush': EsNoun.m('arbusto de bayas'),
  'cactus': EsNoun.m('cactus'),
  'camel': EsNoun.m('camello'),
  'campfire': EsNoun.f('hoguera'),
  'canoe': EsNoun.f('canoa'),
  'car': EsNoun.m('coche'),
  'cart': EsNoun.m('carro'),
  'clothes rack': EsNoun.m('perchero'),
  'corner bench': EsNoun.m('banco de esquina'),
  'kitchen corner counter': EsNoun.m('mostrador de esquina'),
  'corner desk': EsNoun.m('escritorio de esquina'),
  'corner sofa': EsNoun.m('sofá de esquina'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'till counter': EsNoun.m('mostrador de venta'),
  'cow': EsNoun.f('vaca'),
  // "cajón de madera" (the coordinator under the owner's permission,
  // 2026-12-08, a tester's question: "caja" read as the cardboard box,
  // "caja de cartón"); "caja" until then.
  'crate': EsNoun.m('cajón de madera'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'school desk': EsNoun.m('pupitre'),
  'display case': EsNoun.f('vitrina'),
  'service desk': EsNoun.f('ventanilla'),
  'bookshelf': EsNoun.f('estantería pequeña'),
  'kitchen worktop': EsNoun.f('encimera'),
  // The new kinds of the evening of 2026-12-02: agent drafts (TODO 183).
  'cargo pallet': EsNoun.m('palé de carga'),
  'cargo net': EsNoun.f('red de carga'),
  'haystack': EsNoun.m('montón de heno'),
  'work table': EsNoun.f('mesa de trabajo'),
  'rock pool': EsNoun.f('charca entre rocas'),
  'beach grass': EsNoun.f('hierba de duna'),
  'lane rope': EsNoun.f('corchera'),
  'ball basket': EsNoun.m('carro de balones'),
  // The kinds drawn on the night of 2026-12-02, in the packs since
  // 2026-12-03: agent drafts (TODO 142, 183).
  'tool bench': EsNoun.m('banco de herramientas'),
  'drying rack': EsNoun.m('estante de juguetes'),
  'snow bank': EsNoun.m('ventisquero'),
  'food bowl': EsNoun.m('comedero'),
  // AI cross-review 2026-12-12 (TODO 235): both models found the old name alike
  // ("cama de gato" held "cama").
  'cat bed': EsNoun.f('camita de gato'),
  'scratching post': EsNoun.m('rascador'),
  'cardboard box': EsNoun.f('caja de cartón'),
  'cat tunnel': EsNoun.m('túnel para gatos'),
  // Problem 80 (2026-12-04): the roofs are tiled, so the area stays
  // "Tejados" and the chimney loses "de tejado".
  // ChatGPT + Gemini (second opinion), 2026-12-06: apart from the fireplace
  // "chimenea" without the Rooftops' "Tejados". "chimenea" until then.
  'chimney': EsNoun.f('chimenea exterior'),
  'rope coil': EsNoun.m('rollo de cuerda'),
  'life ring': EsNoun.m('salvavidas'),
  'ventilator': EsNoun.m('ventilador naval'),
  'aerial': EsNoun.f('antena de televisión'),
  'satellite dish': EsNoun.f('antena parabólica'),
  'skylight': EsNoun.f('claraboya'),
  // Drawn in every way they lie on 2026-12-03 (docs/Art.md 12.27), in
  // the packs since: agent drafts (TODO 142).
  'ice sculpture': EsNoun.f('escultura de hielo'),
  'coal heap': EsNoun.m('montón de carbón'),
  'stalagmites': EsNoun.fp('estalagmitas'),
  'cat tree': EsNoun.m('árbol para gatos'),
  'window seat': EsNoun.m('banco de ventana'),
  'washing line': EsNoun.m('tendedero'),
  // Put into the packs on the evening of 2026-12-03 (new_kinds_brief):
  // agent drafts (TODO 142). "litera de tren" and "trineo de madera"
  // because "litera" (bunk), "trineo" (sleigh) and "tobogán" (slide)
  // are taken.
  'bunk berth': EsNoun.f('litera de tren'),
  'seat pair table': EsNoun.m('asiento con mesita'),
  'luggage rack': EsNoun.m('portaequipajes'),
  'dining table': EsNoun.f('mesa de comedor'),
  'reception desk': EsNoun.m('mostrador de recepción'),
  'feed bin': EsNoun.m('cajón de pienso'),
  'toboggan': EsNoun.m('trineo de madera'),
  // The train's second four, in the packs since 2026-12-04 (input/new19):
  // agent drafts (TODO 142).
  'trunk stack': EsNoun.f('pila de baúles'),
  'mail sacks': EsNoun.fp('sacas de correo'),
  'bar counter': EsNoun.f('barra de bar'),
  // The objects of input/new26 (owner's room audit, "Approve all",
  // 2026-12-05): agent drafts (TODO 142).
  'shop counter': EsNoun.f('caja registradora'),
  'praline counter': EsNoun.m('mostrador de bombones'),
  'coffee bar': EsNoun.f('barra de café expreso'),
  'toy counter': EsNoun.m('mostrador de peluches'),
  'pastry case': EsNoun.m('expositor de pasteles'),
  'canteen counter': EsNoun.m('mostrador de comida'),
  'bank teller counter': EsNoun.m('puesto del cajero'),
  'vanity unit': EsNoun.m('mueble de lavabo'),
  'larder shelves': EsNoun.f('estantería de conservas'),
  // English "parcel bench". Not "tablero", the game's word for the grid
  // (ChatGPT + Gemini review, 2026-12-06; their "mesa" would hold the
  // workshop table's name, GEN-069). "tablero de envolver" until then;
  // "banco de paquetes" (a bench to sit on) until the open rows of
  // 2026-12-07 (Gemini + ChatGPT final; no "puesto" object in the workshop).
  'wrapping table': EsNoun.m('puesto de empaquetado'),
  'corner cafe counter': EsNoun.f('barra de esquina'),
  'chocolate fountain': EsNoun.f('fuente de cacao'),
  // 29 letters for a card title of about 22 (ChatGPT + Gemini review,
  // 2026-12-06; "repisa de tarros de caramelos" until then).
  'sweet jar shelf': EsNoun.f('repisa de caramelos'),
  'coffee sacks': EsNoun.mp('sacos de café'),
  // The cake one sees, not its stand (owner, 2026-12-08: "can't we use
  // simply cake/tort in every language?"; "soporte para tartas" until then).
  'cake stand': EsNoun.f('tarta'),
  'toy shelf': EsNoun.f('repisa de peluches'),
  'bread oven': EsNoun.m('horno de pan'),
  'bread rack': EsNoun.m('estante de pan'),
  'flower stall': EsNoun.m('puesto de ramos'),
  'spice sacks': EsNoun.mp('sacos de especias'),
  'safe': EsNoun.f('caja fuerte'),
  'ship wheel': EsNoun.m('timón'),
  'deckchair': EsNoun.f('hamaca'),
  'camp chair': EsNoun.f('butaca plegable'),
  // owner, 2026-12-06 (review walkthrough): 27 letters for a card title of
  // about 22; shares "Monturas" with the Tack Room of the stable, allowed as
  // Gym / gym mat. "soporte de sillas de montar" until then.
  'saddle rack': EsNoun.m('soporte de monturas'),
  // Owner's ruling of 2026-12-06 on the name review: a word a child knows,
  // not "aguamanil" (a ewer). Drawn as a basin standing free on its own
  // wooden stand, so "lavabo de pie"; plain "lavabo" would also lie
  // inside the vanity unit's "mueble de lavabo" in the same rooms (GEN-069).
  'washstand': EsNoun.m('lavabo de pie'),
  'serving trolley': EsNoun.m('carrito de servicio'),
  // The modern Engine (2026-12-04, problem 66): agent drafts (TODO 142).
  'control desk': EsNoun.m('pupitre de mando'),
  'driver seat': EsNoun.m('asiento del maquinista'),
  // The train station (GEN-100, 2026-12-12): agent drafts.
  'train nose': EsNoun.m('morro del tren'),
  'control console': EsNoun.f('consola de mando'),
  'diving board': EsNoun.m('trampolín'),
  'drum kit': EsNoun.f('batería'),
  'duck': EsNoun.m('pato'),
  'dune': EsNoun.f('duna'),
  'fallen tree': EsNoun.m('árbol caído'),
  'fence': EsNoun.f('valla'),
  // The decorated tree of the Christmas places (English: "Christmas tree").
  'fir tree': EsNoun.m('árbol de Navidad'),
  'fireplace': EsNoun.f('chimenea'),
  'flower bed': EsNoun.m('parterre'),
  'footbridge': EsNoun.m('puente'),
  // The plank bridge over a stream (GEN-094, 2026-12-11; agent draft).
  'plank bridge': EsNoun.f('pasarela'),
  // The objects placed on 2026-12-11 (owner, by multiple choice): agent
  // drafts. Not "del parque": the Playground is a "Parque infantil".
  'park bench': EsNoun.m('banco de listones'),
  'waterfall': EsNoun.f('cascada'),
  'bamboo': EsNoun.m('bambú'),
  'long desk': EsNoun.m('escritorio largo'),
  'fallen pillar': EsNoun.f('columna caída'),
  'fountain': EsNoun.f('fuente'),
  'hammock': EsNoun.f('hamaca'),
  'hay bale': EsNoun.f('paca de heno'),
  'hedge': EsNoun.m('seto'),
  'ice hole': EsNoun.m('agujero en el hielo'),
  'kiosk': EsNoun.m('quiosco'),
  'ladder': EsNoun.f('escalera'),
  'street lamp': EsNoun.f('farola'),
  'lantern': EsNoun.m('farol'),
  // The lamps indoors (TODO 328, night of 2026-12-10): agent drafts for the
  // native reader (TODO 142). Not "lámpara de mesa", which would hold the
  // "mesa" (GEN-069): a "lámpara de lectura", as English "reading lamp".
  'floor lamp': EsNoun.f('lámpara de pie'),
  'reading lamp': EsNoun.f('lámpara de lectura'),
  'candle': EsNoun.f('vela'),
  'lifeboat': EsNoun.m('bote salvavidas'),
  // The Ship's deck things (2026-12-04): agent draft (TODO 142); "el ancla".
  'deck hatch': EsNoun.f('escotilla'),
  'anchor winch': EsNoun.fa('ancla'),
  'locker': EsNoun.f('taquilla'),
  'log': EsNoun.m('tronco'),
  'log pile': EsNoun.m('montón de leña'),
  'long bench': EsNoun.m('banco largo'),
  'long rug': EsNoun.f('alfombra larga'),
  'long sofa': EsNoun.m('sofá largo'),
  'long table': EsNoun.f('mesa larga'),
  'mannequin': EsNoun.m('maniquí'),
  // A thick gym mat, English "gym mat" since 2026-12-06 (owner); an
  // "esterilla" is a thin roll-up mat.
  'mat': EsNoun.f('colchoneta'),
  'paint pot': EsNoun.m('bote de pintura'),
  'palm': EsNoun.f('palmera'),
  'phone box': EsNoun.f('cabina telefónica'),
  'piano': EsNoun.m('piano'),
  'picnic blanket': EsNoun.f('manta de pícnic'),
  'pig': EsNoun.m('cerdo'),
  'pillar': EsNoun.m('pilar'),
  'pine tree': EsNoun.m('pino'),
  // "planta en maceta" since 2026-12-03 (owner, problem 49: the fir tree
  // is a plant too; the same in every language).
  'plant': EsNoun.f('planta en maceta'),
  'pool table': EsNoun.f('mesa de billar'),
  'postbox': EsNoun.m('buzón'),
  'printer': EsNoun.f('impresora'),
  'raft': EsNoun.f('balsa'),
  // One clump of them is one object; Spanish says it in the plural too.
  'reeds': EsNoun.mp('juncos'),
  'rickshaw': EsNoun.m('rickshaw'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small rock': EsNoun.f('roca pequeña'),
  'flower bush': EsNoun.m('arbusto de flores'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'round rug': EsNoun.f('alfombra redonda'),
  'sack': EsNoun.m('saco'),
  'screen': EsNoun.f('pantalla'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'train seat': EsNoun.m('asiento de tren'),
  'seesaw': EsNoun.m('balancín'),
  'server': EsNoun.m('servidor'),
  'shelf': EsNoun.m('estante'),
  'skeleton': EsNoun.m('esqueleto'),
  'sledge': EsNoun.m('trineo pequeño'),
  // AI cross-review 2026-12-12 (TODO 235): both models found the old name alike
  // ("trineo" in "trineo pequeño" and "trineo de madera").
  'sleigh': EsNoun.m('trineo grande'),
  'slide': EsNoun.m('tobogán'),
  'snow pile': EsNoun.m('montón de nieve'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'two-seat sofa': EsNoun.m('sofá de dos plazas'),
  'speaker': EsNoun.m('altavoz'),
  'stall': EsNoun.m('puesto'),
  'statue': EsNoun.f('estatua'),
  'stool': EsNoun.m('taburete'),
  'stove': EsNoun.f('estufa'),
  'suitcase': EsNoun.f('maleta'),
  'sunbed': EsNoun.f('tumbona'),
  'surfboard': EsNoun.f('tabla de surf'),
  'swim ring': EsNoun.m('flotador'),
  'swing': EsNoun.m('columpio'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small table': EsNoun.f('mesa pequeña'),
  'tent': EsNoun.f('tienda de campaña'),
  'towel': EsNoun.f('toalla'),
  'tractor': EsNoun.m('tractor'),
  'tree': EsNoun.m('árbol'),
  'trophy': EsNoun.m('trofeo'),
  'trough': EsNoun.m('abrevadero'),
  'trunk': EsNoun.m('baúl'),
  'umbrella': EsNoun.f('sombrilla'),
  'vase': EsNoun.m('jarrón'),
  'volleyball net': EsNoun.f('red de voleibol'),
  'wagon': EsNoun.f('carreta'),
  'wardrobe': EsNoun.m('armario'),
  'washer': EsNoun.f('lavadora'),
  'well': EsNoun.m('pozo'),
  'workbench': EsNoun.m('banco de trabajo'),
  // 2026-12-02, the new places' objects (draft, TODO 142).
  'barrier': EsNoun.f('barrera'),
  'basket': EsNoun.f('cesta'),
  // The clock on a post, English "street clock" (owner's ruling of
  // 2026-12-06 on the name review; "reloj", also a watch, until then).
  'clock': EsNoun.m('reloj público'),
  'planter': EsNoun.f('jardinera'),
  'ski lift': EsNoun.m('telesilla'),
  // The lift of concept C (GEN-103, 2026-12-13; agent draft, TODO 142).
  'pylon': EsNoun.f('torre del telesilla'),
  'ski chair': EsNoun.f('silla del telesilla'),
  'ski rack': EsNoun.m('soporte de esquís'),
  'steps': EsNoun.mp('escalones'),
};

/// Short names since 2026-12-04 (the Spanish review; owner: "Only where it
/// overflows"): a name the tab cut at 360 dp took the reviewer's short
/// word, unique on its board ("Salón", "1.ª clase", "Orilla"); "Recreo"
/// (a school break), "Alquiler" (a service), "Sala de envolver" and
/// "Muelle de carga" were changed for their meaning ("Juegos", "Caseta",
/// "Envoltorios", "Zona de carga"). A short name that is a section rather
/// than a room takes no article: "en Carga".
///
/// Since 2026-12-07 a tab is the room's whole name, never the word of what
/// it holds or what is done there (owner, problem 123: "Let's use 'camera
/// de somn' because it makes more sense than 'somn'", for every language):
/// "Sala de siesta", "Sala de juegos", "Rincón de lectura", "Sala de
/// dinosaurios", "Sala de villancicos", "Sala de descanso", "Sala de
/// envoltorios", "Sala de correo", "Sala de monturas", "Parque infantil"
/// (were "Siesta", "Juegos", "Lectura", "Dinosaurios", "Villancicos",
/// "Descanso", "Envoltorios", "Correo", "Monturas", "Juegos"). The
/// Loading Bay keeps "Carga": the owner's own ruling of 2026-12-06, and
/// "zona" is the game's word for an area.
/// Areas (`NameKind.area`): the label on the tab, with a capital. Every
/// area takes "en" in Spanish ("en la Cocina", "en la Cubierta", "en el
/// Camino"); what differs is the article.
///
/// A key that is two things in two places has an entry per place, keyed
/// "place|key" (`WordingBase.placed`, 2026-12-01): a "Cabin" is a
/// "Cabaña" in the forest and a "Camarote" on the ship; a "Hall" is the
/// "Pasillo" of a home, the "Salón de actos" of a school and the
/// "Vestíbulo" of a museum. The entry without a place is the general one.
const Map<String, EsNoun> esAreas = <String, EsNoun>{
  'Attic': EsNoun.m('Desván'),
  'Avenue': EsNoun.f('Avenida'),
  'Backstage': EsNoun.mp('Camerinos'),
  'Bakery': EsNoun.f('Panadería'),
  'Bank': EsNoun.f('Sucursal'),
  'Bar': EsNoun.m('Bar'),
  'Barn': EsNoun.m('Granero'),
  'Base Camp': EsNoun.m('Campamento base'),
  'Bathroom': EsNoun.m('Baño'),
  'Bedroom': EsNoun.m('Dormitorio'),
  'Bistro': EsNoun.m('Bistró'),
  'Boat House': EsNoun.m('Cobertizo'),
  'Bookshop': EsNoun.f('Librería'),
  'Boulevard': EsNoun.m('Bulevar'),
  'Bow': EsNoun.f('Proa'),
  'Break Room': EsNoun.f('Sala de descanso'),
  'Bridge': EsNoun.m('Puente'),
  'Bus Stop': EsNoun.f('Parada'),
  'Cabin': EsNoun.f('Cabaña'),
  'ship|Cabin': EsNoun.m('Camarote'),
  'Cafe': EsNoun.m('Café'),
  'Campsite': EsNoun.f('Acampada'),
  'Canal': EsNoun.m('Canal'),
  'Canal Side': EsNoun.f('Orilla'),
  'Canteen': EsNoun.m('Comedor'),
  'Car Park': EsNoun.m('Parking'),
  'Caravan Camp': EsNoun.m('Campamento'),
  'Carpet Shop': EsNoun.f('Tienda de alfombras'),
  'Cave': EsNoun.f('Cueva'),
  'Basement': EsNoun.m('Sótano'),
  'Wine Cellar': EsNoun.f('Bodega'),
  'Cells': EsNoun.fp('Celdas'),
  'Chalet': EsNoun.m('Chalet'),
  'Chapel': EsNoun.f('Capilla'),
  'Chill-Out Tent': EsNoun.f('Carpa de relax'),
  'Chocolate Shop': EsNoun.f('Chocolatería'),
  'Christmas Market': EsNoun.m('Mercadillo'),
  'Classroom': EsNoun.fa('Aula'),
  'Clearing': EsNoun.m('Claro'),
  'Clock Square': EsNoun.f('Plaza'),
  'Coffee House': EsNoun.f('Cafetería'),
  'Commentary Box': EsNoun.f('Cabina'),
  'Courtyard': EsNoun.m('Patio'),
  'Crowd Field': EsNoun.f('Explanada'),
  'Deck': EsNoun.f('Cubierta'),
  'Department Store': EsNoun.m('Gran almacén'),
  'Detectives': EsNoun.bare('Detectives', plural: true),
  'Dining Car': EsNoun.m('Restaurante'),
  'Dino Room': EsNoun.f('Sala de dinosaurios'),
  // Problem 80 (2026-12-04): no area shares a word with an object of its
  // place (agent draft, TODO 142).
  'Dunes': EsNoun.fp('Lomas'),
  'Engine': EsNoun.f('Locomotora'),
  'Entrance': EsNoun.f('Entrada'),
  'Evidence Room': EsNoun.f('Sala de pruebas'),
  'Field': EsNoun.m('Campo'),
  'Fir Forest': EsNoun.m('Abetal'),
  // Not "Fogata", the fire itself: "en la Fogata" read as standing in the
  // fire (owner, 2026-12-12, the gameplay audit C-26).
  'Fire Ring': EsNoun.m('Círculo del fuego'),
  'First Class': EsNoun.bare('1.ª clase', fem: true),
  'Fishing Hut': EsNoun.f('Caseta'),
  'Flat 1': EsNoun.m('Piso 1'),
  'Flat 2': EsNoun.m('Piso 2'),
  // The market's cobbled paths, English "Flower Paths" since 2026-12-06
  // (owner); "Flores" (flowers, the review's short tab of 2026-12-04)
  // until then. The name review's word.
  'Flower Rows': EsNoun.mp('Senderos'),
  'Food Court': EsNoun.m('Merendero'),
  'Front Desk': EsNoun.f('Recepción'),
  'Frozen Pond': EsNoun.m('Estanque helado'),
  // The streams (GEN-094, 2026-12-11; agent drafts).
  'Stream': EsNoun.m('Arroyo'),
  'Frozen Stream': EsNoun.m('Arroyo helado'),
  'stable|Frozen Pond': EsNoun.m('Estanque'),
  'Gallery': EsNoun.f('Galería'),
  'Galley': EsNoun.f('Cocina'),
  'Garage': EsNoun.m('Garaje'),
  'Garden': EsNoun.m('Jardín'),
  'Ghat': EsNoun.m('Ghat'),
  'Gift Shop': EsNoun.f('Tienda'),
  'Green': EsNoun.m('Prado'),
  'Greenhouse': EsNoun.m('Invernadero'),
  'Gym': EsNoun.m('Gimnasio'),
  'Hall': EsNoun.m('Pasillo'),
  // The upstairs twin of the Hall (night of 2026-12-10, GEN-090); an agent
  // draft for the native readers (TODO 142).
  'Landing': EsNoun.m('Rellano'),
  'school|Hall': EsNoun.m('Salón'),
  // The same hall at Christmas (problem 108, 2026-12-05; was "Pasillo").
  'school_xmas|Hall': EsNoun.m('Salón'),
  'museum|Hall': EsNoun.m('Vestíbulo'),
  'Hay Loft': EsNoun.m('Pajar'),
  'High Dunes': EsNoun.fp('Dunas altas'),
  'High Street': EsNoun.f('Calle mayor'),
  'Hold': EsNoun.f('Bodega'),
  'House': EsNoun.f('Casa'),
  'Ice Rink': EsNoun.f('Pista'),
  'Inn': EsNoun.f('Posada'),
  'Interview Room': EsNoun.bare('Interrogatorios', plural: true),
  'Pine Point': EsNoun.f('Punta de los pinos'),
  'Jetty': EsNoun.m('Embarcadero'),
  'Kiosk Corner': EsNoun.f('Acera'),
  'Kitchen': EsNoun.f('Cocina'),
  'Lake': EsNoun.m('Lago'),
  'Lamp Shop': EsNoun.f('Tienda de lámparas'),
  'Laundry': EsNoun.f('Lavandería'),
  'Lawn': EsNoun.m('Césped'),
  'Library': EsNoun.f('Biblioteca'),
  'Living Room': EsNoun.m('Salón'),
  // owner, 2026-12-06 (review walkthrough): "zona" is the game's one word
  // for an area, so no name holds it; no article ("en Carga"), as
  // "Envoltorios" and "Descanso" in the same workshop. "Zona de carga"
  // until then.
  // "en el Muelle de carga" (owner, 2026-12-12, the gameplay audit C-25:
  // "en Carga" is no place noun; "Carga" from 2026-12-06 until then).
  'Loading Bay': EsNoun.m('Muelle de carga'),
  'Lobby': EsNoun.m('Vestíbulo'),
  'Lounge': EsNoun.f('Sala de estar'),
  'Luggage Car': EsNoun.m('Furgón'),
  'Mail Room': EsNoun.f('Sala de correo'),
  'Main Road': EsNoun.f('Calle principal'),
  'Main Stage': EsNoun.m('Gran escenario'),
  'Market': EsNoun.m('Mercado'),
  'Meeting Room': EsNoun.f('Sala de reuniones'),
  'Old Gate': EsNoun.m('Portón viejo'),
  // The frozen lake's open ice (owner, 2026-12-06: "Ice everywhere";
  // "Lago" until then).
  'Open Ice': EsNoun.m('Hielo'),
  // Not the place's own name "Oficina" (owner's ruling of 2026-12-06 on
  // the name review; a place in no pack yet).
  'Open Office': EsNoun.f('Sala de trabajo'),
  // An orchard, not a vegetable "huerto" (owner's ruling of 2026-12-06 on
  // the name review). Only apple trees are drawn there, but "Manzanal"
  // reads as the apple tree "manzano" that stands in it (problem 80), so
  // the review's other word.
  'Orchard': EsNoun.m('Huerto frutal'),
  'Paddock': EsNoun.m('Cercado'),
  'Paint Room': EsNoun.f('Sala de arte'),
  'Palm Grove': EsNoun.m('Palmeral'),
  'Pantry': EsNoun.f('Despensa'),
  'Park': EsNoun.m('Parque'),
  'Parlour': EsNoun.m('Salón'),
  'Path': EsNoun.m('Camino'),
  'Pier': EsNoun.m('Muelle'),
  'Pine Wood': EsNoun.m('Bosque'),
  // The trains' outside (night of 2026-12-10, GEN-092); agent drafts for
  // the native readers (TODO 142).
  'Platform': EsNoun.m('Andén'),
  'Meadow': EsNoun.m('Prado'),
  'Pines': EsNoun.f('Espesura'),
  'Playground': EsNoun.m('Parque infantil'),
  'Plaza': EsNoun.f('Plaza'),
  'Pond': EsNoun.m('Estanque'),
  'Pool': EsNoun.f('Piscina'),
  'Porch': EsNoun.m('Porche'),
  'Post Office': EsNoun.bare('Correos'),
  'Potting Shed': EsNoun.m('Cobertizo'),
  'Practice Room': EsNoun.f('Sala de entreno'),
  'Print Room': EsNoun.f('Sala de copias'),
  'Pub': EsNoun.m('Pub'),
  'Reception': EsNoun.f('Recepción'),
  'Rental Hut': EsNoun.f('Caseta'),
  'Restaurant': EsNoun.m('Restaurante'),
  'River': EsNoun.m('Río'),
  'Riverbank': EsNoun.f('Orilla'),
  'Road': EsNoun.f('Carretera'),
  'Rocks': EsNoun.f('Costa'),
  'Roof Terrace': EsNoun.f('Azotea'),
  'Rooftop Garden': EsNoun.f('Azotea'),
  'Rose Garden': EsNoun.m('Jardín'),
  'Ruins': EsNoun.fp('Ruinas'),
  // "Playa" since 2026-12-03 (owner, 2026-12-03, D2; tutorial audit:
  // "Arena" reads as a stadium).
  'Sand': EsNoun.m('Arenal'),
  'Sea': EsNoun.m('Mar'),
  'Second Class': EsNoun.bare('2.ª clase', fem: true),
  // The train station (GEN-100, 2026-12-12): agent drafts.
  '1st Class': EsNoun.bare('1.ª clase', fem: true),
  '2nd Class': EsNoun.bare('2.ª clase', fem: true),
  'Buffet': EsNoun.m('Vagón restaurante'),
  'Baggage Van': EsNoun.m('Furgón de equipajes'),
  'Ticket Hall': EsNoun.m('Vestíbulo de billetes'),
  'Waiting Room': EsNoun.f('Sala de espera'),
  'Station Cafe': EsNoun.f('Cafetería'),
  'Parcels': EsNoun.f('Paquetería'),
  'Cloakroom': EsNoun.f('Consigna'),
  'Platform 1': EsNoun.m('Andén 1'),
  'Platform 2': EsNoun.m('Andén 2'),
  'Platform 3': EsNoun.m('Andén 3'),
  'Forecourt': EsNoun.f('Explanada'),
  'Server Room': EsNoun.f('Sala de servidores'),
  'Shed': EsNoun.m('Cobertizo'),
  'Shop': EsNoun.f('Tienda'),
  'Shore': EsNoun.f('Orilla'),
  'Skating Rink': EsNoun.f('Pista de patinaje'),
  'Sleeper': EsNoun.m('Coche cama'),
  'Sleigh Shed': EsNoun.m('Cobertizo'),
  // The ski resort's groomed run (GEN-103, 2026-12-13), the Slope's word
  // until then.
  'Piste': EsNoun.f('Pista'),
  'Snack Bar': EsNoun.f('Cantina'),
  'Snowy Lane': EsNoun.f('Calle nevada'),
  'Snowy Park': EsNoun.m('Parque'),
  // "Patio", the plain name as the English tab "Yard" (open rows of
  // 2026-12-07); undone that day because it changed Christmas titles
  // (GEN-033), applied with the packs made again (owner, 2026-12-08:
  // "Apply all, remake packs"). "Patio nevado" until then.
  'Snowy Yard': EsNoun.m('Patio'),
  'Spice Lane': EsNoun.f('Calle de especias'),
  'Spring': EsNoun.m('Manantial'),
  'Square': EsNoun.f('Plaza'),
  'Stage': EsNoun.m('Escenario'),
  'Stairwell': EsNoun.m('Rellano'),
  'Stalls': EsNoun.fp('Cuadras'),
  'Stands': EsNoun.fp('Gradas'),
  'Station': EsNoun.f('Estación'),
  'Station Hall': EsNoun.f('Estación'),
  'Store Room': EsNoun.m('Almacén'),
  'Street': EsNoun.f('Calle'),
  'Study': EsNoun.m('Despacho'),
  'Suite': EsNoun.f('Suite'),
  'Summit': EsNoun.f('Cima'),
  'Sun Terrace': EsNoun.f('Terraza al sol'),
  'Sweet Shop': EsNoun.f('Dulcería'),
  'Tack Room': EsNoun.f('Sala de monturas'),
  'Tailor': EsNoun.f('Sastrería'),
  'Tea Garden': EsNoun.m('Jardín de té'),
  'Tea House': EsNoun.f('Casa de té'),
  'Tea Room': EsNoun.m('Salón de té'),
  'Tea Stall': EsNoun.m('Puesto de té'),
  'Temple': EsNoun.m('Templo'),
  'Temple Steps': EsNoun.f('Escalinata'),
  // "Campamento", the place and not the activity "Acampada" (open rows of
  // 2026-12-07). Undone that day because it is also the Caravan Camp's
  // name and the camp's own, so a Detective title read twice in Spanish
  // (GEN-033); applied with the packs made again (owner, 2026-12-08:
  // "Apply all, remake packs").
  'Tents': EsNoun.m('Campamento'),
  'Terrace': EsNoun.f('Terraza'),
  'Thicket': EsNoun.m('Matorral'),
  'Ticket Gate': EsNoun.f('Entrada'),
  'Town Hall': EsNoun.m('Ayuntamiento'),
  'Toy Bench': EsNoun.f('Fábrica'),
  'Toy Shop': EsNoun.f('Juguetería'),
  'Trading Tent': EsNoun.f('Carpa'),
  'Tram Stop': EsNoun.f('Parada'),
  'Tree House': EsNoun.f('Casa del árbol'),
  'Tube Station': EsNoun.m('Metro'),
  'Tulip Beds': EsNoun.m('Jardín de tulipanes'), // GEN-076, 2026-12-05
  'Warming Hut': EsNoun.m('Refugio'),
  'Waterfall': EsNoun.f('Cascada'),
  'Well Yard': EsNoun.m('Patio del pozo'),
  'Woods': EsNoun.m('Bosque'),
  'Wrapping Room': EsNoun.f('Sala de envoltorios'),
  'Yard': EsNoun.m('Patio'),
  // 2026-12-02, the rooms of the new places (draft, TODO 142).
  'Alley': EsNoun.m('Callejón'),
  'Back Yard': EsNoun.m('Patio'),
  'Cafe Room': EsNoun.m('Café'),
  'Carol Hall': EsNoun.f('Sala de villancicos'),
  // The Fire Escape until problem 108 (owner, 2026-12-05: "Balcony everywhere").
  'Balcony': EsNoun.m('Balcón'),
  'Pine Forest': EsNoun.m('Bosque'),
  'Reading Nook': EsNoun.m('Rincón de lectura'),
  'Nap Room': EsNoun.f('Sala de siesta'),
  'Play Room': EsNoun.f('Sala de juegos'),
  'Roofs': EsNoun.mp('Tejados'),
  'Sledge Hill': EsNoun.f('Cuesta'),
  // "Jardín", the plain name as the English tab "Garden" (open rows of
  // 2026-12-07); undone that day because it changed Christmas titles
  // (GEN-033), applied with the packs made again (owner, 2026-12-08:
  // "Apply all, remake packs"). "Jardín nevado" until then.
  'Snowy Garden': EsNoun.m('Jardín'),
  'Snowy Lawn': EsNoun.m('Césped'),
  'Snowy Path': EsNoun.m('Sendero'),
};

/// Grids (`NameKind.grid`): the label above a grid when a case has two.
/// In a sentence it follows "tablero": "en el tablero **Planta alta**".
/// "Ground Floor" and "First Floor" are the British ones: "Planta baja"
/// and "Primera planta".
const Map<String, String> esGrids = <String, String>{
  'Downstairs': 'Planta baja',
  'Upstairs': 'Planta alta',
  'North Beach': 'Playa norte',
  'South Beach': 'Playa sur',
  // ChatGPT + Gemini (second opinion), 2026-12-06: "del" keeps "este" from
  // reading as "this". "Bosque este", "Bosque oeste" until then.
  'East Woods': 'Bosque del este',
  'West Woods': 'Bosque del oeste',
  'Old Town': 'Ciudad vieja',
  'New Town': 'Ciudad nueva',
  'Farmyard': 'Corral',
  'Fields': 'Campos',
  'Ground Floor': 'Planta baja',
  'First Floor': 'Primera planta',
  'Front Cars': 'Vagones delanteros',
  'Rear Cars': 'Vagones traseros',
  'Upper Deck': 'Cubierta superior',
  'Lower Deck': 'Cubierta inferior',
  'Lakeside': 'Orilla del lago',
  'Hillside': 'Ladera',
  'North Park': 'Parque norte',
  'South Park': 'Parque sur',
  'Toy Floor': 'Planta de juguetes',
  // Packing, not shipping (ChatGPT review + agent, 2026-12-06; "Planta de
  // envíos" until then).
  'Packing Floor': 'Planta de embalaje',
  'Stalls': 'Cuadras',
  'Paddock': 'Cercado',
  'Upper Village': 'Pueblo alto',
  'Lower Village': 'Pueblo bajo',
  'Arena Floor': 'Pista central',
  'Upper Level': 'Nivel superior',
  'Lower Floors': 'Plantas bajas',
  'Upper Floors': 'Plantas altas',
  'Left Bank': 'Orilla izquierda',
  'Right Bank': 'Orilla derecha',
  'Old Market': 'Mercado viejo',
  'New Market': 'Mercado nuevo',
  'Main Field': 'Campo principal',
  'Far Field': 'Campo lejano',
  'East Oasis': 'Oasis este',
  'West Oasis': 'Oasis oeste',
  'North Bank': 'Orilla norte',
  'South Bank': 'Orilla sur',
  'Old Bazaar': 'Bazar viejo',
  'New Bazaar': 'Bazar nuevo',
  'North Side': 'Parte norte',
  'South Side': 'Parte sur',
  // The English "Old Town" in every language (owner, 2026-12-08: "make sure
  // all languages translate the same"); "Parte alta" until then.
  'Uptown': 'Casco antiguo',
  'Downtown': 'Centro',
  'Upper Slope': 'Pista alta',
  'Lower Slope': 'Pista baja',
  'North Shore': 'Orilla norte',
  'South Shore': 'Orilla sur',
  'Cabin': 'Cabaña',
  'Yard': 'Patio',
  'Street': 'Calle',
  'Roofs': 'Tejados',
};

/// Places (`NameKind.place`): the id of a setting, as the line under a
/// case in the list says it.
const Map<String, String> esPlaces = <String, String>{
  'home': 'Casa',
  'beach': 'Playa',
  'forest': 'Bosque',
  'city': 'Ciudad',
  'farm': 'Granja',
  'school': 'Escuela',
  'train': 'Tren',
  'ship': 'Barco',
  'camp': 'Campamento',
  'hotel': 'Hotel',
  'park': 'Parque',
  'museum': 'Museo',
  'cabin': 'Cabaña',
  'workshop': 'Taller',
  'stable': 'Establo',
  'village': 'Pueblo',
  'office': 'Oficina',
  'police': 'Comisaría',
  'arena': 'Estadio de e-sports',
  'flats': 'Bloque de pisos',
  // Owner, 2026-12-08: "rename everywhere 'Paris crossroads' to simply
  // 'Paris'" ("Cruce de París" until then).
  'paris': 'París',
  'flowers': 'Mercado floral',
  'festival': 'Festival de música',
  'desert': 'Oasis del desierto',
  'jungle': 'Selva',
  'cairo': 'Bazar de El Cairo',
  'india': 'Calle de la India',
  'london': 'Londres',
  'wintertown': 'Pueblo invernal',
  'wintercity': 'Ciudad invernal',
  'ski': 'Pista de esquí',
  'frozenlake': 'Lago helado',
  // 2026-12-02, the places of the three modes (draft, TODO 142).
  // "Tren de nieve" until the open rows of 2026-12-07 (all four).
  'snowtrain': 'Tren en la nieve',
  // The Vintage places (2026-12-11; agent draft, TODO 142).
  'train_vintage': 'Tren de vapor',
  'ship_vintage': 'Transatlántico',
  'hotel_vintage': 'Gran Hotel',
  'winterpark': 'Parque invernal',
  'school_xmas': 'Escuela navideña',
  'grandma': 'Casa de abuela',
  'home_cat': 'Casa',
  'farm_cat': 'Granja',
  'catcafe': 'Café de gatos',
  'rooftops': 'Tejados',
};

/// What somebody can wear (`NameKind.trait`). No article in Spanish:
/// "con sombrero", "sin gafas", "llevaban bufanda".
const Map<String, EsNoun> esTraits = <String, EsNoun>{
  'hat': EsNoun.m('sombrero'),
  'glasses': EsNoun.fp('gafas'),
  'scarf': EsNoun.f('bufanda'),
};

/// Door and window (`NameKind.opening`).
const Map<String, EsNoun> esOpenings = <String, EsNoun>{
  'door': EsNoun.f('puerta'),
  'window': EsNoun.f('ventana'),
};

/// What a case is about: its noun, the stem of what happened to it
/// ("perdid" + o/a) and what the one who shared its area did, as the
/// verb alone ("encontró"; the detective's "robad" and "se llevó" until
/// 2026-12-07, owner, problems 109 and 110).
class EsFind {
  const EsFind(this.noun, this.stem, this.did, {this.animal = false});
  final EsNoun noun;
  final String stem;
  final String did;

  /// A mouse or a kitten: "encontró **al** ratón".
  final bool animal;

  /// "perdida", "escondido".
  String get what => '$stem${noun.o}';

  /// "encontró la cartera", "encontró al ratón".
  String get didIt =>
      '$did ${animal ? '${noun.al} ${noun.word}' : noun.withEl}';
}

/// The finds of the everyday stories (`NameKind.find`): ten lost things
/// and ten finds of the cats (2026-12-02, GEN-059). DRAFT: the new nouns
/// of 2026-12-02 are an agent's, no native speaker has read them (TODO
/// 142).
const Map<String, EsFind> esFinds = <String, EsFind>{
  'ruby': EsFind(EsNoun.m('rubí'), 'perdid', 'encontró'),
  'wallet': EsFind(EsNoun.f('cartera'), 'perdid', 'encontró'),
  'necklace': EsFind(EsNoun.m('collar'), 'perdid', 'encontró'),
  'crown': EsFind(EsNoun.f('corona'), 'perdid', 'encontró'),
  'pocket_watch': EsFind(EsNoun.m('reloj de bolsillo'), 'perdid', 'encontró'),
  'painting': EsFind(EsNoun.m('cuadro'), 'perdid', 'encontró'),
  'gold_coin': EsFind(EsNoun.f('moneda de oro'), 'perdid', 'encontró'),
  'diamond_ring': EsFind(EsNoun.m('anillo de diamantes'), 'perdid', 'encontró'),
  'key': EsFind(EsNoun.f('llave'), 'perdid', 'encontró'),
  'piggy_bank': EsFind(EsNoun.f('hucha'), 'perdid', 'encontró'),
  'mouse': EsFind(EsNoun.m('ratón'), 'escondid', 'encontró', animal: true),
  'kitten': EsFind(EsNoun.m('gatito'), 'perdid', 'encontró', animal: true),
  'fish': EsFind(EsNoun.m('pescado'), 'escondid', 'encontró'),
  'wool': EsFind(EsNoun.m('ovillo de lana'), 'perdid', 'encontró'),
  'toy_bird': EsFind(EsNoun.m('pájaro de juguete'), 'escondid', 'encontró'),
  'collar_bell': EsFind(EsNoun.m('cascabel del collar'), 'perdid', 'encontró'),
  'feather_toy': EsFind(EsNoun.m('juguete de plumas'), 'escondid', 'encontró'),
  'treat_bag': EsFind(EsNoun.f('bolsa de premios'), 'escondid', 'encontró'),
  'sardine_tin': EsFind(EsNoun.f('lata de sardinas'), 'escondid', 'encontró'),
  'sock': EsFind(EsNoun.m('calcetín'), 'perdid', 'encontró'),
};

/// What is lost at Christmas (`NameKind.lost`).
const Map<String, EsFind> esLost = <String, EsFind>{
  'present': EsFind(EsNoun.m('regalo'), 'perdid', 'encontró'),
  'star': EsFind(EsNoun.f('estrella'), 'perdid', 'encontró'),
  'bell': EsFind(EsNoun.m('cascabel del trineo'), 'perdid', 'encontró'),
  'mitten': EsFind(EsNoun.f('manopla'), 'perdid', 'encontró'),
  'candy_cane': EsFind(EsNoun.m('bastón de caramelo'), 'perdid', 'encontró'),
  'snow_globe': EsFind(EsNoun.f('bola de nieve'), 'perdid', 'encontró'),
  'stocking': EsFind(EsNoun.m('calcetín navideño'), 'perdid', 'encontró'),
  // "corona navideña" since 2026-12-03 (tutorial audit, Spanish reader:
  // "la corona" alone reads as a crown).
  'wreath': EsFind(EsNoun.f('corona navideña'), 'perdid', 'encontró'),
  'toy_train': EsFind(EsNoun.m('tren de juguete'), 'perdid', 'encontró'),
  'toy_drum': EsFind(EsNoun.m('tambor de juguete'), 'perdid', 'encontró'),
};

/// The names, in Spanish, and the small pieces every sentence is made of.
mixin EsNames on WordingBase {
  /// The noun of object [key]; the key itself as a masculine noun when
  /// the table has none (a test finds a missing entry).
  EsNoun objectNoun(String key) => esObjects[key] ?? EsNoun.m(key);

  /// The noun of area [key] as it is said in [place] (a setting's id).
  EsNoun areaNoun(String key, [String? place]) =>
      placed(esAreas, key, place) ?? EsNoun.m(key);

  EsFind findWords(Find find) =>
      esLost[find.key] ??
      esFinds[find.key] ??
      EsFind(EsNoun.m(find.key), 'perdid', 'encontró');

  @override
  bool knows(NameKind kind, String key) => switch (kind) {
    NameKind.object => esObjects.containsKey(key),
    NameKind.area => esAreas.containsKey(key),
    NameKind.place => esPlaces.containsKey(key),
    NameKind.grid => esGrids.containsKey(key),
    NameKind.trait => esTraits.containsKey(key),
    NameKind.find => esFinds.containsKey(key),
    NameKind.lost => esLost.containsKey(key),
    NameKind.opening => esOpenings.containsKey(key),
  };

  @override
  String name(NameKind kind, String key, {String? place}) => switch (kind) {
    NameKind.object => esObjects[key]?.word ?? key,
    NameKind.area => placed(esAreas, key, place)?.word ?? key,
    NameKind.place => esPlaces[key] ?? key,
    NameKind.grid => esGrids[key] ?? key,
    NameKind.trait => esTraits[key]?.word ?? key,
    NameKind.find => esFinds[key]?.noun.word ?? key,
    NameKind.lost => esLost[key]?.noun.word ?? key,
    NameKind.opening => esOpenings[key]?.word ?? key,
  };

  @override
  Map<String, String> forms(NameKind kind, String key, {String? place}) {
    if (!knows(kind, key)) return <String, String>{'nombre': key};
    switch (kind) {
      case NameKind.object:
      case NameKind.opening:
        final n = kind == NameKind.object ? esObjects[key]! : esOpenings[key]!;
        return <String, String>{
          'un': n.withUn,
          'negado': n.plural
              ? '${n.withUn} (tras preposición); ${n.word} (tras verbo)'
              : '${n.ningun} ${n.word}',
          'el': n.withEl,
          'del': n.withDel,
        };
      case NameKind.area:
        final n = placed(esAreas, key, place)!;
        return <String, String>{
          'en': 'en ${n.withEl}',
          'el': n.withEl,
          'del': n.withDel,
        };
      case NameKind.grid:
        final g = esGrids[key]!;
        return <String, String>{
          'en': 'en el tablero $g',
          'del': 'del tablero $g',
        };
      case NameKind.trait:
        final n = esTraits[key]!;
        return <String, String>{
          'con': 'con ${n.word}',
          'sin': 'sin ${n.word}',
          'llevar': 'llevaban ${n.word}',
        };
      case NameKind.find:
      case NameKind.lost:
        final f = kind == NameKind.find ? esFinds[key]! : esLost[key]!;
        return <String, String>{
          'el': f.noun.withEl,
          'del': f.noun.withDel,
          'tarjeta': capital(f.noun.word),
          if (f.stem.isNotEmpty) ...<String, String>{
            'qué le pasó': '${f.noun.withEl} ${f.what}',
            'qué hizo quien estaba con él': f.didIt,
            'pronombre': 'colóca${f.noun.fem ? 'la' : 'lo'}',
          },
        };
      case NameKind.place:
        return <String, String>{'nombre': esPlaces[key]!};
    }
  }

  /// What is lost at Christmas goes by its own name in the list of
  /// people ("Star"). Santa and Mrs Claus are Papá Noel and Mamá Noel
  /// (owner, 2026-12-03, decisions.md); their disc letters stay S and M
  /// (the letter is the person's id). Nobody else's name changes.
  @override
  String personName(Person person) {
    if (person.name == 'Santa') return 'Papá Noel';
    if (person.name == 'Mrs Claus') return 'Mamá Noel';
    if (!person.isLost) return catSaid(person.name);
    final key = person.name.toLowerCase().replaceAll(' ', '_');
    final lost = esLost[key];
    return lost == null ? person.name : capital(lost.noun.word);
  }
}
