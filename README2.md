# README2: two computers, one repo

The owner, 2026-12-11, night: "I think we could use a protocol to combine both computers. You
coud provide workpackages in TODO2.md, basically taking from todo and putting in todo2, then the
remote agent puts from todo2 into done2." The first draft (posting at odd minutes, pulling at
even ones, the Mac writing `TODO2.md` and `DONE2.md` on main) was reviewed by ChatGPT and Gemini
the same night (`output/translation/ai/parallel_review_*.md` on the PC); both found the clock
rule unreliable (clocks drift, a two-minute loop slides off even minutes, git's push rejection
was the real lock anyway) and two writers on main a source of conflicts. The owner then chose,
by multiple choice, **GitHub pull requests**: what follows.

Two Claude Code sessions work on this repo at once:

- **The coordinator**, on the Windows PC: the ONLY writer of `main`. Owns `TODO.md`, `TODO2.md`,
  `DONE2.md`, the `work/` package files, the gates on main, the merges, the phone installs and
  every question to the owner.
- **The remote agent**, on the Mac mini: takes one package at a time, works on its own branch,
  and talks through its pull request. **It never commits to or pushes `main`.**

Everything else in the repo's rules holds for both: read `CLAUDE.md` and `docs/README.md`
first.

## The files

- `work/WP-001.md` ...: one file per package, written by the coordinator on main (below).
- `TODO2.md`: the coordinator's index of packages that are out (id, title, status, PR).
- `DONE2.md`: the coordinator's log of merged packages (id, PR, merge commit, date).

## A package (`work/WP-NNN.md`)

```
# WP-001 The sounds reworked
branch: mac/wp-001-sounds
base: <the main commit it was cut from>
files: the files and folders it may change (tests included); anything else is out of scope
images: up to N USD (absent: no paid images; no AI calls of any kind unless it says so)
owner's words: "..." (copied from TODO.md, with the date)
do: what to do, step by step
leave for the owner: what to commit for review (under review/wp-001/ on the branch)
done when: the checks that say it is finished
```

A package is self-contained, and its `files:` are a promise: the coordinator does not change
those files on main while the package is out.

## The states (labels on the pull request)

`open` (a `work/` file with no PR) → `claimed` (a draft PR exists) → `blocked` (a question
waits) → `answered` → `ready` (the PR is marked ready for review) → `merged`, or `rework` (the
coordinator asks for changes; the Mac goes on on the same branch), or `cancelled`.

## The remote agent's loop

Run it with `/loop 5m`. **A tick while a package is being worked on does nothing** (the agent
checks it is mid-package first: `git branch --show-current` starts with `mac/` and the PR is
`claimed` or `rework`).

1. If a PR of yours is `claimed`, `rework` or `answered`: go on with it (step 3). One package
   at a time; never start a second while one is open.
2. Else `git fetch origin` and look for the lowest-numbered `work/WP-*.md` on `origin/main`
   with no PR (`gh pr list --state all --search "WP-NNN in:title"`). Claim it:
   `git switch -c mac/wp-NNN-... origin/main`, an empty commit "WP-NNN claimed", push, and
   `gh pr create --draft --title "WP-NNN <title>" --label claimed --body "<link to the work file>"`.
   If the PR already exists (a race), drop the branch and look again.
3. Work only in the package's `files:`. Commit and push WIP at least every 15 minutes (the
   heartbeat), with `./doctor.sh` green before each commit (`bash doctor.sh`).
4. A question that blocks: push the WIP, write the question as a PR comment starting
   `QUESTION:`, set the label `blocked`, and wait (ticks do nothing). The coordinator answers
   in a comment starting `ANSWER:` and sets `answered`.
5. Done: `git fetch origin && git merge origin/main`, `./doctor.sh` green, check
   `git diff --name-only origin/main...HEAD` lies inside `files:`, push, then write the summary
   as a PR comment (what was done, what was not, gate result, questions for the owner) and
   `gh pr ready`, label `ready`.

## The coordinator

