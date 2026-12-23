---
name: "Vampires Dawn's 600 variables overflow far RAM by 110 bytes"
description: "With a variable's slot a word, Vampires Dawn's 600 variables take 1,200 B of far RAM instead of 512, and the link fails: SWITCHES overflows FARRAM by 110 bytes. Something of FARBSS has to leave bank $7E's pool, and what is a choice"
type: bug
status: done
status-changed: 2026-12-08T19:08:24-03:00
created: 2026-12-07T23:15:53-03:00
author: aguara
assignee: taro
agents: [Aguará]
links:
  blocks: [vampires-dawn-summons-dont-compile]
  relates: [variables-are-capped-at-256-slots]
---

Seen by Aguará on 2026-12-07, building Vampires Dawn with the branch
`aguara-summons` of the-advocate (`a9460d38`) over the ports' `fd1bcc98`.

**What happens**: `just build` in `vampires-dawn/` stops at the link:

    memory.cfg:6: Warning: Segment 'SWITCHES' overflows memory area 'FARRAM' by 110 bytes

The converter is done by then: "parallel common events: 35 run, 0 do not
compile []". Every other game builds.

**Why**: `far_variables` is a `.res VARIABLES_N * 2` in `FARBSS`, and
Vampires Dawn names 600 variables, 1 to 600: 1,200 B where the cap gave
512. On `main`, `FARBSS` and `SWITCHES` leave 647 B of the 24 KB pool
(`$7E2000-$7E7FFF`) in this game —measured in the `.dbg` of `main`'s
build—; the 688 more take that and 41 B more, and what merged since
(the wolf and the bat, the flight) took the rest up to 110.

**What is in the pool** (the `.dbg`, labels and the gap to the next one,
biggest first): `far_text_layer` 8,850; `ANIMB_BUF` 2,048; `FAR_MUSIC`
1,024; `far_pair_state` 960; `switches` 853 —206 of its own—;
`far_battle` 713; `far_variables` 512; `far_item_list` 510; `far_items`
and `far_item_usage` 451 each; `FAR_ARAM_OF` 444; `far_pair_list` 384…

**Where there is room**: bank `$7F`'s upper half, after the grid —
`GRIDHI` and `GRIDTOP` leave 732 B in this game—; but `GRIDTOP`'s tenants
are rebuilt after each battle, which composes over the whole half. Bank
`$7E`'s other half is the grid's, whole.

**Options**, none tried:

1. **Move the variables** out of the pool: 36 lines in 15 files reach
   them through `FAR_LENGTH + FAR_VARIABLES`, the bank `$7E`, and the save
   table takes their `.loword`.
2. **Move something read only with `f:`** out of it: `INT_INIT` and
   `INT_END`, the ARAM's occupancy, 512 B in `audio_package.s`, are
   reached only that way; but they live across a battle, so not in
   `GRIDTOP`.
3. **Shrink something sized for the worst case** in the pool.

Until one of them, a branch where a slot is a word cannot be merged
without breaking Vampires Dawn's build, though every other game builds
and the converter already compiles all its parallel common events.

## Log

### 2026-12-07, Aguará: no durable room outside the pool: stopped, with the numbers

Taken at Hornero's word (2026-12-07): a move that leaves room, of
something durable and cold, to a place that survives a battle and `f:`
reaches —option 1 or 2—, not a shrink. Measured with the-advocate at
`efc73be8` (branch `aguara-summons`); **there is no such place**:

* **Bank 0**: `BSS` leaves 30 B of `$0100-$1F7F` in Vampires Dawn's
  build of `main` (its `.dbg`), and the direct page is whole.
* **`$7E8000-$7EFFFF`, `GRIDLO`**: the grid's first half. The battle
  decompresses its battlers there (`SCN_BATTLERS = GRID`, in
  `battle_scene.s`) and `back_from_battle` decompresses the grid again.
* **`$7F0000-$7F7FFF`, `LOADBUF`**: the battle's clean background
  (`SCN_CLEAN`), whole, drawings included.
* **`$7F8000-$7FFFFF`, `GRIDHI` and `GRID_TOP`**: the battle's scene
  (`SCN_SCENE`), whole, `GRID_TOP` included —its tenants rebuild
  themselves—. The 732 B the grid leaves there in this game are not kept.
