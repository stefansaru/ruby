"""Makes every sound effect of the game by code, as one family (docs/Sound.md).

Owner, 2026-12-11, evening: "I would aim for retro, vintage, low bit, simple,
soothing beeping sounds ... every interaction with the UI should have a soft
retro beep that is satisfactory, and pleasant". So every clip is built here from
the same few pieces: a 4-bit stepped triangle (the old consoles' soft voice) and
a softened pulse wave, short attacks and releases, pitches from one scale, steps
instead of smooth glides. No noise. Python standard library only (`wave`,
`math`, `struct`), so any machine with Python 3 can run it.

    py -3 tool/make_sounds.py                    # writes assets/sounds/*.wav
    py -3 tool/make_sounds.py --out DIR          # writes them into DIR instead
    py -3 tool/make_sounds.py --extras DIR       # also the alternatives, into DIR
    py -3 tool/make_sounds.py --measure DIR      # the table of any folder of clips

The format is the game's: 22 050 Hz, mono, 16 bit. Every clip starts sounding
within 5 ms (the first sample over -40 dBFS), starts and ends on silence, and is
brought to one loudness: its loudest 50 ms at LOUD_DB, its peak at most PEAK_DB.
The same run always writes the same bytes.
"""

import argparse
import math
import os
import struct
import sys
import wave

RATE = 22050
OVER = 4  # synthesised at four times the rate, filtered, then thinned
HI = RATE * OVER

LOUD_DB = -15.0  # RMS of the loudest 50 ms of every clip
PEAK_DB = -3.0  # no clip peaks above this
HEAD_DB = -40.0  # "sounding" means a sample above this (docs/Sound.md)

# The door pops: three of them may meet on one sample at 0.5 each, so their
# peak is set apart (sound_pacing_test: the sum of three between 0.8 and 0.9).
DOOR_PEAK = 0.56


def hz(midi):
    return 440.0 * 2 ** ((midi - 69) / 12)


# Note names of the one scale the family uses (C major), as MIDI numbers.
N = {}
for octave in range(2, 9):
    for name, step in (("C", 0), ("D", 2), ("E", 4), ("F", 5), ("G", 7),
                       ("A", 9), ("B", 11)):
        N[f"{name}{octave}"] = 12 * (octave + 1) + step


# -- voices -----------------------------------------------------------------

def tri4(phase):
    """A triangle in sixteen steps, as on the old consoles: soft, a little grainy."""
    p = phase % 1.0
    v = 1 - 4 * abs(p - 0.5)  # -1..1, starting at -1
    return round((v + 1) * 7.5) / 7.5 - 1


def pulse(duty):
    def f(phase):
        return 1.0 if phase % 1.0 < duty else -1.0
    return f


def bell(phase):
    """A triangle with a quiet inharmonic partial: a small glass bell."""
    return 0.75 * tri4(phase) + 0.25 * math.sin(2 * math.pi * phase * 2.76)


# -- one note ---------------------------------------------------------------

def note(buf, start_s, freq, dur_s, wave_fn=tri4, amp=1.0, attack=0.002,
         decay=None, release=0.015, glide_to=None, glide_steps=0, scoop=0.0,
         vibrato=0.0):
    """Adds one note into [buf] (samples at HI).

    The envelope: a straight attack, then a level that falls exponentially
    with time constant [decay] (or holds when None), then a half-cosine
    release over the last [release] seconds, so the note ends at zero.
    [glide_to]: the pitch moves to it in [glide_steps] equal steps (0: smooth).
    [scoop]: semitones below the pitch the note starts at, reached in 25 ms
    (a brass player's lip). [vibrato]: depth in semitones, at 5.5 Hz, from
    the note's second fifth on.
    """
    i0 = int(start_s * HI)
    n = int(dur_s * HI)
    need = i0 + n
    if len(buf) < need:
        buf.extend([0.0] * (need - len(buf)))
    phase = 0.0
    a = max(1, int(attack * HI))
    r = max(1, int(release * HI))
    for k in range(n):
        t = k / HI
        f = freq
        if glide_to is not None:
            x = k / n
            if glide_steps:
                x = min(glide_steps, int(x * (glide_steps + 1))) / glide_steps
            f = freq * (glide_to / freq) ** x
        if scoop and t < 0.025:
            f *= 2 ** (-scoop * (1 - t / 0.025) / 12)
        if vibrato and t > dur_s * 0.4:
            f *= 2 ** (vibrato * math.sin(2 * math.pi * 5.5 * t) / 12)
        phase += f / HI
        env = 1.0
        if k < a:
            env = k / a
        if decay is not None:
            env *= math.exp(-t / decay)
        if k >= n - r:
            env *= 0.5 * (1 + math.cos(math.pi * (k - (n - r)) / r))
        buf[i0 + k] += amp * env * wave_fn(phase)


