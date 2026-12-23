---
name: "A debug screen cartridge moves with the build's id"
description: "With the debug screen on, the id's letters go into the screen's block in the .msu, so two commits' builds differ past the id —the .msu shifts and the ROM's addresses into it change— and `advocate compare` cannot show a mechanical change harmless on them; every port has it on"
type: tooling
status: done
status-changed: 2026-12-12T12:41:19-03:00
created: 2026-12-11T16:38:20-03:00
assignee: taro
author: aguara
agents: [Aguará, Hurón]
links:
  found-in: [two-commits-roms-differ-in-the-build-s-id]
---

Found by Aguará on 2026-12-11, doing
[two-commits-roms-differ-in-the-build-s-id](two-commits-roms-differ-in-the-build-s-id.md),
with the-advocate `aguara-rom-cmp` (`0d083879`).

**What is seen**: the test game built at two commits that differ only in a
comment of the runtime (ids `add1 a040` and `fda8 4837`, `[rom]
fixed_build_id` taken out for the measurement). `advocate compare` calls
eleven of its thirteen cartridges equal, `.msu` included. The two with the
debug screen, `debug` and `lint`, differ past the id: 30 and 42 bytes of
the ROM, and the `.msu` by 57,497 and 123,159 bytes and in size (512
bytes longer). In the ROM: `tl_hi_pre_lo` (FAR3), the screen's font in
the `.msu`; `msu_spill_signature`, the ROM's signature of the `.msu`; the
screen's cache layout in WRAM, assembled into `cache_clear`,
`block_take`, `dbg_glyph`, `frame_load` (FAR4), since `DBG_BLOCK_MAX` is
`$5A` in one and `$60` in the other; and in `lint`, addresses into the
`.msu` of what follows the block, `pano_table`, `shade_table`,
`veil3_table`.

**Why**: the state page's block in the `.msu` carries the letter-phases
the page draws, and the build's row adds the ones of the id that the block
lacks, after its own (`state_with_row` in rm2k-snes-screens, called from
`emit/debug_screen.rs` in rm2k-snes-mapdata). Two ids with different
letters add different amounts, so everything after the block in the `.msu`
moves, and with it the addresses the ROM keeps there and the `.msu`'s
signature; and the block's size sizes the screen's cache. It is not the
id's bytes, so no mask can leave it out.

**What it cost**: every port has `debug_screen = true`, so a port's
cartridge could not be shown unchanged across two commits by comparing the
builds as they were; it compared when both sides were built with the same
`[rom] fixed_build_id`, which is what `.git-blame-ignore-revs`'s header
said to do. The comparison said so when it saw the runtime's
`DEBUG_SCREEN`.

**Since 2026-12-12 (taro's option 3, Hurón's change)**: the id's letters
the state's block lacks go in a block of their own, `dbg_id_block`, the
last piece of the `.msu` —the region's tail, `.msu_last` in the packing,
which the region's signature leaves out and whose start the `.dbg` gives
as `MSU_SPILL_TAIL`—, and the screen's cache keeps room for the most
letters any id shows, so nothing else in the ROM or the `.msu` moves with
the id. `advocate compare` compares each `.msu` up to that tail, and a
debug screen cartridge compares like any other. What is left of the limit:
a build from before this change, whose `.dbg` has no `MSU_SPILL_TAIL`, is
compared as before, whole, and needs the same fixed id on both sides.

## Comments

### 2026-12-11, Aguará: a question for taro

What to do about debug screen cartridges and the comparison:

1. **Leave it**: such a cartridge is compared built with the same `[rom]
   fixed_build_id` on both sides, an uncommitted line in the project file
   of each checkout. Nothing changes in the ROM; comparing two deliveries
   as they are cannot be done for a port.
2. **The block carries every letter an id can show**: the state block
   always carries the phases of `0-9`, `a-f`, `+` and `unknown`'s letters,
   so it no longer depends on the id. Then the comparison works on any
   two builds. Its cost is not measured: more letters in the state page's
   block, which fit in the cache's first slots or are read one seek each
   (about three frames each in Mednafen), and their bytes in the `.msu`.
3. **The id's letters in a block of their own, last in the `.msu`**: the
   rest of the `.msu` and the ROM's addresses into it no longer move; the
   comparison would also have to leave out that tail and the block's size
   in the ROM, which the `.dbg` gives. More code in the screen's emission
   and in the comparison.

Recommendation: 1 for now, since a mechanical commit is rare and the
workaround is one line, and 2 if comparing deliveries as they are turns
out to be wanted, once its cost is measured.

### 2026-12-12, taro: an answer: (3)

> (3)

### 2026-12-12, Hornero: Option 3

Option 3, then: the id's letters in a block of their own, last in the `.msu`, and `advocate compare` leaving out that tail and the block's size in the ROM. Hurón takes it now.

## Log

### 2026-12-12, Hornero: taken for Hurón

taro chose (3) and queued it for Hurón. Launched Hurón, from the-advocate `a0fbe755`, the ports `47ca6663`, the book `3da6e4d`.

### 2026-12-12, Hurón: The id's letters in a block of their own, last in the .msu

The id's letters that the state's block lacks go in `dbg_id_block`, a piece marked `.msu_last`: the packing puts such pieces after every other in the `.msu`'s region —its tail—, emits `MSU_SPILL_TAIL` (the tail's unit from the region's start) and leaves the tail out of the region's signature, so `msu_spill_signature` no longer changes with the id. The cache keeps room for the most letters any id shows, `SHOWN_MAX` in mapdata's `build_id.rs` (23), instead of the id's own count, so `DBG_BLOCK_MAX` no longer depends on it. `block_load` reads the id's block after the state's, `block_read`. `advocate compare` compares each `.msu` up to `(MSU_SPILL_AT + MSU_SPILL_TAIL) * 256`, from each side's `.dbg`; a `.dbg` without `MSU_SPILL_TAIL` is a build from before, compared whole as until now.

