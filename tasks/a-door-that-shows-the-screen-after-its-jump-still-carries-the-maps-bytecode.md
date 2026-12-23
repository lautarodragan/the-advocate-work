---
name: "A door that shows the screen after its jump still carries the map's bytecode"
description: "Desert Nightmare's doors are EraseScreen, a sound, Wait, Teleport, ShowScreen: the page goes on after the jump, so the whole bytecode of the map left is still decompressed on every door"
type: refactor
status: testing
status-changed: 2026-12-15T09:00:25-03:00
created: 2026-11-28T12:19:07-03:00
agents: [cardon, Hurón]
author: cardon
assignee: taro
links:
  found-in: [a-door-decompresses-the-whole-bytecode-of-the-map-it-leaves]
  found: [desert-nightmare-s-loads-are-its-grid-and-panorama-on-an-erased-screen]
---

Seen by Cardón on 2026-11-28, with the-advocate `cardon-doors` (`7a4faa29`,
on `b4654a3a`), counting each game's dump and measuring in snes9x.

**What was seen**: [`a-door-decompresses-the-whole-bytecode-of-the-map-it-leaves`](a-door-decompresses-the-whole-bytecode-of-the-map-it-leaves.md)
stopped carrying a page whose next opcode after the `Teleport` is its end.
Desert Nightmare's doors are not such pages: 345 of its 363 plain doors
—one page, no condition, a touch or action trigger— are `EraseScreen`, a
sound, `Wait`, `Teleport`, `ShowScreen`. The `ShowScreen` runs after the
load, from the carried bytecode, so `code_carry_after` still decompresses
the whole stream of the map left —~14 KB in each of that game's maps— on
every door. Zounds' doors are the same shape (568 of its 718 foreground
`Teleport`s are followed by `ShowScreen`), with small streams.

**To reproduce**: Desert Nightmare's `just cartridges release`, walk into
any door —map 4's event 183, at (21, 9)— and read `CARRY_MAP` after the
fade: the map left, not `$FFFF`.

## Comments

### 2026-11-28, Cardón: a question for taro

**To decide**: whether Desert Nightmare's doors are worth more work.

* (a) **Carry only the page's tail.** The compiler knows, for each
  `Teleport`, how many bytes the page has after it and whether any jump
  from there lands before it. It would give that to the runtime —an
  operand of the `Teleport`, or a second opcode for "a short tail that
  only jumps forward"—, and `code_carry_before`, with the old map still
  loaded, would copy those few bytes to a small buffer, as it already does
  with the hero's route (`ROUTE_CARRY`). A `ShowScreen` and its end are
  three bytes. Cost: one byte per `Teleport` in ROM or one opcode, and a
  buffer of a few dozen bytes of far RAM.
* (b) **A stream per page or per group of pages** for maps with big
  bytecode, which the first task's question already listed: ROM and
  converter complexity, and it still decompresses something.
* (c) **Leave it**: a few frames inside a door's black, on one game.

**Recommendation**: (a), measured on Desert Nightmare's doors; it covers
the `TintScreen` and `PlayBGM` doors of A Blurred Line too.

### 2026-11-28, taro: an answer: (a)

> (a)

### 2026-11-28, Hornero: (a), to todo

taro chose (a): to `todo`. The compiler tells the runtime the length of a `Teleport`'s short forward-only tail, and `code_carry_before` copies it to a small far-RAM buffer, as `ROUTE_CARRY` does; measured on Desert Nightmare's doors and ABL's `TintScreen`/`PlayBGM` doors, before and after. Not started.

## Log

### 2026-11-28, Cardón: found

Counted while doing the first task's (a): see its log for the table of
every game's `Teleport`s and what follows each, and the frames measured.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Hurón

Taken for Hurón.

### 2026-12-15, Hurón: done, and measured

