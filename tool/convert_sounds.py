"""Turns the owner's sound files into the game's: sounds/ -> assets/sounds/.

  py -3 tool/convert_sounds.py            convert what is in sounds/
  py -3 tool/convert_sounds.py --check    only say what is there and what is missing

The owner makes the effects (docs/features/Sound.md has the list and the
prompts are in output/prompts/all_sfx_prompts.txt) and saves them in sounds/ at
the root of the repository under the effect's name, in whatever format the
generator gives: sounds/place.mp3, sounds/hint_open.wav ...

Each becomes assets/sounds/<name>.wav: mono, 22050 Hz, 16 bit, silence cut
from both ends, at most 3 seconds, peak brought to -3 dB. WAV because every
platform plays it without a decoder (an iPhone plays no Ogg), a short effect
starts with no delay, and at this rate a second of it is 44 KB.

Needs ffmpeg on the PATH. Without it the files are copied as they are (the
game also plays .mp3, .ogg and .m4a) and this says so.

The names are read from lib/services/sounds.dart, so the list cannot fall
behind the game. A file in sounds/ that is no effect's name is reported and
left alone.
"""
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "sounds"
TARGET = ROOT / "assets" / "sounds"
ENDINGS = (".wav", ".mp3", ".ogg", ".m4a", ".flac", ".aiff", ".aif")


def effect_names():
    code = (ROOT / "lib" / "services" / "sounds.dart").read_text(encoding="utf-8")
    body = code.split("enum Sfx {", 1)[1].split("const Sfx(", 1)[0]
    # An effect may carry arguments after its name ('right', volume: 0.8, ...).
    return re.findall(r"\w+\(\s*'([a-z_]+)'", body)


def main():
    check = "--check" in sys.argv
    names = effect_names()
    found = {}
    strangers = []
    if SOURCE.is_dir():
        for path in sorted(SOURCE.iterdir()):
            if path.suffix.lower() not in ENDINGS:
                continue
            if path.stem in names:
                found.setdefault(path.stem, path)
            else:
                strangers.append(path.name)
    missing = [n for n in names if n not in found]
    print("%d effects; %d have a file in sounds/, %d do not" % (len(names), len(found), len(missing)))
    if missing:
        print("missing: " + ", ".join(missing))
    if strangers:
        print("not the name of an effect, left alone: " + ", ".join(strangers))
    if check or not found:
        return
    TARGET.mkdir(parents=True, exist_ok=True)
    ffmpeg = shutil.which("ffmpeg")
    if ffmpeg is None:
        print("ffmpeg is not on the PATH: the files are copied as they are")
    for name, path in found.items():
        for old in TARGET.glob(name + ".*"):
            old.unlink()
        if ffmpeg is None:
            shutil.copyfile(path, TARGET / (name + path.suffix.lower()))
            continue
        out = TARGET / (name + ".wav")
        # Cut the silence at both ends, bring the peak to -3 dB, one channel,
        # 22050 Hz, 16 bit, three seconds at most.
        chain = (
            "silenceremove=start_periods=1:start_threshold=-50dB,"
            "areverse,silenceremove=start_periods=1:start_threshold=-50dB,areverse,"
            "loudnorm=I=-16:TP=-3:LRA=11"
        )
        done = subprocess.run(
            [ffmpeg, "-y", "-loglevel", "error", "-i", str(path), "-af", chain,
             "-ac", "1", "-ar", "22050", "-sample_fmt", "s16", "-t", "3", str(out)],
            capture_output=True, text=True)
        if done.returncode != 0:
            print("could not convert %s: %s" % (path.name, done.stderr.strip()[:200]))
            continue
        print("%s -> assets/sounds/%s (%d KB)" % (path.name, out.name, out.stat().st_size // 1024))


if __name__ == "__main__":
    main()
