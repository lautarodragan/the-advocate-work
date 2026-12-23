---
name: "The tools' checkout is searched for a game's resources"
description: "The converter puts the root of the-advocate's checkout among the folders a resource is looked up in, before the game and the RTP; it has no RM2k folder, so it finds nothing, and nobody says why it is there"
type: refactor
status: done
status-changed: 2026-12-06T00:17:28-03:00
created: 2026-11-23T05:14:59-03:00
assignee: taro
author: huron
agents: [cardon, Aguará]
links:
  found-in: [a-conversion-cache-shared-by-the-worktrees]
---

Seen by Hurón on 2026-11-23, in
[`a-conversion-cache-shared-by-the-worktrees`](a-conversion-cache-shared-by-the-worktrees.md),
with the-advocate at `75d46e3c`.

**What happens**: `search_dirs` in `rm2k-snes/convert/src/convert.rs`
puts `rm2k_project::suite::root()` —the checkout the tools were installed
from— among the folders every lookup goes through, after the patches'
built images and before the game and the RTP; `wally` and the images
receive it as a `--search-dir`. A lookup opens `<dir>/<RM2k folder>/<file>`
(`find_resource` in `rm2k-render`, `resources::find` in the converter),
and the checkout's root has no folder named as one of RM2k's, so it finds
nothing there. A folder called `Picture/` or `System/` at the root of the
tools would cover the game's without a word.

`git log -S` takes it back to `97827508`, the converter's port to Rust;
no comment or commit says why it is there.

The shared cache had to work around it: a `--search-dir` goes into a
stage's key by its RM2k folders alone (see `Reads::Resources` in
`rm2k-snes/convert/src/stage.rs`), or any change to the runtime would have
expired every Wally answer.

## Log

### 2026-11-24, Cardón: to todo

Still so at `8b069fc2`: `search_dirs` in
`rm2k-snes/convert/src/convert.rs` (line 2209) puts
`rm2k_project::suite::root()` first. Code debt with a clear fix: take it
out, and the ROMs of every game come out byte for byte equal (it finds
nothing today). It goes the same way as
[`one-advocate-command`](one-advocate-command.md)'s self-contained binary,
which cannot count on a checkout.

### 2026-12-04, Hornero: queued

At taro's request; it waits for an agent free, and for no merge in
particular.

### 2026-12-04, Hornero: what it waits for

Aguará's `the-maps-pictures-are-converted-one-after-another`: the converter's resource folders, beside its map preparation.

### 2026-12-04, Hornero: taken for Aguará

What it waited for is merged and pushed (the-advocate `f3247938`).

### 2026-12-04, Aguará: why it was there, and out

At the-advocate `f3247938` and the ports `8ea6b97f`, on branches
`aguara-resources` of both.

#### Why

`git log -S` past the Rust port: in Python it was `[project.root(),
game_dir, rtp_dir]` in `render_map.py`, and before that `[REPO, GAME_DIR,
RTP_DIR]`, born with the first renderer, `4e44a1ea` (2026-08-31). That day
the repo's root had `Chipset/`, `Charset/` and `Maps/`, copies of the
game's files, and its README said "the chipsets are looked for first in
this repo's `Chipset/` and then in the game". `ffa86585` (2026-09-03,
"fuera lo duplicado") deleted those three folders as copies, and the root
stayed in the list with nothing to find. Nothing of the tools' checkout
has a folder named as one of RM2k's today: no test game asset is looked up
through it (the test game is a game, with its own `GAME_DIR`).

#### What changed

* `search_dirs` in `rm2k-snes/convert/src/convert.rs`: the patches' built
  images, the game and the RTP.
* `Reads::Resources` in `stage.rs` stays: a game's folder also has files
  no lookup opens —its executable, its saves—. Its comment and its test
  say that now instead of the tools' checkout.
* ABL's harness, `tests/harness/render_map.py` in the ports, had the same
  list: the same change.

#### Verified

The eight ports' `.sfc` and `.msu` and ABL's `abl.sfc` and `abl.msu`,
built with the global `advocate` (at `f3247938`) and with this branch's,
are byte for byte the same. Commits: the-advocate `2f23875b`, the ports
`86b343d4`.

### 2026-12-05, Aguará: to testing

Verified together with
[`desert-nightmare-the-warehouse-monster-is-not-drawn`](desert-nightmare-the-warehouse-monster-is-not-drawn.md),
on the branch with both, with this branch's `advocate`: `just test`, `just
lint` and `just test-game` in the-advocate (SoundFont FluidR3), ABL's `just
tests`, and the ports' `just build` and `just boot`, all green. Then main
merged (Chajá's System change, `runtime/vblank.s` and the test game) and
`just test-game` run again on the merge: green but for
`test_msu_effects.py`, which crashed bsnes —main's known red,
[`the-test-game-s-msu-effects-break-bsnes-late-in-the-suite`](the-test-game-s-msu-effects-break-bsnes-late-in-the-suite.md)—;
without it, the rest passed. To install when merging: `advocate`.

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Carpintero, against the-advocate 206750ce and the ports 31bc8e74: what the log says holds on main, and its tests ran.
