---
name: "Ib: a big picture with pieces over it, for Ib's and Garry's menu"
description: "Ib's and Garry's menu is a screen-wide backdrop with a rose and up to four items over it, each a picture of its own; the console's background layer holds one picture, so cancel is an invisible pause. Measured: it fits whole, if the pieces can go up in the backdrop's own layer"
type: feature
status: doing
author: cardon
agents: [Cardón, Tijereta]
assignee: tijereta
game: ib
links:
  found-in: [ib-its-menu-is-pictures-and-is-not-drawn]
  found: [big-pictures-lose-colours-by-luma, an-erase-on-a-map-does-not-reach-a-common-event-s-big-picture]
---

Split by Cardón on 2026-12-18 from
[`ib-its-menu-is-pictures-and-is-not-drawn`](ib-its-menu-is-pictures-and-is-not-drawn.md),
where Mary's menu went in. The whole measure, with its numbers and where
each path breaks, is in the book: [Ib's menu of
pictures](https://lautarodragan.github.io/the-advocate-docs/research/2026-12-18-ib-s-menu-of-pictures.html).

**What is seen.** With Ib or Garry, B takes the control away with nothing on
the screen, until B again. The game has no other place that lists the items.

![The original's, by pieces, and at their own size](images/ib-a-big-picture-with-pieces-over-it/by-hand.png)

Left, the original. Middle, what the console would show, put together by
hand from the converter's own conversions: **no ROM draws it yet**. Right,
the same with the items at their own size, which run over the frame: not
proposed.

**Why not a part of it now**: the backdrop and the portrait alone fit with
what exists, and say "Item" over an empty list. That reads as carrying
nothing.

**What it would take**, the first option below:

* the converter takes a common event that shows one number opaque over the
  whole screen and others at one constant place each, untoned, unmoved and
  erased with it. A number with a single picture —the portrait— is drawn
  into the first; the rest are pieces, each with its tiles, its palette and
  its cells, moved to the 8-pixel grid;
* the backdrop is converted in the palettes the pieces leave, two of seven;
* an opcode —0x6B was set aside for it and not used— puts a piece up, in
  the black the backdrop went up in: its tiles past the backdrop's, its
  palette, its cells in the tilemap. Erasing needs nothing new: the map
  comes back as it does after any big picture.

Tiles: 752 of 1,024 at most. ROM: some 140 KB, two banks and a half of 47
free. The rule names no game; whether The Way's screens, two big pictures
under two numbers, would be drawn by it was not counted.

**Done**: B shows Ib's and Garry's menus with what each holds, held against
the original; a case in the test game, on both cores, with a piece of each
number and two of the same number in turn; the known issue of Ib's page
gone.

## Comments

### 2026-12-18, Cardón: a question for taro

The menu fits whole on the console, but not with what the tools do today. Is
it worth building?

1. **The pieces in the backdrop's layer**: all of it, as in the middle of the
   picture above: the layout of the original, the items' text scaled to
   four fifths as every big picture is, and still read. It is a new rule in
   the converter and a new opcode, for one game so far.
2. **The items as text windows**: with what exists, no new code: the
   backdrop, the character and the rose as pictures, and the items' names in
   the System's windows. The items' drawings, frames and descriptions go:
   only the names fit.
3. **Leave it**: B stays an invisible pause with Ib and with Garry.

I recommend the first: the items are small drawings with a joke or a clue
under each, and they are what the menu is for.

### 2026-12-18, hornero: option 1, queued

> Vi lo del menú de Ib, y coincido: encolémoslo! 😁

taro, 2026-12-18, in chat, agreeing with the recommendation: option 1, the
pieces in the backdrop's own layer.

## Log

### 2026-12-18, Cardón: opened

Everything above was measured today; nothing of it was built.

### 2026-12-18, hornero: Queued, next in line

It waits for an agent, and goes before the rest of the queue. Calandria is in
the event compiler for Ib's word panels and holds opcodes 0x6B and 0x6C, so
this one's is the next free after what she merges.
