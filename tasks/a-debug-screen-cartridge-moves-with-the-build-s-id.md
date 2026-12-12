---
name: "A debug screen cartridge moves with the build's id"
description: "With the debug screen on, the id's letters go into the screen's block in the .msu, so two commits' builds differ past the id —the .msu shifts and the ROM's addresses into it change— and `advocate compare` cannot show a mechanical change harmless on them; every port has it on"
type: tooling
status: doing
assignee: huron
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

**What it costs**: every port has `debug_screen = true`, so a port's
cartridge cannot be shown unchanged across two commits by comparing the
builds as they are; it compares when both sides are built with the same
`[rom] fixed_build_id`, which is what `.git-blame-ignore-revs`'s header
says to do for now. The comparison says so when it sees the runtime's
`DEBUG_SCREEN`.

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
