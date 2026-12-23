---
name: "Dooms 2: the computer flashes a bird when it is used"
description: "The computer that saves turns towards the hero for one frame, and its other poses are a bird and a corpse in red; the original does the same, for the same frame"
type: question
status: cancelled
status-changed: 2026-12-20T03:30:21-03:00
created: 2026-12-20T03:28:31-03:00
author: taro
agents: [Hornero]
game: dooms2
assignee: hornero
---

taro, 2026-12-20, playing the port, with captures:

> La PC "gira" hacia vos al interactuar con ella.

Map 1, event 3, at (10, 5), and map 17, event 2, at (10, 6). Map 52 has a third, event 3
at (11, 6).

**What it is.** The computer is the fourth character of `don_collection_14`, a CharSet
whose author drew it over one pose of a bird's: down, in the middle. Right is a corpse in
red, up and left are the bird. Its page does not fix the direction, so the action key
turns it towards the hero, and the page's first command is a route that turns it down
again: the author saw it, and that is what hides it.

**The original does it too.** Filmed at 120 frames a second under Wine, RPG Maker 2000's
2015 runtime with the game's own files: in the three takes the computer is the bird for
one frame, and then the box opens. The port, frame by frame in snes9x: one frame as well.
Left, the original; right, taro's capture.

![The original's frame and the port's](images/dooms-2-the-computer-flashes-a-bird-when-used/both.png)

So it is the game's, and nothing in the engine is to be fixed.

## Comments

### 2026-12-20, hornero: a question for taro

The original shows the bird for a frame too. Does the port keep it?

1. **As the original**: nothing is touched.
2. **The port hides it**: the three pages fix the direction in the port's `data/`, and the
   computer never turns. Its why, in that `data/README.md`.

I recommend **1**, since it is what the game does. 2 is small, and it is what its author
was after with that route.

### 2026-12-20, hornero: taro said to leave it, in chat

2026-12-20, option 1:

> Tiene más sentido que sea un bug del original que el nuestro.
>
> Dejémoslo como está. Not worth it.

## Log

### 2026-12-20, hornero: Opened: it is the original's

Captures and takes in `/shared/captures/2026-12-20-dooms-2-the-computer/`.

### 2026-12-20, hornero: Closed: as the original

Nothing was touched, in the tools or in the port.
