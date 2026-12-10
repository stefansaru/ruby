"""A local MCP server (and command line) that asks ChatGPT and Gemini through
their APIs, for the translation reviews (owner, 2026-12-06: "help me create an
interface e.g. some kind of MCP to ChatGPT and Gemini so that you can review the
translations with ChatGPT together"; ruled "API keys + local MCP"; when the three
reviewers disagree, "Two of three, you see a list"; docs/features/Translation.md,
"Reviews by ChatGPT and Gemini").

Standard library only: nothing to install. The keys are read from the
environment and never written anywhere:

    OPENAI_API_KEY   (platform.openai.com > API keys; billed apart from ChatGPT Plus)
    GEMINI_API_KEY   (aistudio.google.com > Get API key)
    OPENAI_MODEL     optional, default below; `list_models` shows what the key can use
    GEMINI_MODEL     optional, default below

As an MCP server (stdio, JSON-RPC one message a line), registered in the
project's .mcp.json:

    py -3 tool/review_mcp.py

Tools: ask_chatgpt, ask_gemini (a prompt, plus files and pictures read from the
project by path, so a 280 KB review prompt never passes through the agent's
context; the answer is saved under output/translation/ai/ and a short head is
returned), list_models.

As a command line (the same calls, for a long review run in the background):

    py -3 tool/review_mcp.py ask openai --file output/prompts/all_translation_review_prompts/00_context.md \
        --file output/prompts/all_translation_review_prompts/ro.md --image .../images/ro/01_main_page.png \
        --prompt "Review this language." --out output/translation/ai/ro_chatgpt.md
    py -3 tool/review_mcp.py models gemini

Since 2026-12-10 (night) also `generate_image`, so that pixel-art sprite sheets
can be drawn overnight (owner's ruling of 2026-12-10: Gemini first, then
ChatGPT; five tries a sheet; several drawings bundled in one image; the drafts
cut in and committed; backgrounds left to the owner; docs/Art.md 12.59). Gemini
draws through the Gemini API's image models (generateContent with an IMAGE
response), OpenAI through the Images API (generations, or edits when reference
pictures are given). The picture is saved as PNG under output/generated/ and
every call writes one line to the spend ledger output/generated/spend.txt; when
the running total would pass the cap the call is refused before anything is
sent.

    IMAGE_SPEND_CAP     USD, default 20.00 (the command line's --cap overrides it)
    GEMINI_IMAGE_MODEL  optional, default below
    OPENAI_IMAGE_MODEL  optional, default below

    py -3 tool/review_mcp.py image --provider gemini --prompt-file output/prompts_lamps/objects_lamps.txt \
        --aspect 16:9 --ref sprites/objects_indoor.png --save output/generated/test.png
"""

import base64
import json
import mimetypes
import os
import struct
import sys
import threading
import time
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "output" / "translation" / "ai"
# Defaults only; set OPENAI_MODEL / GEMINI_MODEL to choose (list_models shows
# the names the key can use).
OPENAI_DEFAULT = "gpt-6.2-sol"  # 2026-12-06: answered on the owner's key
GEMINI_DEFAULT = "gemini-4-neon"  # 2026-12-06: answered on the owner's paid key
# Seconds: a whole language's review is long; Gemini's thinking passed 900 s on
# the Polish and Brazilian reviews of 2026-12-06.
TIMEOUT = 1800
# Files the tools may read: inside the project only, never the keys.
READABLE = (ROOT / "output", ROOT / "docs", ROOT / "lib" / "engine" / "lang", ROOT / "input")
PROTOCOL = "2025-06-18"


class Fail(Exception):
    pass


def _key(name):
    value = os.environ.get(name, "").strip()
    if not value or value.startswith("${"):  # an unexpanded .mcp.json placeholder
        raise Fail(f"{name} is not set: see the walkthrough in docs/features/Translation.md "
                   "(\"Reviews by ChatGPT and Gemini\").")
    return value


def _path(p, roots=READABLE, where="output/, docs/, input/ or lib/engine/lang/"):
    path = (ROOT / p).resolve() if not Path(p).is_absolute() else Path(p).resolve()
    if not any(path == r or r in path.parents for r in roots):
        raise Fail(f"{p}: only files under {where} are sent.")
    if not path.is_file():
        raise Fail(f"{p}: no such file.")
    return path


