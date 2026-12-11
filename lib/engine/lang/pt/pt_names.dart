/// Portuguese: the names (Brazil; Portugal's differences are in
/// pt_names_pt.dart) and the small grammar every table needs: gender and
/// number, the articles, and the contractions of a preposition with an
/// article ("no", "da", "ao", "pelo").
///
/// A noun is a pair: the word and "m", "f", "mp" or "fp" (masculine,
/// feminine, and their plurals). Every area takes "em" with its article
/// ("na Cozinha", "no Convés", "nas Dunas"), so an area needs no
/// preposition of its own, only its gender and number.
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

import '../base.dart';
import '../words.dart';

/// A noun: the word, and "m", "f", "mp" or "fp".
typedef N = (String, String);

/// An adjective of a title: masculine, feminine, their plurals, and
/// whether it stands before the noun ("A última chave").
typedef Adj = (String, String, String, String, bool);

bool isFem(N n) => n.$2.startsWith('f');
bool isPlural(N n) => n.$2.endsWith('p');

/// "o", "a", "os", "as".
String artigo(N n) =>
    '${isFem(n) ? 'a' : 'o'}${isPlural(n) ? 's' : ''}';

/// "um", "uma".
String um(N n) => isFem(n) ? 'uma' : 'um';

/// "nenhum", "nenhuma".
String nenhum(N n) => isFem(n) ? 'nenhuma' : 'nenhum';

/// A preposition joined to an article: "de" + "a" is "da", "em" + "os" is
/// "nos", "a" + "a" is "à", "por" + "o" is "pelo"; "com" and "para" stay
/// apart ("com a"). With no article the preposition stands alone.
String contrair(String prep, String art) {
  if (art.isEmpty) return prep;
  if (prep.isEmpty) return art;
  switch (prep) {
    case 'de':
      return 'd$art';
    case 'em':
      return 'n$art';
    case 'por':
      return 'pel$art';
    case 'a':
      return switch (art) {
        'a' => 'à',
        'as' => 'às',
        _ => 'a$art',
      };
  }
  return '$prep $art';
}

Adj _o(String m, {bool antes = false}) {
  final stem = m.substring(0, m.length - 1);
  return (m, '${stem}a', '${stem}os', '${stem}as', antes);
}

/// The same for both genders, plural in "s": "alegre", "cintilante".
Adj _e(String s) => (s, s, '${s}s', '${s}s', false);

/// The same for both genders, with its plural: "especial", "especiais".
Adj _l(String s, String pl, {bool antes = false}) => (s, s, pl, pl, antes);

/// Never changes: "da meia-noite", "surpresa".
Adj _inv(String s) => (s, s, s, s, false);

/// "encantador", "encantadora".
Adj _or(String m) => (m, '${m}a', '${m}es', '${m}as', false);

// ---------------------------------------------------------------------
// Objects
// ---------------------------------------------------------------------

