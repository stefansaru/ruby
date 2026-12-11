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

/// A train: the cars are rectangles of equal depth in a row along the
/// grid's longer side, the [engine] at one end, with one or two bands of
/// the outdoors beside them (a platform, a wood, a shore, a meadow).
class TrainLayout extends Layout {
  const TrainLayout({
    this.engine = 'Engine',
    this.platform = 'Platform',
    this.carWidth = 2,
  });
  final String engine;

  /// The area outdoors the train's one door outside opens onto.
  final String platform;

  /// About how many squares along the train one car takes.
  final int carWidth;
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