class _NoRedirect(urllib.request.HTTPRedirectHandler):
    """The key goes to the provider's own address only, never to a redirect
    (ChatGPT's review of this script, 2026-12-06)."""

    def redirect_request(self, *args, **kwargs):
        return None


_OPENER = urllib.request.build_opener(_NoRedirect)
MAX_BODY = 19_000_000  # bytes: Gemini refuses an inline request over 20 MB (both reviews, 2026-12-06)


def _open(req, timeout):
    """One request; a 429 or 503 (refused before any work, so not billed) is
    tried twice more after a pause. A timeout is not retried: the provider may
    have done, and billed, the work (ChatGPT's review, 2026-12-06)."""
    for wait in (5, 15, None):
        try:
            with _OPENER.open(req, timeout=timeout) as r:
                return json.loads(r.read().decode("utf-8"))
        except urllib.error.HTTPError as e:
            if e.code in (429, 503) and wait:
                time.sleep(wait)
                continue
            raise Fail(f"HTTP {e.code}: {e.read().decode('utf-8', 'replace')[:800]}")
        except urllib.error.URLError as e:
            raise Fail(f"network: {e.reason}")
        except TimeoutError:
            raise Fail(f"no answer within {timeout} s (it may still have been billed): "
                       "try again, or ask for less at once.")


def _post(url, body, headers):
    data = json.dumps(body).encode("utf-8")
    if len(data) > MAX_BODY:
        raise Fail(f"the request is {len(data) // 1_000_000} MB, over the 19 MB limit: "
                   "send fewer or smaller pictures.")
    return _open(urllib.request.Request(url, data=data,
                                        headers={"Content-Type": "application/json", **headers}),
                 TIMEOUT)


def _get(url, headers):
    return _open(urllib.request.Request(url, headers=headers), 60)


def _out_path(out, provider):
    """Answers are saved under output/translation/ai/ only, and never over an
    earlier answer (both reviews, 2026-12-06: `out` could write anywhere)."""
    root = OUT.resolve()
    if out:
        path = (ROOT / out).resolve()
        if root not in path.parents:
            raise Fail(f"{out}: answers are saved under output/translation/ai/ only.")
    else:
        path = root / f"{time.strftime('%Y%m%d_%H%M%S')}_{provider}.md"
    n, stem = 2, path.with_suffix("")
    while path.exists():
        path = Path(f"{stem}_{n}.md")
        n += 1
    return path


def _gather(prompt, files, images):
    text = []
    for f in files or []:
        path = _path(f)
        text.append(f"=== FILE {path.relative_to(ROOT).as_posix()} ===\n"
                    + path.read_text(encoding="utf-8"))
    if prompt:
        text.append(prompt)
    pics = []
    for i in images or []:
        path = _path(i)
        mime = mimetypes.guess_type(path.name)[0] or "image/png"
        pics.append((mime, base64.b64encode(path.read_bytes()).decode("ascii")))
    return "\n\n".join(text), pics