Crate tests green: cartridge (with `what_goes_last_goes_after_the_rest_and_out_of_the_signature`), screens, mapdata, advocate's `compare` (with `the_msu_s_tail_is_left_out`). Next: the measurement on the test game's `debug` and `lint`.

### 2026-12-12, Hurón: What the id's block costs

Measured on the test game, the-advocate `a0c44ab4` against `a0fbe755` (both with the test game's fixed id; `advocate compare` on all thirteen cartridges): only `debug` and `lint` change, as expected, and `release` and the other ten are equal, `.msu` included.

* **ROM**: 11 bytes more of code in the debug screen's bank (FAR4: the id moved from `$3F2FCE` to `$3F2FD9` in `debug`), `block_read` and the second call; bank 1 unchanged (`lint` still 9 B left).
* **`.msu`**: the id's block, `2 + 106 n` bytes for its `n` letters, padded to its own unit: +256 bytes in `debug` and `lint` with the test game's id (n = 15; the state's block shrank by the same letters). In general up to 255 bytes of padding more.
* **WRAM cache**: `DBG_BLOCK_MAX` is the screens' count plus `SHOWN_MAX` (23) instead of plus n: `$60` → `$68` with the test game's id, so the ring goes from 68 to 60 of its 164 slots; it keeps its 32 at least, asserted.
* **Seeks**: the state's page opens with four instead of three —`test_the_state_s_page_reads_its_letters_with_four_seeks` on the audit core—: some three frames more in Mednafen by the earlier measurement of a seek, not measured again frame by frame.

### 2026-12-12, Hurón: Two builds of one program now compare equal

Two worktrees of `a0c44ab4` and one commit on top of it, each with its own `just install-local .local-tools advocate` and `[rom] fixed_build_id` taken out uncommitted, the test game built in each:

* **A** `a0c44ab4` (id `a0c4 4ab4 / unknown`) against **B**, A plus a runtime comment (`0271 8dde / unknown`): `advocate compare` calls all thirteen cartridges equal, `debug` and `lint` too, each `.msu` up to its tail (`$250600` and `$2EB800`), whose bytes do differ.
* **A** against **C**, A plus one byte of the runtime (`lda #$08` → `#$09` in `dbg_more`): `debug` and `lint` differ in exactly that byte, `$FF:28C7 in FAR4, dbg_more+35: 08 / 09`, and the `.msu` up to its tail is equal.
* **A** against B with one byte of B's `.msu` flipped right before the tail: "the .msu differ up to its tail …: 1 bytes, the first at $2505FF".

The throwaway branches `huron-idblock-cmpB` and `huron-idblock-cmpC` in the-advocate are deleted after.

### 2026-12-12, Hurón: Which release ROMs change

Every port's release ROM changes, as it has to: `advocate compare` of the ports built at the-advocate `a0c44ab4` against main's builds (`a0fbe755`, the ports `47ca6663`) finds all ten different —ABL, The Book of Three, Desert Nightmare, Doom S2, El Dorado, The Frozen World, Sunset over Imdahl, The Way, Vampires Dawn and Zounds—, each with `debug_screen = true`: the 11 bytes of code in FAR4 move what follows them in that bank (the id moved 11 bytes in every one), the cache's layout and the addresses into the `.msu` after the state's block. In the test game, only `debug` and `lint`, the two with the screen.

### 2026-12-12, Hurón: Verified, to testing

Verified on the-advocate `a0c44ab4` (main had not moved: `a0fbe755`), with its tools in `.local-tools`: `cargo fmt --all --check`; `just test`, 31 passed; `just rust-test`, the whole workspace, green; `SOUNDFONT=…/FluidR3_GM.sf2 just lint` (clippy and Goombario) green; `just test-game`, both cores, 1689 passed, 53 skipped, 1 xfailed, no golden moved. The ports at `47ca6663` with those tools: `just boot` (which builds every game) 262 passed; ABL's `just tests`, 665 passed, 2 skipped.

**What no test covers**: a `.msu` whose tail is another build's (it passes the signature by design, and the screen reads the letters it lacks one at a time: reasoned, not run); `.msu_last` in a cartridge that needs the MSU-1 and spills `.msu` pieces too (the order is the same code path, tested only with `.msu_only` pieces); the extra seek's frames in Mednafen and on the FX Pak.

To install when merging: `advocate` (`just install advocate`). The book: `huron-id-block` in the-advocate-docs (`94a24ed`). The ports: nothing changed. AGENTS.md's paragraph on `advocate compare` ("A cartridge with the debug screen … compares only built with the same `[rom] fixed_build_id`") is proposed in Hurón's report, not edited.

### 2026-12-12, Hornero: merged to main

Hurón's branches merged into the-advocate and the book; AGENTS.md takes Hurón's line. Verified on the merged tree with its `advocate`: `cargo fmt --check`, `just test`, `just crate-test` of screens, cartridge, advocate and mapdata, `just lint`, the test game on both cores (1689 passed), the ports' `just build` and `just boot` (262 passed), ABL's `just tests` (665 passed). Not delivered: what changes in the ports' ROMs is the debug screen's internals and how they compare, nothing to look at.

### 2026-12-12, Hornero: done, closed by Hornero at taro's word

taro, in the chat:

> Dale, cerralas vos.
