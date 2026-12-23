---
name: "Two commits' ROMs differ in the build's id"
description: "Since every ROM carries the commits it was built from, a mechanical change can no longer be shown harmless by building the ROM before and after it and comparing byte for byte: the 18 bytes of the id differ, and nothing lets a build of a port fix them"
type: tooling
status: done
status-changed: 2026-12-12T12:41:19-03:00
created: 2026-12-11T15:47:44-03:00
assignee: taro
agents: [Carpintero, Aguará]
author: carpintero
links:
  found-in: [a-build-does-not-say-which-it-is]
  found: [a-debug-screen-cartridge-moves-with-the-build-s-id]
---

Seen by Carpintero on 2026-12-11, with the-advocate `carpintero-build-id`
and the ports `carpintero-build-id`, writing
[a-build-does-not-say-which-it-is](a-build-does-not-say-which-it-is.md).

Every ROM now carries the tools' commit and the game's (`runtime/build_id.s`
in the-advocate). That is the point of it, but it breaks one of the
workflow's checks: **a mass rename or reformat is shown harmless by building
before and after it and comparing the ROMs byte for byte**, as each entry of
`.git-blame-ignore-revs` says. Across two commits, the tools' half always
differs, and the game's half does too when the change is in the ports.
`NO_CACHE=1` against the cache, at the same commit, still compares equal.

The test game does not hit it: its `[rom] fixed_build_id` fixes both
halves. A port does: the tools' half comes from `advocate`'s own git, the
game's from `--game-commit`, and only the second can be overridden from
outside.

## What to do

Way 2, through the linker's symbols: see the log, taro's of 2026-12-11. The two ways first considered:

1. **A flag or a variable that fixes the whole id for one build**, e.g.
   `ADVOCATE_BUILD_ID="x y"`, which the comparison sets on both sides.
2. **Compare the ROMs without the id**: the reader knows where it is
   (`advocate build-id` finds the magic `BUILD:`), so a `cmp` that masks
   those 18 bytes would do. Then the cartridge's checksum in the header
   differs too, and would have to be masked as well.

The first keeps the comparison a plain `cmp`.

## Log

### 2026-12-11, Hornero: promoted by Hornero: way 1

Verified (the test game needs its own fixed_build_id for the same reason), the fix is tooling only and changes nothing seen or heard: an environment variable that fixes the whole id for one build, which the byte-for-byte comparison sets on both sides. Way 2 would also have to mask the header's checksum, and every reader of the ROM would need to know it.

### 2026-12-11, Hornero: taro chose way 2, with the linker's symbols

taro, in the chat, answering the promotion to way 1:

> Pensé que tal vez podríamos tener un pequeño script que compare ignorando esos bytes. Como los ubica el linker, tal vez podemos sacarlos de la tabla emitida?

So way 2, without the magic search: the comparison takes where the id lands from the `.dbg` that `ld65` leaves beside each ROM —the build id's symbol and its size—, on each side, and masks those bytes and the header's checksum and complement, which change with them; everything else compares byte for byte. Nothing in the build changes, and it also compares two ROMs already built, which way 1 could not. Whether it is a recipe of the-advocate's `justfile` or a subcommand of `advocate` is the implementer's call (it goes into a verification chain, so not a throwaway script); `.git-blame-ignore-revs`'s header and AGENTS.md's mention of the comparison point to it.

### 2026-12-11, Hornero: taken for Aguará

taro, in the chat:

> Joyi. Querés lanzar esa tarea para armar el script?

Launched Aguará, from the-advocate's local main with the build id merged (`da5076d5`).

### 2026-12-11, Aguará: advocate compare, a subcommand

the-advocate `aguara-rom-cmp` (from `da5076d5`), `add1a040`: `advocate compare A.sfc B.sfc`. Each side's `.dbg` gives `build_rom`'s span —its `val` and `size`, 24 bytes, the magic and the id— and its segment's `ooffs`; those bytes are left out on each side, with their copy if they were in a bank the assembler copies, and the checksum and complement in both headers. A span that does not start with `BUILD:` is a `.dbg` of another build, refused. A difference is told by file offset, CPU address, segment and nearest label by A's `.dbg`; an id that moved is said, and the two ids are printed.

A subcommand and not a recipe of the-advocate's `justfile`: the comparisons that need it most run from a port's checkout, which reaches the tools through the PATH and must not name the-advocate's path, and the `.dbg` reader is already a library there (`cartridge::dbg`, which gains `labels`). The label's name is `ROM_LABEL` in rm2k-snes-mapdata's `build_id`.