def ask(provider, prompt="", files=None, images=None, system=None, model=None, out=None):
    """Asks one provider; saves the answer; returns (path, answer, model)."""
    text, pics = _gather(prompt, files, images)
    if not text.strip():
        raise Fail("nothing to ask: give a prompt or files.")
    path = _out_path(out, provider)  # checked before anything is sent or paid for
    if provider == "openai":
        model = model or os.environ.get("OPENAI_MODEL") or OPENAI_DEFAULT
        content = [{"type": "text", "text": text}] + [
            {"type": "image_url", "image_url": {"url": f"data:{m};base64,{d}"}} for m, d in pics]
        messages = ([{"role": "system", "content": system}] if system else []) + [
            {"role": "user", "content": content}]
        data = _post("https://api.openai.com/v1/chat/completions",
                     {"model": model, "messages": messages},
                     {"Authorization": f"Bearer {_key('OPENAI_API_KEY')}"})
        choice = data["choices"][0]
        answer = choice["message"].get("content") or ""
        finish = choice.get("finish_reason")
        done = finish == "stop"
        usage = data.get("usage", {})
        used = f"{usage.get('prompt_tokens')} in, {usage.get('completion_tokens')} out"
        model = data.get("model", model)
    elif provider == "gemini":
        model = model or os.environ.get("GEMINI_MODEL") or GEMINI_DEFAULT
        parts = [{"text": text}] + [{"inline_data": {"mime_type": m, "data": d}} for m, d in pics]
        body = {"contents": [{"role": "user", "parts": parts}]}
        if system:
            body["system_instruction"] = {"parts": [{"text": system}]}
        data = _post(f"https://generativelanguage.googleapis.com/v1beta/models/{model}:generateContent",
                     body, {"x-goog-api-key": _key("GEMINI_API_KEY")})
        cands = data.get("candidates") or []
        if not cands:
            raise Fail(f"Gemini gave no answer: {json.dumps(data)[:800]}")
        # Thought parts are the model's working, not its answer.
        answer = "".join(p.get("text", "") for p in cands[0].get("content", {}).get("parts", [])
                         if not p.get("thought"))
        finish = cands[0].get("finishReason")
        done = finish == "STOP"
        usage = data.get("usageMetadata", {})
        used = (f"{usage.get('promptTokenCount')} in, "
                f"{(usage.get('candidatesTokenCount') or 0) + (usage.get('thoughtsTokenCount') or 0)} out")
        model = data.get("modelVersion", model)
    else:
        raise Fail(f"unknown provider {provider!r}: openai or gemini.")
    # A cut or blocked answer is saved, but marked, so it is never counted as a
    # finished review (both reviews, 2026-12-06).
    if not done or not answer.strip():
        answer = (f"**INCOMPLETE: the answer stopped with {finish!r}; do not count it as a review.**"
                  f"\n\n{answer}")
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(f"<!-- {provider} {model}, {time.strftime('%Y-%m-%d %H:%M')}, tokens {used}, "
                    f"finish {finish} -->\n\n{answer}", encoding="utf-8")
    return path, answer, model


def models(provider):
    if provider == "openai":
        data = _get("https://api.openai.com/v1/models",
                    {"Authorization": f"Bearer {_key('OPENAI_API_KEY')}"})
        return sorted(m["id"] for m in data.get("data", []))
    if provider == "gemini":
        data = _get("https://generativelanguage.googleapis.com/v1beta/models?pageSize=200",
                    {"x-goog-api-key": _key("GEMINI_API_KEY")})
        return sorted(m["name"].split("/", 1)[-1] for m in data.get("models", [])
                      if "generateContent" in m.get("supportedGenerationMethods", []))
    raise Fail(f"unknown provider {provider!r}: openai or gemini.")


# --------------------------------------------------------------------------
# Drawings: generate_image (2026-12-10, night; docs/Art.md 12.59).

GENERATED = ROOT / "output" / "generated"
LEDGER = GENERATED / "spend.txt"
# Defaults only; GEMINI_IMAGE_MODEL / OPENAI_IMAGE_MODEL choose. The names come
# from the models list of 2026-12-10 on the owner's keys: the newest flash image
# model of Gemini ("Nano Banana 2"; gemini-nano-banana-3 is half the price and
# the one Google now recommends, so it may replace it), and the model the OpenAI
# edits endpoint names as its default.
GEMINI_IMAGE_DEFAULT = "gemini-3.1-flash-image"
OPENAI_IMAGE_DEFAULT = "gpt-image-2.6-sunburst"
ASPECTS = ("16:9", "1:1", "4:3", "3:4", "9:16")  # the sheets' ratios
# OpenAI sizes by aspect (owner, 2026-12-10: 4:3 as 1536x1024 is fine).
OPENAI_SIZES = {"16:9": "1536x1024", "4:3": "1536x1024", "1:1": "1024x1024",
                "3:4": "1024x1536", "9:16": "1024x1536"}
GEMINI_SIZES = ("1K", "2K", "4K")
OPENAI_QUALITIES = ("low", "medium", "high")
# Pictures a drawing may be shown as reference: the sheets and the cut art too.
REF_READABLE = READABLE + (ROOT / "sprites", ROOT / "assets")
IMAGE_TIMEOUT = 300  # s; Google asks for 300 or more on 4K
DEFAULT_CAP = 20.00  # USD, owner 2026-12-10

