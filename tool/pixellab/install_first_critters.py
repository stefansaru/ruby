"""Installs the PixelLab frames of the four first critters (owner,
2026-12-14: all four new ones, drawn at the old size).

  py -3 tool/pixellab/install_first_critters.py

install_dropins.py had left them out. Each set is moved down as one, so its
lowest pixel is on the canvas's foot (the view lays a critter by it); the
view draws them at half a 32nd (Critter.pixel).
"""

from pathlib import Path

from PIL import Image

ANIM = Path("sprites/pixellab/anim")
LIFE = Path("assets/art/life")
SETS = {
    "bird": "life_bird_v2",
    "snail": "life_snail_crawl",
    "butterfly": "life_butterfly_v1",
    "bee": "life_bee_v1",
}


def main():
    for name, source in SETS.items():
        paths = sorted(ANIM.glob(f"{source}_f*.png"),
                       key=lambda p: int(p.stem.rsplit("_f", 1)[1]))
        frames = [Image.open(p).convert("RGBA") for p in paths]
        down = frames[0].height - max(f.getbbox()[3] for f in frames)
        for n, frame in enumerate(frames, start=1):
            out = Image.new("RGBA", frame.size, (0, 0, 0, 0))
            out.paste(frame, (0, down))
            out.save(LIFE / f"{name}_f{n}.png")
        print(name, len(frames), "down", down)


if __name__ == "__main__":
    main()