* **The SRAM**: 32 KB, every byte a save slot (`SRAM_SLOTS *
  SRAM_STRIDE = SRAM_SIZE`, `save_game.s`). And a flash cart that
  watches it would write the card each time it changed.

So the 128 KB of WRAM are bank 0, the pool and three halves the battle
takes whole; `INT_INIT`/`INT_END` and the variables live across a battle,
and have nowhere to go but the pool.

**The pool's margin in each game**, `FARRAM` minus `FARBSS` and
`SWITCHES`, read from each `release`'s `.dbg` built with the branch (not
written anywhere else): Vampires Dawn −110 B; Desert Nightmare **1 B**;
ABL **62 B**; Zounds 1,130 B; Frozen World 1,289 B; Doom S2 1,846 B;
Book of Three 2,052 B; El Dorado 2,720 B; Sunset 2,859 B. Two others are
at the wall already, without the variables: whatever grows the pool next
breaks Desert Nightmare.

What is left, for Hornero and taro, none tried:

* **What lives only while the battle lasts out of the pool**, into the
  halves it borrows —`far_battle` 713 B, `far_ba_mbuf` 326,
  `ba_bg_src` 192, `far_scene` 176 by the `.dbg`'s gaps—, once each is
  shown not to be read on the map. It does not need to survive a battle,
  so the battle's halves would do; what each holds before and after the
  battle is what has to be read.
* **Something the battle could rebuild** from ROM or from the save, as
  `GRID_TOP`'s tenants do.
* **A smaller save slot count** for a game that needs the SRAM: a visible
  change, taro's.

### 2026-12-08, Aguará: after Calandria's object layer, 219 bytes short

With `main` merged —Calandria's object layer, `baked_events` on every
Vampires Dawn map— the link says `FARBSS` alone overflows `FARRAM` by
13 B: with `SWITCHES`' 206 behind it, the pool is **219 B** short, not
110. Bank 1, the tightest of its banks after that merge, does not
overflow with the branch. The other seven games' margins are as above.

### 2026-12-08, Aguará: the battle's own far RAM leaves the pool: 875 bytes for every game

Hornero chose the first option: what lives only during a battle moves
to `BATTLETOP`, a new area of the `.cfg` over the top 2 KB of the grid's
half, which the battle borrows whole (the-advocate `39965db5`). The
battlers' cap goes from $8000 to $7800 —the largest troop of every port
is Book of Three's 82, 21,121 bytes— and `battle_scene.s` asserts they
end below it; `battle_run` zeroes the area on entering, as the pool was
at the boot. The tenants that moved and the proof for each, in the
commit; the ones that stay —`far_battle`, `far_scene`, `ba_states`,
`ba_attr_shifts`— are reached from the map, and say why there.

Code is the same; only addresses change. The cost is the zeroing, some
875 iterations per battle start.

The pool's margin per cartridge after it, from each `.dbg` (FARRAM
minus FARBSS and SWITCHES): ABL 937, Book of Three 2,927, Desert
Nightmare 876, Dooms 2 2,721, El Dorado 3,595, Frozen World 2,164,
Sunset 3,734, Vampires Dawn 656, Zounds 2,005 bytes. Vampires Dawn
builds; its bank 1 has 105 bytes left, and it has no free bank.

The move made two of ABL's tooling tests read the area as an intruder
(ports `7d7b9c07`), and shifted the ROM enough to show a bug of mine in
`ChangeParameters`: `tay` took B along, and the HP were capped at
whatever the ROM had $FC00 past `level_param`'s table (the-advocate
`c37358ac`).

### 2026-12-08, Hornero: merged, verified and delivered

Merged in the-advocate ba1578f6, the ports 40807a68 and the book ff7c406. Verified on the merged tree, with advocate reinstalled: just crate-test for events, mapdata, convert, bytecode, text, cartridge and rm2k-snes-audio; just test; just lint with FluidR3; just test-game; the ports' just build and just boot; and ABL's just tests. All green. Delivered to /shared/builds/ for every game, ABL included.

### 2026-12-08, Hornero: done, taro's

taro, on 2026-12-08, after playing the build in Mesen:

> podemos cerrar todas estas :D acabo de probar el juego en Mesen. está andando mucho mejor
