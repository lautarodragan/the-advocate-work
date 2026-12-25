---
name: "What is beside a frame is composed in the buffer a shadow's tables live in"
description: "message_beside.s reads the window's rows into GOLD_BUF, where shadow.s keeps the HDMA tables of a shadow: a game with both on a map gets a garbage shadow, and no port has both yet"
type: bug
status: done
status-changed: 2026-12-25T07:19:05-03:00
created: 2026-12-24T22:37:00-03:00
author: cardon
assignee: cardon
agents: [Cardón]
---

Found reading, in the review
[`a-review-of-the-engine-s-new-code-messages-windows-events-and-the-screen`](a-review-of-the-engine-s-new-code-messages-windows-events-and-the-screen.md),
the-advocate at `00b9c597`. **No port reaches it today**: none has both a
shadow and a frame drawn by pictures —`grep` of each `build/debug/mapdata.inc`
for `SHADOW_PICTURES` and `MESSAGE_FRAMES`: A Blurred Line has the first, Ib
and Zounds the second—. It is the next game with both that pays.

## What would be seen

On a map with a shadow up —`[graphics] shadow_pictures`— a box in a frame of
the game's pictures opens, and the shadow turns into garbage: stripes of
darkness of any width, for as long as nothing moves it. And beside the frame,
cells of garbage where the map's layer above or its panorama should go on.

## Why

Three things live in `GOLD_BUF`, the 704 bytes of `GRID_TOP` the inn's gold
window composes its rows in, and only two of them know of each other:

* the gold window, `gold_compose` in `runtime/gold_window.s`;
* a shadow's two HDMA tables, one per half —`SHADOW_HALF = GOLD_ROW_BYTES`,
  `runtime/shadow.s:62`, read by channel 7 on every line and written only
  when the shadow, the camera or the window moves—;
* since `bc2ad2a8`, the ten rows of the window's plane with the map's cells
  beside a frame: `BESIDE_ROWS = GOLD_BUF`, `runtime/message_beside.s:129`,
  640 bytes, which is both of the shadow's halves. `beside_read` (`:373`)
  fills them by DMA from VRAM in two vblanks, `beside_compose` (`:516`)
  writes the frame's cells over them in the main loop, and `beside_put`
  sends them up.

The converter refuses a shadow and an inn on one map
(`rm2k-snes/convert/src/maps.rs:1031`), and `beside_vblank` stands aside while
`GOLD_ON` is set (`message_beside.s:189`). Nothing keeps a shadow and what is
beside a frame apart: no `.assert`, no check in the converter, and
`beside_vblank` does not ask `SHADOW_ON`. The first box in a frame on such a
map writes the map's tilemap entries over the table the HDMA is reading, and
the shadow's next build —`shadow.s:295`— writes its table into rows that
`beside_put` may still send to VRAM.

## The inn, a frame narrower

`beside_vblank` asks `GOLD_ON` in the vblank, but step 3 is the main loop's
and does not: `beside_tick` composes whenever `BESIDE_STEP` is 3. A box in a
frame whose steps 1 and 2 ended in the last vblank —the camera stopped under
it, or its face changed—, closed on this tick by a page that goes on to
`ShowInn`: `inn_gold` sets `GOLD_ON`, `gold_begin` composes the gold's rows
into `GOLD_BUF`, and `message_tick`, later in the same tick, writes the
frame's cells over them. One tick wide, and no port has an inn and a frame
either; told here because it is the same buffer.

## What to do

What is beside a frame gets its own rows, or stands aside for a shadow as it
does for the gold window —`bg2_place`'s carry, so the cells stay black beside
the frame on that map, the look from before— and the converter says so in the
build; and `beside_tick` asks `GOLD_ON` before composing. An `.assert` is not
enough: both in one cartridge on different maps is fine.

## Log

### 2026-12-24, hornero: Promoted by Hornero, and taken

Verified in the code, with one right fix; no port shows it today, so nothing seen changes.

### 2026-12-25, Cardón: refused by the build, and the inn's tick

the-advocate, `cardon-review`, `452936aef`. No RAM spent: the build stops on a map
with a shadow and a frame, as it did with a shadow and an inn, and says what to
take out of which list. A frame a common event puts up counts. Tried by hand on
the thicket of the test game with a picture made a shadow; what is committed is a
test of the message, not of a whole build.

The inn's tick: `gold_begin` ends the steps of what is beside a frame before it
composes in their rows. `test_inn.py` pokes a composition due on that tick and
looks at the greeting's golden: red before, 1245 pixels.

The book: `what-a-shadow-does-not-model.md` says it, in docs `cardon-review`.

### 2026-12-25, hornero: On main: the-advocate 8018e7ac5, ports 15249b11, docs 8fbb97e

Every suite green on the merge: test game 2914, A Blurred Line 665, ports' boot 669, lint, just test and rust-test. Done and not testing: no port reaches it, so there is nothing to play.
