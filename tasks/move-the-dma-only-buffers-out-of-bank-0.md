---
name: "Move the DMA-only buffers out of bank 0's BSS"
description: "oam, oam_high, cgram_shadow and text_buf —3,024 B— are built in bank 0 and leave it by DMA, which reads any bank; the BSS has 75–77 B left, so EV_MAX can grow by about 10 events. FARBSS has no room for them in ABL (kept for the materials), so their place is $7F's GRID_TOP or the SRAM"
type: feature
status: wishlist
status-changed: 2026-10-16T20:41:20-03:00
created: 2026-10-15T21:09:02-03:00
author: huron
---

Suggested by Hurón on 2026-10-15, in the study
[`the-wram-and-sram-map-measured`](the-wram-and-sram-map-measured.md),
with the-advocate `6fa69781` and the ports at `f015801`.

**What was measured**: `just space` prints 97 B of `BSS` left in every
game's cartridge; the `BSS` does not depend on the game, only on the
runtime's caps (`EV_MAX` 120, `NPC_MAX` 104…). Its largest labels, from
the `.dbg`: `text_buf` 1,968 B, `npc_buf` 1,664, `oam` 512 + `oam_high`
32, `cgram_shadow` 512, `pal_buf` 512, `ev_pos_buf` 480, `route_ev` 384,
the four strips 384, `pick_by_ev` 240. Of those, `oam`, `oam_high`,
`cgram_shadow` and `text_buf` leave bank 0 only by DMA, and are written
with indexed absolute addressing in 11, 1, 4 and 8 places (`grep` over
the runtime). `pal_buf` has to stay: the battle scene borrows a page of
it as direct page. `npc_buf` is walked 118 times in the per-object loop
of `build_oam` and is better where it is. One more event in `EV_MAX`
costs 7 B of `BSS` and 9 of far RAM.

**What it costs**: each `sta oam, x` becomes `sta f:oam, x`, one byte of
ROM and one cycle; the DMAs already carry a bank byte. The failure mode
is a DMA whose `A1B` stays at zero: the screen shows it at once, and
`test_cores.py` and the goldens see it.

**What to decide**: which of the four go, where in far RAM —into
`FARBSS`, which needs the far RAM map placed by the linker first (its
own draft), or into a stretch of the hand-written map—, and whether
`text_buf`'s compositor, which writes it per letter row, pays the cycle.

## Defined

On 2026-10-16, by Carpintero.

An optimisation: it buys `BSS` room, which nothing asks for today. It
becomes `todo` the day `EV_MAX` has to grow, or a new low-RAM buffer
does not fit. **Done**: the chosen buffers are `.res` in `FARBSS`, their
writers use long addressing and their DMAs carry the bank; `just space`
shows the `BSS` room gained in every cartridge; suite and `test_cores.py`
green. **First step**: start with `cgram_shadow` and `oam`, the cheapest
(4 and 12 writers), and measure `text_buf`'s compositor's cost before
moving it.

## Log

### 2026-10-16, Carpintero: checked

Still open: `oam`, `oam_high`, `cgram_shadow` and `text_buf` are still in
`runtime/low_ram.s` at the-advocate `759aa0ba`. What moved is the choice of
where they would go: since `fb156a3e` (2026-10-16) the linker places all of
`$7E2000-$7E7FFF` as `FARBSS`
([`let-the-linker-place-the-far-ram-map`](let-the-linker-place-the-far-ram-map.md),
in testing), so there is no hand-written map left: they would be a `.res`
in `FARBSS`, and the "its own draft" above is that task.

### 2026-11-17, Hornero: reviewed

Checked against main: the four buffers are still in bank 0's BSS
(`runtime/low_ram.s`), `EV_MAX` is still 120, each event still costs 7 B of
BSS. The BSS left is no longer 97 B everywhere: 75–77 B in the builds of
2026-11-17, and `pick_first` took one more since (the comment at
`far_ram.s` "84 bytes left" is stale too). FARBSS, the planned home, has a
few hundred bytes in ABL that `load_graphics.s` keeps for the materials
table; the region at the grid's top in `$7F` (`GRID_TOP`, see the book's
`internals/wram.md`) is the likelier one. About 30 write sites for `oam`, 5
for `cgram_shadow`, 9 for `text_buf` (rough grep).
