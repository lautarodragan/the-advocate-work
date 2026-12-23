---
name: "Ib: a big picture with pieces over it, for Ib's and Garry's menu"
description: "Ib's and Garry's menu is a screen-wide backdrop with a rose and up to four items over it, each a picture of its own; the console's background layer holds one picture, so cancel is an invisible pause. Measured: it fits whole, if the pieces can go up in the backdrop's own layer"
type: feature
status: testing
status-changed: 2026-12-18T12:48:54-03:00
created: 2026-12-18T01:04:50-03:00
author: cardon
agents: [Cardón, Tijereta]
assignee: taro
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

**As it is drawn since 2026-12-18**, the original under Wine at the left and
the ROM at the right:

![Ib's and Garry's menus, the original and the console](images/ib-a-big-picture-with-pieces-over-it/original-and-console.png)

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

### 2026-12-18, Tijereta: B shows Ib's and Garry's menus, with what each holds

Built as option 1. Branches `tijereta-pieces` in the three repos.

**The rule** (`rm2k-snes/convert/src/pieces.rs`) takes an automatic or parallel common event whose big pictures are not shown today, with one opaque backdrop under the lowest number and the rest still over it, and nothing in the game that moves one or erases one while the backdrop stays. What I decided, with why:

* **In the backdrop goes what is shown right after it**, with nothing in between and alone under its number, and not simply "a number with a single picture": an item shown by a branch would be drawn always.
* **The cells of a number are the same for all its pieces**, with the backdrop's part in them, so one takes the place of another and leaves nothing of it.
* **Only the pieces that would share cells move to the grid, and only along the side it takes**: the four items, two or three pixels down or up. The rose stays.
* **Only what is not shown today**: an event whose small pictures go in the sprites, or whose backdrop goes up alone with its seven palettes, stays as it was.
* **What is lost, by Lab and not by luma**. With two palettes luma made Garry's chin light blue and the stems of both roses grey, which was not in what the research showed taro; by Lab both keep their colour, and it is better than the composition there too. It is asked for by the pieces alone: [`big-pictures-lose-colours-by-luma`](big-pictures-lose-colours-by-luma.md) is the rest. So there was nothing to ask taro.

**Measured on Ib**: 662 tiles at most with Ib and 701 with Garry, under the 752 of the research, whose worst of each was not one menu's. Four black frames as it opens, the same on both cores, and the first lit one has every piece. The pieces take 127,032 bytes of ROM; with the two backdrops, Ib goes from 47 free data banks to 45.

**Which ports it catches**: counted in every converter's log, Ib's common events 8 and 12 and no other. The only other port with a common event in that state is The Way, its 135, 22 big pictures under 3 numbers: it shows none itself, the common events it calls do, some placed by variables, so the rule refuses it and it stays as it was.

**Two things it does not do**, said in the book: if another big picture covers the backdrop and goes, it comes back without its pieces; and a piece shown in a later tick than its backdrop blacks the rest of that frame. Ib does neither.

Captures: `/shared/captures/2026-12-18-ib-and-garry-menu/`, the original under Wine beside the console, five sets of items.

### 2026-12-18, Tijereta: what was run, and what to install

Branches `tijereta-pieces`: the-advocate c9ddfe1c, the ports 18b56f38, the docs d68307f, each with its `main` of the day in it.

`just lint`, clean; `just test`, exit 0; the six crates touched, 664 passed; the test game whole with FluidR3, 2,065 passed, 7 skipped, 1 xfailed and 4 red: two, the satchel's own goldens, taken before the colours went by Lab, and two, the debug screen's lists of switches and variables, which go on past the last one named now that the satchel's are further on. The debug screen's three goldens and the satchel's own three looked at and changed, and `test_pieces.py`, `test_debug_screen.py` and `test_hub.py` run again, 235 passed; not the whole suite again. The new case seen red with the tools of 2a757517, on both cores. The thirteen games built; the ports' `just boot`, 305 passed; ABL's `just tests`, 660 passed, 2 skipped.

`advocate compare` with the build of 2a757517: **the thirteen differ**. In twelve, by the opcode's two bytes in the dispatch, which shift the code after them, and the build's id, which the debug screen draws; their converter's data, music and losses are otherwise the same. Ib, by its menus: 78 `picture-not-shown` fewer and none new.

Not checked: the menus on the console itself, nor in Mednafen.

**To install when merging**: `advocate`.

### 2026-12-18, hornero: Verified on main

the-advocate `248264ec`, ports `972bff61`, pushed: lint; `just test`, 38; the
ports' boot, 307; A Blurred Line's suite, 660 passed and 2 skipped; the test
game, 2,083 passed.
