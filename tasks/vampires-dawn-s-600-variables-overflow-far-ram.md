---
name: "Vampires Dawn's 600 variables overflow far RAM by 110 bytes"
description: "With a variable's slot a word, Vampires Dawn's 600 variables take 1,200 B of far RAM instead of 512, and the link fails: SWITCHES overflows FARRAM by 110 bytes. Something of FARBSS has to leave bank $7E's pool, and what is a choice"
type: bug
status: draft
author: aguara
assignee: hornero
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