/// The plurals of the objects a rule line can name (the cats' furniture
/// and every object closed to a cat, the seats and vehicles of the
/// Christmas rules), said when a case has two or more of the kind (owner,
/// 2026-12-07, problem 127: "Should use plural if more than one"; agent
/// draft, TODO 142). A mass noun keeps its singular. Portugal's own names
/// have theirs in `ptPlurals` (pt_names_pt.dart).
const Map<String, N> brPlurals = <String, N>{
  'air mattress': ('colchões infláveis', 'mp'),
  'anchor winch': ('âncoras', 'fp'),
  'armchair': ('poltronas', 'fp'),
  'ball basket': ('carrinhos de bolas', 'mp'),
  'bank teller counter': ('postos do caixa', 'mp'),
  'bathtub': ('banheiras', 'fp'),
  'beach ball': ('bolas de praia', 'fp'),
  'beach grass': ('capim de duna', 'm'),
  'bed': ('camas', 'fp'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'garden bench': ('bancos de jardim', 'mp'),
  'bicycle': ('bicicletas', 'fp'),
  'bin': ('lixeiras', 'fp'),
  'blackboard': ('lousas', 'fp'),
  'boat': ('barcos', 'mp'),
  'bookcase': ('estantes altas', 'fp'),
  'bookshelf': ('estantes pequenas', 'fp'),
  'bread oven': ('fornos de pão', 'mp'),
  'bread rack': ('prateleiras de pães', 'fp'),
  'bunk berth': ('beliches', 'mp'),
  'bus': ('ônibus', 'mp'),
  'bush': ('arbustos de frutinhas', 'mp'),
  'canoe': ('canoas', 'fp'),
  'car': ('carros', 'mp'),
  'cardboard box': ('caixas de papelão', 'fp'),
  'cargo net': ('redes de carga', 'fp'),
  'cart': ('carrinhos', 'mp'),
  'chair': ('cadeiras', 'fp'),
  'chimney': ('chaminés', 'fp'),
  'clothes rack': ('araras de roupas', 'fp'),
  'corner bench': ('bancos de canto', 'mp'),
  'corner cafe counter': ('bares de canto', 'mp'),
  'corner counter': ('balcões de canto', 'mp'),
  'corner desk': ('escrivaninhas de canto', 'fp'),
  'corner sofa': ('sofás de canto', 'mp'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'sales counter': ('balcões de vendas', 'mp'),
  'cow': ('vacas', 'fp'),
  'crate': ('caixotes', 'mp'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'school desk': ('carteiras escolares', 'fp'),
  'driver seat': ('assentos do maquinista', 'mp'),
  'duck': ('patos', 'mp'),
  'flower bed': ('canteiros', 'mp'),
  'flower stall': ('bancas de flores', 'fp'),
  'food bowl': ('tigelas de comida', 'fp'),
  'fountain': ('chafarizes', 'mp'),
  'haystack': ('montes de feno', 'mp'),
  'hedge': ('cercas vivas', 'fp'),
  'kiosk': ('quiosques', 'mp'),
  'kitchen worktop': ('bancadas de cozinha', 'fp'),
  'ladder': ('escadas', 'fp'),
  'street lamp': ('postes de luz', 'mp'),
  // The lamps indoors (TODO 328, night of 2026-12-10): agent drafts.
  'floor lamp': ('luminárias de chão', 'fp'),
  'plank bridge': ('pinguelas', 'fp'),
  // The objects placed on 2026-12-11 (owner, by multiple choice): agent
  // drafts. Not "de praça" or "de jardim": rooms of the parks' plans.
  'park bench': ('bancos de ripas', 'mp'),
  'waterfall': ('cachoeiras', 'fp'),
  'bamboo': ('bambus', 'mp'),
  'long desk': ('escrivaninhas compridas', 'fp'),
  'fallen pillar': ('colunas caídas', 'fp'),
  'lifeboat': ('botes salva-vidas', 'mp'),
  'reading lamp': ('abajures', 'mp'),
  'candle': ('velas', 'fp'),
  'long bench': ('bancos compridos', 'mp'),
  'long sofa': ('sofás compridos', 'mp'),
  'long table': ('mesas compridas', 'fp'),
  'mat': ('colchonetes', 'mp'),
  'palm': ('palmeiras', 'fp'),
  'pastry case': ('expositores de doces', 'mp'),
  'pig': ('porcos', 'mp'),
  'plant': ('plantas em vaso', 'fp'),
  'planter': ('floreiras', 'fp'),
  'reeds': ('juncais', 'mp'),
  'rock pool': ('poças de maré', 'fp'),
  'rose bush': ('roseiras', 'fp'),
  'safe': ('cofres', 'mp'),
  'scratching post': ('arranhadores', 'mp'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'train seat': ('assentos de trem', 'mp'),
  'seat pair table': ('bancos com mesinha', 'mp'),
  'seesaw': ('gangorras', 'fp'),
  'service counter': ('guichês', 'mp'),
  'serving counter': ('balcões de servir', 'mp'),
  'shelf': ('prateleiras', 'fp'),
  'ship wheel': ('timões', 'mp'),
  'shop counter': ('caixas registradoras', 'fp'),
  'skylight': ('claraboias', 'fp'),
  'sledge': ('trenozinhos', 'mp'),
  'sleigh': ('trenós', 'mp'),
  'slide': ('escorregadores', 'mp'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'two-seat sofa': ('sofás de dois lugares', 'mp'),
  'stool': ('banquinhos', 'mp'),
  'swim ring': ('boias', 'fp'),
  'swing': ('balanços', 'mp'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small table': ('mesas pequenas', 'fp'),
  'toboggan': ('trenós de madeira', 'mp'),
  'tool bench': ('bancadas de ferramentas', 'fp'),
  'trough': ('cochos', 'mp'),
  'trunk': ('baús', 'mp'),
  'umbrella': ('guarda-sóis', 'mp'),
  'vanity unit': ('gabinetes de pia', 'mp'),
  'volleyball net': ('redes de vôlei', 'fp'),
  'wagon': ('carroças', 'fp'),
  'wardrobe': ('guarda-roupas', 'mp'),
  'washer': ('máquinas de lavar', 'fp'),
  'washing line': ('varais', 'mp'),
  // The kinds the Steam Train and the Grand Hotel bring to Cats mode
  // (2026-12-11; agent draft, TODO 142).
  'dining table': ('mesas de jantar', 'fp'),
  'trunk stack': ('pilhas de baús', 'fp'),
  'bar counter': ('balcões de bar', 'mp'),
  'pool table': ('mesas de sinuca', 'fp'),
  'serving trolley': ('carrinhos de chá', 'mp'),
  'coal heap': ('montes de carvão', 'mp'),
  'diving board': ('trampolins', 'mp'),
  'lane rope': ('cordas de raia', 'fp'),
  'reception desk': ('balcões de recepção', 'mp'),
};

const Map<String, N> brObjects = <String, N>{
  'chair': ('cadeira', 'f'),
  'bed': ('cama', 'f'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'round rug': ('tapete redondo', 'm'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small table': ('mesa pequena', 'f'),
  'shelf': ('prateleira', 'f'),
  // A potted plant since 2026-12-03 (owner, problem 49: the fir tree is a
  // plant too; the same in every language). Draft, TODO 142.
  'plant': ('planta em vaso', 'f'),
  'tree': ('árvore', 'f'),
  'car': ('carro', 'm'),
  'long table': ('mesa comprida', 'f'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'sales counter': ('balcão de vendas', 'm'),
  'corner counter': ('balcão de canto', 'm'),
  // No name inside another (owner, 2026-12-04, problems 73 and 77: small
  // bookshelf / wide bookcase, rose bush / berry bush; GEN-069). Agent draft.
  // "Tall" since 2026-12-07 (owner, problem 112: the bookcase is drawn
  // standing up, "Every language"); "wide" until then. Agent draft.
  'bookcase': ('estante alta', 'f'),
  'hedge': ('cerca viva', 'f'),
  'corner sofa': ('sofá de canto', 'm'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'two-seat sofa': ('sofá de dois lugares', 'm'),
  'long sofa': ('sofá comprido', 'm'),
  'long bench': ('banco comprido', 'm'),
  'fence': ('cerca', 'f'),
  'wardrobe': ('guarda-roupa', 'm'),
  'long rug': ('tapete comprido', 'm'),
  // A blanket, not a cloth or towel "toalha" (owner's ruling of 2026-12-06
  // on the name review; the towel of the same Beach is "toalha").
  'picnic blanket': ('manta de piquenique', 'f'),
  'log pile': ('pilha de lenha', 'f'),
  'ladder': ('escada', 'f'),
  'clothes rack': ('arara de roupas', 'f'),
  'piano': ('piano', 'm'),
  'bathtub': ('banheira', 'f'),
  'corner desk': ('escrivaninha de canto', 'f'),
  'corner bench': ('banco de canto', 'm'),
  'flower bed': ('canteiro', 'm'),
  'rose bush': ('roseira', 'f'),
  'apple tree': ('macieira', 'f'),
  'crate': ('caixote', 'm'),
  'bin': ('lixeira', 'f'),
  'paint pot': ('lata de tinta', 'f'),
  'towel': ('toalha', 'f'),
  'boat': ('barco', 'm'),
  'sunbed': ('espreguiçadeira', 'f'),
  'umbrella': ('guarda-sol', 'm'),
  'palm': ('palmeira', 'f'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'small rock': ('pedra pequena', 'f'),
  'canoe': ('canoa', 'f'),
  'raft': ('balsa', 'f'),
  'volleyball net': ('rede de vôlei', 'f'),
  'surfboard': ('prancha de surfe', 'f'),
  // Gemini + ChatGPT (second opinion), 2026-12-06: Brazil's everyday word.
  // Portugal keeps "colchão de ar" (pt_names_pt.dart).
  'air mattress': ('colchão inflável', 'm'),
  'beach ball': ('bola de praia', 'f'),
  'swim ring': ('boia', 'f'),
  'big rock': ('rochedo', 'm'),
  'dune': ('duna', 'f'),
  // owner, 2026-12-06 (review walkthrough): "bagas" is Portugal's (TODO
  // 258 (b)); Portugal keeps "arbusto de bagas" (pt_names_pt.dart).
  'bush': ('arbusto de frutinhas', 'm'),
  'log': ('tronco', 'm'),
  'footbridge': ('ponte', 'f'),
  // The plank bridge over a stream (GEN-094, 2026-12-11; agent draft).
  'plank bridge': ('pinguela', 'f'),
  // The objects placed on 2026-12-11 (owner, by multiple choice): agent
  // drafts. Not "de praça" or "de jardim": rooms of the parks' plans.
  'park bench': ('banco de ripas', 'm'),
  'waterfall': ('cachoeira', 'f'),
  'bamboo': ('bambu', 'm'),
  'long desk': ('escrivaninha comprida', 'f'),
  'fallen pillar': ('coluna caída', 'f'),
  'fallen tree': ('árvore caída', 'f'),
  // One clump of reeds is one object: a singular noun.
  'reeds': ('juncal', 'm'),
  'pine tree': ('pinheiro', 'm'),
  'duck': ('pato', 'm'),
  'campfire': ('fogueira', 'f'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'garden bench': ('banco de jardim', 'm'),
  // A street lamp, English "street lamp" (owner's ruling of 2026-12-06 on
  // the name review); a "luminária" is a light indoors.
  'street lamp': ('poste de luz', 'm'),
  'display case': ('vitrine', 'f'),
  'service counter': ('guichê', 'm'),
  'bookshelf': ('estante pequena', 'f'),
  'kitchen worktop': ('bancada de cozinha', 'f'),
  // The new kinds of the evening of 2026-12-02: agent drafts (TODO 183).
  'cargo pallet': ('palete de carga', 'm'),
  'cargo net': ('rede de carga', 'f'),
  'haystack': ('monte de feno', 'm'),
  'work table': ('mesa de trabalho', 'f'),
  'rock pool': ('poça de maré', 'f'),
  'beach grass': ('capim de duna', 'm'),
  'lane rope': ('corda de raia', 'f'),
  'ball basket': ('carrinho de bolas', 'm'),
  // The kinds drawn on the night of 2026-12-02, in the packs since
  // 2026-12-03: agent drafts (TODO 142, 183).
  'tool bench': ('bancada de ferramentas', 'f'),
  'drying rack': ('estante de brinquedos', 'f'),
  // ChatGPT + Gemini (second opinion), 2026-12-06: "banco de neve" was a
  // calque.
  'snow bank': ('barranco de neve', 'm'),
  'food bowl': ('tigela de comida', 'f'),
  'cat bed': ('caminha de gato', 'f'),
  'scratching post': ('arranhador', 'm'),
  'cardboard box': ('caixa de papelão', 'f'),
  'cat tunnel': ('túnel para gatos', 'm'),
  'chimney': ('chaminé', 'f'),
  'skylight': ('claraboia', 'f'),
  // Drawn in every way they lie on 2026-12-03 (docs/Art.md 12.27), in
  // the packs since: agent drafts (TODO 142).
  'ice sculpture': ('escultura de gelo', 'f'),
  'coal heap': ('monte de carvão', 'm'),
  'stalagmites': ('estalagmites', 'fp'),
  // ChatGPT + Gemini (second opinion), 2026-12-06: the climbing furniture,
  // not a real tree.
  'cat tree': ('torre para gatos', 'f'),
  'window seat': ('banco de janela', 'm'),
  'washing line': ('varal', 'm'),
  // The kinds DATA put in the packs on the evening of 2026-12-03 (the
  // train's own objects, problems 52 and 60, and three more): agent
  // drafts (TODO 142).
  // A bunk bed (owner's ruling of 2026-12-06 on the name review; "leito"
  // until then, which made the Sleeper a "Dormitório").
  'bunk berth': ('beliche', 'm'),
  'seat pair table': ('banco com mesinha', 'm'),
  // Problem 80 (2026-12-04): the Luggage Car is the "Bagageiro".
  'luggage rack': ('suporte de malas', 'm'),
  'dining table': ('mesa de jantar', 'f'),
  'reception desk': ('balcão de recepção', 'm'),
  'feed bin': ('caixa de ração', 'f'),
  // A wooden toboggan; in Brazil a "tobogã" is first a slide, and the
  // Winter Park has the slide too (owner's ruling of 2026-12-06 on the
  // name review). It holds the sleigh's "trenó": the pair waits with the
  // other alike pairs of GEN-069.
  'toboggan': ('trenó de madeira', 'm'),
  // The train's second four, in the packs since 2026-12-04 (input/new19):
  // agent drafts (TODO 142); the same in Portugal.
  'trunk stack': ('pilha de baús', 'f'),
  'mail sacks': ('sacos de correio', 'mp'),
  'bar counter': ('balcão de bar', 'm'),
  // The objects of input/new26 (owner's room audit, "Approve all",
  // 2026-12-05): agent drafts (TODO 142).
  'shop counter': ('caixa registradora', 'f'),
  'praline counter': ('balcão de bombons', 'm'),
  'coffee bar': ('balcão de expresso', 'm'),
  'toy counter': ('balcão de pelúcias', 'm'),
  'pastry case': ('expositor de doces', 'm'),
  'serving counter': ('balcão de servir', 'm'),
  'bank teller counter': ('posto do caixa', 'm'),
  'vanity unit': ('gabinete de pia', 'm'),
  'larder shelves': ('estante de conservas', 'f'),
  'wrapping table': ('estação de pacotes', 'f'),
  'corner cafe counter': ('bar de canto', 'm'),
  'chocolate fountain': ('fonte de cacau', 'f'),
  // ChatGPT + Gemini review, 2026-12-06 (25 letters for a card of about 22).
  'sweet jar shelf': ('estante de doces', 'f'),
  'coffee sacks': ('sacas de café', 'fp'),
  // The cake one sees, not its stand (owner, 2026-12-08: "can't we use
  // simply cake/tort in every language?"; "boleira" until then).
  'cake stand': ('bolo', 'm'),
  'toy shelf': ('estante de pelúcias', 'f'),
  'bread oven': ('forno de pão', 'm'),
  'bread rack': ('prateleira de pães', 'f'),
  'flower stall': ('banca de flores', 'f'),
  'spice sacks': ('sacas de especiarias', 'fp'),
  'safe': ('cofre', 'm'),
  // The wheel one steers by, as drawn; "leme" is the rudder under the
  // water (ChatGPT review, 2026-12-07).
  'ship wheel': ('timão', 'm'),
  'deckchair': ('poltrona de praia', 'f'),
  'camp chair': ('poltrona dobrável', 'f'),
  'saddle rack': ('suporte de arreios', 'm'),
  'washstand': ('lavatório', 'm'),
  'serving trolley': ('carrinho de chá', 'm'),
  // The modern Engine (2026-12-04, problem 66): agent drafts (TODO 142);
  // Portugal says "consola" (pt_names_pt.dart).
  'control desk': ('painel de comando', 'm'),
  'driver seat': ('assento do maquinista', 'm'),
  'control console': ('console de comando', 'm'),
  'bus': ('ônibus', 'm'),
  'hay bale': ('fardo de feno', 'm'),
  'tractor': ('trator', 'm'),
  'cow': ('vaca', 'f'),
  'pig': ('porco', 'm'),
  'trough': ('cocho', 'm'),
  'wagon': ('carroça', 'f'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'school desk': ('carteira escolar', 'f'),
  // A thick gym mat is drawn: "colchonete", not a straw "esteira" (in
  // Brazil also a treadmill; problem 108, 2026-12-05).
  'mat': ('colchonete', 'm'),
  'blackboard': ('lousa', 'f'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'train seat': ('assento de trem', 'm'),
  'trunk': ('baú', 'm'),
  'suitcase': ('mala', 'f'),
  'stove': ('fogão', 'm'),
  'barrel': ('barril', 'm'),
  'lifeboat': ('bote salva-vidas', 'm'),
  // The Ship's deck things (2026-12-04): agent draft (TODO 142).
  'rope coil': ('corda', 'f'),
  'anchor winch': ('âncora', 'f'),
  'tent': ('barraca', 'f'),
  'pool table': ('mesa de sinuca', 'f'),
  'diving board': ('trampolim', 'm'),
  'fountain': ('chafariz', 'm'),
  'swing': ('balanço', 'm'),
  'slide': ('escorregador', 'm'),
  'seesaw': ('gangorra', 'f'),
  'statue': ('estátua', 'f'),
  'vase': ('vaso', 'm'),
  'skeleton': ('esqueleto', 'm'),
  'armchair': ('poltrona', 'f'),
  'fireplace': ('lareira', 'f'),
  // English shows "Christmas tree" for it (en_gb.dart).
  'fir tree': ('árvore de Natal', 'f'),
  'snow pile': ('monte de neve', 'm'),
  'lantern': ('lampião', 'm'),
  // The lamps indoors (TODO 328, night of 2026-12-10): agent drafts for the
  // native reader (TODO 142). In Brazil the small lamp on a side table is
  // the "abajur" (English "reading lamp"), which holds no other object's
  // name (GEN-069); Portugal's names are in pt_names_pt.dart.
  'floor lamp': ('luminária de chão', 'f'),
  'reading lamp': ('abajur', 'm'),
  'candle': ('vela', 'f'),
  'sleigh': ('trenó', 'm'),
  'sledge': ('trenozinho', 'm'),
  'workbench': ('bancada', 'f'),
  'stool': ('banquinho', 'm'),
  'sack': ('saco', 'm'),
  'postbox': ('caixa de correio', 'f'),
  'ice hole': ('buraco no gelo', 'm'),
  'stall': ('banca', 'f'),
  'screen': ('tela', 'f'),
  'server': ('servidor', 'm'),
  'beanbag': ('pufe', 'm'),
  'printer': ('impressora', 'f'),
  'bunk': ('beliche', 'm'),
  'locker': ('armário', 'm'),
  'trophy': ('troféu', 'm'),
  'speaker': ('caixa de som', 'f'),
  'bicycle': ('bicicleta', 'f'),
  'washer': ('máquina de lavar', 'f'),
  'kiosk': ('quiosque', 'm'),
  'cart': ('carrinho', 'm'),
  'drum kit': ('bateria', 'f'),
  'hammock': ('rede', 'f'),
  'cactus': ('cacto', 'm'),
  'well': ('poço', 'm'),
  'camel': ('camelo', 'm'),
  'pillar': ('pilar', 'm'),
  'rickshaw': ('riquixá', 'm'),
  'mannequin': ('manequim', 'm'),
  'phone box': ('cabine telefônica', 'f'),
  // 2026-12-02, the new places' objects (draft, TODO 142).
  'barrier': ('barreira', 'f'),
  'basket': ('cesto', 'm'),
  // A clock on a post (owner, 2026-12-05, problem 103, approved).
  'clock': ('relógio de rua', 'm'),
  'planter': ('floreira', 'f'),
  // Drawn as a chair lift (owner, 2026-12-04).
  'ski lift': ('teleférico de cadeiras', 'm'),
  'ski rack': ('suporte de esquis', 'm'),
  'steps': ('degraus', 'mp'),
};

const Map<String, N> brOpenings = <String, N>{
  'door': ('porta', 'f'),
  'window': ('janela', 'f'),
};

// ---------------------------------------------------------------------
// Areas: written on a narrow tab, so the short word wins
// ---------------------------------------------------------------------

const Map<String, N> brAreas = <String, N>{
  // Home
  'Kitchen': ('Cozinha', 'f'),
  'Bedroom': ('Quarto', 'm'),
  'Bathroom': ('Banheiro', 'm'),
  'Living Room': ('Sala', 'f'),
  // "Hall" is the entrance hall of a home and of the Christmas cabin
  // ("hall de entrada"). A school's hall is where everybody gathers and a
  // museum's is the large room one comes into: each has its own word
  // since a name is asked for with its place (2026-12-01).
  // "Entrada" since 2026-12-03 (owner, 2026-12-03: "Hall" was the one
  // English area name), kept apart from the Lobby's "Saguão" (pt-PT
  // "Átrio").
  'Hall': ('Entrada', 'f'),
  // The upstairs twin of the Hall (night of 2026-12-10, GEN-090); an agent
  // draft for the native readers (TODO 142).
  'Landing': ('Patamar', 'm'),
  'school|Hall': ('Salão', 'm'),
  // The same hall at Christmas (problem 108, 2026-12-05; was "Entrada").
  'school_xmas|Hall': ('Salão', 'm'),
  'museum|Hall': ('Saguão', 'm'),
  'Garden': ('Jardim', 'm'),
  'Garage': ('Garagem', 'f'),
  // Beach
  'Sand': ('Areia', 'f'),
  'Sea': ('Mar', 'm'),
  'Pier': ('Píer', 'm'),
  'Cafe': ('Café', 'm'),
  // Problem 80 (2026-12-04): no area shares a word with an object of its
  // place (agent draft, TODO 142).
  'Dunes': ('Morros', 'mp'),
  'Rocks': ('Costa', 'f'),
  // Forest
  'Clearing': ('Clareira', 'f'),
  'Pines': ('Pinhal', 'm'),
  'Lake': ('Lago', 'm'),
  // A hut in the forest and a room on the ship: "cabana" and "cabine".
  // (Until 2026-12-01 a name came without its place and both were
  // "Alojamento".) Without a place it is the hut.
  'Cabin': ('Cabana', 'f'),
  'ship|Cabin': ('Cabine', 'f'),
  'Path': ('Caminho', 'm'),
  'Cave': ('Caverna', 'f'),
  // City
  'Street': ('Rua', 'f'),
  'Shop': ('Loja', 'f'),
  'Square': ('Praça', 'f'),
  'Bank': ('Agência', 'f'),
  'Park': ('Parque', 'm'),
  // Farm
  'Barn': ('Celeiro', 'm'),
  'Field': ('Campo', 'm'),
  'Yard': ('Pátio', 'm'),
  'House': ('Casa', 'f'),
  'Pond': ('Lagoa', 'f'),
  // The stream (GEN-094, 2026-12-11; agent draft).
  'Stream': ('Riacho', 'm'),
  'Orchard': ('Pomar', 'm'),
  // School
  'Classroom': ('Sala de Aula', 'f'),
  'Library': ('Biblioteca', 'f'),
  'Gym': ('Ginásio', 'm'),
  'Canteen': ('Cantina', 'f'),
  // Train
  'Engine': ('Locomotiva', 'f'),
  // ChatGPT + Gemini (second opinion), 2026-12-06: over the tab; "na 1ª
  // Classe" reads in a sentence too. Portugal keeps the full names.
  'First Class': ('1ª Classe', 'f'),
  'Second Class': ('2ª Classe', 'f'),
  'Dining Car': ('Restaurante', 'm'),
  // A sleeping car, not a dormitory (owner's ruling of 2026-12-06 on the
  // name review; the bunk is now the "beliche").
  'Sleeper': ('Vagão-leito', 'm'),
  'Luggage Car': ('Bagageiro', 'm'),
  // Ship
  'Deck': ('Convés', 'm'),
  'Bridge': ('Ponte', 'f'),
  'Galley': ('Cozinha', 'f'),
  'Hold': ('Porão', 'm'),
  'Bow': ('Proa', 'f'),
  // Camp
  // The area round the fire and the camp of tents, as English says them
  // (owner's ruling of 2026-12-06 on the name review; "Área comum" and
  // "Clareira", a clearing, until then).
  'Fire Ring': ('Zona do fogo', 'f'),
  'Tents': ('Acampamento', 'm'),
  'Woods': ('Bosque', 'm'),
  // Hotel
  'Lobby': ('Saguão', 'm'),
  'Suite': ('Suíte', 'f'),
  'Attic': ('Sótão', 'm'),
  'Bar': ('Bar', 'm'),
  'Pool': ('Piscina', 'f'),
  // Park
  'Lawn': ('Gramado', 'm'),
  'Playground': ('Parquinho', 'm'),
  'Rose Garden': ('Jardim', 'm'),
  // Museum
  'Gallery': ('Galeria', 'f'),
  'Dino Room': ('Sala dos Dinos', 'f'),
  'Gift Shop': ('Lojinha', 'f'),
  // Cabin (Christmas)
  // Gemini + ChatGPT (second opinion), 2026-12-06: "Saleta" is dated in
  // Brazil; no other "Sala" in the cabin. Portugal keeps "Saleta".
  'Parlour': ('Sala', 'f'),
  'Pantry': ('Despensa', 'f'),
  'Porch': ('Varanda', 'f'),
  'Snowy Yard': ('Quintal', 'm'),
  // A school has a "Pátio", as the school's Yard (Gemini + ChatGPT
  // (second opinion), 2026-12-06); the cabin keeps its "Quintal".
  'school_xmas|Snowy Yard': ('Pátio', 'm'),
  // Workshop
  // The room's whole name, not its work (owner, 2026-12-07, problem 123,
  // every tab cut that way, in every language): "Montagem" and
  // "Embrulhos" until then.
  'Toy Bench': ('Oficina', 'f'),
  // ChatGPT + Gemini review, 2026-12-06 ("Art Room", 12 letters).
  'Paint Room': ('Sala de Arte', 'f'),
  // ChatGPT + Gemini review, 2026-12-06 (18 letters for a tab of about 12).
  'Wrapping Room': ('Sala dos Embrulhos', 'f'),
  'Store Room': ('Depósito', 'm'),
  // "carta" is the game's word for a card (2026-12-07, open rows;
  // "Sala das Cartas" until then). Portugal reads it too.
  'Mail Room': ('Sala do Correio', 'f'),
  'Break Room': ('Sala de Descanso', 'f'),
  // ChatGPT + Gemini (second opinion), 2026-12-06: 13 letters for a tab
  // of about 12; "na Doca" reads in a sentence (one name, no tab field).
  'Loading Bay': ('Doca', 'f'),
  // Stable
  'Stalls': ('Baias', 'fp'),
  'Hay Loft': ('Palheiro', 'm'),
  'Tack Room': ('Selaria', 'f'),
  'Sleigh Shed': ('Depósito', 'm'),
  'Paddock': ('Pasto', 'm'),
  // The whole name, "congelada" frozen ("gelada" is cold in Brazil;
  // Portugal says "Lagoa Gelada"): a tab is the room's whole name (owner,
  // 2026-12-07; open rows of 2026-12-07, "Lagoa" since 2026-12-06).
  'Frozen Pond': ('Lagoa Congelada', 'f'),
  'Frozen Stream': ('Riacho Congelado', 'm'),
  'Pine Wood': ('Pinhal', 'm'),
  // The trains' outside (night of 2026-12-10, GEN-092); agent drafts for
  // the native readers (TODO 142).
  'Platform': ('Plataforma', 'f'),
  'Meadow': ('Prado', 'm'),
  // Village
  'Market': ('Mercado', 'm'),
  'Bakery': ('Padaria', 'f'),
  'Post Office': ('Correio', 'm'),
  'Ice Rink': ('Rinque', 'm'),
  'Snowy Lane': ('Ruela', 'f'),
  'Inn': ('Pousada', 'f'),
  // Office
  'Open Office': ('Escritório Aberto', 'm'),
  'Meeting Room': ('Sala de Reunião', 'f'),
  'Server Room': ('Sala dos Servidores', 'f'),
  'Reception': ('Recepção', 'f'),
  'Lounge': ('Sala de Estar', 'f'),
  'Print Room': ('Sala de Impressão', 'f'),
  // Police station
  'Front Desk': ('Atendimento', 'm'),
  'Detectives': ('Investigação', 'f'),
  'Cells': ('Celas', 'fp'),
  'Interview Room': ('Sala de Interrogatório', 'f'),
  'Evidence Room': ('Sala de Provas', 'f'),
  'Car Park': ('Estacionamento', 'm'),
  // Arena
  'Stage': ('Palco', 'm'),
  'Stands': ('Arquibancada', 'f'),
  'Backstage': ('Bastidores', 'mp'),
  'Practice Room': ('Sala de Treino', 'f'),
  'Snack Bar': ('Lanchonete', 'f'),
  'Entrance': ('Entrada', 'f'),
  'Commentary Box': ('Cabine de Narração', 'f'),
  // Flats
  'Stairwell': ('Patamar', 'm'),
  'Flat 1': ('Apartamento 1', 'm'),
  'Flat 2': ('Apartamento 2', 'm'),
  'Laundry': ('Lavanderia', 'f'),
  // A terrace; "Cobertura" is first a penthouse flat (owner's ruling of
  // 2026-12-06 on the name review).
  'Roof Terrace': ('Terraço', 'm'),
  // ChatGPT + Gemini review, 2026-12-06 (13 letters).
  'Courtyard': ('Pátio', 'm'),
  'Cellar': ('Porão', 'm'),
  // Paris
  'Boulevard': ('Bulevar', 'm'),
  'Bistro': ('Bistrô', 'm'),
  'Terrace': ('Terraço', 'm'),
  'Kiosk Corner': ('Calçada', 'f'),
  'Plaza': ('Praça', 'f'),
  'Bookshop': ('Livraria', 'f'),
  // Flower market
  // The market's paths, English "Flower Paths" since 2026-12-06 (owner);
  // "Fileiras", rows, until then. The name review's word.
  'Flower Rows': ('Caminhos', 'mp'),
  'Greenhouse': ('Estufa', 'f'),
  'Tulip Beds': ('Jardim de Tulipas', 'm'), // GEN-076, 2026-12-05
  'Tea Garden': ('Jardim de Chá', 'm'),
  'Potting Shed': ('Galpão', 'm'),
  'Canal Side': ('Beira do Canal', 'f'),
  'Canal': ('Canal', 'm'),
  // Festival
  'Main Stage': ('Palco Principal', 'm'),
  'Crowd Field': ('Plateia', 'f'),
  'Food Court': ('Praça de Alimentação', 'f'),
  'Campsite': ('Acampamento', 'm'),
  'Chill-Out Tent': ('Tenda de Descanso', 'f'),
  'Ticket Gate': ('Bilheteria', 'f'),
  // Desert
  'Spring': ('Nascente', 'f'),
  'Palm Grove': ('Palmeiral', 'm'),
  'Caravan Camp': ('Caravana', 'f'),
  'High Dunes': ('Dunas Altas', 'fp'),
  'Well Yard': ('Pátio do Poço', 'm'),
  'Ruins': ('Ruínas', 'fp'),
  'Trading Tent': ('Tenda do Mercador', 'f'),
  // Jungle
  'River': ('Rio', 'm'),
  'Riverbank': ('Margem do Rio', 'f'),
  'Temple': ('Templo', 'm'),
  'Tree House': ('Casa na Árvore', 'f'),
  'Base Camp': ('Acampamento-Base', 'm'),
  'Waterfall': ('Cachoeira', 'f'),
  'Thicket': ('Matagal', 'm'),
  // Cairo
  'Spice Lane': ('Beco das Especiarias', 'm'),
  'Carpet Shop': ('Loja de Tapetes', 'f'),
  'Tea House': ('Casa de Chá', 'f'),
  'Lamp Shop': ('Loja de Luminárias', 'f'),
  'Old Gate': ('Portão Antigo', 'm'),
  // India
  'Main Road': ('Avenida Principal', 'f'),
  'Tea Stall': ('Banca de Chá', 'f'),
  'Temple Steps': ('Escadaria do Templo', 'f'),
  'Sweet Shop': ('Doceria', 'f'),
  'Tailor': ('Alfaiate', 'm'),
  'Ghat': ('Ghat', 'm'),
  // London
  'High Street': ('Rua Principal', 'f'),
  'Bus Stop': ('Ponto', 'm'),
  'Pub': ('Pub', 'm'),
  'Tea Room': ('Salão de Chá', 'm'),
  'Green': ('Gramado', 'm'),
  'Tube Station': ('Metrô', 'm'),
  // Winter town
  // The whole name (a tab is the room's whole name, owner, 2026-12-07;
  // open rows of 2026-12-07, "Feira" since 2026-12-06).
  'Christmas Market': ('Feira de Natal', 'f'),
  'Town Hall': ('Prefeitura', 'f'),
  'Clock Square': ('Praça', 'f'),
  'Toy Shop': ('Loja de Brinquedos', 'f'),
  'Chocolate Shop': ('Chocolateria', 'f'),
  'Snowy Park': ('Parque', 'm'),
  'Chapel': ('Capela', 'f'),
  // Winter city
  // ChatGPT + Gemini review, 2026-12-06 (18 letters; the village's word).
  'Skating Rink': ('Rinque', 'm'),
  'Tram Stop': ('Ponto do Bonde', 'm'),
  // "Loja de Departamentos", the Brazilian name ("Grande Loja" can read as
  // a Masonic lodge; open rows of 2026-12-07). Undone that day for a title
  // of 44 letters (GEN-033); applied with the packs made again (owner,
  // 2026-12-08: "Apply all, remake packs"). Portugal keeps "Grandes
  // Armazéns".
  'Department Store': ('Loja de Departamentos', 'f'),
  'Avenue': ('Avenida', 'f'),
  'Coffee House': ('Cafeteria', 'f'),
  // The whole name ("Cobertura" is a penthouse; open rows of 2026-12-07,
  // "Jardim" since 2026-12-06): "Jardim Suspenso", a garden up on a
  // building, not their "Jardim no Terraço", which made a title of 43
  // letters (GEN-033). Portugal reads it too.
  'Rooftop Garden': ('Jardim Suspenso', 'm'),
  // The whole name, apart from the hotel's Lobby "Saguão" (open rows of
  // 2026-12-07, "Saguão" since 2026-12-06).
  'Station Hall': ('Saguão da Estação', 'm'),
  // Ski slope
  'Slope': ('Pista', 'f'),
  'Ski Lift': ('Embarque', 'm'),
  'Chalet': ('Chalé', 'm'),
  'Rental Hut': ('Cabana de Aluguel', 'f'),
  'Sun Terrace': ('Solário', 'm'),
  'Fir Forest': ('Floresta de Pinheiros', 'f'),
  'Summit': ('Topo', 'm'),
  // Frozen lake
  // The frozen lake's open ice (owner, 2026-12-06: "Ice everywhere";
  // "Lago" until then).
  'Open Ice': ('Gelo', 'm'),
  // ChatGPT + Gemini (second opinion), 2026-12-06: 15 letters for a tab
  // of about 12; "na Cabana" reads in a sentence, distinct from "Abrigo".
  // "Cabana de Pesca" (open rows of 2026-12-07; the tab is the room's
  // whole name), undone that day for a title of 43 letters (GEN-033) and
  // applied with the packs made again (owner, 2026-12-08: "Apply all,
  // remake packs"). Portugal reads it too.
  'Fishing Hut': ('Cabana de Pesca', 'f'),
  'Jetty': ('Cais', 'm'),
  'Shore': ('Margem', 'f'),
  'Boat House': ('Galpão', 'm'),
  'Island': ('Ilha', 'f'),
  // ChatGPT + Gemini review, 2026-12-06 (15 letters).
  'Warming Hut': ('Abrigo', 'm'),
  // The lessons and the glossary's pictures
  'Study': ('Escritório', 'm'),
  'Road': ('Estrada', 'f'),
  'Station': ('Estação', 'f'),
  'Restaurant': ('Restaurante', 'm'),
  'Shed': ('Galpão', 'm'),
  // 2026-12-02, the rooms of the new places (draft, TODO 142).
  'Alley': ('Beco', 'm'),
  // ChatGPT + Gemini review, 2026-12-06 (18 letters).
  'Back Yard': ('Quintal', 'm'),
  'Cafe Room': ('Salão do Café', 'm'),
  // ChatGPT + Gemini review, 2026-12-06 (17 letters, and churchy for a
  // child; "Cantoria" would share "cant-" with the corner bench).
  'Carol Hall': ('Sala do Coral', 'f'),
  // The Fire Escape until problem 108 (owner, 2026-12-05: "Balcony everywhere").
  'Balcony': ('Sacada', 'f'),
  'Pine Forest': ('Pinhal', 'm'),
  // A nook is a corner, not a room (Gemini + ChatGPT final, 2026-12-07,
  // open rows; "Sala de Leitura" since 2026-12-06). "Recanto", not their
  // "Cantinho": "no Cantinho da Leitura" made a cat title of 43 letters
  // (GEN-033). Portugal reads it too.
  'Reading Nook': ('Recanto da Leitura', 'm'),
  // "sesta" is Portugal's; Portugal keeps it. "Sala da Soneca", a child's
  // nap (2026-12-07, open rows; "Sala do Sono" since 2026-12-06).
  'Nap Room': ('Sala da Soneca', 'f'),
  'Play Room': ('Sala de Brincar', 'f'),
  'Roofs': ('Telhados', 'mp'),
  // The slope, as English "Slope" (problem 80). "Ladeira dos Trenós" until
  // 2026-12-06, when the toboggan became a "trenó de madeira" (the name
  // review) and the area would have named the object that stands on it.
  'Sledge Hill': ('Ladeira', 'f'),
  'Snowy Garden': ('Jardim', 'm'),
  'Snowy Lawn': ('Gramado', 'm'),
  'Snowy Path': ('Trilha', 'f'),
};

// ---------------------------------------------------------------------
// Places and grids
// ---------------------------------------------------------------------

const Map<String, N> brPlaces = <String, N>{
  'home': ('Casa', 'f'),
  'beach': ('Praia', 'f'),
  'forest': ('Floresta', 'f'),
  'city': ('Cidade', 'f'),
  'farm': ('Fazenda', 'f'),
  'school': ('Escola', 'f'),
  'train': ('Trem', 'm'),
  'ship': ('Navio', 'm'),
  'camp': ('Acampamento', 'm'),
  'hotel': ('Hotel', 'm'),
  'park': ('Parque', 'm'),
  'museum': ('Museu', 'm'),
  'cabin': ('Cabana', 'f'),
  'workshop': ('Oficina', 'f'),
  'stable': ('Estábulo', 'm'),
  'village': ('Vila', 'f'),
  'office': ('Escritório', 'm'),
  'police': ('Delegacia', 'f'),
  'arena': ('Arena de E-sports', 'f'),
  'flats': ('Prédio', 'm'),
  // ChatGPT + Gemini (second opinion), 2026-12-06: the street setting back
  // ("Paris" alone named the city); "Feira de Flores" 15 letters, not 17.
  // Owner, 2026-12-08: "rename everywhere 'Paris crossroads' to simply
  // 'Paris'" ("Ruas de Paris" until then).
  'paris': ('Paris', 'f'),
  'flowers': ('Feira de Flores', 'f'),
  'festival': ('Festival de Música', 'm'),
  'desert': ('Oásis', 'm'),
  'jungle': ('Selva', 'f'),
  'cairo': ('Bazar do Cairo', 'm'),
  'india': ('Rua da Índia', 'f'),
  'london': ('Londres', 'f'),
  'wintertown': ('Vila de Inverno', 'f'),
  'wintercity': ('Cidade de Inverno', 'f'),
  'ski': ('Pista de Esqui', 'f'),
  'frozenlake': ('Lago Congelado', 'm'),
  // 2026-12-02, the places of the three modes (draft, TODO 142).
  'snowtrain': ('Trem da Neve', 'm'),
  // The Vintage places (2026-12-11; agent draft, TODO 142).
  'train_vintage': ('Trem a Vapor', 'm'),
  'ship_vintage': ('Transatlântico', 'm'),
  'hotel_vintage': ('Grande Hotel', 'm'),
  'winterpark': ('Parque de Inverno', 'm'),
  'school_xmas': ('Escola no Natal', 'f'),
  'grandma': ('Casa da Vovó', 'f'),
  'home_cat': ('Casa', 'f'),
  'farm_cat': ('Fazenda', 'f'),
  'catcafe': ('Café dos Gatos', 'm'),
  'rooftops': ('Telhados', 'mp'),
};

/// The British "Ground Floor" is the Brazilian "Térreo"; the British
/// "First Floor" is the one above it.
const Map<String, N> brGrids = <String, N>{
  'Downstairs': ('Andar de Baixo', 'm'),
  'Upstairs': ('Andar de Cima', 'm'),
  'North Beach': ('Praia Norte', 'f'),
  'South Beach': ('Praia Sul', 'f'),
  'East Woods': ('Bosque Leste', 'm'),
  'West Woods': ('Bosque Oeste', 'm'),
  'Old Town': ('Cidade Velha', 'f'),
  'New Town': ('Cidade Nova', 'f'),
  'Farmyard': ('Terreiro', 'm'),
  'Fields': ('Campos', 'mp'),
  'Ground Floor': ('Térreo', 'm'),
  'First Floor': ('Primeiro Andar', 'm'),
  'Front Cars': ('Vagões da Frente', 'mp'),
  'Rear Cars': ('Vagões de Trás', 'mp'),
  'Upper Deck': ('Convés Superior', 'm'),
  'Lower Deck': ('Convés Inferior', 'm'),
  'Lakeside': ('Beira do Lago', 'f'),
  'Hillside': ('Encosta', 'f'),
  'North Park': ('Parque Norte', 'm'),
  'South Park': ('Parque Sul', 'm'),
  'Toy Floor': ('Andar dos Brinquedos', 'm'),
  'Packing Floor': ('Andar dos Pacotes', 'm'),
  'Stalls': ('Baias', 'fp'),
  'Paddock': ('Pasto', 'm'),
  'Upper Village': ('Vila Alta', 'f'),
  'Lower Village': ('Vila Baixa', 'f'),
  'Arena Floor': ('Piso da Arena', 'm'),
  'Upper Level': ('Nível Superior', 'm'),
  'Lower Floors': ('Andares de Baixo', 'mp'),
  'Upper Floors': ('Andares de Cima', 'mp'),
  'Left Bank': ('Margem Esquerda', 'f'),
  'Right Bank': ('Margem Direita', 'f'),
  'Old Market': ('Mercado Velho', 'm'),
  'New Market': ('Mercado Novo', 'm'),
  'Main Field': ('Campo Principal', 'm'),
  'Far Field': ('Campo dos Fundos', 'm'),
  'East Oasis': ('Oásis Leste', 'm'),
  'West Oasis': ('Oásis Oeste', 'm'),
  'North Bank': ('Margem Norte', 'f'),
  'South Bank': ('Margem Sul', 'f'),
  'Old Bazaar': ('Bazar Velho', 'm'),
  'New Bazaar': ('Bazar Novo', 'm'),
  'North Side': ('Lado Norte', 'm'),
  'South Side': ('Lado Sul', 'm'),
  // The English "Old Town" in every language (owner, 2026-12-08: keep the
  // Romanian "Centrul vechi" and "make sure all languages translate the
  // same"); "Cidade Alta" until then. Portugal says "Cidade Velha".
  'Uptown': ('Centro Histórico', 'm'),
  'Downtown': ('Cidade Baixa', 'f'),
  'Upper Slope': ('Pista de Cima', 'f'),
  'Lower Slope': ('Pista de Baixo', 'f'),
  'North Shore': ('Margem Norte', 'f'),
  'South Shore': ('Margem Sul', 'f'),
  'Cabin': ('Cabana', 'f'),
  'Yard': ('Quintal', 'm'),
  'Street': ('Rua', 'f'),
  'Roofs': ('Telhados', 'mp'),
};

// ---------------------------------------------------------------------
// Looks, finds, lost things
// ---------------------------------------------------------------------

const Map<String, N> brTraits = <String, N>{
  'hat': ('chapéu', 'm'),
  'glasses': ('óculos', 'mp'),
  'scarf': ('cachecol', 'm'),
};

/// What a case is about (`detectiveFinds`, `catFinds`): ten lost things
/// (stolen until 2026-12-07) and ten cat finds since 2026-12-02 (GEN-059). Agent draft, not read by
/// a native speaker (TODO 142).
const Map<String, N> brFinds = <String, N>{
  'ruby': ('rubi', 'm'),
  'wallet': ('carteira', 'f'),
  'necklace': ('colar', 'm'),
  'crown': ('coroa', 'f'),
  'pocket_watch': ('relógio de bolso', 'm'),
  'painting': ('quadro', 'm'),
  'gold_coin': ('moeda de ouro', 'f'),
  'diamond_ring': ('anel de diamante', 'm'),
  'key': ('chave', 'f'),
  'piggy_bank': ('cofrinho', 'm'),
  'mouse': ('ratinho', 'm'),
  'kitten': ('gatinho', 'm'),
  'fish': ('peixe', 'm'),
  'wool': ('novelo de lã', 'm'),
  'toy_bird': ('passarinho de brinquedo', 'm'),
  'collar_bell': ('sininho da coleira', 'm'),
  'feather_toy': ('brinquedo de penas', 'm'),
  'treat_bag': ('saquinho de petiscos', 'm'),
  'sardine_tin': ('lata de sardinha', 'f'),
  'sock': ('meia', 'f'),
};

const Map<String, N> brLost = <String, N>{
  'present': ('presente', 'm'),
  'star': ('estrela', 'f'),
  // The lost sleigh bell is "guizo"; the school "Bell" of a title is
  // "sino" (brTitleNouns). Two words on purpose, easy to mix up (tutorial
  // audit, Christmas L13, 2026-12-03).
  'bell': ('guizo', 'm'),
  'mitten': ('luva', 'f'),
  'candy_cane': ('bengala doce', 'f'),
  'snow_globe': ('globo de neve', 'm'),
  'stocking': ('meia de Natal', 'f'),
  'wreath': ('guirlanda', 'f'),
  'toy_train': ('trem de brinquedo', 'm'),
  'toy_drum': ('tambor de brinquedo', 'm'),
};

// ---------------------------------------------------------------------
// Titles: "A poltrona curiosa"
// ---------------------------------------------------------------------

const Map<String, N> brTitleNouns = <String, N>{
  // Home
  'Teacup': ('xícara', 'f'),
  'Key': ('chave', 'f'),
  'Slipper': ('pantufa', 'f'),
  'Doorbell': ('campainha', 'f'),
  'Curtain': ('cortina', 'f'),
  'Saucepan': ('panela', 'f'),
  'Cushion': ('almofada', 'f'),
  'Doormat': ('capacho', 'm'),
  'Armchair': ('poltrona', 'f'),
  'Teapot': ('bule', 'm'),
  'Photograph': ('fotografia', 'f'),
  'Blanket': ('cobertor', 'm'),
  // Beach
  'Sandcastle': ('castelo de areia', 'm'),
  'Seashell': ('concha', 'f'),
  'Sunhat': ('chapéu de praia', 'm'),
  'Lighthouse': ('farol', 'm'),
  'Tide': ('maré', 'f'),
  'Deckchair': ('cadeira de praia', 'f'),
  'Lifebelt': ('colete salva-vidas', 'm'),
  'Flip-Flop': ('chinelo', 'm'),
  'Bucket': ('balde', 'm'),
  'Crab': ('caranguejo', 'm'),
  'Postcard': ('cartão-postal', 'm'),
  'Parasol': ('guarda-sol', 'm'),
  // Forest
  'Acorn': ('bolota', 'f'),
  'Mushroom': ('cogumelo', 'm'),
  'Owl': ('coruja', 'f'),
  'Trail': ('trilha', 'f'),
  'Fern': ('samambaia', 'f'),
  'Pinecone': ('pinha', 'f'),
  'Moss': ('musgo', 'm'),
  'Birdhouse': ('casinha de pássaros', 'f'),
  'Hollow': ('tronco oco', 'm'),
  'Footprint': ('pegada', 'f'),
  'Axe': ('machado', 'm'),
  'Birdsong': ('canto dos pássaros', 'm'),
  // City
  'Taxi': ('táxi', 'm'),
  'Newspaper': ('jornal', 'm'),
  'Tram': ('bonde', 'm'),
  'Alley': ('beco', 'm'),
  'Rooftop': ('telhado', 'm'),
  'Briefcase': ('maleta', 'f'),
  'Pigeon': ('pombo', 'm'),
  'Signpost': ('placa', 'f'),
  'Receipt': ('recibo', 'm'),
  'Umbrella': ('guarda-chuva', 'm'),
  'Pavement': ('calçada', 'f'),
  'Clocktower': ('torre do relógio', 'f'),
  // Farm
  'Scarecrow': ('espantalho', 'm'),
  'Pitchfork': ('forcado', 'm'),
  'Rooster': ('galo', 'm'),
  'Haystack': ('monte de feno', 'm'),
  'Milk Pail': ('balde de leite', 'm'),
  'Horseshoe': ('ferradura', 'f'),
  'Wheelbarrow': ('carrinho de mão', 'm'),
  'Fence': ('cerca', 'f'),
  'Egg Basket': ('cesta de ovos', 'f'),
  'Weathervane': ('cata-vento', 'm'),
  'Gate': ('portão', 'm'),
  'Harvest': ('colheita', 'f'),
  // School
  'Blackboard': ('lousa', 'f'),
  'Satchel': ('pasta', 'f'),
  'Ruler': ('régua', 'f'),
  'Homework': ('dever de casa', 'm'),
  // The school bell; the lost sleigh bell is "guizo" (brLost).
  'Bell': ('sino', 'm'),
  'Notebook': ('caderno', 'm'),
  'Chalk': ('giz', 'm'),
  'Report Card': ('boletim', 'm'),
  'Lunchbox': ('lancheira', 'f'),
  'Pencil': ('lápis', 'm'),
  'Register': ('lista de chamada', 'f'),
  'Eraser': ('borracha', 'f'),
  // Train
  'Ticket': ('passagem', 'f'),
  'Luggage': ('bagagem', 'f'),
  'Whistle': ('apito', 'm'),
  'Timetable': ('horário', 'm'),
  'Platform': ('plataforma', 'f'),
  'Lantern': ('lampião', 'm'),
  'Carriage': ('vagão', 'm'),
  'Compartment': ('compartimento', 'm'),
  'Signal': ('sinal', 'm'),
  'Tunnel': ('túnel', 'm'),
  'Berth': ('leito', 'm'),
  'Luggage Rack': ('bagageiro', 'm'),
  // Ship
  'Anchor': ('âncora', 'f'),
  'Porthole': ('escotilha', 'f'),
  'Compass': ('bússola', 'f'),
  'Logbook': ('diário de bordo', 'm'),
  'Lifebuoy': ('boia', 'f'),
  'Rope': ('corda', 'f'),
  'Gangway': ('passarela', 'f'),
  'Chart': ('carta náutica', 'f'),
  'Hammock': ('rede', 'f'),
  'Spyglass': ('luneta', 'f'),
  'Sail': ('vela', 'f'),
  'Cargo': ('carga', 'f'),
  // Camp
  'Marshmallow': ('marshmallow', 'm'),
  'Sleeping Bag': ('saco de dormir', 'm'),
  'Torch': ('lanterna', 'f'),
  'Rucksack': ('mochila', 'f'),
  'Tent Peg': ('estaca', 'f'),
  'Kettle': ('chaleira', 'f'),
  'Flask': ('garrafa térmica', 'f'),
  'Songbook': ('livro de canções', 'm'),
  'Paddle': ('remo', 'm'),
  'Guy Rope': ('corda da barraca', 'f'),
  'Firewood': ('lenha', 'f'),
  'Billycan': ('caçarola', 'f'),
  // Hotel
  'Room Key': ('chave do quarto', 'f'),
  'Luggage Cart': ('carrinho de malas', 'm'),
  'Suite': ('suíte', 'f'),
  'Guestbook': ('livro de visitas', 'm'),
  'Trolley': ('carrinho de serviço', 'm'),
  'Towel': ('toalha', 'f'),
  'Minibar': ('frigobar', 'm'),
  'Revolving Door': ('porta giratória', 'f'),
  'Elevator': ('elevador', 'm'),
  'Wake-Up Call': ('despertador', 'm'),
  'Pillow': ('travesseiro', 'm'),
  'Reservation': ('reserva', 'f'),
  // Park
  'Picnic': ('piquenique', 'm'),
  'Kite': ('pipa', 'f'),
  'Duck': ('pato', 'm'),
  'Bandstand': ('coreto', 'm'),
  'Ice Cream': ('sorvete', 'm'),
  'Squirrel': ('esquilo', 'm'),
  'Frisbee': ('frisbee', 'm'),
  'Watering Can': ('regador', 'm'),
  'Birdbath': ('bebedouro de pássaros', 'm'),
  'Sundial': ('relógio de sol', 'm'),
  'Carousel': ('carrossel', 'm'),
  'Balloon': ('balão', 'm'),
  // Museum
  'Painting': ('pintura', 'f'),
  'Fossil': ('fóssil', 'm'),
  'Mummy': ('múmia', 'f'),
  'Catalogue': ('catálogo', 'm'),
  'Exhibit': ('exposição', 'f'),
  'Audio Guide': ('audioguia', 'm'),
  'Portrait': ('retrato', 'm'),
  'Relic': ('relíquia', 'f'),
  'Display Case': ('vitrine', 'f'),
  'Ticket Stub': ('canhoto', 'm'),
  'Mask': ('máscara', 'f'),
  'Sculpture': ('escultura', 'f'),
  // IT office
  'Password': ('senha', 'f'),
  'Laptop': ('notebook', 'm'),
  'Stapler': ('grampeador', 'm'),
  'Coffee Mug': ('caneca de café', 'f'),
  'Deadline': ('prazo', 'm'),
  'Spreadsheet': ('planilha', 'f'),
  'Keycard': ('cartão de acesso', 'm'),
  'Sticky Note': ('nota adesiva', 'f'),
  'Printout': ('impressão', 'f'),
  'Headset': ('fone de ouvido', 'm'),
  'Backup': ('backup', 'm'),
  'Memo': ('memorando', 'm'),
  // Police station
  'Badge': ('distintivo', 'm'),
  'Fingerprint': ('impressão digital', 'f'),
  'Handcuffs': ('algemas', 'fp'),
  'Alibi': ('álibi', 'm'),
  'Case File': ('dossiê', 'm'),
  'Siren': ('sirene', 'f'),
  'Mugshot': ('foto do suspeito', 'f'),
  'Witness': ('testemunha', 'f'),
  'Statement': ('depoimento', 'm'),
  'Patrol': ('patrulha', 'f'),
  'Evidence Bag': ('saco de provas', 'm'),
  'Magnifier': ('lupa', 'f'),
  // E-sports arena
  'Joystick': ('joystick', 'm'),
  'High Score': ('recorde', 'm'),
  'Controller': ('controle', 'm'),
  'Final Round': ('rodada final', 'f'),
  'Team Jersey': ('camisa do time', 'f'),
  'Scoreboard': ('placar', 'm'),
  'Power-Up': ('power-up', 'm'),
  'Replay': ('replay', 'm'),
  'Keyboard': ('teclado', 'm'),
  'Champion': ('campeão', 'm'),
  'Wildcard': ('curinga', 'm'),
  'Medal': ('medalha', 'f'),
  // Apartment building
  'Letterbox': ('caixa de correio', 'f'),
  'Staircase': ('escadaria', 'f'),
  'Landlord': ('proprietário', 'm'),
  'Balcony': ('sacada', 'f'),
  'Lift': ('elevador de serviço', 'm'),
  'Doorstep': ('soleira', 'f'),
  'Neighbour': ('vizinho', 'm'),
  'Parcel': ('encomenda', 'f'),
  'Buzzer': ('interfone', 'm'),
  'Washing Line': ('varal', 'm'),
  'Skylight': ('claraboia', 'f'),
  'Tenant': ('inquilino', 'm'),
  // Paris
  'Croissant': ('croissant', 'm'),
  'Baguette': ('baguete', 'f'),
  'Beret': ('boina', 'f'),
  'Accordion': ('acordeão', 'm'),
  'Macaron': ('macaron', 'm'),
  'Poodle': ('poodle', 'm'),
  'Eclair': ('bomba de chocolate', 'f'),
  'Metro Ticket': ('bilhete de metrô', 'm'),
  'Easel': ('cavalete', 'm'),
  'Crepe': ('crepe', 'm'),
  'Waiter': ('garçom', 'm'),
  'Menu': ('cardápio', 'm'),
  // Flower market
  'Tulip': ('tulipa', 'f'),
  'Bouquet': ('buquê', 'm'),
  'Rose': ('rosa', 'f'),
  'Daisy': ('margarida', 'f'),
  'Sunflower': ('girassol', 'm'),
  'Seed Packet': ('pacote de sementes', 'm'),
  'Wreath': ('guirlanda', 'f'),
  'Flowerpot': ('vaso', 'm'),
  'Orchid': ('orquídea', 'f'),
  'Petal': ('pétala', 'f'),
  'Ribbon': ('fita', 'f'),
  'Bumblebee': ('zangão', 'm'),
  // Music festival
  'Guitar': ('guitarra', 'f'),
  'Wristband': ('pulseira', 'f'),
  'Encore': ('bis', 'm'),
  'Microphone': ('microfone', 'm'),
  'Drumstick': ('baqueta', 'f'),
  'Setlist': ('repertório', 'm'),
  'Poster': ('cartaz', 'm'),
  'Glow Stick': ('bastão luminoso', 'm'),
  'Tambourine': ('pandeiro', 'm'),
  'Headliner': ('atração principal', 'f'),
  'Amplifier': ('amplificador', 'm'),
  'Banjo': ('banjo', 'm'),
  // Desert oasis
  'Mirage': ('miragem', 'f'),
  'Caravan': ('caravana', 'f'),
  'Waterskin': ('cantil', 'm'),
  'Sandstorm': ('tempestade de areia', 'f'),
  'Scorpion': ('escorpião', 'm'),
  'Date Palm': ('tamareira', 'f'),
  'Turban': ('turbante', 'm'),
  'Oasis': ('oásis', 'm'),
  'Camel Bell': ('chocalho do camelo', 'm'),
  'Dune': ('duna', 'f'),
  'Lizard': ('lagarto', 'm'),
  'Star Map': ('mapa das estrelas', 'm'),
  // Jungle
  'Parrot': ('papagaio', 'm'),
  'Vine': ('cipó', 'm'),
  'Toucan': ('tucano', 'm'),
  'Idol': ('ídolo', 'm'),
  'Monkey': ('macaco', 'm'),
  'Banana': ('banana', 'f'),
  'Tree Frog': ('rã', 'f'),
  'Butterfly': ('borboleta', 'f'),
  'Coconut': ('coco', 'm'),
  'Explorer': ('explorador', 'm'),
  'Treasure Map': ('mapa do tesouro', 'm'),
  'Jaguar': ('onça', 'f'),
  // Cairo bazaar
  'Spice Jar': ('pote de temperos', 'm'),
  'Carpet': ('tapete', 'm'),
  'Scarab': ('escaravelho', 'm'),
  'Papyrus': ('papiro', 'm'),
  'Pyramid': ('pirâmide', 'f'),
  'Tea Glass': ('copo de chá', 'm'),
  'Brass Lamp': ('lamparina', 'f'),
  'Felucca': ('faluca', 'f'),
  'Sphinx': ('esfinge', 'f'),
  'Mint Tea': ('chá de hortelã', 'm'),
  'Perfume Bottle': ('frasco de perfume', 'm'),
  'Backgammon': ('gamão', 'm'),
  // Indian street
  'Bangle': ('bracelete', 'm'),
  'Marigold': ('calêndula', 'f'),
  'Sari': ('sári', 'm'),
  'Chai': ('chai', 'm'),
  'Sitar': ('sitar', 'm'),
  'Mango': ('manga', 'f'),
  'Samosa': ('samosa', 'f'),
  'Elephant': ('elefante', 'm'),
  'Peacock': ('pavão', 'm'),
  'Tiffin': ('marmita', 'f'),
  'Garland': ('colar de flores', 'm'),
  'Spice Box': ('caixa de temperos', 'f'),
  // London
  'Bowler Hat': ('chapéu-coco', 'm'),
  'Double-Decker': ('ônibus de dois andares', 'm'),
  'Crumpet': ('pãozinho', 'm'),
  'Raincoat': ('capa de chuva', 'f'),
  'Pocket Watch': ('relógio', 'm'),
  'Guardsman': ('guarda real', 'm'),
  'Telephone': ('telefone', 'm'),
  'Scone': ('bolinho', 'm'),
  'Monocle': ('monóculo', 'm'),
  'Cab': ('táxi londrino', 'm'),
  'Walking Stick': ('bengala', 'f'),
  'Marmalade': ('geleia de laranja', 'f'),
  // Christmas: what is lost ("Wreath" is above, with the flowers)
  'Present': ('presente', 'm'),
  'Star': ('estrela', 'f'),
  'Sleigh Bell': ('guizo', 'm'),
  'Mitten': ('luva', 'f'),
  'Candy Cane': ('bengalinha', 'f'),
  'Snow Globe': ('globo de neve', 'm'),
  'Stocking': ('meia de Natal', 'f'),
  'Toy Train': ('trenzinho', 'm'),
  'Toy Drum': ('tamborzinho', 'm'),
  // What is lost: a Detective title names it since 2026-12-03 ("The
  // Sparkling Ruby"; GEN-033; agent drafts, TODO 142). Key, Pocket
  // Watch and Painting are above.
  'Ruby': ('rubi', 'm'),
  'Wallet': ('carteira', 'f'),
  'Necklace': ('colar', 'm'),
  'Crown': ('coroa', 'f'),
  'Gold Coin': ('moeda de ouro', 'f'),
  'Diamond Ring': ('anel', 'm'),
  'Piggy Bank': ('cofrinho', 'm'),
  // What the cats find: a Cats title names it ("The Sleepy Mouse";
  // 2026-12-02, draft, TODO 142).
  'Mouse': ('ratinho', 'm'),
  'Kitten': ('gatinho', 'm'),
  'Fish': ('peixe', 'm'),
  'Ball of Wool': ('novelo de lã', 'm'),
  'Toy Bird': ('passarinho', 'm'),
  'Collar Bell': ('sininho', 'm'),
  'Feather Toy': ('penacho', 'm'),
  'Cat Treat Bag': ('petisco', 'm'),
  'Sardine Tin': ('lata de sardinha', 'f'),
  'Sock': ('meia', 'f'),
};

// Built by functions, so not const; unmodifiable so that nothing can
// change a title at run time (audit, 2026-12-01).
final Map<String, Adj> brTitleAdjectives = Map<String, Adj>.unmodifiable(<String, Adj>{
  // Everyday
  'Missing': _o('sumido'),
  'Quiet': _o('tranquilo'),
  'Broken': _o('quebrado'),
  'Last': _o('último', antes: true),
  'Lost': _o('perdido'),
  'Hidden': _o('escondido'),
  'Second': _o('segundo', antes: true),
  'Borrowed': _o('emprestado'),
  'Wrong': _o('errado'),
  'Spare': ('extra', 'extra', 'extras', 'extras', false),
  'Forgotten': _o('esquecido'),
  'Secret': _o('secreto'),
  'Old': _o('antigo'),
  'Silent': _o('silencioso'),
  'Odd': _o('estranho'),
  'Crooked': _o('torto'),
  'Curious': _o('curioso'),
  'Unlucky': _o('azarado'),
  'Vanishing': _o('desaparecido'),
  'Midnight': _inv('da meia-noite'),
  'Final': _l('final', 'finais'),
  'Third': _o('terceiro', antes: true),
  'Mysterious': _o('misterioso'),
  // Christmas
  'Wandering': _e('errante'),
  'Runaway': _o('fugitivo'),
  'Little': _o('pequeno', antes: true),
  'Golden': _o('dourado'),
  'Icy': _o('gelado'),
  'Snowy': _o('nevado'),
  'Silver': _o('prateado'),
  'Tiny': _o('minúsculo'),
  'Sleepy': _o('sonolento'),
  'Shy': _o('tímido'),
  'Merry': _e('alegre'),
  'Wintry': _l('invernal', 'invernais'),
  'Sparkling': _e('cintilante'),
  'Stray': _o('extraviado'),
  'Starlit': _o('estrelado'),
  'Twinkling': _e('reluzente'),
  'Jolly': _o('risonho'),
  'Shiny': _e('brilhante'),
  'Glittering': _e('faiscante'),
  'Cosy': _e('aconchegante'),
  'Magic': _o('mágico'),
  'Festive': _o('festivo'),
  'Precious': _o('precioso'),
  'Favourite': _o('favorito'),
  'Wonderful': _o('maravilhoso'),
  'Surprise': _inv('surpresa'),
  'Lucky': _o('sortudo'),
  'Brave': _o('corajoso'),
  'Gentle': _o('meigo'),
  'Bright': _o('luminoso'),
  'Shimmering': _e('radiante'),
  'Dusty': _o('empoeirado'),
  'Smallest': _l('menor', 'menores', antes: true),
  'Special': _l('especial', 'especiais'),
  'Cheerful': _e('contente'),
  'Moonlit': _o('enluarado'),
  'Travelling': _e('viajante'),
  'Frozen': _o('congelado'),
  'Painted': _o('pintado'),
  'Enchanted': _o('encantado'),
  'Dazzling': _e('deslumbrante'),
  'Treasured': _o('estimado'),
  'Homemade': _o('caseiro'),
  'Splendid': _o('esplêndido'),
  'Charming': _or('encantador'),
  'Beloved': _o('querido'),
  'Peculiar': _l('peculiar', 'peculiares'),
});

/// The adjectives Portugal says differently (here because the builders
/// are private to this file).
// Built by functions, so not const; unmodifiable so that nothing can
// change a title at run time (audit, 2026-12-01).
final Map<String, Adj> ptTitleAdjectives = Map<String, Adj>.unmodifiable(<String, Adj>{
  'Missing': _inv('em falta'),
  'Broken': _o('partido'),
  'Cosy': _or('acolhedor'),
  'Dusty': _o('poeirento'),
  'Smallest': (
    'mais pequeno',
    'mais pequena',
    'mais pequenos',
    'mais pequenas',
    false,
  ),
});

Map<String, N>? _brTable(NameKind kind) => switch (kind) {
  NameKind.object => brObjects,
  NameKind.area => brAreas,
  NameKind.place => brPlaces,
  NameKind.grid => brGrids,
  NameKind.trait => brTraits,
  NameKind.find => brFinds,
  NameKind.lost => brLost,
  NameKind.opening => brOpenings,
  NameKind.titleNoun => brTitleNouns,
  NameKind.titleAdjective => null,
};

/// The names, as Brazil says them. Portugal overrides [noun] and
/// [adjective] with its own tables first (pt_pt.dart).
mixin PtNames on WordingBase {
  /// The entry of [key], or null when there is none. With [place] (a
  /// setting's id, given for an area), the entry "place|key" when the
  /// table has one: a "Cabin" is a "cabana" in the forest and a "cabine"
  /// on the ship.
  N? noun(NameKind kind, String key, [String? place]) =>
      placed(_brTable(kind) ?? const <String, N>{}, key, place);

  /// The plural of object [key] a rule line says when a case has two or
  /// more of the kind ([brPlurals]; owner, 2026-12-07, problem 127), or
  /// null. Portugal overrides it for its own names.
  N? pluralNoun(String key) => brPlurals[key];

  /// The title adjective [key], or null.
  Adj? adjective(String key) => brTitleAdjectives[key];

  /// "em um" and "em uma" in Brazil, "num" and "numa" in Portugal.
  String emUm(N n) => 'em ${um(n)}';

  @override
  bool knows(NameKind kind, String key) => kind == NameKind.titleAdjective
      ? adjective(key) != null
      : noun(kind, key) != null;

  @override
  String name(NameKind kind, String key, {String? place}) =>
      kind == NameKind.titleAdjective
      ? (adjective(key)?.$1 ?? key)
      : (noun(kind, key, place)?.$1 ?? key);

  @override
  Map<String, String> forms(NameKind kind, String key, {String? place}) {
    if (kind == NameKind.titleAdjective) {
      final a = adjective(key);
      if (a == null) return <String, String>{'nome': key};
      return <String, String>{
        'masculino': a.$1,
        'feminino': a.$2,
        'masculino plural': a.$3,
        'feminino plural': a.$4,
        'lugar': a.$5 ? 'antes do nome' : 'depois do nome',
      };
    }
    final n = noun(kind, key, place);
    if (n == null) return <String, String>{'nome': key};
    final word = n.$1;
    return switch (kind) {
      NameKind.object => <String, String>{
        'um': '${um(n)} $word',
        'nenhum': '${nenhum(n)} $word',
        'em': '${emUm(n)} $word',
        'o': '${artigo(n)} $word',
      },
      NameKind.opening => <String, String>{
        'um': '${um(n)} $word',
        'nenhum': '${nenhum(n)} $word',
      },
      NameKind.area => <String, String>{
        'em': '${contrair('em', artigo(n))} $word',
      },
      NameKind.grid => <String, String>{'nome': word},
      NameKind.trait => <String, String>{
        'com': 'com $word',
        'sem': 'sem $word',
      },
      NameKind.find || NameKind.lost => <String, String>{
        'o': '${artigo(n)} $word',
        'de': '${contrair('de', artigo(n))} $word',
        'para': 'para ${artigo(n)} $word',
        'ficha': capital(word),
      },
      NameKind.place => <String, String>{'nome': word},
      NameKind.titleNoun => <String, String>{
        'o': '${artigo(n)} $word',
        'título': titleOf(n, brTitleAdjectives['Curious']!),
      },
      NameKind.titleAdjective => <String, String>{'nome': word},
    };
  }

  /// "A poltrona curiosa", "A última chave", "As algemas perdidas".
  String titleOf(N n, Adj a) {
    final form = isFem(n)
        ? (isPlural(n) ? a.$4 : a.$2)
        : (isPlural(n) ? a.$3 : a.$1);
    final art = capital(artigo(n));
    return a.$5 ? '$art $form ${n.$1}' : '$art ${n.$1} $form';
  }

  @override
  String titleFrom(String adjective, String noun) {
    final n = this.noun(NameKind.titleNoun, noun);
    final a = this.adjective(adjective);
    if (n == null || a == null) return 'The $adjective $noun';
    return titleOf(n, a);
  }
  /// "O rubi curioso na Padaria" (GEN-033; draft, TODO 142).
  @override
  String titleIn(String title, String area) {
    final n = noun(NameKind.area, area);
    if (n == null) return '$title ($area)';
    return '$title ${contrair('em', artigo(n))} ${n.$1}';
  }

}
