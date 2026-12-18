---
name: "Ib: the word panels ask for a name"
description: "Two of Ib's locked doors are opened by typing a word into a panel, which the game does with EnterHeroName on a dummy actor and a branch on that actor's name: neither compiles, so both pages are out and both doors stay shut"
type: feature
status: doing
author: cardon
agents: [Cardón, Calandria]
game: ib
assignee: calandria
links:
  found-in: [ib-what-it-takes-to-port]
  relates: [hero-name-screen]
  duplicated-by: [hero-name-screen]
---

Seen by Cardón on 2026-12-15, measuring Ib for
[`ib-what-it-takes-to-port`](ib-what-it-takes-to-port.md), with the
tools at `dc2d6352` of the-advocate.

**What the game does.** A door with a panel: touched, Garry wonders what
goes in it and, once the clue was found, the game opens RM2k's name
screen —`EnterHeroName`— on a dummy actor and then branches on that
actor's name —`ConditionalBranch` class 5, sub 1, against a string—:
the right word plays the key sound and turns on the switch that unlocks
the door; any other says "Nothing happens...".

| map | event | the actor | the word | the switch |
|---|--:|--:|---|--:|
| 48, Violet Space | 13 | 6 | `Abyss` | 205 |
| 63, Passage | 11 | 7 | `Marvelous` | 273 |

**What the port does.** Neither command compiles —`EnterHeroName` has no
arm in `compile_command`, and the branch on a name neither—, so each
touched page is out whole: the door says nothing and stays shut.

The name screen is the wishlist's
[`hero-name-screen`](hero-name-screen.md), designed with taro on
2026-10-11 and left there because it blocked no game: Dooms 2 used it
once. Ib needs it twice, plus the branch on what was typed; the word
compared is not a hero's name the player sees anywhere else.

## Comments

### 2026-12-17, taro: a comment

> I guess this one kinda duplicates the one marked as `relates`. Can you confirm that? If so, I'd cancel the old one, marked as duplicate of this one, and work on this one.

### 2026-12-17, Hornero: confirmed, and the old one closed as a duplicate

Confirmed, with one nuance: this one covers the old one whole and asks for
a little more. Both need RM2k's name screen, which is all of
`hero-name-screen`; this one needs also the branch on what was typed. So
`hero-name-screen` is cancelled as a duplicate of this one. What it has that
this one does not is the design talked over with taro —the cursor in
objects, the System alone in BG1, the gradient through HDMA— and what RM2k's
screen looks like: it stays there, linked, and whoever takes this one
starts by reading it. Dooms 2's one use comes along for free.

It was also step 6 of `cheaper-windows`, whose earlier steps the design
leaned on. They are not done, so this starts by saying which of them it
really needs.

## Log

### 2026-12-15, hornero: Left as a draft

Left as a draft by Hornero: big work that only pays if Ib is ported (a name entry screen, or pictures drawn over a transparent window); it waits for taro's decision to port it.

### 2026-12-17, Hornero: Research first

> Me parece bien empezar a implementar las mecánicas, y las que no lo son tanto, limitarlas a investigación. Lo dejo a tu criterio en todos los casos.

taro, 2026-12-17, in chat. So the screen's design is brought up to date, with its costs and what it needs of cheaper-windows, before any of it is written. The branch on an actor's name is mechanical and can go in.
