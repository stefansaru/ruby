/// Portuguese (Portugal): the names that are not Brazil's. Only the
/// differences are here; a key that is missing reads as in pt_names.dart.
///
/// Three kinds of difference: another word for the same thing ("autocarro"
/// for "ônibus", "comboio" for "trem", "casa de banho" for "banheiro",
/// "relvado" for "gramado"), another spelling ("Receção", "túlipa",
/// "telefónica", "metro"), and another habit ("Rés-do-chão" for "Térreo").
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

import '../words.dart';
import 'pt_names.dart';

const Map<String, N> ptObjects = <String, N>{
  // The objects of input/new26 (owner's room audit, "Approve all",
  // 2026-12-05): agent drafts (TODO 142).
  'vanity unit': ('móvel de lavatório', 'm'),
  'camp chair': ('poltrona desdobrável', 'f'),
  'washstand': ('lavatório de pé', 'm'),
  'coffee bar': ('balcão de café expresso', 'm'),
  'hedge': ('sebe', 'f'),
  'wardrobe': ('roupeiro', 'm'),
  'clothes rack': ('bengaleiro', 'm'),
  'corner desk': ('secretária de canto', 'f'),
  'desk': ('secretária', 'f'),
  'bin': ('caixote do lixo', 'm'),
  'raft': ('jangada', 'f'),
  'volleyball net': ('rede de voleibol', 'f'),
  'surfboard': ('prancha de surf', 'f'),
  'reeds': ('canavial', 'm'),
  'lamp': ('candeeiro', 'm'),
  'lantern': ('lanterna', 'f'),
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
  'lane rope': ('corda de pista', 'f'),
  'bus': ('autocarro', 'm'),
  'trough': ('manjedoura', 'f'),
  'blackboard': ('quadro', 'm'),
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
  // place (agent draft, TODO 142).
  'Tents': ('Clareira', 'f'),
  'Dunes': ('Colinas', 'fp'),
  'Boat House': ('Barracão', 'm'),
  'Kiosk Corner': ('Passeio', 'm'),
  'Ice Rink': ('Patinagem', 'f'),
  'Lobby': ('Átrio', 'm'),
  'Suite': ('Suite', 'f'),
  'Lawn': ('Relvado', 'm'),
  'Playground': ('Parque Infantil', 'm'),
  'Porch': ('Alpendre', 'm'),
  'Store Room': ('Armazém', 'm'),
  'Loading Bay': ('Cais de Carga', 'm'),
  'Sleigh Shed': ('Depósito', 'm'),
  'Frozen Pond': ('Lagoa', 'f'),
  'Post Office': ('Correios', 'mp'),
  'Inn': ('Estalagem', 'f'),
  'Meeting Room': ('Sala de Reuniões', 'f'),
  'Reception': ('Receção', 'f'),
  'Lounge': ('Sala de Convívio', 'f'),
  'Stands': ('Bancada', 'f'),
  'Snack Bar': ('Snack-bar', 'm'),
  'Commentary Box': ('Cabine de Comentários', 'f'),
  'Laundry': ('Lavandaria', 'f'),
  'Roof Terrace': ('Terraço', 'm'),
  'Courtyard': ('Pátio Interior', 'm'),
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
  'Town Hall': ('Câmara Municipal', 'f'),
  'Chocolate Shop': ('Chocolataria', 'f'),
  'Skating Rink': ('Pista de Patinagem', 'f'),
  'Tram Stop': ('Paragem do Elétrico', 'f'),
  'Department Store': ('Grandes Armazéns', 'mp'),
  'Coffee House': ('Cafetaria', 'f'),
  'Rooftop Garden': ('Jardim do Terraço', 'm'),
  'Station Hall': ('Átrio da Estação', 'm'),
  'Rental Hut': ('Cabana de Aluguer', 'f'),
  'Fir Forest': ('Floresta de Abetos', 'f'),
  'Summit': ('Cume', 'm'),
  'Shed': ('Barracão', 'm'),
  // 2026-12-02 (draft, TODO 142).
  'Snowy Lawn': ('Relvado', 'm'),
  'Snowy Path': ('Caminho', 'm'),
  'Sledge Hill': ('Encosta dos Trenós', 'f'),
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
  'farm_cat': ('Quinta', 'f'),
  'grandma': ('Casa da Avó', 'f'),
};

/// The British "Ground Floor" is the "Rés-do-chão"; the British "First
/// Floor" is the "Primeiro Andar", as in Portugal.
const Map<String, N> ptGrids = <String, N>{
  'East Woods': ('Bosque Este', 'm'),
  'Farmyard': ('Pátio da Quinta', 'm'),
  'Ground Floor': ('Rés-do-chão', 'm'),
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
};

const Map<String, N> ptFinds = <String, N>{
  'mouse': ('rato', 'm'),
  // 2026-12-02, agent draft (TODO 142): Portugal's words.
  'piggy_bank': ('mealheiro', 'm'),
  // "de brinquedo", not "de brincar" (tutorial audit pt-PT, 2026-12-03).
  'toy_bird': ('passarinho de brinquedo', 'm'),
  'collar_bell': ('guizo da coleira', 'm'),
  'treat_bag': ('saquinho de guloseimas', 'm'),
};

const Map<String, N> ptLost = <String, N>{
  'present': ('prenda', 'f'),
  'wreath': ('grinalda', 'f'),
  // "de brinquedo", not "de brincar" (tutorial audit pt-PT, 2026-12-03).
  'toy_train': ('comboio de brinquedo', 'm'),
  'toy_drum': ('tambor de brinquedo', 'm'),
};

const Map<String, N> ptTitleNouns = <String, N>{
  // What is stolen (2026-12-03, GEN-033; draft, TODO 142).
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
  'Wreath': ('grinalda', 'f'),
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
