---
name: "advocate export cannot write back a port's data/"
description: "export writes .lmu/.ldb/.lmt only from the exact dump, which import leaves in build/; since the ports edit data/ —the resolved view— a port with edits cannot be opened in RPG Maker with them"
type: tooling
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-12T17:10:52-03:00
author: hornero
assignee: taro
agents: [Mulita]
links:
  relates: [the-ports-edit-data-instead-of-patching-it, advocate-import-copies-the-game-s-file-modes-into-data]
  found: [ditto-s-corpus-tests-skip-a-game-whose-files-are-in-capitals, the-debug-map-s-start-does-not-go-through-rpg-maker]
---

taro's, 2026-12-12, in the chat:

> mientras tanto, podrías hacer que advocate export tome el data dir?

Since [`the-ports-edit-data-instead-of-patching-it`](the-ports-edit-data-instead-of-patching-it.md),
what a port changes in its game lives in `data/`, the *resolved view*
—every field written, defaults applied, enums as numbers—. `advocate
export <EXACT> <GAME>` takes only the *exact dump* —defaults omitted,
enums by name, the binary's shape—, which `import` leaves in
`build/exact/` from the game's files, without the port's edits; Ditto's
`pack` refuses a resolved dump (`rm2k/ditto/src/dump.rs`). So ABL, Desert
Nightmare, Frozen World, The Way and Zounds cannot be opened in RPG Maker
2000 with their edits, to edit them further and import again.

## What to do

`advocate export` takes a port's `data/` and writes a game directory RPG
Maker 2000 and EasyRPG open: the `.ldb`, `.lmt` and `.lmu`, and the images
`data/` holds, over a directory where the rest (music, sounds) already is
—the game unzipped—.

What has to hold, and be tested:

* **The round trip through the editor's files**: `data/` → export →
  import gives `data/` back, identical, on every port.
* **A game with no edits comes back byte for byte**: El Dorado, Book of
  Three, Dooms2, Sunset, Vampires Dawn exported from their `data/` give
  their original `.lmu`/`.ldb`/`.lmt` exactly. Where that cannot hold (a
  field RPG Maker writes at its default value, which the resolved view
  cannot tell from one it omitted), say which, measured, and what decides
  it.

## Log

### 2026-12-12, Hornero: opened and taken for Mulita

From taro's request in the chat.

### 2026-12-12, Mulita: measured: the resolved view already packs byte for byte

Worktrees under `~/scratch/mulita/export/`, branches `mulita-export`: the-advocate at `59fe56fd`, the ports at `fee0fe16`, the book at `806fd8f`.

Each of the ten games imported again into scratch with its `just dump <dir> <dir>-exact` (all ten pack back byte for byte), and then **its resolved view packed as if it were exact** —`ditto.json` relabelled, nothing else touched— against its exact dump packed: **0 files differ, in all ten** (330 in ABL, 91 Book of Three, 191 Desert Nightmare, 95 Dooms2, 15 El Dorado, 157 Frozen World, 67 Sunset, 55 The Way, 442 Vampires Dawn, 190 Zounds).

Why: Ditto's binary writer omits a chunk by its **value** —`write_chunks` compares each field against `default_for`, liblcf's rule—, never by whether the JSON had the key. The two views read into the same values (`directory_dump.rs` already asserts it on a corpus), so they write the same bytes. The refusal in `pack` (`ccbb361e`, 2026-09-20) said packing the resolved view "would give a binary with every chunk written"; that premise is not how the writer works, and the measurement shows it. So "a field the editor writes at its default, which the resolved view cannot tell from an omitted one" does not arise: in the format such a field is not written, by the editor or by liblcf, and `import` proving every game byte for byte shows no game has one.

**The one thing the resolved view drops is `unknown`**, the chunks the schema does not name, which `schema_struct!` leaves out of it always. None of the ten games has one (`grep '"unknown"'` over every exact dump: 0 files). To make the resolved view the whole document anyway, it will write `unknown` when it is not empty —no `data/` changes— and `pack` will take either view. No template from `build/exact/` is needed, which a fresh checkout does not have.

