"""Makes every sound effect of the game by code, as one family (docs/Sound.md).

Owner, 2026-12-11, evening: "I would aim for retro, vintage, low bit, simple,
soothing beeping sounds ... every interaction with the UI should have a soft
retro beep that is satisfactory, and pleasant"; 2026-12-12, after hearing the
first family: "Make them more soft digital vintage". So every clip is an early
handheld's sound chip played gently: a triangle and a square (or narrow pulse)
voice, notes in simple arpeggio steps, volume envelopes in steps of sixteen
levels at 120 frames a second, the whole rendered at the chip's 11 025 Hz with
6-bit samples and held into the game's 22 050 Hz files (the low-bit grain), a
gentle low-pass for little treble, quiet. No noise, no long bells. Python
standard library only (`wave`, `math`, `struct`), so any machine with Python 3
can run it.

    py -3 tool/make_sounds.py                    # writes assets/sounds/*.wav
    py -3 tool/make_sounds.py --out DIR          # writes them into DIR instead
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

RATE = 22050  # the game's files
CHIP = RATE // 2  # the chip's own rate: each of its samples is held twice
OVER = 4  # synthesised at four times the chip's rate, filtered, then thinned
HI = CHIP * OVER
BITS = 6  # the chip's samples: 64 levels over full scale
FRAME = 1 / 120  # the envelope and the vibrato change once a frame
VOL_STEPS = 15  # the envelope's levels, as a 4-bit volume register

LOUD_DB = -18.0  # RMS of the loudest 50 ms of every clip
PEAK_DB = -6.0  # no clip peaks above this (but the doors, below)
HEAD_DB = -40.0  # "sounding" means a sample above this (docs/Sound.md)

# The door pops: three of them may meet on one sample at 0.5 each, so their
# peak is set apart (sound_pacing_test: the sum of three between 0.8 and 0.9).
# The game plays them at 0.5, so they are heard at about -11 dBFS.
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

def tri(phase):
    """A triangle in sixteen steps, as on the old consoles: soft, a little grainy."""
    p = phase % 1.0
    v = 1 - 4 * abs(p - 0.5)  # -1..1, starting at -1
    return round((v + 1) * 7.5) / 7.5 - 1


def pulse(duty):
    def f(phase):
        return 1.0 if phase % 1.0 < duty else -1.0
    return f


SQUARE = pulse(0.5)
NARROW = pulse(0.25)


# -- one note ---------------------------------------------------------------

def note(buf, start_s, freq, dur_s, wave_fn=tri, amp=1.0, decay=None,
         release=0.02, scoop=0.0, vibrato=0.0):
    """Adds one note into [buf] (samples at HI).

    The envelope is a chip's volume register: it changes once a FRAME, in
    VOL_STEPS levels, so a tail falls in audible steps. Its shape: full, then
    falling exponentially with time constant [decay] (or held when None), then
    down to nothing over the last [release] seconds. Only the first 1.5 ms are
    a smooth ramp, so a note never starts on a click.
    [scoop]: semitones below the pitch for the first 15 ms (a brass lip).
    [vibrato]: depth in semitones at 5.5 Hz, from the note's second fifth on,
    stepped once a frame.
    """
    i0 = int(start_s * HI)
    n = int(dur_s * HI)
    need = i0 + n
    if len(buf) < need:
        buf.extend([0.0] * (need - len(buf)))
    phase = 0.0
    ramp = int(0.0015 * HI)
    per_frame = int(FRAME * HI)
    env = 0.0
    f = freq
    for k in range(n):
        if k % per_frame == 0:
            t = k / HI
            shape = math.exp(-t / decay) if decay else 1.0
            left = dur_s - t
            if left < release:
                shape *= max(0.0, (left - FRAME) / release)
            env = round(shape * VOL_STEPS) / VOL_STEPS
            f = freq
            if scoop and t < 0.015:
                f *= 2 ** (-scoop / 12)
            if vibrato and t > dur_s * 0.4:
                f *= 2 ** (vibrato * math.sin(2 * math.pi * 5.5 * t) / 12)
        phase += f / HI
        e = env * min(1.0, k / ramp)
        buf[i0 + k] += amp * e * wave_fn(phase)


def run(buf, start_s, names, each_s, **kw):
    """An arpeggio: the notes one after another, [each_s] apiece; returns the
    time after the last."""
    t = start_s
    for name in names:
        note(buf, t, hz(N[name]), each_s, **kw)
        t += each_s
    return t


def pad(buf, seconds):
    """Silence to [seconds]: the clips whose length the game's pacing needs."""
    need = int(seconds * HI)
    if len(buf) < need:
        buf.extend([0.0] * (need - len(buf)))


