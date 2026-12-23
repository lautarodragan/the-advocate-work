---
name: "The converter still caps experience slots and variables by the hand-written far RAM map"
description: "The converter still caps experience slots and variables by the hand-written far RAM map: rm2k-snes-battle refuses more than 128 experience slots ('bytes of FAR_EXP', 512 B), rm2k-snes-mapdata explains its 256-variable cap with 'FAR_ITEMS is 512 bytes from FAR_VARIABLES', and the event compiler caps skills at 'FAR_SKILL holds'; since far RAM is placed by the linker none is the reason"
type: bug
status: wishlist
status-changed: 2026-10-16T20:41:56-03:00
created: 2026-10-16T17:43:31-03:00
author: huron
links:
  has-part: [variables-are-capped-at-256-slots]
---

Seen by Hurón on 2026-10-16, while letting the linker place the far RAM map
([task](let-the-linker-place-the-far-ram-map.md)), with the-advocate
`762f7f92`.

**What happens**: since that change, `FAR_EXP`, `FAR_VARIABLES` and
`FAR_SKILL` are a `.res` sized by the game in `runtime/far_ram_game.s`.
Three checks of the converter were written against the old fixed regions
and still stand:

* `rm2k-snes/battle/src/experience.rs` refuses more than
  `SAVE_BYTES / 4` = 126 experience slots, "don't fit in the 504 bytes of
  FAR_EXP". Nothing in far RAM limits it now but the pool; what else limits
  the slot count (a byte index?) was not looked at.
* `rm2k-snes/mapdata/src/emit.rs` refuses more than 256 variables with
  "FAR_ITEMS is 512 bytes from FAR_VARIABLES". The cap is still real —the
  slot is a byte in the bytecode, see
  [`variables-are-capped-at-256-slots`](variables-are-capped-at-256-slots.md)—
  but the message gives the wrong reason.
* `rm2k-snes/events/src/indices.rs` caps skill pairs at `SKILL_SLOTS_MAX`,
  "`FAR_SKILL` holds"; the runtime comment says the converter stops past
  256 bytes. Whether something besides the old region needs that cap was
  not looked at.

**How to reproduce**: read the three messages; none of the nine games hits
them today.

## Defined

**2026-10-16, Hurón**, checked against the-advocate `f4709d0b` and the ports `66ed09c`.
Still so, and none of the nine games hits any of the three. **Done** is
each check giving its real reason or going: the experience slots and the
skill pairs measured against what else holds them (a byte index, the
pool) and capped there with that message, or not capped; the variables'
message in `emit.rs` naming the byte slot in the bytecode. That last one is
touched anyway by
[`variables-are-capped-at-256-slots`](variables-are-capped-at-256-slots.md),
so whoever takes that one closes it. First step: for each of the three,
`git blame` and what the runtime does with the index.

## Log

### 2026-11-17, Hornero: reviewed

All three checks are still there: `battle/src/experience.rs`
(`SAVE_BYTES = 0x200`, 128 slots —not 126/504 B as first written—, while
the runtime sizes experience by the game, `EXP_K*4`), `mapdata/src/emit.rs`
(the FAR_ITEMS message; [`variables-are-capped-at-256-slots`](variables-are-capped-at-256-slots.md)
is still todo), and `events/src/indices.rs` (`SKILL_SLOTS_MAX`, "FAR_SKILL
holds", while `far_ram_game.s` sizes it by game).

### 2026-11-22, Chajá: still applies

Checked at the-advocate `0ae40e0a`: the three checks are as Hornero left
them —`SAVE_BYTES = 0x200` and "don't fit in the {SAVE_BYTES} bytes of
FAR_EXP" in `rm2k-snes/battle/src/experience.rs`, "FAR_ITEMS is 512
bytes from FAR_VARIABLES" in `rm2k-snes/mapdata/src/emit.rs`,
`SKILL_SLOTS_MAX = 256 * 8` and "`FAR_SKILL` holds" in
`rm2k-snes/events/src/indices.rs`—, none of the three files touched since
2026-11-16, and `FAR_EXP` and `FAR_SKILL` still `.res` sized by the game
in `runtime/far_ram_game.s` (`runtime/far_ram.s` says so).
[`variables-are-capped-at-256-slots`](variables-are-capped-at-256-slots.md)
is still `todo`. Stays in wishlist: no game hits any of the three.
