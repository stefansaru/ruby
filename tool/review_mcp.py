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
"""

import base64
import json
import mimetypes
import os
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


def _path(p):
    path = (ROOT / p).resolve() if not Path(p).is_absolute() else Path(p).resolve()
    if not any(path == r or r in path.parents for r in READABLE):
        raise Fail(f"{p}: only files under output/, docs/, input/ or lib/engine/lang/ are sent.")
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
    args = ap.parse_args(argv)
    try:
        if args.cmd == "ask":
            path, answer, model = ask(args.provider, args.prompt, args.file, args.image,
                                      args.system, args.model, args.out)
            print(f"{args.provider} ({model}): {len(answer)} characters -> {path}")
        else:
            print("\n".join(models(args.provider)))
    except Fail as e:
        sys.exit(str(e))


if __name__ == "__main__":
    if len(sys.argv) > 1:
        cli(sys.argv[1:])
    else:
        serve()