# ESTIMATES in USD per picture, read off the providers' price pages on
# 2026-12-10; the ledger line is corrected from the usage the answer reports
# where it reports one (OpenAI; Gemini's output tokens). They decide only the
# cap check before a call, so a wrong guess costs at most one more picture.
# Gemini: per picture at each imageSize (the prompt and reference pictures add
# a fraction of a cent on top). OpenAI: per picture at each quality, square and
# the two 3:2 sizes (output tokens at 30 USD a million; the prompt at 5, a
# reference picture at 8).
PRICES = {
    "gemini-3.1-flash-image": {"1K": 0.067, "2K": 0.101, "4K": 0.151},
    "gemini-3.1-flash-image-preview": {"1K": 0.067, "2K": 0.101, "4K": 0.151},
    "gemini-3.1-flash-lite-image": {"1K": 0.0336, "2K": 0.0504, "4K": 0.113},
    "gemini-nano-banana-3": {"1K": 0.0336, "2K": 0.0504, "4K": 0.113},
    "gemini-nano-banana-2.1": {"1K": 0.0336, "2K": 0.0504, "4K": 0.113},
    "gemini-3-pro-image": {"1K": 0.134, "2K": 0.134, "4K": 0.24},
    "gemini-3-pro-image-preview": {"1K": 0.134, "2K": 0.134, "4K": 0.24},
    "gemini-2.5-flash-image": {"1K": 0.039, "2K": 0.039, "4K": 0.039},
    "gpt-image": {"low": {"1024x1024": 0.006, "1536x1024": 0.005, "1024x1536": 0.005},
                  "medium": {"1024x1024": 0.053, "1536x1024": 0.041, "1024x1536": 0.041},
                  "high": {"1024x1024": 0.211, "1536x1024": 0.165, "1024x1536": 0.165}},
}
GEMINI_OUT_PER_M = {"gemini-3-pro-image": 120.0, "gemini-3.1-flash-image": 60.0}  # else 30
OPENAI_PER_M = {"out": 30.0, "text_in": 5.0, "image_in": 8.0}
_LEDGER_LOCK = threading.Lock()


def _estimate(provider, model, quality, aspect):
    if provider == "gemini":
        table = PRICES.get(model) or PRICES.get(model.removesuffix("-preview"))
        if table is None:  # an unknown Gemini image model: the dearest known
            table = PRICES["gemini-3-pro-image"]
        return table[quality]
    return PRICES["gpt-image"][quality][OPENAI_SIZES[aspect]]


def _cap():
    raw = os.environ.get("IMAGE_SPEND_CAP", "").strip()
    try:
        return float(raw) if raw and not raw.startswith("${") else DEFAULT_CAP
    except ValueError:
        raise Fail(f"IMAGE_SPEND_CAP={raw!r} is not a number.")


def _spent():
    """The ledger's running total: one tab-separated line a call, the estimated
    USD last."""
    if not LEDGER.is_file():
        return 0.0
    total = 0.0
    for line in LEDGER.read_text(encoding="utf-8").splitlines():
        cells = line.split("\t")
        if len(cells) >= 5 and not line.startswith("#"):
            try:
                total += float(cells[-1])
            except ValueError:
                pass
    return total


def _record(provider, model, size, usd):
    LEDGER.parent.mkdir(parents=True, exist_ok=True)
    if not LEDGER.exists():
        LEDGER.write_text("# time\tprovider\tmodel\tsize\testimated USD (the last column is summed)\n",
                          encoding="utf-8")
    with LEDGER.open("a", encoding="utf-8") as f:
        f.write(f"{time.strftime('%Y-%m-%d %H:%M:%S')}\t{provider}\t{model}\t{size}\t{usd:.4f}\n")


def _save_path(save_as, provider):
    """Under output/ only, and never over an earlier drawing (a paid picture
    is not lost to a reused name)."""
    if save_as:
        path = (ROOT / save_as).resolve()
        if (ROOT / "output").resolve() not in path.parents:
            raise Fail(f"{save_as}: drawings are saved under output/ only.")
    else:
        path = GENERATED / time.strftime("%Y%m%d") / f"{time.strftime('%H%M%S')}_{provider}.png"
    path = path.with_suffix(".png")
    n, stem = 2, path.with_suffix("")
    while path.exists():
        path = Path(f"{stem}_{n}.png")
        n += 1
    return path


