---
name: "A build does not say which it is"
description: "The ROM carries the two commits it was built from —the-advocate's and the port's—, copies them to WRAM at boot so every savestate has them, writes them in each save's header so an .srm says which build wrote it, and the debug screen shows them"
type: feature
status: done
status-changed: 2026-12-12T12:35:00-03:00
created: 2026-12-11T14:14:48-03:00
author: hornero
assignee: taro
agents: [Carpintero]
links:
  found: [two-commits-roms-differ-in-the-build-s-id]
---

taro's, 2026-12-11, in the chat:

> Cuando estaba probando builds distintos de Vampires Dawn, varias veces
> dudé si estaba probando el correcto, y en algunos casos saqué
> screenshots nuevamente para no arriesgarme a mandarte info incorrecta.
>
> Creo que aún así te debo haber pasado info incorrecta en alguna ocasión.
>
> Eso podríamos resolverlo teniendo una versión del juego que exista en
> runtime y la muestre el debug menu. Y, de paso, al existir en RAM,
> podría quedar en los srm y los savestates de los emus.

Today the two commits a build comes from are only in the `README.md`
that `just deliver` leaves beside it, which says nothing about the ROM an
emulator actually has open, nor about the `.srm` or the savestate taro
sends with a report.

## What to do

* **The build's id**: the-advocate's commit and the port's, short, with a
  mark when either tree had uncommitted changes in what goes into the ROM.
  **No date or anything else that changes between two builds of the same
  commits**: the ROMs have to stay byte for byte equal (`NO_CACHE=1`, the
  cache's key). The tools know no game and run no `git` of a port: the
  id comes in through a flag or a project key that the port's `justfile`
  fills, as `GAME_DIR` does; with none, a fixed placeholder.
* **In the ROM**, as a constant, **and copied to WRAM at boot**, in a
  `FARBSS` variable, so every emulator's savestate carries it.
* **In each save's header**, beside its length and signature
  (`save-carries-its-version`): the id of the build that wrote it. A save
  from another build still loads if its format matches; the id is to read,
  not to refuse.
* **The debug screen shows it**: the ROM's, and the loaded save's when it
  differs.
* **A tool reads it back** from a `.sfc`, an `.srm` or a savestate —a
  subcommand of `advocate`, or the harness—, so a report is matched to its
  commits without asking.

## What to watch for

* **Goldens**: the test game's debug-screen goldens would change on every
  commit. Its cartridges get the fixed placeholder, and one test checks
  that a given id lands in the ROM, WRAM, the save and the screen.
* The id's bytes in a save's header change the save format: old saves stop
  loading, which is fine (saves are never a problem to break).

## Log

### 2026-12-11, Hornero: opened from taro's idea

taro proposed it in the chat; written as todo, not launched.

### 2026-12-11, Hornero: taken for Carpintero

taro, in the chat:

> Dale! Vamos ahora. Puede que pague su costo rápidamente.

Launched Carpintero, from the-advocate 8efe7300, the ports 5dabb80b, the book d33b64e.

### 2026-12-11, Carpintero: the plan

Worktrees in `~/scratch/carpintero/buildid/`, branch `carpintero-build-id`
in the three repos, from the-advocate 8efe7300, the ports 5dabb80b and the
book d33b64e.

What I am going with, and why:

* **The id is two halves of nine ASCII characters**: eight of the
  commit and a `+` when its tree has uncommitted changes in what goes
  into the ROM. The-advocate's half, then the port's; `unknown` where
  nobody says.
* **The port's half comes in a flag**, `advocate build --game-commit`,
  which the ports' `game.just` fills from `git` in the game's directory.
  **The-advocate's half `advocate` takes from its own checkout**, the one
  its runtime comes from: it is the only one that knows which that is
  —the path is compiled in—, and the ports must not name it. A release's
  archive has no `.git`: it carries its commit in a file.
* **A project key fixes both**, `[rom] build_id`: the test game's, so no
  golden moves on every commit.
* **It enters the ROM through the emission's request**, which is not
  cached; the cartridge's stamp carries it, so a commit rebuilds what it
  names. A commit with nothing else changed costs one `ca65` per
  cartridge, once.
* **The debug screen writes it on the state's page**, above the map's
  row, and its letters go in the state's block, so the page still reads
  with three seeks: the emission adds the id's letter-phases, which only
  it knows.

### 2026-12-11, Carpintero: built and committed, before the whole suites

#### What there is

* the-advocate `2a6d135e` (the id: mapdata's `build_id.rs`, the
  converter's `--build-tools`/`--build-game`, the cartridge's
  `build_id.rs` with the tools' `git`, `advocate build --game-commit`,
  `advocate build-id`, `runtime/build_id.s`, `SRAM_BUILD`, the debug
  screen's rows, `[rom] fixed_build_id` in the test game, release.yml's
  `COMMIT`), `7dd34592` (the goldens), and main merged on top.
* the ports `1180b65b` on `carpintero-build-id`: `game_commit` in
  `game.just`, into `to_converter`.
* the book: the decision `a-build-says-which-it-is` and "Which build it is"
  in the pause menu's page.

#### Where the plan changed

* **A save's slot is read only if its CRC adds up**: snes9x's empty SRAM
  is all `U`, which is a valid id, and the reader said `UUUUUUUUU` for
  every empty slot. `of_slot` in mapdata's `build_id.rs`.
* **The id's halves are ASCII letters, digits and `+ - . _`**, up to nine:
  the debug screen writes the console's glyphs, and a quote would end the
  assembler's string.

#### Measured

* The debug cartridge's state page still reads with three seeks
  (`test_the_state_s_page_reads_the_map_with_three_seeks`, green). The
  test game's `DBG_BLOCK_MAX` goes 74 → 94: the labels and the id's
  letter-phases.
* The five goldens of the state page change in the Build row alone, 1047
  pixels each; one new golden with a save of another build loaded.
  Side by side in `/shared/captures/2026-12-11-build-id/`.
* The new test was red with main's tools (`KeyError: 'build'`).

### 2026-12-11, Carpintero: taro's decision: the commits, in groups of four

Hornero relayed taro's answer: the debug screen shows the same data the ROM
carries —both commits, eight hex digits each, and the mark of uncommitted
changes—, each hash split visually into two groups of four, as in `8efe
7300 · 5dab b80b`. The id is the commits, not a build counter: the counter
was only a fear for WRAM space, and the eight bytes are fine.

> No no. Mi miedo era no tener un par de bytes libres en WRAM 😛 Tu idea es mucho mejor. Mostramos esa misma data en la pantalla de debug.
>
> Igualmente tu idea de separar en dos grupos de 4, visualmente, me encantó. Va a ayudar a distinguir a simple vista, como dijiste.

What the ROM, the WRAM, the save and `advocate build-id` carry does not
change; only how the screen writes it.

### 2026-12-11, Carpintero: the screen's row, as taro chose

the-advocate `0a6f986b` and the goldens in `5be2e718`: the debug screen
writes `Build 8efe 7300+ / 5dab b80b`, each commit in two groups of four.
The Rust side says how in `BuildId::shown` (mapdata's `build_id.rs`) and
the runtime's `id_letters` writes the same; the emission's letter-phases
come from the first, so both have to agree. A half that is not eight hex
digits —`unknown`— is written as it is. `advocate build-id` prints the
same form.

**The `·` of the example is not in the screen's font** (`draws('·')` is
false: the console's letters are ASCII, and the Latin-1 ones are each
game's names'), so a `/` goes between the halves. Carrying it would mean
one more Latin-1 letter on every game's screen for one dot.

Captures redone in `/shared/captures/2026-12-11-build-id/`: main / branch
/ difference, 1079 pixels each, the row.

### 2026-12-11, Carpintero: verified on the merged tree; to testing

Branches, all `carpintero-build-id`, with main merged (the-advocate
`c5ebaa10`, the book `ff82a35`; the ports' main had not moved from
`5dabb80b`): the-advocate `5be2e718`, the ports `1180b65b`, the book's
last. **When merging, reinstall `advocate`**: the converter, the cartridge
and the CLI all changed.

#### Run, with this branch's tools (`.local-tools`)

* the-advocate: `cargo fmt --all --check`; the tests of mapdata, screens,
  convert, cartridge and advocate; `just test`; `SOUNDFONT=…FluidR3_GM.sf2
  just lint`; `just test-game`, 1675 passed, green with no flake.
* the ports: `just build` and `just boot`, 262 passed; ABL's `just
  tests`, 665 passed.
* `advocate build-id` on the built ROMs: ABL and Vampires Dawn say `build
  5be2 e718 / 1180 b65b`. ABL's `listing.fingerprint` d681611c9fcccf67.

#### Which release ROMs change, and why

**All of them, every game's, and from now on with every commit** of the
tools or of the game: they carry the id (24 bytes in FAR4 and the copy at
boot), the save's header grows by 18 bytes, so **saves from before do not
load**, and the state page's block carries the id's letters. Vampires
Dawn's tightest bank, bank 1, is at 50 B as on main: none of it goes in
bank 0 or 1.

#### What no test covers

* The tools' half from git and its `+`: a crate test checks only that its
  own checkout gives eight hex digits.
* A release's `COMMIT`, written by release.yml: it runs only on GitHub.
* The ports' `game_commit` in `game.just`: tried by hand (clean, an
  untracked `.toml` gives `+`, a `.md` does not).
* `advocate build-id` on real emulators' savestates: its tests build gzip
  and zlib streams by hand. Worth one look with a Mesen2 or snes9x state
  when taro next sends one.
* A binary not reinstalled after its crates changed says the commit it was
  built from, not the checkout's: the half comes from git when it runs.

#### Found and not fixed

[two-commits-roms-differ-in-the-build-s-id](two-commits-roms-differ-in-the-build-s-id.md),
a draft: comparing ROMs byte for byte across two commits —what
`.git-blame-ignore-revs` asks of a mechanical commit— now differs in the
id, and a port's build cannot fix the tools' half.

### 2026-12-11, Hornero: merged to main

Carpintero's branches merged into the-advocate, the ports and the book. Verified on the merged tree with its `advocate`: `cargo fmt --check`, `just test`, `just crate-test` of screens, convert, cartridge, advocate and mapdata, `just lint`, the test game on both cores (1674 passed, 1 failed: the storm's known flake, Tijereta's), the ports' `just build` and `just boot` (262 passed), ABL's `just tests` (665 passed). Delivered: every game and ABL, each with its id.

### 2026-12-12, Hornero: done: taro saw it working

taro, in the chat, with a capture of Vampires Dawn's debug screen showing `Build a0fb e755 / 47ca 6663`:

> nice

> Siii
>
> En ABL, y más importante, en The Way y Frozen World, también anda perfecto!