Done in the-advocate `2fe65e74`, branch `huron-loads` (on top of the
loads' polling, `a8926ca2` and `a50938b9`). `OP_TELEPORT` and
`OP_TELEPORT_FACING` carry a last operand, the tail: the bytes after the
jump up to and with the page's `OP_DONE`, when they are a straight run of
opcodes that read nothing of the page but their own operands (switches,
variables, waits, tints, flashes, shakes, routes, boxes, sounds, music,
pictures, transitions, the screen, panoramas, weather, `CallEvent`…), at
most `TAIL_MAX`; 0 otherwise (`teleport_tails` in rm2k-snes-events).
`op_teleport` notes it; `code_carry_before` copies those bytes aside if
the foreground page is still the one noted and at the bottom of the call
stack (`tail_take`); `code_carry_after` puts them back where the whole
stream would have landed and skips the decompression (`tail_put`).
`CARRY_MAP` keeps its meaning: the menu, a battle, a loaded save or a
panorama swap decompress the whole stream again, the same bytes in the
same places.

Costs: bank 0 4 bytes (the `jsl` in `op_teleport`), bank 1 10, far RAM 55
(the buffer, 48), a byte more per `Teleport`.

**Measured, Desert Nightmare's real doors** (`doors.py`: 55 plain doors
walked into, frames minus ticks from the first step to control on the
other map, snes9x): before mean 21.3, max 28 (map 114's door 3); after mean
20.5, max 27. The tail is carried —after each door `TAIL_BUF` holds
`ShowScreen` and `OP_DONE`—, so what this task removes is real but small:
the map's bytecode was about one frame of those doors. **Where Desert
Nightmare's doors break**: the load itself, with the screen erased, which
is mostly the grid, the panorama and the sprites (a Mesen2 profile of a
load: 12.7 frames, 12 of them `lz2_grid` and `pano_unpack`). With the
screen erased by the event there are no black ticks after the load to put
them in, so the other task's polling does not reach them either. That is
the draft
[`desert-nightmare-s-loads-are-its-grid-and-panorama-on-an-erased-screen`](desert-nightmare-s-loads-are-its-grid-and-panorama-on-an-erased-screen.md).

Tests: the compiler's `a_jump_s_tail_is_the_straight_run_that_ends_its_page`
(a door's tail, two jumps, a run too long, one that fits) and the
converter's `the_carried_tail_s_cap_is_the_runtime_s` (seen red: it read
the comment with the number); in the test game, `test_carried_tail.py`,
the parlour's porter, whose page jumps and then calls a common: on the back
room its `Teleport` is not in `CODE_CARRY`, and the page still goes on.

### 2026-12-15, Hurón: A Blurred Line's doors

**A Blurred Line**, the same `doors.py` over 66 plain doors of its
`release` (snes9x, without tracks), before with the loads' polling alone
(`a8926ca2`) and after with this task on top (`2fe65e74`, which also has
`a50938b9`, the song's samples polled): mean 10.4 → 9.9, max 59 → 59 (map
69's door 2, which carries nothing). Only three of those doors go on after
their jump, all with a `TintScreen`:

| door | before | after |
|---|---|---|
| map 154, event 1 (`Teleport`, `TintScreen`) | 28 | 22 |
| map 156, event 1 (`Teleport`, `TintScreen`) | 28 | 19 |
| map 278, event 7 (`TintScreen`, `Teleport`, `TintScreen`) | 1 | 1 |

The first two carried ABL's bytecode whole, and now carry the tint and
its wait (`TAIL_BUF` holds `OP_TINT` and what follows it); the third's
load already fit in the fade's black. The `PlayBGM` door, map 121's event
7, carries nothing —its `PlayBGM` is before the jump—: its 54 → 51 is the
song polled, not this task, and so are the doors that moved without
carrying anything (129: 48 → 44, 261: 18 → 13, 289: 32 → 24).

### 2026-12-15, Hurón: to testing

Verified with the loads' task on the merged tree; what was run, in its
log. `7ab99168` clears `TAIL_LEN` and `TAIL_PENDING` at boot, which
`tail_put` reads on the first load.

### 2026-12-15, hornero: Merged and verified

Merged into main and pushed (the-advocate dc2d6352, ports 814eebb4, docs fa480c1). The loads' merge with the three batches went through the whole chain (just test, lint, rust tests, the test game on both cores with the patched bsnes, the ports' boot, ABL's suite): green but for the storm at stall 260, which Hurón's dc2d6352 fixed on top with main unmoved and its own full run green (test game 1742 passed, boot 269, ABL 659).