def _png_size(data):
    """(width, height) of a PNG, or None when the bytes are not one."""
    if len(data) < 24 or data[:8] != b"\x89PNG\r\n\x1a\n" or data[12:16] != b"IHDR":
        return None
    return struct.unpack(">II", data[16:24])


def _open_image(req, timeout):
    """One image request: a transport error, a 5xx or a 429 (refused before
    any work) is tried up to three times with a pause between; any other 4xx
    is final at once. A timeout is not retried: the picture may have been
    drawn, and billed."""
    for wait in (5, 20, None):
        try:
            with _OPENER.open(req, timeout=timeout) as r:
                return json.loads(r.read().decode("utf-8"))
        except urllib.error.HTTPError as e:
            text = e.read().decode("utf-8", "replace")[:800]
            if (e.code >= 500 or e.code == 429) and wait:
                time.sleep(wait)
                continue
            raise Fail(f"HTTP {e.code}: {text}")
        except urllib.error.URLError as e:
            if wait:
                time.sleep(wait)
                continue
            raise Fail(f"network: {e.reason}")
        except TimeoutError:
            raise Fail(f"no picture within {timeout} s (it may still have been billed).")


def _post_image(url, body, headers):
    data = json.dumps(body).encode("utf-8")
    if len(data) > MAX_BODY:
        raise Fail(f"the request is {len(data) // 1_000_000} MB, over the 19 MB limit: "
                   "send fewer or smaller reference pictures.")
    return _open_image(urllib.request.Request(url, data=data,
                                              headers={"Content-Type": "application/json", **headers}),
                       IMAGE_TIMEOUT)


def _refs(reference_images):
    pics = []
    for p in reference_images or []:
        path = _path(p, REF_READABLE, "output/, docs/, input/, lib/engine/lang/, sprites/ or assets/")
        mime = mimetypes.guess_type(path.name)[0] or "image/png"
        pics.append((mime, base64.b64encode(path.read_bytes()).decode("ascii")))
    return pics


def _gemini_image(prompt, aspect, pics, model, quality):
    parts = [{"text": prompt}] + [{"inline_data": {"mime_type": m, "data": d}} for m, d in pics]
    body = {"contents": [{"role": "user", "parts": parts}],
            "generationConfig": {"responseModalities": ["IMAGE"],
                                 "imageConfig": {"aspectRatio": aspect, "imageSize": quality}}}
    data = _post_image(f"https://generativelanguage.googleapis.com/v1beta/models/{model}:generateContent",
                       body, {"x-goog-api-key": _key("GEMINI_API_KEY")})
    cands = data.get("candidates") or []
    if not cands:
        raise Fail(f"Gemini drew nothing: {json.dumps(data)[:800]}")
    for part in cands[0].get("content", {}).get("parts", []):
        blob = part.get("inlineData") or part.get("inline_data")
        if blob and blob.get("data"):
            break
    else:
        text = "".join(p.get("text", "") for p in cands[0].get("content", {}).get("parts", []))
        raise Fail(f"Gemini answered with no picture ({cands[0].get('finishReason')}): {text[:800]}")
    usage = data.get("usageMetadata", {})
    out_tokens = usage.get("candidatesTokenCount")
    usd = None
    if out_tokens:
        per_m = GEMINI_OUT_PER_M.get(model.removesuffix("-preview"), 30.0)
        usd = out_tokens * per_m / 1e6
    return base64.b64decode(blob["data"]), blob.get("mimeType") or blob.get("mime_type"), \
        data.get("modelVersion", model), usd


