"""Makes every effect of the game start and end at silence (APP-UX-030).

  py -3 tool/clean_sounds.py            clean assets/sounds/*.wav
  py -3 tool/clean_sounds.py --check    only print each file's first and last sample

Owner, 2026-12-05: "The SFX sounds weird ... We should ensure a clean start of
the app, board, etc. wherever sounds are played, to sound clean." 17 of the 27
files started or ended on a sample far from zero (place -0.38 of full scale,
toggle_off +0.57, button +0.41 ...): the speaker jumps there at once, which is
heard as a click on top of the effect.

What it does, once per file:

- keeps the original in output/sounds_original_2026-12-05/ (only if no copy is
  there yet: the first run's files are the originals);
- gives the file a short fade in and out, a half cosine of 4 ms (8 ms when the
  edge is louder than a quarter of full scale, so that the fade itself is no
  thump), so the first and the last sample are 0;
- writes it back in the same format (22050 Hz, mono, 16 bit). Nothing else is
  changed: not the loudness, not the length.

Running it again changes nothing: a file that is the faded original is left
alone, and the fade is always made from the kept original. A file that is in
neither form (the owner dropped in a new one with tool/convert_sounds.py) is
faded in place unless it already starts and ends at 0.
"""
import math
import shutil
import sys
import wave
from array import array
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOUNDS = ROOT / "assets" / "sounds"
ORIGINALS = ROOT / "output" / "sounds_original_2026-12-05"
FULL = 32768.0

# The fade, in ms: the short one, and the longer one for a loud edge.
SHORT_MS = 4
LONG_MS = 8
LOUD_EDGE = 0.25


def read(path):
    with wave.open(str(path), "rb") as w:
        params = w.getparams()
        if params.sampwidth != 2 or params.nchannels != 1:
            raise SystemExit("%s: not 16-bit mono (%r)" % (path.name, params))
        data = array("h")
        data.frombytes(w.readframes(params.nframes))
    if sys.byteorder == "big":
        data.byteswap()
    return params, data


def write(path, params, data):
    out = array("h", data)
    if sys.byteorder == "big":
        out.byteswap()
    with wave.open(str(path), "wb") as w:
        w.setnchannels(params.nchannels)
        w.setsampwidth(params.sampwidth)
        w.setframerate(params.framerate)
        w.writeframes(out.tobytes())


def fade_length(edge, rate):
    ms = LONG_MS if abs(edge) / FULL > LOUD_EDGE else SHORT_MS
    return max(2, int(round(rate * ms / 1000.0)))


def faded(params, data):
    """The samples with a half-cosine fade in and out; ends exactly 0."""
    out = array("h", data)
    n = len(out)
    if n == 0:
        return out
    rate = params.framerate
    into = min(fade_length(out[0], rate), n)
    outof = min(fade_length(out[-1], rate), n)
    for i in range(into):
        gain = 0.5 - 0.5 * math.cos(math.pi * i / into)
        out[i] = int(round(out[i] * gain))
    for i in range(outof):
        gain = 0.5 - 0.5 * math.cos(math.pi * i / outof)
        j = n - 1 - i
        out[j] = int(round(out[j] * gain))
    return out


def edges(data):
    if not data:
        return 0.0, 0.0
    return data[0] / FULL, data[-1] / FULL


def main():
    check = "--check" in sys.argv
    files = sorted(SOUNDS.glob("*.wav"))
    clicks = 0
    if not check:
        ORIGINALS.mkdir(parents=True, exist_ok=True)
    for path in files:
        params, data = read(path)
        first, last = edges(data)
        if max(abs(first), abs(last)) > 0.01:
            clicks += 1
        line = "%-18s first %+.3f  last %+.3f" % (path.stem, first, last)
        if check:
            print(line)
            continue
        kept = ORIGINALS / path.name
        if not kept.exists():
            shutil.copy2(path, kept)
        kept_params, kept_data = read(kept)
        clean = faded(kept_params, kept_data)
        if data == clean:
            print(line + "  already clean")
            continue
        if data == kept_data:
            write(path, kept_params, clean)
        elif data[0] == 0 and data[-1] == 0:
            print(line + "  a new file, already at silence")
            continue
        else:
            # A new file the owner dropped in: faded where it is.
            write(path, params, faded(params, data))
        _, now = read(path)
        a, b = edges(now)
        print(line + "  ->  first %+.3f  last %+.3f" % (a, b))
    print("%d files, %d of them %s an edge more than 1%% of full scale"
          % (len(files), clicks, "have" if check else "had"))


if __name__ == "__main__":
    main()
