/// How a place lays out its areas on the grid (GEN-089; TODO 330 and 331;
/// owner, 2026-12-10, evening: rooms "rectangular, preferably, or
/// L-shaped", "the Hall should connect rooms", the train "long rectangular
/// 'train cars' that start with the engine", "each area should have its
/// own arrangement concept that we could enforce through specification,
/// implementation and test").
///
/// Pure data, no imports: `settings.dart` names a place's plan and the
/// generator (`drawScene`, lib/gen/gen_scene.dart) draws by it. The engine
/// never reads it (GEN-023): a plan changes where the rooms lie, never
/// what a clue means. A place with no plan grows its areas as it always
/// did, square by square from a seed ([OpenAir]).
library;

sealed class Layout {
  const Layout();
}

/// Areas grown square by square from random seeds, as every place was
/// drawn until the night of 2026-12-10: the open air, and every place
/// whose own plan is not built yet.
class OpenAir extends Layout {
  const OpenAir();
}

/// A ski resort (GEN-103; owner, 2026-12-13, concept C of
/// `output/scratch/more76/ski_resort.png`: "pylons as one-square objects in
/// a line from a Car Park (the Base Station renamed) to the Summit, the
/// cable drawn by code between them; the chairs hang still at their places,
/// slightly bobbing up and down like the trains ... a new area "Piste"
/// (groomed stripes, orange edge poles) from the Summit down").
///
/// The lift runs straight down one column (or along one row) from the
/// [summit] at the grid's edge to the [base] at the opposite edge: a [pylon]
/// on its first square and on every second square after it, its last
/// square a pylon too, so that there are always two or more; a [chair] on
/// every square between two pylons. The [piste] lies along the lift from
/// the square below the Summit to the square above the Car Park (two
/// squares wide on a grid eight or more across). Everything else grows as
/// in the open air, which it is: the doors are drawn as in an [OpenAir]
/// place. A grid that lacks the Summit or the Car Park (the second grid of
/// a case of two) grows as [OpenAir].
class Resort extends OpenAir {
  const Resort({
    this.summit = 'Summit',
    this.base = 'Car Park',
    this.piste = 'Piste',
    this.pylon = 'pylon',
    this.chair = 'ski chair',
  });
  final String summit;
  final String base;
  final String piste;
  final String pylon;
  final String chair;

  /// The kinds only the lift lays: no room is furnished with them.
  Set<String> get liftKinds => <String>{pylon, chair};
}

/// A building with a spine: the rooms indoors are rectangles (or an L
/// where a capped room leaves a corner) on the two sides of a narrow
/// corridor named [spine] (a Hall, a Lobby, a Stairwell), which touches
/// every room; the area outdoors is a band along one side of the grid.
/// Room sizes follow [weights] (a share each; a room not listed weighs
/// 1) and [caps] (the most squares a room takes: a garage for one car).
/// A place whose grid has no spine room lays its rooms side by side.
class House extends Layout {
  const House({
    this.spine = 'Hall',
    this.weights = const <String, int>{},
    this.caps = const <String, int>{},
    this.band = true,
    this.spineWidth = 1,
    this.stream,
  });
  final String spine;

  /// The area of water, when the place has one, that runs across the grid
  /// as a stream one square wide, from edge to edge, between two rows (or
  /// columns) of the plan where no room is cut, crossed by plank bridges
  /// (GEN-094; owner, 2026-12-11: "can't we have like a stream of width
  /// 1? ... top-down vertical, or left-right horizontal"). Null for none.
  final String? stream;
  final Map<String, int> weights;
  final Map<String, int> caps;

  /// Whether the areas outdoors form a band along one side of the grid
  /// (a house and its garden). False for a town (night of 2026-12-11): the
  /// spine is the street, outdoors, and the squares and parks are
  /// rectangles beside it like the buildings, at the ends of the rows so
  /// that they reach the grid's edge (GEN-054); every building has its own
  /// door onto the street and none joins another (GEN-091).
  final bool band;

  /// How wide the spine is on a grid seven deep or more: one square (a
  /// corridor) or two (a street).
  final int spineWidth;
}

/// A train station seen from above (GEN-100; owner, 2026-12-11, night, on
/// the mock boards `output/scratch/more35/`: "all four layouts", the
/// generator varying between them; all three trains become stations).
/// The train's track is two squares deep (owner, 2026-12-12, option A of
/// `output/scratch/more48/`: one square wide made the things in a car hard
/// to tell apart), down the grid or across it, an empty track beside it one
/// square deep; each car an area of its own, two squares wide and
/// [carLength] long ([shortCar] where that is what the track has left), the
/// [engine] two by two at the far end: its front line holds the [nose] (an
/// object of two squares nobody stands on), its back line the [cab] seat.
/// A track square no car stands on is no square at all (a cut-out of the
/// grid: rails as scenery, nobody stands there). The [building] rooms lie
/// across the tracks' end, the [platforms] beside the tracks, and whatever
/// is left (the other rooms of [building], the yard outdoors) beyond them.
class StationLayout extends Layout {
  const StationLayout({
    this.engine = 'Engine',
    this.nose = 'train nose',
    this.cab = 'driver seat',
    this.platforms = const <String>['Platform 1', 'Platform 2', 'Platform 3'],
    this.building = const <String>[
      'Ticket Hall',
      'Waiting Room',
      'Station Cafe',
      'Parcels',
      'Cloakroom',
    ],
    this.carLength = 3,
    this.shortCar = 2,
  });

  /// The area of the engine, two by two: the nose's line and the cab's.
  final String engine;

  /// The kind on the engine's front line (two squares), and the kind on one
  /// square of its cab.
  final String nose;
  final String cab;

  /// The areas outdoors beside the tracks, in their order across the grid
  /// (Platform 1 nearest the grid's first row or column).
  final List<String> platforms;

  /// The rooms of the station building; those the band across the tracks'
  /// end does not take stand beside the platforms (Parcels, the Cloakroom).
  final List<String> building;

  /// How many squares long a car is (two wide always): [carLength], or
  /// [shortCar] for one car more where the track has that much left after
  /// the long ones (2026-12-12; one square wide and two or three long
  /// until then).
  final int carLength;
  final int shortCar;
}

/// A place by the water: the [water] area is a band one square wide,
/// straight or turning once, reaching the grid's edge; the [bank] (when
/// the place has one) runs along it; the rooms named in [rect] are
/// rectangles; everything else grows as in the open air.
class Waterside extends Layout {
  const Waterside({
    required this.water,
    this.bank,
    this.rect = const <String>{},
  });
  final String water;
  final String? bank;
  final Set<String> rect;
}
