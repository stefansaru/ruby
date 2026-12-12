"""The fault report of the description pass, for the owner (2026-12-12).

Reads sprites/pixellab/fix_redraw.json, fix_edit.json, fix_free.json and fix_minor.json (the 557
images the description pass flagged, split by how they are being fixed) and writes one HTML
file with the pictures inside: output/review/pixellab/faults.html. Each row: the picture as it
was flagged (the copy moved to replaced/ when a fixer has already replaced it), what it shows,
whether it matches its name, the other kinds found inside, and the issues.

Run: py -3 tool/pixellab/make_fault_report.py
"""
import base64
import html
import io
import json
import yaml
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[2]
PL = ROOT / "sprites/pixellab"
OUT = ROOT / "output/review/pixellab/faults.html"
LISTS = [
    ("redraw", "To be redrawn", "drawn at an angle or upright, a corner turned the wrong way, wrong facing, or a picture that does not match its name"),
    ("edit", "To be edited", "another of our objects inside it, a find, or ground drawn under it: the offending part is removed, the drawing kept"),
    ("free", "Free fixes", "renamed (the shuffled tabletop items), retired (the first-pass floors), or stray fragments and specks cleaned up, without PixelLab"),
    ("minor", "Minor (left for your review)", "small faults: a prop, a colour a little off, an edge touched"),
]


def flagged_picture(rel):
    """The picture as it was when flagged: its replaced copy if a fixer moved it."""
    p = PL / rel
    stem, name = p.stem, p.name
    for tag in ("_r4", "_r3", "_r2", ""):
        q = PL / "replaced" / f"{stem}{tag}.png"
        if q.exists():
            return q, True
    return (p, False) if p.exists() else (None, False)


def data_uri(path):
    im = Image.open(path).convert("RGBA")
    k = 3 if max(im.size) <= 64 else 2 if max(im.size) <= 128 else 1
    im = im.resize((im.width * k, im.height * k), Image.NEAREST)
    bg = Image.new("RGBA", im.size, (214, 204, 186, 255))
    bg.alpha_composite(im)
    buf = io.BytesIO()
    bg.save(buf, "PNG")
    return "data:image/png;base64," + base64.b64encode(buf.getvalue()).decode()


def as_list(v):
    if v is None:
        return []
    return v if isinstance(v, list) else [v]


def main():
    sections = []
    total = 0
    for key, title, what in LISTS:
        f = PL / f"fix_{key}.json"
        if not f.exists():
            continue
        items = json.loads(f.read_text(encoding="utf-8"))
        rows = []
        for x in items:
            rel = x["file"]
            cur = PL / rel
            md = cur.with_suffix(".md")
            front = {}
            if md.exists():
                t = md.read_text(encoding="utf-8")
                if t.startswith("---"):
                    try:
                        front = yaml.safe_load(t.split("---")[1]) or {}
                    except yaml.YAMLError:
                        front = {}
            if not cur.exists() and front.get("file"):
                cur = PL / front["file"]
            # Current state from the image's own description (fixers update it); the
            # flagged state from the fault list, shown only while it still applies.
            kinds = as_list(front.get("contains_other_kinds", x.get("contains_other_kinds")))
            issues = as_list(front.get("issues", x.get("issues")))
            match = str(front.get("matches_name", x.get("matches_name", ""))).lower()
            status = str(front.get("status", "draft"))
            fixed = (not issues and not kinds and match not in ("no", "false")) or status == "replaced"
            old_pic, moved = flagged_picture(rel)
            pics = ""
            if moved and old_pic is not None and cur.exists():
                pics = (f'<div class="cap">before</div><img src="{data_uri(old_pic)}">'
                        f'<div class="cap">now</div><img src="{data_uri(cur)}">')
            elif cur.exists():
                pics = f'<img src="{data_uri(cur)}">'
            else:
                pics = '<div class="none">no picture</div>'
            state = ('<span class="ok">fixed</span>' if fixed else
                     '<span class="moved">being fixed</span>' if moved else "")
            rows.append(
                f'<tr><td class="pic">{pics}</td><td><b>{html.escape(rel)}</b> {state}'
                f'<div class="shows">{html.escape(str(front.get("shows", "")))}</div>'
                + (f'<div class="bad">Not what its name says</div>' if match in ("no", "false") else "")
                + (f'<div class="kinds">Other objects inside: {html.escape(", ".join(map(str, kinds)))}</div>' if kinds else "")
                + "<ul>" + "".join(f"<li>{html.escape(str(i))}</li>" for i in issues) + "</ul></td></tr>")
        total += len(rows)
        sections.append(f'<h2>{html.escape(title)} ({len(rows)})</h2><p class="what">{html.escape(what)}</p>'
                        f'<table>{"".join(rows)}</table>')
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(f"""<!DOCTYPE html><html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1"><title>PixelLab: the faults found</title>
<style>
 body{{font-family:system-ui,Segoe UI,Arial,sans-serif;background:#23212a;color:#eee;margin:0;padding:12px}}
 h1{{font-size:20px}} h2{{color:#f3d79b;border-bottom:1px solid #444;padding-bottom:4px;margin-top:26px}}
 .what{{color:#aaa;font-size:14px}} table{{border-collapse:collapse;width:100%}}
 td{{border-bottom:1px solid #3a3742;padding:8px;vertical-align:top}} td.pic{{width:280px;text-align:center}}
 img{{image-rendering:pixelated;max-width:270px}} .shows{{color:#cfc9da;margin:4px 0}}
 .bad{{color:#ff8a80;font-weight:bold}} .ok{{color:#81c784;font-weight:bold}} .cap{{font-size:11px;color:#999}} .kinds{{color:#ffcc80}} .moved{{color:#80cbc4;font-size:12px}}
 ul{{margin:4px 0 0 18px;padding:0;color:#ddd;font-size:14px}} .none{{color:#888}}
</style></head><body>
<h1>PixelLab: the {total} faulty images the description pass found</h1>
<p class="what">Each picture with what it shows now and what is still wrong, read from its own description (updated by the fixers); a fixed one shows before and now. Redraw, edit and free fixes are under way;
the minor ones wait for your review.</p>
{"".join(sections)}
</body></html>""", encoding="utf-8")
    print(f"wrote {OUT}: {total} rows")


if __name__ == "__main__":
    main()
