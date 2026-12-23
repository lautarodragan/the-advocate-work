---
name: "A missing external dependency fails its test"
description: "A test whose external dependency is not found —SOUNDFONT, DITTO_CORPUS, SuperFamiconv, ca65 and ld65— passes or skips today with a message nobody reads; taro's direction is that it fails, loudly, saying what is missing and how to give it, so nobody has to remember or document which test needs what"
type: refactor
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-05T23:48:28-03:00
author: taro
agents: [Hornero, Carpintero]
assignee: taro
links:
  relates: [superfamiconv-as-an-oracle-for-palette-packing, advocate-guides-its-user-through-what-it-needs]
---

taro, on 2026-12-05, in the chat, after the review found that
`snes/adeleine/tests/superfamiconv.rs` passes without comparing anything
when SuperFamiconv is not on the PATH —which is CI's case—:

> Algo que vengo pensando, para todas las dependencias externas, es que
> falle ruidosamente si no se encuentran. […] Creo que esto, al menos, nos
> libera de tener que recordar y/o documentar estos casos.

Today's rule, in AGENTS.md ("Their tests do not depend on a game. What
needs one is skipped with a message without its variable"), is what this
replaces. In Rust a "skip" is an `eprintln` and a pass: the suite's
summary cannot tell it from a test that ran.

## What to do

* Find every test that skips or passes when an external dependency is
  missing: the Rust tests that print "skipped" (the SoundFont of
  `rm2k-snes-audio`, Ditto's corpus, SuperFamiconv, ca65/ld65 for
  Goombario), and the pytest skips for a missing variable or binary. Not
  the skips for what a core cannot do —bsnes's VRAM or SRAM—: those are
  not dependencies.
* Make each fail with a message that says what is missing and how to give
  it (the variable, the binary, where it is built from).
* CI either gives it —it already installs fluidsynth and a SoundFont, and
  builds cc65— or leaves the test out **by name**, in the workflow, with
  why (Ditto's corpus is the games: it cannot be there). A test left out
  is then a line someone wrote, not a silence.
* AGENTS.md's rule changes with it, in the same change.

## Log

### 2026-12-05, Hornero: opened, from taro's direction

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Carpintero

Taken for Carpintero.

### 2026-12-15, Carpintero: every skip for a dependency fails; CI gives or names

the-advocate `f359175c` and the ports `22bcc4a3`, on `carpintero-suites`.

What fails now, with what is missing and how to give it: Ditto's corpus tests (`common::dir`, `files`, `game_maps` panic through `common::missing`), `rm2k-snes-audio`'s `tests/soundfont.rs`, Goombario's `tests/toy.rs` (ca65/ld65, cc65's URL), Adeleine's `tests/superfamiconv.rs`, and the libretro cores of the test game —`rm2k_snes_harness.require(core)`, which replaces the `skip`s of `conftest.py`, `test_retro*.py`, `test_terrain.py`, `test_debug_screen.py` and the audited core's `skipif`s— and of the ports (`display_audit.require`, Zounds' ship messages). The skips for what bsnes cannot do (VRAM, SRAM) stay.

The FX Pak's `tests/hardware.rs` is `#[ignore = "needs an FX Pak…"]` instead of failing: it is a console switched on, not something a machine can be given, and the summary counts it as ignored; asked for with `--ignored`, it fails without `FXPAK_DEVICE`.

CI's Rust job builds cc65 (same cache key as the test game's) and SuperFamiconv (`cargo install --git … --rev 3713795b`, v0.12.0-beta4's commit, with `RUSTFLAGS` empty), and leaves out by name, `--exact --skip`, Ditto's nine corpus tests that are not `#[ignore]`d and the two SoundFont ones. Ditto's `the_resolved_view_writes_the_enums_by_name` in `directory_dump.rs` shared its name with `library.rs`'s, so it is now `the_game_s_resolved_view_writes_the_enums_by_name`. AGENTS.md's rule changed in this branch.

Run: `cargo test --workspace --no-fail-fast` with `PATH=/usr/bin:/bin` and no variables, red exactly on those tests (2 SuperFamiconv, 9 Ditto, 14 Goombario, 2 SoundFont), each with its message; CI's Rust step as written in the workflow, with cc65 and superfamiconv on the PATH and no variables, green (131 binaries ok, `library.rs`'s homonym ran); `DITTO_CORPUS=~/juegos/abl-rm SOUNDFONT=<Microsoft GS> just rust-test -p ditto -p rm2k-snes-audio`, green; `just test`, green. Not run: the workflow itself, which only GitHub runs —SuperFamiconv's build on 1.96.0 is the new step most likely to need a look—.

### 2026-12-15, Carpintero: verified on the merged tree; to testing

Branches `carpintero-suites`: the-advocate `79a4ebb9`, the ports `5ae55013` (main merged into both; main had moved by Aguará's notebook, no Rust).

Run on the merged tree, with the branch's `advocate` in `.local-tools`: `just test` (31 passed); `DITTO_CORPUS=~/juegos/abl-rm SOUNDFONT=<Microsoft GS> just rust-test --no-fail-fast` (1443 passed, 4 ignored; a first run without `--no-fail-fast` stopped on fxpak's known flaky `pty.rs`, logged in [`fxpak-s-pty-tests-can-find-their-port-taken`](fxpak-s-pty-tests-can-find-their-port-taken.md), green in eight runs after); `just lint` with FluidR3 (clean); the test game on both cores, 1738 passed, 55 skipped —all bsnes VRAM/SRAM—, 1 xfailed; the ports' `just build` (8 games) and `just boot` (269 passed); ABL's `just tests` (659 passed, 2 skipped: no debug screen in `release`, and no jump across a bank —neither a dependency—).

**Not run, and what to look at**: the CI workflow itself. Its new steps —cc65 and SuperFamiconv in the Rust job, the `--exact --skip` list— were run here as written, but SuperFamiconv's `cargo install` on rustup's 1.96.0 and Ubuntu was not. If it fails there, the first red run says so.

**Nothing to install** for this task: no binary changed. AGENTS.md's rule is rewritten in this branch.

### 2026-12-15, hornero: Merged and verified

Merged into main with Calandria's, Carpintero's and Tijereta's batches together (the-advocate 6abd879c, ports f11ed804, docs 905b17b) and verified on the merged tree: just test, lint, rust tests with DITTO_CORPUS, the test game on both cores with the frame-skip bsnes (1740 passed), the ports' boot (269 passed) and ABL's suite (659 passed). The patched bsnes is now the machine's global core.

### 2026-12-16, Hornero: Merged and verified

Carpintero's series is merged into main: the-advocate d037a8b3, ports 138dd61b. Verified on the merged tree with the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores, run with Carpintero's patched bsnes core (1752 passed; one bsnes flake, the-name-box-and-items-screen-test-is-flaky-in-bsnes, which passed alone four times); the ports' just build and just boot (269 passed); and ABL's suite (659 passed).

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
