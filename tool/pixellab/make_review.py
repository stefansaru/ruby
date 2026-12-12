"""The owner's review page of the PixelLab run (docs/ArtSpecPixelLab.md 9).

Reads tool/pixellab/prompts.json and the drafts in sprites/pixellab/raw/ (and the redrawn
corners in sprites/pixellab/corners/ when present, which win over raw/), and writes
output/review/pixellab/index.html with img/ beside it, plus a one-file copy with the pictures
inside (review_pixellab.html) for the phone. Per drawing: today's art (when there is some),
each variant, an OK tick per variant, a comment box; grouped by kind of drawing and mode.
The button at the bottom writes the review as a prompt to paste back to Claude.

Run: py -3 tool/pixellab/make_review.py
"""
import base64
import html
import json
import re
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[2]
RAW = ROOT / "sprites/pixellab/raw"
FIX = ROOT / "sprites/pixellab/corners"
ART = ROOT / "assets/art"
OUT = ROOT / "output/review/pixellab"
IMG = OUT / "img"
SCALE = 2  # 64 art px a square -> 128 screen px a square in the page


def checker(w, h, sq):
    """A neutral board-like background with the 64-px squares faintly drawn."""
    bg = Image.new("RGBA", (w, h), (214, 204, 186, 255))
    d = ImageDraw.Draw(bg)
    t = 16 * SCALE
    for y in range(0, h, t):
        for x in range(0, w, t):
            if (x // t + y // t) % 2:
                d.rectangle([x, y, x + t - 1, y + t - 1], fill=(203, 192, 173, 255))
    for x in range(0, w + 1, sq):
        d.line([(x, 0), (x, h)], fill=(0, 0, 0, 40))
    for y in range(0, h + 1, sq):
        d.line([(0, y), (w, y)], fill=(0, 0, 0, 40))
    return bg


def picture(src, dst, today=False):
    im = Image.open(src).convert("RGBA")
    if today:
        # today's art: lay it to the same screen size per square (64 * SCALE)
        k = max(1, round(64 * SCALE / 32)) if im.width % 32 == 0 and im.width <= 96 else 1
        im = im.resize((im.width * k, im.height * k), Image.NEAREST)
    else:
        im = im.resize((im.width * SCALE, im.height * SCALE), Image.NEAREST)
    bg = checker(im.width, im.height, 64 * SCALE)
    bg.alpha_composite(im)
    bg.save(dst)


def section_of(e):
    g = e["group"]
    if g == "object":
        return f"Objects: {', '.join(e.get('modes', []))}"
    return {"head": "Heads: people", "head_cat": "Heads: cats", "head_christmas": "Heads: Christmas",
            "look": "Looks (hats, glasses, scarves)", "find": "Things to find", "top": "Tabletop items",
            "wall": "Walls, doors, windows", "floor": "Floors, first pass (replaced by the seamless ones below)", "life": "Board life", "head_person": "Heads: people", "head_mouse": "Heads: mice", "look_person": "Looks: people (hats, glasses, scarves)", "look_cat": "Looks: cats"}.get(g, g)


def extras(sections):
    """The drawings outside prompts.json: banners, screens, surroundings, floors, animations."""
    pl = ROOT / "sprites/pixellab"
    groups = [
        ("Place banners", pl / "banners", lambda s: ART / "ui/place_tops" / f"{s}.png", 1),
        ("Screens: panels, doors, paper", pl / "screens", lambda s: ART / "ui" / f"{s}.png", 2),
        ("Surroundings (outside the board)", pl / "surroundings", lambda s: None, SCALE),
        ("Floors, seamless (shown 2 x 2)", pl / "tiles", lambda s: ART / "floors" / f"{s}.png", SCALE),
    ]
    n = 0
    for title, folder, today_of, k in groups:
        stems = {}
        for f in sorted(folder.glob("*_v*.png")):
            m = re.fullmatch(r"(.+)_(v\d+)", f.stem)
            if m:
                stems.setdefault(m.group(1), []).append((m.group(2), f))
        for stem, vs in stems.items():
            eid = f"{folder.name}_{stem}"
            figs = []
            for tag, f in vs:
                im = Image.open(f).convert("RGBA")
                if folder.name in ("tiles", "surroundings") and im.width <= 64:
                    t = Image.new("RGBA", (im.width * 2, im.height * 2))
                    for dx in (0, im.width):
                        for dy in (0, im.height):
                            t.paste(im, (dx, dy))
                    im = t
                im.resize((im.width * k, im.height * k), Image.NEAREST).save(IMG / f"{eid}_{tag}.png")
                figs.append(f'<figure><img src="img/{eid}_{tag}.png"><figcaption><label><input type="checkbox" '
                            f'data-v="{tag}"> {tag} <b>not OK</b></label></figcaption></figure>')
            today = ""
            tp = today_of(stem)
            if tp is not None and tp.exists():
                im = Image.open(tp).convert("RGBA")
                kk = 1 if im.width > 300 else 2
                im.resize((im.width * kk, im.height * kk), Image.NEAREST).save(IMG / f"{eid}_today.png")
                today = f'<figure><img src="img/{eid}_today.png"><figcaption>today</figcaption></figure>'
            sections.setdefault(title, []).append(
                f'<section class="card wide" data-id="{eid}"><h2>{html.escape(stem)}</h2>'
                f'<div class="pair">{today}{"".join(figs)}</div>'
                f'<textarea placeholder="Comment (what to change)"></textarea></section>')
            n += 1
    for gif in sorted((pl / "preview/anim").glob("*.gif")):
        eid = f"anim_{gif.stem}"
        (IMG / f"{eid}.gif").write_bytes(gif.read_bytes())
        sections.setdefault("Animations", []).append(
            f'<section class="card" data-id="{eid}"><h2>{html.escape(gif.stem)}</h2>'
            f'<div class="pair"><figure><img src="img/{eid}.gif"><figcaption><label><input type="checkbox" '
            f'data-v="anim"> <b>not OK</b></label></figcaption></figure></div>'
            f'<textarea placeholder="Comment (what to change)"></textarea></section>')
        n += 1
    return n


def main():
    entries = json.loads((ROOT / "tool/pixellab/prompts.json").read_text(encoding="utf-8"))["entries"]
    IMG.mkdir(parents=True, exist_ok=True)
    sections = {}
    done = 0
    for e in entries:
        eid = e["id"]
        variants = []
        for tag in [f"v{v}" for v in range(1, 9)] + [f"blank_v{v}" for v in range(1, 5)]:
            f = FIX / f"{eid}_{tag}.png"
            if not f.exists():
                f = RAW / f"{eid}_{tag}.png"
            if f.exists():
                picture(f, IMG / f"{eid}_{tag}.png")
                variants.append(tag)
        if not variants:
            continue
        done += 1
        today = ""
        for ex in e.get("existing", []):
            p = ART / f"{ex}.png"
            if p.exists():
                picture(p, IMG / f"{eid}_today.png", today=True)
                today = f'<figure><img src="img/{eid}_today.png"><figcaption>today</figcaption></figure>'
                break
        figs = "".join(
            f'<figure><img src="img/{eid}_{v}.png"><figcaption><label><input type="checkbox" '
            f'data-v="{v}"> {v.replace("_", " ")} <b>not OK</b></label></figcaption></figure>' for v in variants)
        desc = html.escape(e.get("description", ""))[:240]
        card = f"""
<section class="card" data-id="{eid}">
  <h2>{html.escape(eid)} <small>{html.escape(e.get('shape', ''))} {html.escape(e.get('orientation', ''))}</small></h2>
  <div class="pair">{today}{figs}</div>
  <p class="desc">{desc}</p>
  <textarea placeholder="Comment (what to change)"></textarea>
</section>"""
        sections.setdefault(section_of(e), []).append(card)
    done += extras(sections)
    body = "".join(
        f'<h3 class="sec">{html.escape(s)} ({len(c)})</h3><div class="grid">{"".join(c)}</div>'
        for s, c in sections.items())
    page = TEMPLATE.replace("{BODY}", body).replace("{COUNT}", str(done))
    (OUT / "index.html").write_text(page, encoding="utf-8")

    def inline(m):
        path, ext = m.group(1), m.group(2)
        b = base64.b64encode((OUT / path).read_bytes()).decode()
        return f'src="data:image/{ext};base64,{b}"'

    (OUT / "review_pixellab.html").write_text(
        re.sub(r'src="(img/[^"]+\.(png|gif))"', inline, page), encoding="utf-8")
    print(f"wrote {OUT / 'index.html'} and review_pixellab.html: {done} drawings")


TEMPLATE = """<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>PixelLab run: review</title>
<style>
 body{font-family:system-ui,Segoe UI,Arial,sans-serif;background:#23212a;color:#eee;margin:0;padding:12px}
 h1{font-size:20px;margin:4px 0} .sub{color:#aaa;font-size:14px;margin:0 0 8px}
 h3.sec{margin:22px 0 8px;font-size:17px;color:#f3d79b;border-bottom:1px solid #444;padding-bottom:4px}
 .grid{display:flex;flex-direction:column;gap:6px}
 .card{background:#302d38;border-radius:8px;padding:8px 10px;display:grid;grid-template-columns:200px 1fr 220px;gap:10px;align-items:center}
 .card .pair{grid-column:2} .card textarea{grid-column:3;min-height:60px}
 .card .desc{display:none}
 figcaption b{color:#ff8a80}
 .card.bad{outline:2px solid #e53935;background:#3a2a30}

 .card h2{font-size:15px;margin:0 0 6px;word-break:break-all} .card h2 small{color:#999;font-weight:normal;font-size:12px}
 .pair{display:flex;gap:8px;align-items:flex-end;flex-wrap:wrap}
 figure{margin:0;text-align:center} figcaption{font-size:12px;color:#ccc}
 figcaption input{width:18px;height:18px;vertical-align:middle}
 img{image-rendering:pixelated;max-width:100%}
 .desc{font-size:11px;color:#9d97aa;margin:6px 0}
 textarea{width:100%;box-sizing:border-box;min-height:44px;background:#1d1b22;color:#eee;border:1px solid #555;border-radius:4px;padding:6px;font:inherit;font-size:14px}
 .bar{position:sticky;bottom:0;background:#23212a;padding:12px 0;margin-top:12px;display:flex;gap:8px;flex-wrap:wrap;align-items:center}
 button{background:#c0392b;color:#fff;border:0;border-radius:6px;padding:10px 16px;font-size:15px;cursor:pointer}
 button.alt{background:#555}
 #prompt{width:100%;min-height:220px;display:none;margin-top:8px}
</style></head><body>
<h1>PixelLab run: review</h1>
<p class="sub">{COUNT} image sets, one per row, today's art first where there is some. Everything counts as OK: tick <b>not OK</b> under any version
that is wrong, and say why in the comment box at the right. Ticks and comments are saved in this browser. The button at the bottom makes
the prompt to paste back to Claude.</p>
{BODY}
<div class="bar">
 <button id="make">Generate review prompt</button>
 <button id="copy" class="alt">Copy</button>
 <button id="clear" class="alt">Clear all ticks</button>
 <span id="stat"></span>
</div>
<textarea id="prompt" readonly></textarea>
<script>
const KEY='ruby_pixellab_review_v2';
const state=JSON.parse(localStorage.getItem(KEY)||'{}');
const cards=[...document.querySelectorAll('.card')];
function save(){localStorage.setItem(KEY,JSON.stringify(state));stat();}
function badOf(c){return [...c.querySelectorAll('input')].filter(b=>b.checked).map(b=>b.dataset.v);}
function mark(c){const k=c.dataset.id;c.classList.toggle('bad',badOf(c).length>0||!!(state[k]?.c||'').trim());}
function stat(){const bad=cards.filter(c=>c.classList.contains('bad')).length;
 document.getElementById('stat').textContent=`${bad} sets with a problem, ${cards.length-bad} OK, ${cards.length} in all`;}
cards.forEach(c=>{const k=c.dataset.id,s=state[k]||{};const t=c.querySelector('textarea');t.value=s.c||'';
 c.querySelectorAll('input').forEach(b=>{b.checked=!!(s.bad||[]).includes(b.dataset.v);
  b.onchange=()=>{state[k]={...state[k],bad:badOf(c)};mark(c);save();};});
 t.oninput=()=>{state[k]={...state[k],c:t.value};mark(c);save();};mark(c);});
document.getElementById('clear').onclick=()=>{if(!confirm('Clear every tick and comment?'))return;
 for(const k in state)delete state[k];cards.forEach(c=>{c.querySelectorAll('input').forEach(b=>b.checked=false);c.querySelector('textarea').value='';mark(c);});save();};
document.getElementById('make').onclick=()=>{const fix=[];
 cards.forEach(c=>{const k=c.dataset.id,s=state[k]||{},cm=(s.c||'').trim(),bad=badOf(c);
  if(bad.length||cm)fix.push(`- ${k}${bad.length?' -> not OK: '+bad.join(', '):''}${cm?' ('+cm+')':''}`);});
 const p=['Review of the PixelLab run (output/review/pixellab/, drafts in sprites/pixellab/).','',
  `Not OK (${fix.length} sets):`,...(fix.length?fix:['- none']),'',
  `Everything else (${cards.length-fix.length} sets) is OK as drawn.`,'',
  'Please redraw the ones marked not OK with PixelLab and update the review page.'].join('\\n');
 const t=document.getElementById('prompt');t.value=p;t.style.display='block';t.scrollIntoView();};
document.getElementById('copy').onclick=async()=>{const t=document.getElementById('prompt');
 if(t.style.display!=='block')document.getElementById('make').click();
 try{await navigator.clipboard.writeText(t.value);}catch(e){t.select();document.execCommand('copy');}
 document.getElementById('stat').textContent='Copied.';};
stat();
</script></body></html>
"""

if __name__ == "__main__":
    main()