def _openai_image(prompt, aspect, pics, model, quality):
    size = OPENAI_SIZES[aspect]
    body = {"model": model, "prompt": prompt, "size": size, "quality": quality, "n": 1,
            "output_format": "png", "background": "transparent"}
    url = "https://api.openai.com/v1/images/generations"
    if pics:
        url = "https://api.openai.com/v1/images/edits"
        body["images"] = [{"image_url": f"data:{m};base64,{d}"} for m, d in pics]
    headers = {"Authorization": f"Bearer {_key('OPENAI_API_KEY')}"}
    try:
        data = _post_image(url, body, headers)
    except Fail as e:
        # A model that takes no transparent background: once more, opaque.
        if not (str(e).startswith("HTTP 400") and "background" in str(e)):
            raise
        body["background"] = "opaque"
        data = _post_image(url, body, headers)
    items = data.get("data") or []
    if not items or not items[0].get("b64_json"):
        raise Fail(f"OpenAI drew nothing: {json.dumps(data)[:800]}")
    usage = data.get("usage", {})
    usd = None
    if usage.get("output_tokens") is not None:
        ins = usage.get("input_tokens_details", {})
        usd = (usage.get("output_tokens", 0) * OPENAI_PER_M["out"]
               + ins.get("text_tokens", 0) * OPENAI_PER_M["text_in"]
               + ins.get("image_tokens", 0) * OPENAI_PER_M["image_in"]) / 1e6
    return base64.b64decode(items[0]["b64_json"]), "image/png", data.get("model", model), usd


def generate_image(provider, prompt, save_as=None, aspect="16:9", reference_images=None,
                   model=None, quality=None):
    """Draws one picture; saves it as PNG; writes the ledger; returns one line."""
    if provider not in ("gemini", "openai"):
        raise Fail(f"unknown provider {provider!r}: gemini or openai.")
    if aspect not in ASPECTS:
        raise Fail(f"aspect {aspect!r}: one of {', '.join(ASPECTS)}.")
    if not (prompt or "").strip():
        raise Fail("nothing to draw: give a prompt.")
    if provider == "gemini":
        model = model or os.environ.get("GEMINI_IMAGE_MODEL") or GEMINI_IMAGE_DEFAULT
        quality = quality or "1K"
        if quality not in GEMINI_SIZES:
            raise Fail(f"quality {quality!r} for Gemini: one of {', '.join(GEMINI_SIZES)}.")
    else:
        model = model or os.environ.get("OPENAI_IMAGE_MODEL") or OPENAI_IMAGE_DEFAULT
        quality = quality or "high"
        if quality not in OPENAI_QUALITIES:
            raise Fail(f"quality {quality!r} for OpenAI: one of {', '.join(OPENAI_QUALITIES)}.")
    pics = _refs(reference_images)
    path = _save_path(save_as, provider)  # checked before anything is sent or paid for
    estimate = _estimate(provider, model, quality, aspect)
    cap = _cap()
    with _LEDGER_LOCK:
        spent = _spent()
        if spent + estimate > cap:
            raise Fail(f"spend cap: {spent:.2f} USD spent so far (output/generated/spend.txt) and this "
                       f"picture is about {estimate:.3f}, over the cap of {cap:.2f} USD. Raise "
                       f"IMAGE_SPEND_CAP (or --cap) to go on.")
    if provider == "gemini":
        data, mime, model, usd = _gemini_image(prompt, aspect, pics, model, quality)
    else:
        data, mime, model, usd = _openai_image(prompt, aspect, pics, model, quality)
    usd = estimate if usd is None else usd
    size = _png_size(data)
    note = ""
    if size is None:
        # Not a PNG (Gemini may answer JPEG): converted when PIL is installed,
        # else saved under its own extension and said so.
        try:
            from io import BytesIO
            from PIL import Image  # optional; the owner installs packages
            img = Image.open(BytesIO(data))
            out = BytesIO()
            img.save(out, "PNG")
            data, size = out.getvalue(), img.size
        except ImportError:
            ext = mimetypes.guess_extension(mime or "") or ".bin"
            path = path.with_suffix(ext)
            note = f" (NOT a PNG: {mime}; saved as {ext})"
            size = (0, 0)
        except Exception as e:
            raise Fail(f"the answer is not a picture ({mime}): {type(e).__name__}: {e}")
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data)
    with _LEDGER_LOCK:
        _record(provider, model, f"{size[0]}x{size[1]}", usd)
        total = _spent()
    return (f"{path.relative_to(ROOT).as_posix()} {size[0]}x{size[1]} {provider} {model} "
            f"~{usd:.4f} USD (ledger {total:.2f} of {cap:.2f} cap){note}")


# --------------------------------------------------------------------------
# MCP over stdio.