# -- from the voices to the file ----------------------------------------------

def lowpass(xs, cutoff_hz, rate, poles=2):
    out = list(xs)
    c = 1 - math.exp(-2 * math.pi * cutoff_hz / rate)
    for _ in range(poles):
        y = 0.0
        for i, x in enumerate(out):
            y += c * (x - y)
            out[i] = y
    return out


def loudest(xs, rate):
    """RMS of the loudest 50 ms."""
    w = int(0.05 * rate)
    run_ = sum(x * x for x in xs[:w])
    best = run_
    for i in range(w, len(xs)):
        run_ += xs[i] ** 2 - xs[i - w] ** 2
        best = max(best, run_)
    return math.sqrt(max(best, 1e-12) / min(w, len(xs)))


def chip_out(xs, gain):
    """The chip's samples at [gain], in BITS bits, each held twice into RATE,
    then a gentle low-pass: the grain stays, the edge goes."""
    q = 2 ** (BITS - 1)
    held = []
    for x in xs:
        v = round(x * gain * q) / q
        held += (v, v)
    out = lowpass(held, 6000, RATE, poles=1)
    out[0] = 0.0
    out.append(0.0)
    return out


def finish(buf, cutoff=3200.0, peak=None):
    """From HI to the chip's rate (filtered: little treble), levelled, at 6 bit,
    held into the file's rate."""
    xs = lowpass(buf, cutoff, HI)
    xs = [sum(xs[i:i + OVER]) / OVER for i in range(0, len(xs) - OVER + 1, OVER)]
    top = max(abs(x) for x in xs)
    if peak is not None:
        return chip_out(xs, peak / top)
    cap = 10 ** ((PEAK_DB - 0.8) / 20) / top  # room for the rounding
    gain = min(10 ** (LOUD_DB / 20) / loudest(xs, CHIP), cap)
    out = chip_out(xs, gain)
    # Once more, the rounding to 6 bits measured in.
    gain = min(gain * 10 ** (LOUD_DB / 20) / loudest(out, RATE), cap)
    return chip_out(xs, gain)