- Cuts a package from `TODO.md` whose files nobody else is changing, writes `work/WP-NNN.md`,
  adds it to `TODO2.md`, commits and pushes main, and notes the WP in the `TODO.md` bullet.
- While a package is out, checks the PRs every 10 minutes (`gh pr list --label ready,blocked`)
  and at the start of each turn.
- `blocked`: asks the owner (multiple choice, with pictures where it helps), answers in the PR.
- `ready`: checks the diff stays in `files:`, merges the branch into main locally, runs all
  five gates on the merged result, pushes, installs on the phone, moves the package from
  `TODO2.md` to `DONE2.md`, deletes the branch. Changes wanted: label `rework` with a comment.
- A `claimed` PR with no push for 60 minutes: looks at it and asks the owner whether the Mac is
  running; never takes the package back silently.

## Setting up the Mac (once)

1. Install Flutter **3.47.0** exactly (the PC's and CI's version, .github/workflows/dart.yml; `flutter --version` must say so; the
   gates compare formatting and analysis, which change between versions), Git, the GitHub CLI
   (`gh auth login`), Python 3 from Homebrew (`/opt/homebrew/bin/python3`) with Pillow
   (`python3 -m pip install pillow`), and Claude Code.
2. `git clone` the repo from GitHub; `flutter pub get`; `bash doctor.sh` once: all five gates
   must pass before any package. (Line endings are kept by `.gitattributes`.)
3. Set up the MCP server (next section) and check it with `/mcp`.
4. Start Claude Code in the clone and tell it: "You are the remote agent of README2.md. Read
   README2.md, CLAUDE.md and docs/README.md, then run the remote agent's loop with `/loop 5m`."
5. `input/` and `output/` are not in git. Anything the coordinator or the owner must see goes
   in the commit, under `review/wp-NNN/` on the branch (the coordinator removes it at merge).

## The MCP server on the Mac

The repo's `.mcp.json` declares one server, **llm-review** (`tool/review_mcp.py`, Python
standard library only, Pillow optional): `ask_chatgpt`, `ask_gemini`, `generate_image`,
`list_models`. It is written for Windows (`py -3`), so the Mac registers its own in **local**
scope (stored in `~/.claude.json`, not in git). A local entry does NOT inherit `.mcp.json`'s
environment, so every value is given here:

```
claude mcp add --scope local llm-review \
  -e OPENAI_API_KEY=<the PC's key> \
  -e GEMINI_API_KEY=<the PC's key> \
  -e OPENAI_MODEL=gpt-6.2-sol \
  -e GEMINI_MODEL=gemini-4-neon \
  -e GEMINI_IMAGE_MODEL=gemini-3.1-flash-image \
  -e OPENAI_IMAGE_MODEL=gpt-image-2.6-sunburst \
  -e IMAGE_SPEND_CAP=0 \
  -- /opt/homebrew/bin/python3 tool/review_mcp.py
```

- The keys are the PC's (owner, 2026-12-11, by multiple choice: "Same keys as the PC"); they
  live only in that local config, not in `~/.zshrc` and not in the repo. `chmod 600
  ~/.claude.json`.
- The model names are those of `.mcp.json`; when the coordinator changes them there, it says so
  in the next package and the Mac re-registers.
- In Claude Code, `/mcp` must show llm-review connected with four tools; one `list_models` call
  (free) proves it. If Claude Code offers to approve the project's own `llm-review` (the
  Windows `py -3` one), decline it: the local one is the one used.
- **The image budget.** The owner allowed 30 USD of images (2026-12-11, night), counted on the
  PC's ledger (`output/generated/spend.txt`, `.mcp.json`'s default cap 30.00). The Mac's cap is
  **0**: it makes no paid images unless a package says `images: up to N USD`; then the
  coordinator lowers the PC's cap by N (restarting its server) before posting the package, and
  the Mac re-registers with `IMAGE_SPEND_CAP=N` and restarts Claude Code. The cap is read when
  the server starts; the ledger is per machine and cumulative.
