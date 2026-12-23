---
name: "Ib: its menu is pictures, and is not drawn"
description: "Ib turns RM2k's menu off and draws its own with pictures when cancel is pressed: a full-screen backdrop, the character's portrait, the rose and one 150x40 picture per item held. On the console none of them is shown, so cancel opens an invisible pause until cancel again"
type: bug
status: testing
status-changed: 2026-12-18T01:51:52-03:00
created: 2026-12-15T13:27:36-03:00
assignee: taro
author: cardon
agents: [Cardón]
game: ib
links:
  found-in: [ib-what-it-takes-to-port]
  found: [ib-a-big-picture-with-pieces-over-it]
---

Seen by Cardón on 2026-12-15, measuring Ib for
[`ib-what-it-takes-to-port`](ib-what-it-takes-to-port.md), with the
tools at `dc2d6352` of the-advocate and the ports' `cardon-ib`.

**What the game does.** The intro turns RM2k's main menu and saving off
(`ChangeMainMenuAccess`, `ChangeSaveAccess`, map 2). Common event 8,
"Call Menu", parallel, waits for cancel with `KeyInputProc` and shows
pictures 12 to 18: `menu_01`, 320x240, the backdrop; `menu_ib01`,
117x203, Ib; the rose by its petals, `red_rose01` to `05`; and one
`item_NN`, 150x40, for each item held, branching on each. Common event 9,
"Menu Screen", waits for a key and erases them. Common events 12 and 13
are Garry's, with `menu_garry01` and his blue rose; 21 and 22, Mary's,
with `menu_mary`.

**What the port does.** All three compile, and none of their pictures is
drawn. The converter's log:

    common event 8: its 2 big pictures are not shown: they are under 2 numbers, so they can be up together, and the layer holds one
    common events 8: WARNING, their small pictures aren't shown: 2996 tiles, and the objects name 512

and the same for 12 (643 tiles) and 21 (four big pictures). Played in snes9x on map 1:
B takes the control away with nothing on screen, A does nothing, and a
second B gives it back.

The items are what this menu is for: Ib has no other place that lists
them.

The book's research [Room for a menu of pictures](https://lautarodragan.github.io/the-advocate-docs/research/2026-12-11-room-for-a-menu-of-pictures.html)
measured the same question for The Way's menu.

## Comments

### 2026-12-17, taro: a comment

> Let's tackle this task like this: implement whatever is reasonable that gets us closer to showing this screen completely and correctly; whatever turns out to be too complex, hacky or requires arbitrary decisions (regarding color loss, for example), gets researched instead, and new tasks are created as needed.

### 2026-12-17, Hornero: that way

Queued that way: whoever takes it implements what is reasonable and lossless, and leaves what is complex, hacky or asks for a decision —which colours to lose, above all— measured in tasks of their own. It starts by writing here which of the menu's pieces fall on each side.

## Log

### 2026-12-15, hornero: Left as a draft

Left as a draft by Hornero: big work that only pays if Ib is ported (a name entry screen, or pictures drawn over a transparent window); it waits for taro's decision to port it.

### 2026-12-17, Hornero: What is mechanical, and the rest researched

> Me parece bien empezar a implementar las mecánicas, y las que no lo son tanto, limitarlas a investigación. Lo dejo a tu criterio en todos los casos.

taro, 2026-12-17, in chat. It is what taro's comment here asks already.

### 2026-12-18, Cardón: which piece falls on which side; Mary's went in

Common events 8, 12 and 21 show; 9, 13 and 22 erase. Every picture is at a constant place, opaque, untoned, never moved.

| piece | Ib | Garry | Mary |
|---|---|---|---|
| backdrop, number 12 | never changes: needs the items | the same | **in** |
| portrait, 13 | never changes: the same | the same | **in**, with the two that come later in its place |
| rose, 18 | 5 pictures: researched | 10: researched | — |
| items, 14 to 17 | 37 pictures: researched | 6: researched | drawn in her backdrop |

**Mary's is drawn.** It was two big pictures under two numbers, of which the layer holds one, and nothing in it changes with what she holds. So in the port's `ib/data/` they are one picture, and the two that replace it later go under its number: what RM2k would show is the same. No tool changed for it. `ib/data/README.md` says it, `test_ib_mary_s_menu.py` holds it, on both cores. One ROM bank.

**Ib's and Garry's are not**, and nothing of theirs went in: the backdrop and the portrait alone would fit, and would say "Item" over an empty list, which is worse than nothing. Taking the whole VRAM changes the count, as the assignment asked: a big picture already takes it and gives it back, and the menu **fits whole** in the background layer, 752 tiles of 1,024 and the seven palettes, if its pieces can go up apart from the backdrop. That is new in the converter and in the runtime, so it is measured and not built: [the research](https://lautarodragan.github.io/the-advocate-docs/research/2026-12-18-ib-s-menu-of-pictures.html), and [`ib-a-big-picture-with-pieces-over-it`](ib-a-big-picture-with-pieces-over-it.md), with the question for taro.

Captures: `/shared/captures/2026-12-18-ib-panoramas-and-menu/`.

### 2026-12-18, Cardón: what was run, and what to install

Branches `cardon-ib-pictures`: the-advocate 2a095214, the ports df0d3ea7, the docs fe0ab4a1, on each one's `main` of the day.

`just test`, 38; `just lint`; the tests of the six crates touched or reached —events, convert, mapdata, bytecode, Wally, the rules—, 751; the test game with FluidR3, 2,019 passed, 7 skipped, 1 xfailed and 2 red, both the new `test_with_the_screen_on_and_back`, whose last check did not wait the tick the swap now takes: fixed in the test alone and its file run again, 8 passed; the ports' `just build` and `just boot`, 290; ABL's `just tests`, 660 passed, 2 skipped. No golden that was there moved. `advocate compare` with `main`'s build: ten games equal, A Blurred Line among them; Ib and The Frozen World differ, as they should. Ib's free banks, 52 to 47: four the panoramas, one Mary's three pictures; The Frozen World's, 49 both.

**To install when merging**: `advocate`.

### 2026-12-18, Cardón: with main merged

`main` merged into the three branches, with The Longing Ribbon in it: the-advocate b805bb3e, the ports df44178a, the docs c506576a. The one conflict was the test game's `Map0001.json`, written again by `tests/hub.py`. Run on the merged tree: `just test`, 38; `just lint`; the six crates; the test game, 2,023 passed, 7 skipped, 1 xfailed, none red; the ports' `just build`; and of the boot tests, the ones of Ib, The Frozen World, The Longing Ribbon, the title and the painted maps, 73 passed. Not run again on it: the rest of `just boot` and ABL's suite.

### 2026-12-18, Hornero: Merged and verified

Merged into main and pushed: the-advocate 14eb605b, ports 61d4d20e, docs 06664a2. Cardón's and Aguará's branches changed the same lines and were joined by Hornero, with a test of the two together. Run whole on the joined tree: just lint, every game's build with its tracks, the ports' just boot (298 passed), ABL's suite (660 passed) and just test-game. Delivered on 2026-12-18.