Two traps for the loop the measurement showed: Sunset ships `RPG_RT.LDB` and `RPG_RT.LMT` in capitals, so writing `RPG_RT.ldb` beside them leaves two databases on a case-sensitive disk; and The Way's `data/` has its `.xyz` backdrops converted to `.png`, so exporting over the unzipped game leaves both, and importing brings the `.xyz` back. Export will write over the name the game already has, and leave the game's image folders holding exactly the dump's images.

### 2026-12-12, Mulita: export takes data/; the loop measured on the ten ports

In the-advocate, branch `mulita-export`:

- **Ditto**: `pack` takes either view (the refusal goes, its doc says why), and the resolved view writes `unknown` when a struct has a chunk the schema does not name, so it is the whole document. `library.rs`'s game now carries such a chunk, and `either_view_packs_back_to_the_game` packs both views against the binaries: **red before** (4 of 10 red: the view lost the chunk, `pack` refused), green after. `directory_dump.rs`'s round trip packs both views; `the_resolved_view_cannot_be_written_back` goes, its premise measured false. With `DITTO_CORPUS` on each game, the long batch included: 0 failures from either view on nine; Sunset is skipped by Ditto's `common::files`, which wants `RPG_RT.ldb` in that case (pre-existing).
- **`images::export`** in `rm2k-project`, import's way back: the dump's images into the game in the dump's spelling, the game's images the dump lacks removed, nothing else touched; a dump without images leaves the game's alone. Two tests in `tests/images.rs`.
- **`advocate export DUMP GAME`**: either view; packs into a hidden staging folder inside GAME and moves each file over the game's own name in its case (Sunset's `RPG_RT.LDB`), removes a `.lmu` the dump lacks (only maps: a backup `.ldb` stays), mirrors the images, fills the lists' holes as before, says which fields of the dump the schema does not read (they cannot go through the binary), refuses a non-dump and a GAME that is a file, notes a missing `RPG_RT.ini`. `--help` ends with the loop.
- **Tests** `through_the_editor` in `export.rs`: two on a game made there (case, map removed, loop identical; an unread field said), one on refusals, and two on a corpus in `EXPORT_DATA` (a port's `data/`) and `EXPORT_GAME` (its game unzipped), skipping without them as Ditto's do: `data/` → export → import identical, and every game file comes back byte for byte unless `data/` edited what it comes from.

#### The ten ports, with `data/` at the ports' `fee0fe16`

`a_game_s_files_come_back_byte_for_byte_but_where_it_was_edited`: green on all ten. Files byte for byte: El Dorado 15 of 15, Book of Three 91/91, Dooms2 95/95, Sunset 67/67, Vampires Dawn 442/442 —the five without edits, every file—; and ABL 323 of 330, Desert Nightmare 182/191, Frozen World 156/157, The Way 54/55, Zounds 188/190, the rest being what their `data/` edits.

`a_port_s_data_comes_back_through_the_editor_s_files`: green on eight; red on two, and none of it is the export's:

- **ABL `db/chipsets.json`**: the list skips id 53 (map 11's ChipSet, gone back on 2026-10-20, kept the numbers after it). RPG_RT does not open a list with holes, so export writes the editor's blank entry, and the import brings it into `data/`.
- **ABL `maps/Map0032.tiles`** and **Zounds `maps/Map1000.tiles`**: written by hand in another spacing (Zounds' header also says 20 per line on a 21-wide map); same values, the import writes them canonical.
- **ABL `maps/Map1000.json`'s `start`**, the debug map's New Game spot, a field of ours Ditto does not read: the binary cannot carry it, so the loop drops it. The one real loss; export now names it before the import's diff shows it.

### 2026-12-12, Mulita: the ports' data/ as import writes it; verified; two drafts

**In the ports**, branch `mulita-export`: `ef71b14a` writes ABL's `db/chipsets.json` with the editor's blank entry at 53 and ABL's `maps/Map0032.tiles` and Zounds' `maps/Map1000.tiles` as Ditto writes them —what the loop gave back—, and `d083082a` the READMEs (`game.just`'s `dump`, ABL's `data/README.md`, why ChipSet 53 is blank). After that, `data/` → export → import is identical on nine of the ten ports; on ABL the one file that differs is `maps/Map1000.json`, its `start`, which RPG Maker's files cannot carry: [`the-debug-map-s-start-does-not-go-through-rpg-maker`](the-debug-map-s-start-does-not-go-through-rpg-maker.md), with a question for taro. Export names it before the import ("these are not RPG Maker's and cannot go through it: … maps/Map1000.json: start"); the check is `Dump::unread` in Ditto, since only Ditto may name a dump's layout (`tests/test_dump_readers.py`, which was red until it moved there). It finds nothing else in the ten ports.

**The CLI loop by hand**, on The Way (its `.xyz` converted to `.png`): the zip unpacked, `advocate export data <it>` (66 `.xyz` removed), `advocate import --game-dir <it>`, and the ports worktree's status after it: clean.

**The book**, branch `mulita-export`, `c8a0807`: `tools.md` (Ditto's list; "A port's game in RPG Maker, and back" in "Running them by hand", with the loop), `pipeline.md`, the decision "A port edits its game in `data/`", `testing.md`. Anchors checked with `mdbook build`.

#### Verified, with the branch's tools (`.local-tools/` of the-advocate `mulita-export`)

- `cargo fmt --all --check`, `cargo clippy --workspace --all-targets -D warnings`: clean.
- `just crate-test ditto`, `project`, `advocate`: green. Ditto's corpus tests with `DITTO_CORPUS` on each game (the long batch too): 0 failures from either view on nine; Sunset skipped —[`ditto-s-corpus-tests-skip-a-game-whose-files-are-in-capitals`](ditto-s-corpus-tests-skip-a-game-whose-files-are-in-capitals.md)—. The `through_the_editor` corpus tests on the ten ports as above.
- `just test`: green after `Dump::unread`.
- `SOUNDFONT=…/FluidR3_GM.sf2 just lint`: green.
- `just test-game` (both cores): 1689 passed, 53 skipped, 1 xfailed.
- The ports' `just boot`: 262 passed. ABL's `just build` and `just tests`: 659 passed, 2 skipped.
- **Every release ROM equal to main's** under `advocate compare` —main's built at the ports' `fee0fe16` with the global tools, ours at `d083082a` with the branch's—: the ten games, `.sfc` and `.msu`, equal but for the build's id. ABL's ChipSet 53 changed nothing in its ROM.

The suites ran before the last two commits of the-advocate, which change only what export prints and where the unread-fields check lives (no file it writes); after them, the crate tests, `just test`, clippy, the test game's `just game` and the ten ports' corpus tests ran again.

**What no test covers**: opening an exported game in RPG Maker 2000 or EasyRPG and saving it —nothing here runs the editor—; that is what taro does first. And CI runs none of the corpus tests: they need a game.

### 2026-12-12, Mulita: to testing

Branches `mulita-export`: the-advocate at `67c6eb1c`, the ports at `d083082a`, the book at `c8a0807`. **To install when merging: `just install advocate`** —Ditto and `rm2k-project` reach only it—; no ROM changes (all ten equal to main's), and the ports' `data/` change is ABL's ChipSet 53 blank and two `.tiles` respaced. What taro tries first: the loop in `advocate export --help`, on a port of theirs, with RPG Maker or EasyRPG; on ABL the diff after it shows the debug map's `start` gone (the draft's question).

### 2026-12-12, Hornero: merged and verified

Merged: the-advocate 4023d3b1, ports 83498637, docs 116c797. Verified on the merged tree with the merge's advocate installed: cargo fmt --check, just test (31), crate tests of ditto, advocate and project, just lint, just test-game (1689 passed, 53 skipped, 1 xfailed), the ports' just build and just boot (262), ABL's just tests (659, 2 skipped). Not covered: opening the exported game in RPG Maker or EasyRPG, which is taro's to try.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
