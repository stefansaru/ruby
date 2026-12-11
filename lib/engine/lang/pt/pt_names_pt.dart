/// Portuguese (Portugal): the names that are not Brazil's. Only the
/// differences are here; a key that is missing reads as in pt_names.dart.
///
/// Three kinds of difference: another word for the same thing ("autocarro"
/// for "ônibus", "comboio" for "trem", "casa de banho" for "banheiro",
/// "relvado" for "gramado"), another spelling ("Receção", "túlipa",
/// "telefónica", "metro"), and another habit ("Rés do chão" for "Térreo").
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

import '../words.dart';
import 'pt_names.dart';

/// The plurals of Portugal's own object names ([ptObjects]) that a rule
/// line can name, said when a case has two or more of the kind (owner,
/// 2026-12-07, problem 127; agent draft, TODO 142). Every other object
/// takes Brazil's ([brPlurals]).
const Map<String, N> ptPlurals = <String, N>{
  'armchair': ('cadeirões', 'mp'),
  'air mattress': ('colchões de ar', 'mp'),
  'beach grass': ('erva de duna', 'f'),
  'bin': ('caixotes do lixo', 'mp'),
  'blackboard': ('quadros de giz', 'mp'),
  'bunk berth': ('beliches de comboio', 'mp'),
  'bus': ('autocarros', 'mp'),
  'bush': ('arbustos de bagas', 'mp'),
  'cardboard box': ('caixas de cartão', 'fp'),
  'clothes rack': ('bengaleiros', 'mp'),
  'corner desk': ('secretárias de canto', 'fp'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'train seat': ('assentos de comboio', 'mp'),
  // The objects placed on 2026-12-11 (owner, by multiple choice): agent
  // drafts, Portugal's desk and waterfall.
  'long desk': ('secretárias compridas', 'fp'),
  'waterfall': ('cascatas', 'fp'),
  'fountain': ('fontes', 'fp'),
  'hedge': ('sebes', 'fp'),
  'street lamp': ('candeeiros de rua', 'mp'),
  // The lamps indoors (TODO 328, night of 2026-12-10): agent drafts.
  'floor lamp': ('candeeiros de pé', 'mp'),
  'reading lamp': ('candeeiros de leitura', 'mp'),
  'mat': ('colchões de ginástica', 'mp'),
  'reeds': ('caniçais', 'mp'),
  'seesaw': ('balancés', 'mp'),
  'service counter': ('guichés', 'mp'),
  'slide': ('escorregas', 'mp'),
  'swing': ('baloiços', 'mp'),
  'trough': ('manjedouras', 'fp'),
  'vanity unit': ('móveis de lavatório', 'mp'),
  'volleyball net': ('redes de voleibol', 'fp'),
  'wardrobe': ('roupeiros', 'mp'),
  'washing line': ('estendais', 'mp'),
  // The kinds the Steam Train and the Grand Hotel bring to Cats mode
  // (2026-12-11; agent draft, TODO 142).
  'pool table': ('mesas de bilhar', 'fp'),
  'lane rope': ('separadores de raia', 'mp'),
  'reception desk': ('balcões de receção', 'mp'),
};

const Map<String, N> ptObjects = <String, N>{
  // The everyday armchair of Portugal (ChatGPT final + Gemini, 2026-12-07,
  // open rows; Brazil's "poltrona" until then). "cadeirão" and "cadeira"
  // are two words (GEN-069).
  'armchair': ('cadeirão', 'm'),
  // The objects of input/new26 (owner's room audit, "Approve all",
  // 2026-12-05): agent drafts (TODO 142).
  'vanity unit': ('móvel de lavatório', 'm'),
  // Brazil's "poltrona dobrável" (ChatGPT + Gemini review, 2026-12-06:
  // "desdobrável" is unfolding; their "cadeira dobrável" would hold the
  // chair's "cadeira", GEN-069).
  'washstand': ('lavatório de pé', 'm'),
  // ChatGPT + Gemini review, 2026-12-06: 23 letters for about 22; Brazil's "balcão de expresso" ("balcão de café" would share "café" with the coffee sacks).
  'hedge': ('sebe', 'f'),
  'wardrobe': ('roupeiro', 'm'),
  'clothes rack': ('bengaleiro', 'm'),
  'corner desk': ('secretária de canto', 'f'),
  // agent draft 2026-12-11 (owner: no vague object names)
  'train seat': ('assento de comboio', 'm'),
  // The objects placed on 2026-12-11 (owner, by multiple choice): agent
  // drafts, Portugal's desk and waterfall (the area "Cascata").
  'long desk': ('secretária comprida', 'f'),
  'waterfall': ('cascata', 'f'),
  'bin': ('caixote do lixo', 'm'),
  'raft': ('jangada', 'f'),
  'volleyball net': ('rede de voleibol', 'f'),
  'surfboard': ('prancha de surf', 'f'),
  // A bed of reeds, "caniçal"; a "canavial" is of tall canes, sugar cane
  // first (ChatGPT review, 2026-12-07).
  'reeds': ('caniçal', 'm'),
  // A street lamp, English "street lamp" (2026-12-06; the name review:
  // "candeeiro de rua"); "candeeiro" alone is a lamp indoors. The lantern
  // on a post is the "lampião", as in Brazil (owner's ruling of 2026-12-06
  // on the name review): in Portugal a "lanterna" is first a torch.
  'street lamp': ('candeeiro de rua', 'm'),
  // The lamps indoors (TODO 328, night of 2026-12-10): agent drafts for the
  // native reader (TODO 142). A lamp indoors is a "candeeiro" in Portugal
  // (Brazil's "luminária" and "abajur"); not "candeeiro de mesa", which
  // would hold the "mesa" (GEN-069): "de leitura", as English "reading
  // lamp". The candle is Brazil's "vela".
  'floor lamp': ('candeeiro de pé', 'm'),
  'reading lamp': ('candeeiro de leitura', 'm'),
  // A thick gym mat: "colchão de ginástica" in Portugal (owner's ruling of
  // 2026-12-06 on the name review); Brazil's "colchonete".
  'mat': ('colchão de ginástica', 'm'),
  'display case': ('vitrina', 'f'),
  'service counter': ('guiché', 'm'),
  // The new kinds of the evening of 2026-12-02: agent drafts (TODO 183).
  'cargo pallet': ('palete de carga', 'f'),
  'beach grass': ('erva de duna', 'f'),
  'cardboard box': ('caixa de cartão', 'f'),
  'washing line': ('estendal', 'm'),
  // The new kinds of the evening of 2026-12-03: what Portugal says
  // differently (agent drafts, TODO 142).
  'bunk berth': ('beliche de comboio', 'm'),
  'luggage rack': ('porta-bagagens', 'm'),
  'reception desk': ('balcão de receção', 'm'),
  // ChatGPT + Gemini (second opinion), 2026-12-06: the pool's word;
  // "corda de pista" was a calque. "raia", not "pista", Portugal's word
  // for a hint (ChatGPT review, 2026-12-07).
  'lane rope': ('separador de raia', 'm'),
  'bus': ('autocarro', 'm'),
  'trough': ('manjedoura', 'f'),
  // Gemini + ChatGPT (second opinion), 2026-12-06: "quadro" alone is also
  // the lost painting.
  'blackboard': ('quadro de giz', 'm'),
  'pool table': ('mesa de bilhar', 'f'),
  'fountain': ('fonte', 'f'),
  'swing': ('baloiço', 'm'),
  'slide': ('escorrega', 'm'),
  'seesaw': ('balancé', 'm'),
  'vase': ('jarra', 'f'),
  'postbox': ('marco do correio', 'm'),
  'screen': ('ecrã', 'm'),
  'locker': ('cacifo', 'm'),
  'speaker': ('altifalante', 'm'),
  'tent': ('tenda', 'f'),
  'phone box': ('cabine telefónica', 'f'),
  // Drawn as a chair lift (owner, 2026-12-04).
  'ski lift': ('telecadeira', 'f'),
  // Brazil's "arbusto de frutinhas" (owner, 2026-12-06 (review
  // walkthrough)): Portugal keeps "bagas".
  'bush': ('arbusto de bagas', 'm'),
  // Brazil's "colchão inflável" (ChatGPT + Gemini (second opinion),
  // 2026-12-06) is not Portugal's spelling ("insuflável"): Portugal keeps
  // its word.
  'air mattress': ('colchão de ar', 'm'),
  // The modern Engine (2026-12-04): agent draft (TODO 142).
  'control console': ('consola de comando', 'f'),
};

const Map<String, N> ptAreas = <String, N>{
  // A room of a ship is a "camarote" in Portugal ("cabine" in Brazil);
  // the entrance hall of a museum an "átrio" ("saguão" in Brazil).
  'ship|Cabin': ('Camarote', 'm'),
  'museum|Hall': ('Átrio', 'm'),
  'Bathroom': ('Casa de Banho', 'f'),
  'Pier': ('Pontão', 'm'),
  'Cave': ('Gruta', 'f'),
  'Pond': ('Lago', 'm'),
  'Sleeper': ('Carruagem-cama', 'f'),
  'Luggage Car': ('Furgão', 'm'),
  // Problem 80 (2026-12-04): no area shares a word with an object of its
  // place (agent draft, TODO 142). The Tents are Brazil's "Acampamento"
  // since 2026-12-06 (owner's ruling on the name review; "Clareira" here
  // until then).
  'Dunes': ('Colinas', 'fp'),
  'Boat House': ('Barracão', 'm'),
  'Kiosk Corner': ('Passeio', 'm'),
  // ChatGPT + Gemini review, 2026-12-06: "Patinagem" is the skating, not the rink; Brazil's "Rinque".
  'Lobby': ('Átrio', 'm'),
  'Suite': ('Suite', 'f'),
  'Lawn': ('Relvado', 'm'),
  'Playground': ('Parque Infantil', 'm'),
  'Porch': ('Alpendre', 'm'),
  // Problem 108 (owner, 2026-12-05): a balcony is a "varanda" in Portugal,
  // a "sacada" in Brazil, where "varanda" is the porch.
  'Balcony': ('Varanda', 'f'),
  'Store Room': ('Armazém', 'm'),
  'Loading Bay': ('Cais de Carga', 'm'),
  'Sleigh Shed': ('Depósito', 'm'),
  // owner, 2026-12-06 (review walkthrough): "Lagoa Gelada", allowed beside
  // the ice hole (TODO 259 (a)).
  'Frozen Pond': ('Lagoa Gelada', 'f'),
  // The streams in Portugal's words (GEN-094, 2026-12-11; agent drafts).
  'Stream': ('Ribeiro', 'm'),
  // "Congelado": the ice hole's word is "gelo" (GEN-069).
  'Frozen Stream': ('Ribeiro Congelado', 'm'),
  'Post Office': ('Correios', 'mp'),
  'Inn': ('Estalagem', 'f'),
  'Meeting Room': ('Sala de Reuniões', 'f'),
  'Reception': ('Receção', 'f'),
  'Lounge': ('Sala de Convívio', 'f'),
  'Stands': ('Bancada', 'f'),
  'Snack Bar': ('Snack-bar', 'm'),
  'Commentary Box': ('Cabine de Comentários', 'f'),
  'Laundry': ('Lavandaria', 'f'),
  // The Roof Terrace is Brazil's "Terraço" since 2026-12-06.
  // The Courtyard is Brazil's "Pátio" (ChatGPT review + agent, 2026-12-06; 14 letters).
  'Cellar': ('Cave', 'f'),
  'Terrace': ('Esplanada', 'f'),
  'Tulip Beds': ('Jardim de Túlipas', 'm'), // GEN-076, 2026-12-05
  'Potting Shed': ('Barracão', 'm'),
  'Food Court': ('Zona de Restauração', 'f'),
  'Campsite': ('Parque de Campismo', 'm'),
  'Ticket Gate': ('Bilheteira', 'f'),
  'Waterfall': ('Cascata', 'f'),
  'Lamp Shop': ('Loja de Candeeiros', 'f'),
  'Main Road': ('Estrada Principal', 'f'),
  'Sweet Shop': ('Doçaria', 'f'),
  'Bus Stop': ('Paragem', 'f'),
  'Green': ('Relvado', 'm'),
  'Tube Station': ('Metro', 'm'),
  'Christmas Market': ('Mercado', 'm'),
  // ChatGPT + Gemini (second opinion), 2026-12-06: 16 letters for a tab of
  // about 12; "na Câmara" is Portugal's own way to say it.
  'Town Hall': ('Câmara', 'f'),
  'Chocolate Shop': ('Chocolataria', 'f'),
  // The Skating Rink is Brazil's "Rinque" (ChatGPT review + agent, 2026-12-06; 18 letters).
  'Tram Stop': ('Paragem do Elétrico', 'f'),
  'Department Store': ('Grandes Armazéns', 'mp'),
  'Coffee House': ('Cafetaria', 'f'),
  // The Rooftop Garden is Brazil's "Jardim" (ChatGPT review + agent, 2026-12-06; 17 letters).
  // ChatGPT review + agent, 2026-12-06 (16 letters).
  'Station Hall': ('Átrio', 'm'),
  // Brazil's "Sala do Sono" since 2026-12-06; "sesta" is Portugal's word.
  'Nap Room': ('Sala da Sesta', 'f'),
  // Brazil's "Sala" and "1ª/2ª Classe" since the second opinion of
  // 2026-12-06 (ChatGPT + Gemini): Portugal keeps its names ("Saleta" is
  // Portugal's word; Portugal writes "1.ª").
  'Parlour': ('Saleta', 'f'),
  // The ChatGPT review of 2026-12-07 proposed "1.ª Classe" (10 letters
  // for a tab of about 12): it lets other titles fit 42 letters and so
  // changes the packs (GEN-033); listed for the owner.
  'First Class': ('Primeira Classe', 'f'),
  'Second Class': ('Segunda Classe', 'f'),
  'Rental Hut': ('Cabana de Aluguer', 'f'),
  'Fir Forest': ('Floresta de Abetos', 'f'),
  'Summit': ('Cume', 'm'),
  'Shed': ('Barracão', 'm'),
  // 2026-12-02 (draft, TODO 142).
  'Snowy Lawn': ('Relvado', 'm'),
  'Snowy Path': ('Caminho', 'm'),
  // "Encosta dos Trenós" until 2026-12-06: see Brazil's "Ladeira".
  'Sledge Hill': ('Encosta', 'f'),
};

const Map<String, N> ptPlaces = <String, N>{
  'farm': ('Quinta', 'f'),
  'train': ('Comboio', 'm'),
  'village': ('Aldeia', 'f'),
  'police': ('Esquadra', 'f'),
  'wintertown': ('Vila de Inverno', 'f'),
  'frozenlake': ('Lago Gelado', 'm'),
  // 2026-12-02 (draft, TODO 142).
  'snowtrain': ('Comboio da Neve', 'm'),
  // The Vintage places (2026-12-11; agent draft, TODO 142).
  'train_vintage': ('Comboio a Vapor', 'm'),
  'farm_cat': ('Quinta', 'f'),
  'grandma': ('Casa da Avó', 'f'),
};

/// The British "Ground Floor" is the "Rés do chão"; the British "First
/// Floor" is the "Primeiro Andar", as in Portugal.
const Map<String, N> ptGrids = <String, N>{
  'East Woods': ('Bosque Este', 'm'),
  'Farmyard': ('Pátio da Quinta', 'm'),
  // Without hyphens since the 1990 agreement, as "objeto" and "receção" here (Gemini review + agent, 2026-12-06).
  'Ground Floor': ('Rés do chão', 'm'),
  'Front Cars': ('Carruagens da Frente', 'fp'),
  'Rear Cars': ('Carruagens de Trás', 'fp'),
  'Lakeside': ('Margem do Lago', 'f'),
  'Toy Floor': ('Piso dos Brinquedos', 'm'),
  'Packing Floor': ('Piso das Embalagens', 'm'),
  'Upper Village': ('Aldeia de Cima', 'f'),
  'Lower Village': ('Aldeia de Baixo', 'f'),
  'Lower Floors': ('Pisos de Baixo', 'mp'),
  'Upper Floors': ('Pisos de Cima', 'mp'),
  'Far Field': ('Campo do Fundo', 'm'),
  'East Oasis': ('Oásis Este', 'm'),
  // The English "Old Town" (owner, 2026-12-08); Brazil's "Centro
  // Histórico".
  'Uptown': ('Cidade Velha', 'f'),
};

const Map<String, N> ptFinds = <String, N>{
  'mouse': ('rato', 'm'),
  // 2026-12-02, agent draft (TODO 142): Portugal's words.
  'piggy_bank': ('mealheiro', 'm'),
  // "de brinquedo", not "de brincar" (tutorial audit pt-PT, 2026-12-03).
  'toy_bird': ('passarinho de brinquedo', 'm'),
  'collar_bell': ('guizo da coleira', 'm'),
  // ChatGPT + Gemini (second opinion), 2026-12-06: "guloseimas" are
  // sweets, not cat treats.
  'treat_bag': ('saco de petiscos', 'm'),
  // Always plural in Portugal (ChatGPT + Gemini review, 2026-12-06).
  'sardine_tin': ('lata de sardinhas', 'f'),
};

const Map<String, N> ptLost = <String, N>{
  'present': ('prenda', 'f'),
  // "coroa de Natal": a round wreath, a "grinalda" hangs (all four, open
  // rows of 2026-12-07). Undone that day because it made Christmas titles
  // of 43 to 46 letters (GEN-033); applied with the packs made again
  // (owner, 2026-12-08: "Apply all, remake packs").
  'wreath': ('coroa de Natal', 'f'),
  // "de brinquedo", not "de brincar" (tutorial audit pt-PT, 2026-12-03).
  'toy_train': ('comboio de brinquedo', 'm'),
  'toy_drum': ('tambor de brinquedo', 'm'),
  // ChatGPT + Gemini (second opinion), 2026-12-06: "bengala doce" read as
  // translated (Brazil keeps it).
  'candy_cane': ('bengala de açúcar', 'f'),
};

const Map<String, N> ptTitleNouns = <String, N>{
  // What is lost (2026-12-03, GEN-033; draft, TODO 142).
  'Piggy Bank': ('mealheiro', 'm'),
  'Teacup': ('chávena', 'f'),
  'Saucepan': ('tacho', 'm'),
  'Blanket': ('manta', 'f'),
  'Postcard': ('postal', 'm'),
  'Trail': ('trilho', 'm'),
  'Fern': ('feto', 'm'),
  'Tram': ('elétrico', 'm'),
  'Pavement': ('passeio', 'm'),
  'Pitchfork': ('forquilha', 'f'),
  'Egg Basket': ('cesto de ovos', 'm'),
  'Blackboard': ('quadro', 'm'),
  'Homework': ('trabalho de casa', 'm'),
  'Register': ('livro de ponto', 'm'),
  'Ticket': ('bilhete', 'm'),
  'Carriage': ('carruagem', 'f'),
  'Berth': ('beliche', 'm'),
  'Luggage Rack': ('porta-bagagens', 'm'),
  'Gangway': ('passadiço', 'm'),
  'Sleeping Bag': ('saco-cama', 'm'),
  'Flask': ('termo', 'm'),
  'Guy Rope': ('corda da tenda', 'f'),
  'Suite': ('suite', 'f'),
  'Minibar': ('minibar', 'm'),
  'Kite': ('papagaio de papel', 'm'),
  'Ice Cream': ('gelado', 'm'),
  'Display Case': ('vitrina', 'f'),
  'Ticket Stub': ('talão', 'm'),
  'Password': ('palavra-passe', 'f'),
  'Laptop': ('portátil', 'm'),
  'Stapler': ('agrafador', 'm'),
  'Spreadsheet': ('folha de cálculo', 'f'),
  'Headset': ('auscultadores', 'mp'),
  'Backup': ('cópia de segurança', 'f'),
  'Controller': ('comando', 'm'),
  'Final Round': ('ronda final', 'f'),
  'Team Jersey': ('camisola da equipa', 'f'),
  'Scoreboard': ('marcador', 'm'),
  'Replay': ('repetição', 'f'),
  'Wildcard': ('jóquer', 'm'),
  'Letterbox': ('caixa do correio', 'f'),
  'Landlord': ('senhorio', 'm'),
  'Lift': ('ascensor', 'm'),
  'Buzzer': ('intercomunicador', 'm'),
  'Washing Line': ('estendal', 'm'),
  'Poodle': ('caniche', 'm'),
  'Eclair': ('éclair', 'm'),
  'Metro Ticket': ('bilhete de metro', 'm'),
  'Waiter': ('empregado de mesa', 'm'),
  'Menu': ('ementa', 'f'),
  'Tulip': ('túlipa', 'f'),
  'Bouquet': ('ramo de flores', 'm'),
  'Wreath': ('coroa de Natal', 'f'), // owner, 2026-12-08, as the lost thing
  'Armchair': ('cadeirão', 'm'),
  'Tambourine': ('pandeireta', 'f'),
  'Headliner': ('cabeça de cartaz', 'm'),
  'Vine': ('liana', 'f'),
  'Jaguar': ('jaguar', 'm'),
  'Spice Jar': ('frasco de especiarias', 'm'),
  'Samosa': ('chamuça', 'f'),
  'Spice Box': ('caixa de especiarias', 'f'),
  'Double-Decker': ('autocarro de dois andares', 'm'),
  'Raincoat': ('gabardina', 'f'),
  'Marmalade': ('doce de laranja', 'm'),
  'Present': ('prenda', 'f'),
  'Toy Train': ('comboio', 'm'),
  'Toy Drum': ('tambor', 'm'),
  // 2026-12-02, the cats' finds (draft, TODO 142).
  'Toy Bird': ('passarinho', 'm'),
  'Collar Bell': ('sininho', 'm'),
  'Cat Treat Bag': ('guloseima', 'f'),
  // As the find (ChatGPT + Gemini review, 2026-12-06).
  'Sardine Tin': ('lata de sardinhas', 'f'),
  // Problem 108 (2026-12-05): Portugal's balcony, as its area.
  'Balcony': ('varanda', 'f'),
};

/// Portugal's table for [kind], or null when it has no difference there.
Map<String, N>? ptTable(NameKind kind) => switch (kind) {
  NameKind.object => ptObjects,
  NameKind.area => ptAreas,
  NameKind.place => ptPlaces,
  NameKind.grid => ptGrids,
  NameKind.find => ptFinds,
  NameKind.lost => ptLost,
  NameKind.titleNoun => ptTitleNouns,
  NameKind.trait || NameKind.opening || NameKind.titleAdjective => null,
};