def lowpass(xs, cutoff_hz, rate):
    """Two one-pole filters in a row: the square's edges rounded."""
    out = list(xs)
    c = 1 - math.exp(-2 * math.pi * cutoff_hz / rate)
    for _ in range(2):
        y = 0.0
        for i, x in enumerate(out):
            y += c * (x - y)
            out[i] = y
    return out


def finish(buf, cutoff=4500.0, peak=None):
    """From HI to RATE, filtered, levelled, edges on silence."""
    xs = lowpass(buf, cutoff, HI)
    xs = [sum(xs[i:i + OVER]) / OVER for i in range(0, len(xs) - OVER + 1, OVER)]
    # Levelled: the loudest 50 ms to LOUD_DB, the peak no higher than PEAK_DB.
    w = int(0.05 * RATE)
    sq = [x * x for x in xs]
    best = 0.0
    run = sum(sq[:w])
    best = run
    for i in range(w, len(sq)):
        run += sq[i] - sq[i - w]
        best = max(best, run)
    rms = math.sqrt(best / min(w, len(sq)))
    top = max(abs(x) for x in xs)
    if peak is not None:
        gain = peak / top
    else:
        gain = min(10 ** (LOUD_DB / 20) / rms, 10 ** (PEAK_DB / 20) / top)
    xs = [x * gain for x in xs]
    # The filter's ring after the last note: a 3 ms fade to zero, and zero
    # at both ends.
    f = int(0.003 * RATE)
    for k in range(f):
        xs[-1 - k] *= k / f
    xs[0] = 0.0
    xs.append(0.0)
    return xs