_ASK_SCHEMA = {
    "type": "object",
    "properties": {
        "prompt": {"type": "string", "description": "What to ask (after the files)."},
        "files": {"type": "array", "items": {"type": "string"},
                  "description": "Project paths of text files sent first, in order "
                                 "(output/, docs/, input/, lib/engine/lang/ only)."},
        "images": {"type": "array", "items": {"type": "string"},
                   "description": "Project paths of pictures sent with it."},
        "system": {"type": "string", "description": "Optional system instruction."},
        "model": {"type": "string", "description": "Optional model name; default from the environment."},
        "out": {"type": "string", "description": "Optional project path to save the answer "
                                                 "(default output/translation/ai/<time>_<provider>.md)."},
    },
}
TOOLS = [
    {"name": "ask_chatgpt", "description": "Ask ChatGPT (OpenAI API). The answer is saved to a file; "
                                           "the result gives its path and its first lines.",
     "inputSchema": _ASK_SCHEMA},
    {"name": "ask_gemini", "description": "Ask Gemini (Google AI API). The answer is saved to a file; "
                                          "the result gives its path and its first lines.",
     "inputSchema": _ASK_SCHEMA},
    {"name": "list_models", "description": "The model names the key of a provider can use.",
     "inputSchema": {"type": "object", "required": ["provider"],
                     "properties": {"provider": {"type": "string", "enum": ["openai", "gemini"]}}}},
    {"name": "generate_image",
     "description": "Draw one picture (a pixel-art sprite sheet) with Gemini or OpenAI, saved as PNG "
                    "under output/generated/. Every call is written to the spend ledger "
                    "output/generated/spend.txt and refused when the total would pass the cap "
                    "(IMAGE_SPEND_CAP, default 20 USD). Returns one line: path, size, provider, "
                    "model, estimated cost.",
     "inputSchema": {"type": "object", "required": ["provider", "prompt"], "properties": {
         "provider": {"type": "string", "enum": ["gemini", "openai"],
                      "description": "gemini first by policy; openai when Gemini's tries are spent."},
         "prompt": {"type": "string", "description": "What to draw."},
         "save_as": {"type": "string",
                     "description": "Project path for the PNG, under output/ (default "
                                    "output/generated/<yyyymmdd>/<hhmmss>_<provider>.png); never "
                                    "overwrites: a taken name gets _2, _3."},
         "aspect": {"type": "string", "enum": list(ASPECTS), "description": "Default 16:9."},
         "reference_images": {"type": "array", "items": {"type": "string"},
                              "description": "Project paths of pictures shown as reference "
                                             "(sprites/, assets/, output/, input/, docs/)."},
         "model": {"type": "string", "description": "Optional model name; default from the environment "
                                                    "(GEMINI_IMAGE_MODEL, OPENAI_IMAGE_MODEL)."},
         "quality": {"type": "string",
                     "description": "Gemini: 1K (default), 2K, 4K. OpenAI: low, medium, high (default)."},
     }}},
]
HEAD = 4000  # characters of the answer returned inline


def _call(name, args):
    if name in ("ask_chatgpt", "ask_gemini"):
        provider = "openai" if name == "ask_chatgpt" else "gemini"
        path, answer, model = ask(provider, args.get("prompt", ""), args.get("files"),
                                  args.get("images"), args.get("system"), args.get("model"),
                                  args.get("out"))
        more = "" if len(answer) <= HEAD else f"\n\n[... {len(answer) - HEAD} more characters in the file]"
        return (f"{provider} ({model}) answered, {len(answer)} characters, saved to "
                f"{path.relative_to(ROOT).as_posix()}\n\n{answer[:HEAD]}{more}")
    if name == "list_models":
        return "\n".join(models(args["provider"]))
    if name == "generate_image":
        return generate_image(args.get("provider"), args.get("prompt", ""), args.get("save_as"),
                              args.get("aspect") or "16:9", args.get("reference_images"),
                              args.get("model"), args.get("quality"))
    raise Fail(f"unknown tool {name}")


_LOCK = threading.Lock()


def _send(msg):
    with _LOCK:  # calls answer from their own threads, one line at a time
        sys.stdout.write(json.dumps(msg, ensure_ascii=False) + "\n")
        sys.stdout.flush()