def write(path, xs):
    with wave.open(path, "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(RATE)
        w.writeframes(b"".join(
            struct.pack("<h", max(-32767, min(32767, round(x * 32767))))
            for x in xs))


# -- the clips ----------------------------------------------------------------

def c_tap():
    # one soft triangle blip
    b = []
    note(b, 0, hz(N["G5"]), 0.04, decay=0.02, release=0.015)
    return finish(b)


def c_button():
    # one square click, mid-low
    b = []
    note(b, 0, hz(N["C5"]), 0.035, wave_fn=SQUARE, decay=0.02, release=0.015)
    return finish(b)


def c_place():
    # placing a person: a two-note square blip up a fourth
    b = []
    note(b, 0, hz(N["G5"]), 0.05, wave_fn=SQUARE, release=0.0)
    note(b, 0.05, hz(N["C6"]), 0.11, wave_fn=SQUARE, decay=0.04)
    return finish(b)


def c_lift():
    # the same two notes, down
    b = []
    note(b, 0, hz(N["C6"]), 0.05, wave_fn=SQUARE, release=0.0)
    note(b, 0.05, hz(N["G5"]), 0.09, wave_fn=SQUARE, decay=0.04)
    return finish(b)


def c_right():
    # two triangle notes up a fifth
    b = []
    note(b, 0, hz(N["G5"]), 0.07, release=0.0)
    note(b, 0.07, hz(N["D6"]), 0.2, decay=0.07)
    return finish(b)


def c_wrong():
    # a low soft "uh-uh": two triangle notes, the second a step lower
    b = []
    note(b, 0, hz(N["A3"]), 0.1, release=0.03)
    note(b, 0.13, hz(N["G3"]), 0.14, decay=0.08)
    return finish(b)


def c_hint_open():
    # one high ping
    b = []
    note(b, 0, hz(N["E6"]), 0.18, decay=0.06)
    return finish(b)


def c_hint_step():
    # a dry tick
    b = []
    note(b, 0, hz(N["C6"]), 0.03, decay=0.015, release=0.01)
    return finish(b)


def c_hint_one_left():
    # four notes running up
    b = []
    t = run(b, 0, ("C6", "D6", "E6"), 0.05, release=0.0)
    note(b, t, hz(N["G6"]), 0.15, decay=0.05)
    return finish(b)


def c_magnifier_pop():
    # an arpeggio up an octave, quick
    b = []
    t = run(b, 0, ("G5", "B5", "D6"), 0.03, release=0.0)
    note(b, t, hz(N["G6"]), 0.07, decay=0.03)
    return finish(b)


def c_magnifier_out():
    # the same arpeggio, down
    b = []
    t = run(b, 0, ("G6", "D6", "B5"), 0.03, release=0.0)
    note(b, t, hz(N["G5"]), 0.07, decay=0.03)
    return finish(b)


def c_target_found():
    # C E G C up, then the chord held soft and stepping away (the game holds
    # this clip as ringing for its length: longer than 840 ms, docs/Sound.md)
    b = []
    t = run(b, 0, ("C5", "E5", "G5"), 0.09, release=0.0)
    note(b, t, hz(N["C6"]), 0.95 - t, decay=0.22, release=0.1)
    note(b, t, hz(N["E5"]), 0.95 - t, decay=0.22, release=0.1, amp=0.5)
    return finish(b)


def c_case_solved():
    # a quick rising arpeggio on the square, then C6 over E5, stepping away
    b = []
    t = run(b, 0, ("C5", "E5", "G5", "C6", "E6"), 0.07, wave_fn=SQUARE,
            release=0.0, amp=0.8)
    note(b, t, hz(N["C6"]), 1.15 - t, wave_fn=SQUARE, decay=0.25,
         release=0.15, amp=0.7)
    note(b, t, hz(N["E5"]), 1.15 - t, decay=0.25, release=0.15, amp=0.6)
    return finish(b)


def c_menu_open():
    b = []
    note(b, 0, hz(N["E5"]), 0.045, release=0.0)
    note(b, 0.045, hz(N["A5"]), 0.07, decay=0.03)
    return finish(b)


def c_menu_close():
    b = []
    note(b, 0, hz(N["A5"]), 0.045, release=0.0)
    note(b, 0.045, hz(N["E5"]), 0.07, decay=0.03)
    return finish(b)


def c_toggle_on():
    b = []
    note(b, 0, hz(N["C5"]), 0.045, wave_fn=SQUARE, release=0.0)
    note(b, 0.045, hz(N["C6"]), 0.07, wave_fn=SQUARE, decay=0.03)
    return finish(b)


def c_toggle_off():
    b = []
    note(b, 0, hz(N["C6"]), 0.045, wave_fn=SQUARE, release=0.0)
    note(b, 0.045, hz(N["C5"]), 0.07, wave_fn=SQUARE, decay=0.03)
    return finish(b)


def c_zoom_in():
    # up the chord, an octave in four steps
    b = []
    t = run(b, 0, ("C5", "E5", "G5"), 0.035, release=0.0)
    note(b, t, hz(N["C6"]), 0.08, decay=0.035)
    return finish(b)


def c_zoom_out():
    b = []
    t = run(b, 0, ("C6", "G5", "E5"), 0.035, release=0.0)
    note(b, t, hz(N["C5"]), 0.08, decay=0.035)
    return finish(b)


def c_random_start():
    # a die rolling: blips of the scale, slowing, no noise
    b = []
    names = ("E5", "A5", "D5", "G5", "C6", "E5", "A5", "G5")
    t = 0.0
    gap = 0.045
    for name in names:
        note(b, t, hz(N[name]), 0.03, decay=0.02, release=0.01)
        t += gap
        gap *= 1.22
    return finish(b)


def c_random_ready():
    # one clear ping, a quiet square octave under it
    b = []
    note(b, 0, hz(N["C6"]), 0.22, decay=0.07)
    note(b, 0, hz(N["C5"]), 0.22, wave_fn=SQUARE, decay=0.07, amp=0.25)
    return finish(b)


def c_error_blocked():
    # a soft low bonk: two low triangle steps down
    b = []
    note(b, 0, hz(N["E3"]), 0.04, release=0.0)
    note(b, 0.04, hz(N["C3"]), 0.08, decay=0.04)
    return finish(b)


def c_lesson_next():
    # a page turned: a little run up, then a blip
    b = []
    t = run(b, 0, ("E5", "G5", "A5"), 0.025, release=0.0, amp=0.6)
    note(b, t, hz(N["C6"]), 0.08, decay=0.03)
    return finish(b)


def c_language_switch():
    # up, down, up
    b = []
    t = run(b, 0, ("E5", "A5", "G5"), 0.055, release=0.0)
    note(b, t, hz(N["C6"]), 0.12, decay=0.05)
    return finish(b)


def c_cat_meow():
    # the Cats' door: a playful arpeggio up and back on the narrow pulse
    b = []
    t = run(b, 0, ("G5", "B5"), 0.045, wave_fn=NARROW, release=0.0)
    note(b, t, hz(N["D6"]), 0.11, wave_fn=NARROW, release=0.0)
    t += 0.11
    t = run(b, t, ("B5",), 0.05, wave_fn=NARROW, release=0.0)
    note(b, t, hz(N["A5"]), 0.12, wave_fn=NARROW, decay=0.05)
    return finish(b)


def c_christmas_bell():
    # the Christmas door: a small chime, short triangle notes down and up
    b = []
    for i, name in enumerate(("E6", "C6", "G5", "C6")):
        last = i == 3
        note(b, i * 0.1, hz(N[name]), 0.2 if last else 0.1,
             decay=0.07 if last else 0.05, release=0.03 if last else 0.0)
    return finish(b)


def c_detective_sting():
    # the Detective's door (the owner's choice, 2026-12-12): a soft bugle
    # call, "ta-ta-ta-taa" up the chord, on the narrow pulse over a quiet
    # triangle an octave below
    b = []
    t = 0.0
    for name, d, hold in (("G4", 0.1, False), ("C5", 0.1, False),
                          ("E5", 0.1, False), ("G5", 0.42, True)):
        kw = dict(decay=0.35 if hold else None, release=0.08 if hold else 0.0)
        note(b, t, hz(N[name]), d, wave_fn=NARROW, scoop=0.8,
             vibrato=0.18 if hold else 0.0, **kw)
        note(b, t, hz(N[name]) / 2, d, amp=0.35, **kw)
        t += d
    return finish(b, cutoff=2800)


def c_door_land():
    # a door lands: a soft low pop in two steps down, a tiny bounce, gone in
    # 120 ms. The clip runs on in silence to 340 ms: the doors land 180 ms
    # apart and the game gives each its own player only while the one before
    # still "rings" (its length and 60 ms; sound_pacing_test, "one player
    # each").
    b = []
    note(b, 0, hz(N["G4"]), 0.03, release=0.0)
    note(b, 0.03, hz(N["C4"]), 0.04, decay=0.02)
    note(b, 0.08, hz(N["C5"]), 0.04, decay=0.02, amp=0.3)
    pad(b, 0.34)
    return finish(b, peak=DOOR_PEAK)


def c_board_land():
    # an object lands: a tiny soft pop, E6 then C6, and a faint echo. The
    # clip runs on in silence: the game's pool keeps each click for its
    # length, and a test asks the sixteen players to be busy for 230 ms or
    # more.
    b = []
    note(b, 0, hz(N["E6"]), 0.02, release=0.0)
    note(b, 0.02, hz(N["C6"]), 0.03, decay=0.015)
    note(b, 0.11, hz(N["C6"]), 0.03, decay=0.015, amp=0.2)
    pad(b, 0.27)
    return finish(b)


def c_sparkle():
    # the find sparkles: quick short blips scattered upwards
    b = []
    for i, name in enumerate(("G5", "C6", "E6", "D6", "G6", "C7")):
        note(b, i * 0.05, hz(N[name]), 0.07, decay=0.03, amp=0.6)
    return finish(b)


def c_critter():
    # a tapped critter: a tiny chirp, two quick high triangle blips
    # (owner, 2026-12-12: "a tapped critter reacts a little ... a tiny
    # sound")
    b = []
    note(b, 0, hz(N["E6"]), 0.03, decay=0.015, release=0.01)
    note(b, 0.045, hz(N["A6"]), 0.035, decay=0.02, release=0.012)
    return finish(b)


CLIPS = {name[2:]: fn for name, fn in globals().items()
         if name.startswith("c_") and callable(fn)}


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
    ap.add_argument("--measure", help="print the table of this folder and stop")
    a = ap.parse_args(argv)
    if a.measure:
        table(a.measure)
        return 0
    os.makedirs(a.out, exist_ok=True)
    for name, fn in sorted(CLIPS.items()):
        write(os.path.join(a.out, name + ".wav"), fn())
    print(f"{len(CLIPS)} clips written to {a.out}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
