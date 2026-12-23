---
name: "The [debug] section goes, and the debug cartridge has everything on"
description: "Each port's [debug] switches the debug map, the debug screen, phasing and the enemies' HP on and off; taro wants release to say only which maps it leaves out, and a debug cartridge with every debugging aid always on. And [maps] test, empty in every project, goes"
type: feature
status: testing
status-changed: 2026-12-20T22:18:04-03:00
created: 2026-12-20T20:45:55-03:00
assignee: taro
author: hornero
agents: [Hornero, Aguará]
---

taro, in chat, 2026-12-20, reading A Blurred Line's `advocate.toml`:

> Otra cosa que tengo pendiente hace rato: la sección `debug` podría desaparecer completamente.
>
> `debug_screen` no debería existir — debería ser simplemente un `exclude_maps = ...` en el `cartridges.release`, y el cartridge de debug tiene que tener siempre todo activado y ya.
>
> Lo de `enemy_hp` es algo legacy. Ni sé si funciona hoy en día. La idea no es tan mala, igual. Tal vez la agregaría como toggle a la debug screen, junto a lo de tint, weather, etc.

And on `[maps] test = []`, present and empty in ten ports and in the test game:

> Esta entrada podríamos eliminarla, no? Tal vez tuvo sentido en el pasado, y ahora no.

## What there is today

