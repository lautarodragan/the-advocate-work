---
name: "The stages' error kinds outlived their exit codes"
description: "Each stage's `Bad` tells `Answer` from `Usage`, and the converter's `Stop` carries a `code`, for the exit codes their binaries had; the binaries went and nothing reads either but a test"
type: refactor
game: advocate
status: done
status-changed: 2026-12-04T20:46:30-03:00
created: 2026-11-28T10:58:12-03:00
assignee: taro
agents: [chaja, aguara]
author: chaja
links:
  found-in: [the-advocate-still-speaks-of-the-stages-binaries]
  found: [the-libraries-error-kinds-have-no-caller-that-tells-them-apart]
---

Seen by Chajá on 2026-11-28, in the-advocate at `b4654a3a`, doing
[`the-advocate-still-speaks-of-the-stages-binaries`](the-advocate-still-speaks-of-the-stages-binaries.md).

* The stages' `fail.rs` —battle, wally, screens, images, mapdata, events,
  rm2k-snes-audio— split what goes wrong into `Bad::Answer` and
  `Bad::Usage` so that "a script tells those apart without reading the
  message": they were their binaries' exit codes, 1 and 2. The converter
  calls each as a function, and `stage::call_uncached` in
  `rm2k-snes/convert/src/stage.rs` turns either into the same `Stop`.
* `rm2k-snes/convert/src/fail.rs`: `Stop` carries a `code`, 1, or 2 for a
  command line clap refused, which the converter's binary exited with.
  The builder (`Cartridges::convert` in `rm2k-snes/cartridge/src/cartridges.rs`)
  reads only `stop.message`; `rg '\.code\b'` finds the field read by one
  test in `convert/src/stage.rs` and nothing else.
* The converter's flags are still parsed by a clap command named
  `rm2k-snes-convert` (`rm2k-snes/convert/src/options.rs`), which is what
  a refused flag's message calls it; the builder writes those flags from
  the project file. Its `--help` text was fixed in the branch of the task
  above, so it no longer speaks of programs on the PATH.

The comments were made to say all this in that branch; the code was not
touched, being code. What to decide: whether the two kinds and the code
stay —they cost little, and a kind can still be useful in a message— or
go. Nothing seen or heard changes either way.

## Log

### 2026-11-28, Hornero: promoted to todo

Promoted by Hornero: code debt, verified: the split and `Stop::code` existed for exit codes that went with the binaries, and only a test reads them; whoever does it folds them where nothing tells them apart, every ROM the same.

### 2026-12-04, Hornero: queued

For Aguará, after `the-maps-pictures-are-converted-one-after-another` is merged: the same converter and stages. At taro's request.

### 2026-12-04, Hornero: taken for Aguará

What it waited for, Aguará's maps prepared in parallel, is merged.

### 2026-12-04, Aguará: folded

On the-advocate branch `aguara-stages`, `9d54ceec`.

Decided to fold them, as the promotion said: the seven stages' `Bad`
—battle, wally, screens, images, mapdata, events, rm2k-snes-audio— is a
`Bad(pub String)` with `Bad::new`, the shape wally's `background` and
`sprites` already had, and `Stop` lost `code` and `Stop::usage`. A
refused flag is a `Stop` with the parser's message, as before, with no
code. Mechanical, 93 files: every `Bad::answer`, `Bad::usage`,
`Bad::Answer(` and `Bad::Usage(` in those crates became `Bad::new` or
`Bad(`, then `cargo fmt`; the commit message has the `sed` that settles a
conflict with a branch that adds new calls —Carpintero's in mapdata's
emission, Cardón's in images—.

The tests that told a no from a wrong call now check only the message;
battle's `tables_stage`, and two in rm2k-snes-audio's `compile`, lost the
arm that could no longer be reached, and three tests were renamed for it.
The battle and audio READMEs said the two kinds; they say one now.

**Not done**:

* Adeleine's, Voodoo's and rm2k-render's own kinds: libraries, with the
  split written as their contract and read now only by their own tests. A
  draft,
  [`the-libraries-error-kinds-have-no-caller-that-tells-them-apart`](the-libraries-error-kinds-have-no-caller-that-tells-them-apart.md).
* The clap command is still named `rm2k-snes-convert`, which a refused
  flag's message says: not a kind nor a code, and the flags are written by
  the builder from the project file, so nobody types them.

`just crate-test` of the seven and convert: green (849 tests).

#### The ROMs

The same measurement as the first task's, the three tasks together: every
ROM byte for byte the same; see
[its log](the-stages-go-through-a-value-for-the-binaries-sorted-keys.md).

#### What was run

With my `advocate` (`just install-local .local-tools advocate`), on the
branch merged with main at `0d34127f` (`7b2963f9`): `just test` (31
passed), `just lint-rust`, `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`
(1559 passed, 52 skipped, 1 xfailed), ABL's `just tests` (664 passed, 2
skipped), the ports' `just build` and `just boot` (232 passed). No golden
moved. `abl.sfc` there still
`3c0b2e76f151624c106d63e2b13f0a67fa6459e908569258708afc5b9ee230fd`.
Merged again with main at `211c8f42` (`20b7208b`, Calandria's timer and
Carpintero's incbin, no conflict, none of these files): `just lint-rust`,
`just crate-test events` and `just test` there, not the suites.

To install when merging: `just install advocate`.
