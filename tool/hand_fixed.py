"""The drawings of assets/art that the owner fixed by hand (owner, 2026-12-05,
problem 96: "Wheels contain white ... Please tell me where can i find the
images and fix them myself, manually"; docs/Art.md 12.50).

assets/art/hand_fixed.txt lists them, one path relative to assets/art per
line (`objects/cart.png`), `#` starting a comment. No tool writes over a
listed file: the cutters' shared save hook (`save_png` of
tool/cut_sheets_extra.py), tool/normalise_art.py and tool/pixel_pass.py skip
it with a printed note. To cut a listed drawing again from its sheet, take
its line out first. (The older hand edits, the reeds and the fallen tree of
2026-12-03 and -04, are in HAND_EDITED of tool/cut_sheets_extra.py.)

    py -3 tool/hand_fixed.py list                 the files on the list
    py -3 tool/hand_fixed.py add objects/cart.png wide/cart_h1.png
    py -3 tool/hand_fixed.py changed              the drawings of assets/art changed
                                                  since git HEAD and not on the list,
                                                  with the add command to paste
"""

import argparse
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ART = ROOT / "assets" / "art"
LIST = ART / "hand_fixed.txt"


def listed(path=LIST):
    """The set of paths on the list (relative to assets/art, forward slashes)."""
    if not path.exists():
        return set()
    out = set()
    for line in path.read_text(encoding="utf-8").splitlines():
        line = line.split("#", 1)[0].strip().replace("\\", "/")
        if line:
            out.add(line)
    return out


def rel_of(path):
    """`path` relative to the real assets/art, or None for a file elsewhere
    (a scratch cut under output/ is never protected)."""
    try:
        return Path(path).resolve().relative_to(ART.resolve()).as_posix()
    except ValueError:
        return None


def is_fixed(path):
    """True when `path` is a file of assets/art on the list."""
    rel = rel_of(path)
    return rel is not None and rel in listed()


def skip_note(path):
    """True (and a printed note) when a tool must not write `path`."""
    if is_fixed(path):
        print(f"     {rel_of(path)}: kept as it is (fixed by hand, assets/art/hand_fixed.txt)")
        return True
    return False


def add(rels):
    have = listed()
    new = []
    for rel in rels:
        rel = rel.replace("\\", "/")
        if rel.startswith("assets/art/"):
            rel = rel[len("assets/art/"):]
        if not (ART / rel).is_file():
            sys.exit(f"{rel}: no such file under assets/art")
        if rel in have or rel in new:
            print(f"{rel}: already on the list")
            continue
        new.append(rel)
    if new:
        text = LIST.read_text(encoding="utf-8") if LIST.exists() else ""
        if text and not text.endswith("\n"):
            text += "\n"
        LIST.write_text(text + "".join(f"{r}\n" for r in new), encoding="utf-8")
        for r in new:
            print(f"added {r}")
    return new


def changed():
    """The drawings of assets/art that differ from git HEAD (changed or new)
    and are not on the list."""
    def git(*args):
        return subprocess.run(["git", *args], cwd=ROOT, capture_output=True, text=True,
                              check=True).stdout.splitlines()
    paths = git("diff", "--name-only", "HEAD", "--", "assets/art")
    paths += git("ls-files", "--others", "--exclude-standard", "--", "assets/art")
    have = listed()
    rels = sorted({p[len("assets/art/"):] for p in paths if p.endswith(".png")} - have)
    return rels


def main():
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    sub.add_parser("list")
    a = sub.add_parser("add")
    a.add_argument("paths", nargs="+", help="paths relative to assets/art")
    sub.add_parser("changed")
    args = ap.parse_args()
    if args.cmd == "list":
        for rel in sorted(listed()):
            print(rel)
    elif args.cmd == "add":
        add(args.paths)
    else:
        rels = changed()
        if not rels:
            print("No drawing of assets/art differs from git HEAD but those on the list.")
            return
        print(f"{len(rels)} drawings of assets/art differ from git HEAD and are not on the "
              "list (also those a cutter wrote: add only the ones you fixed by hand):")
        for rel in rels:
            print(f"  {rel}")
        print("To protect them all:\n  py -3 tool/hand_fixed.py add " + " ".join(rels))


if __name__ == "__main__":
    main()