* `[debug]` in each project: `debug_map` and `start` (the room with a door to each key point,
  map 1000 in ABL), `debug_screen` (START opens RM2k's F9), `phasing` (Select walks through
  walls), `enemy_hp` (the enemies' HP drawn in battle; `false` in ABL, untested by the suite).
* ABL has one cartridge, `release`, which is delivered and which the suite runs, with the debug
  map, the screen and phasing on. "For a clean delivery, `false`", say the comments: nobody
  builds that one.
* `[maps] test`: the maps that exist only for the suite, which `advocate build` does not ask a
  versioned patch for. Empty everywhere since 2026-12-01; read by
  `rm2k-snes/cartridge/src/cartridges.rs` (`test_maps`) and `rm2k-snes/advocate/src/patches.rs`.
  Its removal is mechanical: the key, its readers and its comments.

## The proposal

1. `[maps] test` goes, with its code.
2. `[debug]` goes. **A `debug` cartridge has every aid on, always**: the debug map and its
   start, the screen, phasing. **`release` is the clean one**, and says only which maps it
   leaves out —`exclude_maps = [1000]`— so the debug map is a map like any other of `data/`.
3. `enemy_hp`: first see whether it still works; if it does, a toggle of the debug screen
   beside the tint and the weather, and its build switch goes.

## Comments

### 2026-12-20, hornero: a question for taro

With two cartridges, which one runs the suite and which one is delivered? Today it is one
ROM for both, with the debug aids on; the debug map is also where ABL's playthroughs start.

1. **The suite on `debug`, both delivered**: the suite keeps its room and its aids; `/shared`
   gets `abl.sfc` clean and `abl-debug.sfc`. Every build builds two cartridges: ABL's build
   takes about twice as long.
2. **The suite on `debug`, only `debug` delivered**: what you play is what the suite saw;
   `release` is built only for a public delivery.
3. **The suite on `release`, both delivered**: the suite would have to start its playthroughs
   without the room, which it cannot do today.

Recommendation: 2, with `release` built by `deliver` when it is asked for. It keeps one
cartridge per build, and the suite and what you play are the same ROM, as today.

### 2026-12-20, hornero: taro chose 2, in chat

taro, in chat, 2026-12-20:

> Dale, vamos con tu propuesta. Como `cargo build -r`.

So, as cargo does: a build builds the `debug` cartridge by default, with every aid on; the suite
runs it and it is what is delivered. `release`, the clean one, is built only when asked for
—`advocate build --release`, `-r`— for a public delivery. To `todo`.

## Log

### 2026-12-20, hornero: Taken for Aguará, with the rest of the legacy

taro, in chat, 2026-12-20:

> Arrancala, y saquemos `[test]` también, y cualquier otra cosa que podamos sacar que haya quedado legacy y ensucie. Creo que me gustaría sacar `paths`.

`[paths]` holds `data = "data"` (and `patches`, `cases` where there are) in every project: the
layout becomes the tools' convention, relative to the project file. Assigned to Aguará.

### 2026-12-20, aguara: Started: the debug build by default, the clean one with --release

Worktrees: `~/scratch/aguara/debug/the-advocate` (from `cb9c33a0`), `~/scratch/aguara/debug/ports`
(from `0219b7e7`) and `~/scratch/aguara/debug/docs` (from `d41acee`), each on `aguara-debug`.

How it works, as built:

* `advocate build` builds the **debug** build, into `build/debug/`: every cartridge gets
  `--debug-screen` and `--phasing` (unless its own `flags` already have them), and carries every
  map of its `maps`, the debug map included. `advocate build --release` / `-r` builds the **clean**
  one into `build/release/`: no aid, and without the maps of each cartridge's `exclude_maps`.
  `Profile` in `rm2k-project`'s `environment.rs`; `advocate.json`'s listing says `profile`.
* The debug map is a map like any other: `[maps] added = [1000]`. Its start moves from
  `[debug] start` to `[maps] debug_start`, which applies, as before, to a cartridge that carries
  the map and starts where the game does. `[cartridges.release] exclude_maps = [1000]` in ABL and
  Zounds.
* The cartridge is still called `release` —the table taro named, and what the suites ask for—; its
  directory is the profile's. The versioned patches are the debug build's: `--write-patches` with
  `--release` is refused, and the clean build does not compare them.
* The test game builds `--release`: its cartridges ask for the aids one by one in their `flags`, and
  the debug build would put both in every one.

Measuring first: the baseline ROMs are from a clean worktree of the ports at `0219b7e7`
(`~/scratch/aguara/debug/ports-base`) with the tools of `cb9c33a0`, copied to
`~/scratch/aguara/debug/roms/base/`.

### 2026-12-20, aguara: What went, the ROMs compared, enemy_hp, the cases

Commits on `aguara-debug`: the-advocate `54ae503c` (profiles, `[paths]`, `[debug]`, `[maps] test`,
the defaults) and `131c2d13` (page 0 built in); the ports `e63a551d` (the projects) and `eb7017e9`
(nine ports without cases, no `nothing.json`); the docs `fa91ea5`, "The debug build and the
clean one, instead of [debug]; the fixed layout".

#### What went from the project files, and why

* `[paths]` (`data`, `patches`, `cases`): every project said `data`, `patches`, `cases` (the test
  game `build/data`, now `test-game/data/`, ignored). Fixed beside `advocate.toml`, as `build/`;
  `cases/` counts if the directory is there. A project with `[paths]` is refused.
* `[debug]` (`debug_map`, `start`, `debug_screen`, `phasing`, `enemy_hp`): the profiles. The debug
  map goes in `[maps] added`; `start` is `[maps] debug_start`; `exclude_maps = [1000]` in ABL's and
  Zounds' `[cartridges.release]`. A project with `[debug]` is refused.
* `[maps] test`: empty everywhere since 2026-12-01; out of the cartridges and the patches crate
  (`only_for_tests` keeps the test pages' animations and battlers). The converter's own
  `test_maps`, the maps the cases start on, is another thing and stays.
* Optional now, with "none" as default, and removed where they only said it: a cartridge's `party`,
  `test_graphics`, `flags`, `excluded_cases`; `[maps] excluded`, `added`; `[graphics] opaque`,
  `timer_never_runs_in`, `palette_weight`, `cropped_pictures`; `[music] jumps_that_never_happen`,
  `apart_themes`, `effect_slots_of_first_copies` (0); `[events] counters`; `[sound_effects]
  paid_by_music`, `per_map`, `route_effects_left_out`, `troop_effects_in_package`, `whole`; and the
  empty `[menus]` and `[windows.background]` tables, already optional. Kept: The Way's
  `kept_variables = []`, whose comment says why it is empty; `text.font`, the same in every project
  but a real choice.
* `[cases] debug_map_entry = "debug-map"` where there is no such case (all but Zounds).
* `[cases] real_game = "nothing"` and every `cases/nothing.json`: page 0 is built in. The nine
  ports whose only case was it (Dooms 2, El Dorado, Frozen World, Ib, LISA, Sunset, The Longing
  Ribbon, The Way, Vampires Dawn) have no cases at all now.

#### The ROMs, with `advocate compare`

* **Debug after vs before**, the thirteen ports (base: a clean worktree of the ports at `0219b7e7`
  built with the tools of `cb9c33a0`): all equal but for the id and the checksum, `.msu` included.
* **Release after vs before with the aids off** (the same base with `debug_map`, `debug_screen` and
  `phasing` set to `false`): all thirteen equal.
* **The test game**, its fourteen cartridges built `--release` against the same cartridges built
  by `cb9c33a0`: all equal, flags too.
* **After the cases commit**: the Book of Three, Desert Nightmare and Zounds equal to the debug
  build before it; the nine ports without cases differ (no test page any more). ABL untouched.

#### enemy_hp

It works: the test game's `release` built `--into` with `-- --enemy-hp`, a Wasp battle on the arena's
field, the target window writes `HP 20` after each enemy. Making it a debug screen switch needs a
place on the screen, and the State page has been full since 2026-12-14: a question for taro in the
draft [`the-enemies-hp-as-a-switch-of-the-debug-screen`](the-enemies-hp-as-a-switch-of-the-debug-screen.md).
Meanwhile it stays the converter's `--enemy-hp`, which no build turns on by itself.

#### Zounds' way into its room

Not the same as ABL's: its page 0 also adds Uname and Kazar, and the ports' harness chooses the real
game by its case. A question for taro in the draft
[`zounds-enters-its-debug-room-by-a-start-not-a-page`](zounds-enters-its-debug-room-by-a-start-not-a-page.md).

### 2026-12-20, aguara: Suites green; to testing

Branches `aguara-debug`: the-advocate `54ae503c`, `131c2d13`, `f4a80b24` (a converter test that
still wanted `cropped_pictures` written); the ports `e63a551d`, `eb7017e9`; the docs `fa91ea5`.
None of the three code repos' `main` moved since the commits they start from.

What was run, with the branch's tools (`just install-local .local-tools advocate` in the
the-advocate worktree; the ports with that `bin/` first on the PATH):

* the-advocate: `just test` 41 passed; `just lint` green (fmt, clippy, Goombario over the test
  game's fourteen cartridges); `SOUNDFONT=…/FluidR3_GM.sf2 just test-game` 2525 passed, 7 skipped,
  1 xfailed; `DITTO_CORPUS=… SOUNDFONT=… just rust-test` green.
* the ports: `just build` and `just build --release` of every game; `just boot` 326 passed;
  `just tests` in `abl/` 660 passed, 2 skipped, on the debug build (`profile: debug`, the debug
  map in, the patch check with nothing stale).

**What no suite runs**: the clean build of any game. It is built and compared byte for byte
against the old build with the aids off (equal, all thirteen), but nothing plays it; ABL's suite
refuses it on purpose.

When merging: `just install advocate` (rm2k-project, the cartridges, the patches, the converter
and the audio stage all reach it). The ports' builds move from `build/release/` to `build/debug/`;
an old `build/release/` left in a checkout is the old build, and `just build --release` writes
the clean one over it. Frozen World's `advocate.toml`, `README.md` and `cases/` are touched here
and Calandria is working on that port.

### 2026-12-20, aguara: main merged into the branches, and run again

`main` moved while the suites ran (streaming builds columns before rows, in the runtime; ABL's
map 255 panorama golden). Merged without conflicts: the-advocate `b3c3f18e`, the ports `23c37a72`; the
docs had nothing new. On the merged trees, with the same tools: `just test-game` 2527 passed, 8
skipped, 1 xfailed (main brought three more tests); ABL's `just tests` 660 passed, 2 skipped;
`just boot` 326 passed.

### 2026-12-21, hornero: In main, verified

Merged and pushed with the whole verification green on the merged tree: `just test`, lint, the
thirteen ports build, `just boot` 326 passed, ABL 660 passed, the test game 2527-2528 passed.
