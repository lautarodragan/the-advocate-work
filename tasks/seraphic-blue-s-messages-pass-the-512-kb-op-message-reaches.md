---
name: "Seraphic Blue's messages pass the 512 KB OP_MESSAGE reaches"
description: "The game's text block passes the 524,288 bytes a 16-bit operand counting by eight reaches: the events compiler stops the cartridge"
type: bug
game: seraphic-blue
status: draft
status-changed: 2026-12-15T17:03:08-03:00
created: 2026-12-15T17:03:08-03:00
author: aguara
assignee: taro
links:
  found-in: [seraphic-blue-what-it-takes-to-port]
---

Seen by Aguará on 2026-12-15, measuring Seraphic Blue
([`seraphic-blue-what-it-takes-to-port`](seraphic-blue-what-it-takes-to-port.md)),
once the stops before it were crutched (every map but 710, the big
pictures numbered modulo the byte in a binary only for measuring):

    rm2k-snes-events: this ROM's messages are 524344 bytes and the OP_MESSAGE operand is 16 bits, counting by 8 bytes

The number is where the block **crossed** the `$10000 × 8` = 524,288
the operand reaches (`MESSAGES_STEP` in `engine.rs` of rm2k-snes-mapdata,
`store` in `messages.rs` of rm2k-snes-events), not its whole size: the
compiler stops at the first box past it. Leaving out map 762 —11,738
letters of text— only moved the crossing (524,368). The whole block is
measured with the cap off, in the survey's task.

It is the same wall Vampires Dawn hit on 2026-11-28, when taro chose a
step of eight over a 24-bit operand: the comment on `MESSAGES_STEP` has
it. A step of 16 reaches 1 MB at the cost of padding per box; a 24-bit
operand costs a byte per `OP_MESSAGE`. Which one is taro's: it is a cost
to choose, and it only matters if Seraphic Blue is ported.

## Comments

### 2026-12-15, Aguará: a question for taro

Seraphic Blue's text passes the 512 KB `OP_MESSAGE` reaches.
Only worth deciding if the game is to be ported:

1. **Step of 16**: the operand reaches 1 MB; each box pads to 16 bytes
   instead of 8, a few KB more of ROM on every game.
2. **24-bit operand**: no padding, one byte more per `OP_MESSAGE` in the
   bytecode of every game.
3. **Leave it**: nothing until the port is decided.

Recommendation: 3, and 1 when it is ported —it is a constant and a shift,
as the change to eight was—.
