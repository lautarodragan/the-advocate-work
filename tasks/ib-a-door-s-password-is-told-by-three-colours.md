---
name: "Ib: a door's password is told by three colours, and one is drawn"
description: "Map 21's locked door asks X x X + X, each X of the colour of the painting that holds its number; the console's message has one colour of its own, so two of the three are white and the order has to be guessed"
type: bug
status: queued
status-changed: 2026-12-23T15:21:17-03:00
created: 2026-12-23T00:24:37-03:00
author: huron
assignee: huron
game: ib
agents: [Hurón]
links:
  found-in: [ib-what-the-build-leaves-out]
  relates: [message-colours-and-speed]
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
