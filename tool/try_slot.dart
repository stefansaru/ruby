// Tries one slot of a pack with its seed moved on by an offset, and says
// whether a case came out. For finding the seed of a slot that does not
// finish in reasonable time (the "Very hard" grids, docs/Levels.md): a
// caller runs this with a time limit and moves to the next offset.
//
//   dart run tool/try_slot.dart huge 33 0
//
// Two more forms, for the same kind of search:
//
//   dart run tool/try_slot.dart christmas expert 41 0   a Christmas slot
//   dart run tool/try_slot.dart cat huge 41 0           a Cats slot
//   dart run tool/try_slot.dart random huge 12345       a case made on
//                                                       request, one seed
//
// Prints "OK <ms> <draws>" and exits with 0, or "NONE" and exits with 2.

import 'dart:io';

import 'package:ruby/gen/gen_campaign.dart';
import 'package:ruby/gen/gen_case.dart';
import 'package:ruby/gen/gen_config.dart';

void main(List<String> args) {
  final GenConfig cfg;
  if (args[0] == 'random') {
    cfg = randomConfig(Tier.values.byName(args[1]), int.parse(args[2]));
  } else if (args[0] == catPack) {
    cfg = catSlot(
      Tier.values.byName(args[1]),
      int.parse(args[2]),
      reseed: int.parse(args[3]),
    );
  } else if (args[0] == christmasPack) {
    cfg = christmasSlot(
      Tier.values.byName(args[1]),
      int.parse(args[2]),
      reseed: int.parse(args[3]),
    );
  } else {
    cfg = campaignSlot(
      Tier.values.byName(args[0]),
      int.parse(args[1]),
      reseed: int.parse(args[2]),
    );
  }
  final watch = Stopwatch()..start();
  final out = generateCase(cfg);
  if (out.result == null) {
    stdout.writeln('NONE');
    exitCode = 2;
    return;
  }
  stdout.writeln('OK ${watch.elapsedMilliseconds} ${out.draws}');
}
