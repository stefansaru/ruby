Sound effects of the game, one file per effect, named as lib/services/sounds.dart
names them (place.wav, hint_open.wav ...). Since 2026-12-11 all of them are made by code,
as one family, by

  py -3 tool/make_sounds.py

(Python standard library only). Do not edit them by hand: change the script and run it
again. An effect without a file is silent. See docs/Sound.md, section 9.