def write(path, xs):
    with wave.open(path, "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(RATE)
        w.writeframes(b"".join(
            struct.pack("<h", max(-32767, min(32767, round(x * 32767))))
            for x in xs))


# -- the clips ----------------------------------------------------------------

def seq(notes, gap=0.0, **kw):
    """Notes one after another: [(name, seconds), ...]."""
    buf = []
    t = 0.0
    for name, d in notes:
        note(buf, t, hz(N[name]), d, **kw)
        t += d + gap
    return buf


def c_tap():
    # one soft mid blip
    b = []
    note(b, 0, hz(N["G5"]), 0.045, decay=0.03, release=0.01)
    return finish(b)


def c_button():
    # one flat mid-low click, a softened pulse
    b = []
    note(b, 0, hz(N["C5"]), 0.04, wave_fn=pulse(0.5), decay=0.03, release=0.01)
    return finish(b, cutoff=3000)


def c_place():
    # placing a person: a two-note blip up, a fourth
    b = []
    note(b, 0, hz(N["G5"]), 0.06, wave_fn=pulse(0.5), release=0.008)
    note(b, 0.06, hz(N["C6"]), 0.12, wave_fn=pulse(0.5), decay=0.06)
    return finish(b, cutoff=3200)


def c_lift():
    # the same two notes, down
    b = []
    note(b, 0, hz(N["C6"]), 0.05, wave_fn=pulse(0.5), release=0.008)
    note(b, 0.05, hz(N["G5"]), 0.10, wave_fn=pulse(0.5), decay=0.05)
    return finish(b, cutoff=3200)


def c_right():
    # two notes up, a fifth, the second rings
    b = []
    note(b, 0, hz(N["G5"]), 0.08, release=0.01)
    note(b, 0.08, hz(N["D6"]), 0.24, decay=0.11)
    return finish(b)


def c_wrong():
    # a low soft "uh-uh": two triangle notes, the second a step lower
    b = []
    note(b, 0, hz(N["A3"]), 0.11, decay=0.2, release=0.02)
    note(b, 0.14, hz(N["G3"]), 0.16, decay=0.12, release=0.03)
    return finish(b)


def c_hint_open():
    # one high ping
    b = []
    note(b, 0, hz(N["E6"]), 0.25, decay=0.09)
    return finish(b)


def c_hint_step():
    # a dry tick
    b = []
    note(b, 0, hz(N["C6"]), 0.035, decay=0.02, release=0.008)
    return finish(b)


def c_hint_one_left():
    # four notes running up
    b = []
    for i, name in enumerate(("C6", "D6", "E6", "G6")):
        last = i == 3
        note(b, i * 0.06, hz(N[name]), 0.2 if last else 0.06,
             decay=0.08 if last else None, release=0.008)
    return finish(b)


def c_magnifier_pop():
    # a chirp up in six steps
    b = []
    note(b, 0, hz(N["G5"]), 0.16, glide_to=hz(N["G6"]), glide_steps=6,
         decay=0.12)
    return finish(b)


def c_magnifier_out():
    # the same chirp, down
    b = []
    note(b, 0, hz(N["G6"]), 0.16, glide_to=hz(N["G5"]), glide_steps=6,
         decay=0.12)
    return finish(b)


def c_target_found():
    # three notes up, the major chord, then held together (the game holds
    # this clip as ringing for its length: longer than 840 ms, docs/Sound.md)
    b = []
    for i, name in enumerate(("C5", "E5", "G5")):
        t = i * 0.11
        note(b, t, hz(N[name]), 0.95 - t, decay=0.35, amp=0.6, release=0.05)
    note(b, 0.33, hz(N["C6"]), 0.62, decay=0.3, amp=0.5, release=0.05)
    return finish(b)


def c_case_solved():
    # a short rising arpeggio, the top held over its chord
    b = []
    names = ("C5", "E5", "G5", "C6", "E6")
    for i, name in enumerate(names):
        note(b, i * 0.08, hz(N[name]), 0.08, wave_fn=pulse(0.25),
             amp=0.8, release=0.01)
    t = len(names) * 0.08
    note(b, t, hz(N["G6"]), 0.85, wave_fn=pulse(0.25), amp=0.6, decay=0.4,
         vibrato=0.12, release=0.08)
    note(b, t, hz(N["C5"]), 0.85, amp=0.5, decay=0.4, release=0.08)
    note(b, t, hz(N["E5"]), 0.85, amp=0.4, decay=0.4, release=0.08)
    return finish(b, cutoff=3500)


def c_menu_open():
    b = seq([("E5", 0.05), ("A5", 0.08)], release=0.008)
    return finish(b)


def c_menu_close():
    b = seq([("A5", 0.05), ("E5", 0.08)], release=0.008)
    return finish(b)


def c_toggle_on():
    b = []
    note(b, 0, hz(N["C5"]), 0.05, wave_fn=pulse(0.5), release=0.008)
    note(b, 0.05, hz(N["C6"]), 0.08, wave_fn=pulse(0.5), decay=0.05)
    return finish(b, cutoff=3000)


def c_toggle_off():
    b = []
    note(b, 0, hz(N["C6"]), 0.05, wave_fn=pulse(0.5), release=0.008)
    note(b, 0.05, hz(N["C5"]), 0.08, wave_fn=pulse(0.5), decay=0.05)
    return finish(b, cutoff=3000)


def c_zoom_in():
    b = []
    note(b, 0, hz(N["C5"]), 0.18, glide_to=hz(N["C6"]), glide_steps=8,
         decay=0.2)
    return finish(b)


def c_zoom_out():
    b = []
    note(b, 0, hz(N["C6"]), 0.18, glide_to=hz(N["C5"]), glide_steps=8,
         decay=0.2)
    return finish(b)


def c_random_start():
    # a die rolling: blips of the scale, slowing, no noise
    b = []
    names = ("E5", "A5", "D5", "G5", "C6", "E5", "A5", "G5")
    t = 0.0
    gap = 0.045
    for name in names:
        note(b, t, hz(N[name]), 0.035, decay=0.03, release=0.008, amp=0.9)
        t += gap
        gap *= 1.22
    return finish(b)


def c_random_ready():
    # one clear ping, its octave under it
    b = []
    note(b, 0, hz(N["C6"]), 0.3, decay=0.1)
    note(b, 0, hz(N["C5"]), 0.3, decay=0.1, amp=0.4)
    return finish(b)


def c_error_blocked():
    # a soft low bonk: a triangle that drops, nothing sharp
    b = []
    note(b, 0, hz(N["E3"]), 0.12, glide_to=hz(N["C3"]), decay=0.05,
         release=0.02)
    return finish(b, cutoff=2500)


def c_lesson_next():
    # a page turned: a little run up, then a blip
    b = []
    note(b, 0, hz(N["E5"]), 0.05, glide_to=hz(N["A5"]), glide_steps=3,
         amp=0.6, release=0.008)
    note(b, 0.06, hz(N["C6"]), 0.11, decay=0.05)
    return finish(b)


def c_language_switch():
    # up, down, up
    b = seq([("E5", 0.06), ("A5", 0.06), ("G5", 0.06), ("C6", 0.14)],
            release=0.008)
    return finish(b)


def c_cat_meow():
    # the Cats' door: a playful glide up and down on a narrow pulse
    b = []
    note(b, 0, hz(N["G5"]), 0.16, wave_fn=pulse(0.25), glide_to=hz(N["D6"]),
         glide_steps=5, release=0.006)
    note(b, 0.16, hz(N["D6"]), 0.26, wave_fn=pulse(0.25), glide_to=hz(N["A5"]),
         glide_steps=5, decay=0.3, vibrato=0.15, release=0.05)
    return finish(b, cutoff=3000)


def c_christmas_bell():
    # the Christmas door: a small chime, three bells down and one up
    b = []
    for i, name in enumerate(("G6", "E6", "C6", "G6")):
        last = i == 3
        note(b, i * 0.11, hz(N[name]), 0.45 if last else 0.25, wave_fn=bell,
             decay=0.18 if last else 0.09, amp=0.8, release=0.03)
    return finish(b)


def _fanfare(calls):
    b = []
    t = 0.0
    for name, d, hold in calls:
        note(b, t, hz(N[name]), d - 0.012, wave_fn=pulse(0.25), attack=0.006,
             scoop=0.8, vibrato=0.18 if hold else 0.0,
             decay=0.5 if hold else None, release=0.06 if hold else 0.012)
        # a quiet octave below gives the brass its body
        note(b, t, hz(N[name]) / 2, d - 0.012, attack=0.006, amp=0.35,
             decay=0.5 if hold else None, release=0.06 if hold else 0.012)
        t += d
    return finish(b, cutoff=2800)


def c_detective_sting():
    # the Detective's door: a soft bugle call, "ta-ta-ta-taa" up the chord
    return _fanfare([("G4", 0.1, False), ("C5", 0.1, False),
                     ("E5", 0.1, False), ("G5", 0.42, True)])


def x_detective_sting_b():
    # the other call (not in the game): "ta-ta-taa", a fourth up
    return _fanfare([("G4", 0.09, False), ("G4", 0.09, False),
                     ("C5", 0.48, True)])


def c_door_land():
    # a door lands: a soft low pop with a tiny bounce, gone in 120 ms. The
    # clip runs on in silence to 340 ms: the doors land 180 ms apart and the
    # game gives each its own player only while the one before still "rings"
    # (its length and 60 ms; sound_pacing_test, "one player each").
    b = []
    note(b, 0, hz(N["G4"]), 0.06, glide_to=hz(N["C4"]), decay=0.03,
         release=0.015)
    note(b, 0.07, hz(N["C5"]), 0.05, decay=0.02, amp=0.3, release=0.015)
    note(b, 0.338, 1.0, 0.002, amp=0.0)  # silence to 340 ms
    return finish(b, cutoff=3000, peak=DOOR_PEAK)


def c_board_land():
    # an object lands: a tiny soft pop, then a faint echo. The clip is longer
    # than its sound: the game's pool keeps each click for its length, and a
    # test asks the sixteen players to be busy for 230 ms or more.
    b = []
    note(b, 0, hz(N["E6"]), 0.05, glide_to=hz(N["C6"]), decay=0.025,
         release=0.012)
    note(b, 0.12, hz(N["C6"]), 0.04, decay=0.02, amp=0.15, release=0.012)
    note(b, 0.27, 1.0, 0.002, amp=0.0)  # silence to 270 ms
    return finish(b)


def c_sparkle():
    # the find sparkles: quick high bells scattered upwards
    b = []
    for i, name in enumerate(("G6", "C7", "E6", "E7", "G6", "G7")):
        note(b, i * 0.055, hz(N[name]), 0.18, wave_fn=bell, decay=0.06,
             amp=0.5, release=0.03)
    return finish(b)


CLIPS = {name[2:]: fn for name, fn in globals().items()
         if name.startswith("c_") and callable(fn)}
EXTRAS = {name[2:]: fn for name, fn in globals().items()
          if name.startswith("x_") and callable(fn)}


# -- measuring ----------------------------------------------------------------

def read(path):
    with wave.open(path, "rb") as w:
        rate, ch, width = w.getframerate(), w.getnchannels(), w.getsampwidth()
        raw = w.readframes(w.getnframes())
    if width != 2:
        raise SystemExit(f"{path}: {8 * width} bit, not 16")
    xs = struct.unpack(f"<{len(raw) // 2}h", raw)
    if ch > 1:
        xs = xs[::ch]
    return rate, ch, [x / 32768 for x in xs]


def measure(path):
    """(rate, channels, length ms, head ms, onset ms, peak dBFS, loudest-50-ms
    RMS dBFS). The head is silence to the first sample above HEAD_DB; the
    onset is the first sample within 12 dB of the clip's own peak, where the
    ear hears it start."""
    rate, ch, xs = read(path)
    limit = 10 ** (HEAD_DB / 20)
    head = next((i for i, x in enumerate(xs) if abs(x) > limit), len(xs))
    w = int(0.05 * rate)
    run = sum(x * x for x in xs[:w])
    best = run
    for i in range(w, len(xs)):
        run += xs[i] ** 2 - xs[i - w] ** 2
        best = max(best, run)
    rms = math.sqrt(max(best, 1e-12) / min(w, len(xs)))
    peak = max(max(abs(x) for x in xs), 1e-9)
    onset = next(i for i, x in enumerate(xs) if abs(x) >= peak / 4)

    def db(v):
        return 20 * math.log10(v)
    return (rate, ch, 1000 * len(xs) / rate, 1000 * head / rate,
            1000 * onset / rate, db(peak), db(rms))


def table(folder):
    print("| Clip | Length (ms) | Head silence (ms) | Onset (ms) | Peak (dBFS) "
          "| RMS, loudest 50 ms (dBFS) |")
    print("|---|---|---|---|---|---|")
    for f in sorted(os.listdir(folder)):
        if f.endswith(".wav"):
            rate, ch, length, head, onset, peak, rms = measure(
                os.path.join(folder, f))
            fmt = "" if (rate, ch) == (RATE, 1) else f" ({rate} Hz, {ch} ch)"
            print(f"| `{f[:-4]}`{fmt} | {length:.0f} | {head:.1f} | {onset:.1f} "
                  f"| {peak:.1f} | {rms:.1f} |")


def main(argv):
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--out", default=os.path.join("assets", "sounds"))
    ap.add_argument("--extras", help="also write the alternatives into this folder")
    ap.add_argument("--measure", help="print the table of this folder and stop")
    a = ap.parse_args(argv)
    if a.measure:
        table(a.measure)
        return 0
    os.makedirs(a.out, exist_ok=True)
    for name, fn in sorted(CLIPS.items()):
        write(os.path.join(a.out, name + ".wav"), fn())
    if a.extras:
        os.makedirs(a.extras, exist_ok=True)
        for name, fn in sorted(EXTRAS.items()):
            write(os.path.join(a.extras, name + ".wav"), fn())
    print(f"{len(CLIPS)} clips written to {a.out}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
