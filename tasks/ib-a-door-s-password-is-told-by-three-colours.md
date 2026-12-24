---
name: "Ib: a door's password is told by three colours, and one is drawn"
description: "Map 21's locked door asks X x X + X, each X of the colour of the painting that holds its number; the console's message has one colour of its own, so two of the three are white and the order has to be guessed"
type: bug
status: testing
status-changed: 2026-12-24T16:25:24-03:00
created: 2026-12-23T00:24:37-03:00
author: huron
assignee: taro
game: ib
agents: [Hurón]
links:
  found-in: [ib-what-the-build-leaves-out]
  relates: [message-colours-and-speed]
  found: [a-second-colour-in-a-box-is-white-in-vampires-dawn-and-zounds]
---

Map 21's yellow door, event 20: `"\c[18]X\c[0] x \c[11]X\c[0] + \c[1]X\c[0] = ?"` and three digits. The colours say
which number goes where; two of the three give 166, what opens it, or 81. A message box on the console has
one ink of its own, and any other takes the nearest of the window's colours, here white.

![The console and the original](images/ib-a-door-s-password-is-told-by-three-colours/door.png)

Until 2026-12-23 the three were white —an `InputNumber`'s message drew no colour at all—; since
the-advocate's `huron-ib-left-out` the first one is green, which leaves two ways to try. A wrong answer costs
nothing, so it stops nobody.

Map 139's sentence, event 5, has two: `XXX Crows and Five XXX`, the first word in one colour and the last in
another, and only one of them is seen. No other box of Ib asks for more than one.

## Comments

### 2026-12-23, Hurón: a question for taro

1. **The colour's name in the door's text**, in Ib's `data/`: `"X (green) x X (red) + X (blue) = ?"`, or as you
   word it. Nothing in the tools; the puzzle asks the same.
2. **Several inks in a box**: the converter gives a box as many inks as it asks for, taking them from the
   window frame's shades. Every game gets it, and the frame of those boxes loses shades. Not measured.
3. **Leave it**: the first X is green and there are two orders to try.

I recommend 1, and the same on map 139: they are two boxes in the whole game.

### 2026-12-23, hornero: decided without taro

taro, 2026-12-23, in the chat, about this one and another of Ib's:

> no quiero leer detalles porque no quiero spoilearme el juego, así que, si pueden hacer algo sin mi input, genial.
> Si no, no hay drama. Quedarán para cuando lo juegue completamente.

So Hornero decides: **2, if its measure is good** —the box looks as the original's, for every game—: what the window's
frame loses on these two boxes is looked at beside the original, and if it is not seen, it goes in. If it is seen, or it costs
more than that, **1**, the colours' names in the text.

## Log

### 2026-12-23, Hurón: Found going through what Ib's build leaves out

### 2026-12-23, hornero: Queued

Decided by Hornero, with taro's leave not to be asked. It touches the text layer and not the sprites, so it goes beside the others of Ib.

### 2026-12-24, Hurón: three inks, and what each System loses

**The measure is good, so it is several inks.** `[text] inks`, one if the project says nothing; Ib has 3, which is the
most any of its boxes types. Each one takes one of the window's own colours in every box of the game. How many of the
empty window's 20,480 pixels are not the System's, with one ink, as today, and with three, and by how much at most, of
255; without what a project puts in place of its background:

| Game | With one | With three | At most |
|---|---|---|---|
| Ib | 0 | 64, at the frame's corners | 41 |
| Zounds | 276 | 276 | 25 |
| Desert Nightmare | 4 | 8 | 9 |
| Vampires Dawn | 0 | 476 | 24 |
| The Longing Ribbon | 217 | 620 | 17 |
| The Way | 0 | 6,263 | 8, one step of 31 |

The bar and the text's own gradient were not in this measure. Beside the original both boxes have its colours, and the
window's frame is not told apart. Through composite NTSC
a letter alone is thin for its colour: the green is plain, and the red and the violet are told apart but faint; the
words of the other box are plain.

A key and not automatic, because the shade is taken from every box of a game. No other game changes.

The captures are in `/shared/captures/2026-12-24-ib-question-and-three-colours/`.

### 2026-12-24, Hurón: what was run, and what no test sees

Branch `huron-several-inks` in the-advocate, the ports and the book, over `huron-bare-panorama`, which it contains. The
runs are in that one's task. New: the cartridge `three-inks` of the test game, a unit test of the window with three, and
the goldens of Ib's two boxes, 4 and 7 pixels of the frame's corners and the arrow.

**What no test sees**: the door's own box, looked at by hand; three inks in a box beside a band of pictures or in a
`ShowWindow`; more colours than inks; and the real console.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 2ee542dd, the ports 29488b18.
