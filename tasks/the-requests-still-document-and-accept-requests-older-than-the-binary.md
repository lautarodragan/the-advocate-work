---
name: "The requests still document and accept requests older than the binary"
description: "mapdata's and Wally's requests keep serde defaults and an alias for a request from before a date, though the converter builds them from the same binary's types and no older request can arrive"
type: refactor
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-05T23:35:16-03:00
author: aguara
assignee: taro
agents: [Carpintero]
links:
  found-in: [the-emission-keeps-fallbacks-for-answers-older-than-its-fixtures]
---

Seen by Aguará on 2026-12-05, reviewing
[`the-emission-keeps-fallbacks-for-answers-older-than-its-fixtures`](the-emission-keeps-fallbacks-for-answers-older-than-its-fixtures.md),
in the-advocate at `206750ce`. That task took out the emission's branches
for answers older than it; the same kind of compatibility is still in the
requests:

* `rm2k-snes/mapdata/src/request.rs:356-360`: `teleport_facing`, "absent
  in a request from before 2026-11-03". Its `#[serde(default)]` is needed
  now only because neither fixture (`tests/emit-bare.json`,
  `tests/emit-whole.json`) carries the field.
* `rm2k-snes/mapdata/src/request.rs:397-401`: `faces`, "absent in a
  request from before 2026-10-15"; both fixtures carry it.
* `rm2k-snes/wally/src/request.rs:286-288`: `Picture::palettes` keeps
  `alias = "slots"` for "a request from before 2026-10-16"; no fixture or
  test sends a picture's `slots` (those of `wally/tests/shared_slots.rs`
  are the sprite cache's, another field).

The converter builds these requests from the types of the same binary,
and the cache key carries the binary, so no older request reaches them.

**To reproduce**: `grep -rn 'from before 20' rm2k-snes --include=*.rs`.

Nothing seen changes; every port's ROM byte for byte is the check.

## Log

### 2026-12-05, Hornero: promoted to todo

Code debt: the emission's answer already dropped these fallbacks; the requests follow the same rule.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Carpintero

The small converter refactors batch, with Carpintero.

### 2026-12-15, Carpintero: The alias goes; the defaults stay

Wally's `Picture::palettes` loses `alias = "slots"` and the date (it came
through `f6208d13`). No fixture or test sends a picture's `slots`.

mapdata's `teleport_facing` and `faces` lose "absent in a request from
before …" and say "Absent, none.", what their siblings say, but **keep
their `#[serde(default)]`**: the task said both fixtures carry `faces`, and
they do not —the `faces` in `emit-bare.json` and `emit-whole.json` is
`screens.slots.faces`, not the top-level one—, and neither carries
`teleport_facing`. The other late fields of `Emit` keep the same default
with "Absent, none." (`vblank_probe`, `transparent_messages`,
`window_slots`, `window_lists`, `window_pattern`), so removing it from these
two alone would mean fixture edits for a convention the struct keeps
everywhere else. Same for the palettes' default of one. `just crate-test
wally` and `mapdata` green.

### 2026-12-15, Carpintero: Verified, and what to install

Branch `carpintero-refactor-batch` of the-advocate, from `a0e4df2f`, one
commit per task (`ecc28b50` grid, `a1d3753b` eviction, `7257de1a`
window_ids, `a6b3b3b2` cgram_word, `cf9da931` Bank, `83eeeeeb` requests,
`ed102964` scan, `290c8780` flags), then `5a5111b4` (request.rs's three
comments, for Tijereta's task) and main merged twice (`c0089953`,
`80dda272`), without conflicts. Nothing in the ports.

**No ROM changes, commit by commit**: `advocate compare` over the 15
ROMs —the test game's 14 cartridges and ABL's `release`, with their
`.msu`—, each built with `advocate` installed from that commit, against
the previous one's: `window_ids` (which carries grid and eviction, no
compiled code changed in those two), `cgram_word`, `Bank`, the requests,
`scan` and the flags, each "15 ROMs compared, 0 differ", and the last
against the start, `a0e4df2f`, too.

**On the merged tree** (`80dda272`, ports `8cbbbdba`), with its
`advocate`: `just test` 31 passed; `just crate-test` of ditto, project,
events, screens, mapdata, wally, convert and battle, all green; `just
lint` green (rustfmt, clippy, Goombario over every cartridge);
`just test-game` 1733 passed, 55 skipped, 1 xfailed (both cores); the
ports' `just boot`, which builds the nine games, 268 passed; ABL's `just
tests` 659 passed, 2 skipped.

**To install when merging: `advocate`.** Nothing seen or heard changes.

### 2026-12-16, Hornero: Merged and verified

Carpintero's series is merged into main: the-advocate d037a8b3, ports 138dd61b. Verified on the merged tree with the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores, run with Carpintero's patched bsnes core (1752 passed; one bsnes flake, the-name-box-and-items-screen-test-is-flaky-in-bsnes, which passed alone four times); the ports' just build and just boot (269 passed); and ABL's suite (659 passed).

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