def _tool(mid, p):
    try:
        text, error = _call(p.get("name"), p.get("arguments") or {}), False
    except Fail as e:
        text, error = str(e), True
    except Exception as e:  # report, never crash the server
        text, error = f"{type(e).__name__}: {e}", True
    _send({"jsonrpc": "2.0", "id": mid,
           "result": {"content": [{"type": "text", "text": text}], "isError": error}})


def serve():
    # Both ways UTF-8: on Windows stdin is otherwise the ANSI code page, and
    # "ș", "ł" or "é" in a prompt would break (both reviews, 2026-12-06).
    sys.stdin.reconfigure(encoding="utf-8")
    sys.stdout.reconfigure(encoding="utf-8")
    for line in sys.stdin:
        line = line.strip()
        if not line:
            continue
        try:
            msg = json.loads(line)
        except ValueError:
            continue
        mid, method = msg.get("id"), msg.get("method")
        if mid is None:
            continue  # a notification (initialized, cancelled): nothing to answer
        if method == "initialize":
            _send({"jsonrpc": "2.0", "id": mid, "result": {
                "protocolVersion": msg.get("params", {}).get("protocolVersion", PROTOCOL),
                "capabilities": {"tools": {}},
                "serverInfo": {"name": "llm-review", "version": "1.0"}}})
        elif method == "ping":
            _send({"jsonrpc": "2.0", "id": mid, "result": {}})
        elif method == "tools/list":
            _send({"jsonrpc": "2.0", "id": mid, "result": {"tools": TOOLS}})
        elif method == "tools/call":
            # Its own thread: a review takes minutes, and pings and the other
            # provider's call are answered meanwhile (both reviews, 2026-12-06).
            threading.Thread(target=_tool, args=(mid, msg.get("params", {})), daemon=True).start()
        else:
            _send({"jsonrpc": "2.0", "id": mid,
                   "error": {"code": -32601, "message": f"no method {method}"}})


def cli(argv):
    import argparse
    ap = argparse.ArgumentParser(prog="review_mcp.py")
    sub = ap.add_subparsers(dest="cmd", required=True)
    a = sub.add_parser("ask")
    a.add_argument("provider", choices=["openai", "gemini"])
    a.add_argument("--prompt", default="")
    a.add_argument("--file", action="append", default=[])
    a.add_argument("--image", action="append", default=[])
    a.add_argument("--system")
    a.add_argument("--model")
    a.add_argument("--out")
    m = sub.add_parser("models")
    m.add_argument("provider", choices=["openai", "gemini"])
    g = sub.add_parser("image", help="draw one picture; see generate_image")
    g.add_argument("--provider", choices=["gemini", "openai"], required=True)
    g.add_argument("--prompt", default="", help="the text, or add to --prompt-file")
    g.add_argument("--prompt-file", help="project path of a text file with the prompt")
    g.add_argument("--aspect", choices=list(ASPECTS), default="16:9")
    g.add_argument("--ref", action="append", default=[], help="a reference picture (repeatable)")
    g.add_argument("--save", help="where to save the PNG, under output/")
    g.add_argument("--model")
    g.add_argument("--quality", help="Gemini 1K/2K/4K; OpenAI low/medium/high")
    g.add_argument("--cap", type=float, help="spend cap in USD for this call (else IMAGE_SPEND_CAP, 20)")
    args = ap.parse_args(argv)
    try:
        if args.cmd == "ask":
            path, answer, model = ask(args.provider, args.prompt, args.file, args.image,
                                      args.system, args.model, args.out)
            print(f"{args.provider} ({model}): {len(answer)} characters -> {path}")
        elif args.cmd == "image":
            prompt = args.prompt
            if args.prompt_file:
                prompt = _path(args.prompt_file, REF_READABLE,
                               "output/, docs/, input/, lib/engine/lang/, sprites/ or assets/"
                               ).read_text(encoding="utf-8") + ("\n\n" + prompt if prompt else "")
            if args.cap is not None:
                os.environ["IMAGE_SPEND_CAP"] = str(args.cap)
            print(generate_image(args.provider, prompt, args.save, args.aspect, args.ref,
                                 args.model, args.quality))
        else:
            print("\n".join(models(args.provider)))
    except Fail as e:
        sys.exit(str(e))


if __name__ == "__main__":
    if len(sys.argv) > 1:
        cli(sys.argv[1:])
    else:
        serve()
