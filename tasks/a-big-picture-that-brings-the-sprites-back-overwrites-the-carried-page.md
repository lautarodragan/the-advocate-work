---
name: "A big picture that brings the sprites back overwrites a page carried from another map"
description: "Read in the code, not reproduced: big_reload_sprites decompresses the map's sprites over CODE_CARRY, where the bytecode of a page that goes on from another map is, and does not put it back"
type: bug
status: testing
status-changed: 2026-12-24T10:56:04-03:00
created: 2026-12-22T01:32:24-03:00
author: mulita
agents: [Mulita]
assignee: taro
links:
  found-in: [a-big-picture-that-replaces-another-blinks]
---

Read by Mulita on 2026-12-22 in `runtime/big_picture.s` of the-advocate, at
`ef3e4466`. **Not reproduced.**

`big_reload_sprites` uploads the map's sprite bank again when a big picture
that keeps the sprites takes the place of one that took them. It goes through
`lz2_field`, which decompresses into `LZ2_BUFFER`, and any bank of more than
136 tiles reaches `CODE_CARRY`, $1100 bytes past its start: the bytecode of a
page that jumped here from another map and goes on. Everything else that uses
that buffer on the map calls `code_carry_after` afterwards; this does not.

It takes a page that teleports, and then shows a big picture of more than 768
tiles and one of fewer in its place: the rest of the page would be sprites
read as commands.

**The fix**: `jsl f:code_carry_after + FAST` at the end of
`big_reload_sprites`. Its test, a tester's case that does the above and turns
on a switch at the end.

## Log

### 2026-12-22, hornero: promoted by Hornero

Not reproduced, but the case that does it is written, and so is the one line that mends it: the test goes first, red; if it is not red, the task closes saying why.

### 2026-12-23, Mulita: reproduced, and mended with the line

It happens: the case `big-pictures-after-a-jump` jumps from the meadow to the throng, whose sprite bank is 508 tiles, shows the parchment and then the chart in its place, and with main's tools the page never reaches its last command, on both cores. `563d0fb7` in the-advocate, on `mulita-cards`: `code_carry_after` at the end of `big_reload_sprites`, and it does.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 78fb867a, the ports 1911f9c2.