Six unit tests in `compare.rs`, on a made-up 8 MB ROM with its checksum written by `cartridge::assemble::checksum`; with the checksum left unmasked, the two-commits one and the copied-bank one go red.

### 2026-12-11, Aguará: measured on the test game: equal across a comment, a byte told, the debug screen differs

The test game's thirteen cartridges built with the tools of `add1a040` installed in the worktree, `[rom] fixed_build_id` taken out (uncommitted) so the real tools' half goes in: A at `add1a040` (id `add1 a040 / unknown`), B at a scratch commit that only adds a comment to `runtime/build_id.s` (`fda8 4837`), C at another that changes `lda #255` to `lda #254` in `count_lost` (`bf5e 384c`). The scratch commits were dropped afterwards. Snapshots and the scripts in `~/scratch/aguara/romcmp/` (`build.sh`, `cmpall.sh`).

* **A against B**: a plain `cmp` differs in 11 to 15 bytes on every cartridge (the id and the checksum). `advocate compare`: eleven of thirteen equal, and their `.msu` identical byte for byte. So nothing else in those ROMs or `.msu` derives from the id: the header's checksum is the only thing that adds the ROM up, and `msu_spill_signature`, which adds the `.msu` up, only moves when the `.msu` does.
* **`debug` and `lint`**, the two with the debug screen, differ past the id: 30 and 42 bytes —`tl_hi_pre_lo`, `msu_spill_signature` (the ROM's signature of the `.msu`), the screen's WRAM cache layout in FAR4, and in `lint` addresses into the `.msu` such as `pano_table`—, and their `.msu` change size. The state page's block carries the id's letter-phases after its own, so two ids of different letters move everything after it. Not maskable; a draft for taro, [a-debug-screen-cartridge-moves-with-the-build-s-id](a-debug-screen-cartridge-moves-with-the-build-s-id.md). Every port has `debug_screen = true`.
* **A against C**: every cartridge reports the byte, e.g. `release`: `$0080A9, 1 bytes, $00:80A9 in CODE, count_lost+21: FF / FE` and its copy at `$4080A9`, exit 1.

So `advocate compare` also compares the `.msu` beside each ROM whole (`0d083879`), and says why when a debug screen cartridge differs. Two more unit tests, eight in all.

### 2026-12-11, Aguará: verified, to testing

Branches: the-advocate `aguara-rom-cmp` (`6bb7c0ce`, main `da5076d5` merged: nothing new), the book `aguara-rom-cmp` (`663b54f`, from its main `6b5bf62`). The ports were not touched.

* **Run**: `cargo fmt --all --check`; `just test` (31 passed); `just crate-test advocate`, `cartridge` and `mapdata`, the three crates touched (`compare`'s eight tests among them); `SOUNDFONT=…/FluidR3_GM.sf2 just lint`, clippy and Goombario over the test game's cartridges, green. `just test-game` not run: neither the runtime nor the build changed.
* **The measurement above** is the end-to-end check, with the binary installed from `0d083879`; `6bb7c0ce` only rewords the debug screen's message and the module's docs.
* **What no test covers**: the subcommand's `run` —reading the files, the `.msu` beside, the exit code— is exercised only by the measurement, not by a test (no test runs a binary of ours); the unit tests build the ROM and the `.dbg` by hand. No port was compared: ABL's or another's `release` has the debug screen, so across commits it differs as the draft says.
* **The book**: `decisions/a-build-says-which-it-is.md` says two commits' ROMs no longer compare byte for byte and points to `advocate compare`, with the debug screen's exception; `tools.md`, "Running them by hand", lists `compare` and `build-id`. The research pages that say "byte for byte" are snapshots and stay. `.git-blame-ignore-revs`'s header, in the-advocate, points to it. AGENTS.md's line is proposed to Hornero in the report.
* **When merging**: `just install advocate`.

### 2026-12-11, Hornero: merged to main

Aguará's branches merged into the-advocate and the book, on top of the build id's merge; AGENTS.md takes the proposed line. Verified with the merge's `advocate`: `cargo fmt --check`, `just test`, `just crate-test` of advocate, cartridge and mapdata, `just lint`, and the test game's 26 ROMs and `.msu`s rebuilt and `sha256`-identical to the ones before the merge (its cartridges have a fixed id), so it changes no ROM. The test game's suite was not rerun for that reason.

### 2026-12-12, Hornero: done, closed by Hornero at taro's word

taro, in the chat:

> Dale, cerralas vos.
