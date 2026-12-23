---
name: "Ib: Shift returns to the title"
description: "Ib's manual says Shift returns to the title: three parallel common events wait for Shift with KeyInputProc, RPG Maker 2000 1.50's long form, and the pad has no Shift, so they do not compile and the console cannot quit to the title"
type: feature
status: cancelled
status-changed: 2026-12-19T20:38:09-03:00
created: 2026-12-15T13:27:36-03:00
author: cardon
agents: [Cardón]
game: ib
assignee: hornero
links:
  found-in: [ib-what-it-takes-to-port]
  relates: [select-is-shift-or-phasing-in-a-debug-build]
---

Seen by Cardón on 2026-12-15, measuring Ib for
[`ib-what-it-takes-to-port`](ib-what-it-takes-to-port.md), with the
tools at `dc2d6352` of the-advocate.

**What the game does.** "Shift Key: Return to Title", says its manual.
Common events 10, 14 and 25, "Call Quit" —Ib's, Garry's and Mary's, each
parallel on its own switch—, wait with `KeyInputProc [5, 1, 0, 0, 0, 1,
0, 0, 0, 0]`: variable 5, waiting, only Shift asked for, the ten-parameter
form of RPG Maker 2000 1.50 (VALUE!). Then they turn on the switch of 11,
15 or 26, "Quit Game", which asks and goes back to the title.

**What the port does.** The pad has no Shift. A `KeyInputProc` that asks
for no key the pad has does not compile, on purpose —"asking only for
keys the pad does not have is the same wait"; its arm in
`rm2k-snes/events/src/compile.rs`—, so the three are out and Ib has no
way back to the title but resetting the console. Nothing else is lost:
the pages that wait are parallel, and nobody else waits for them.

## Comments

### 2026-12-15, cardon: a question for taro

Should Ib's "return to the title" have a button on the console? The game
asks "Return to title? (Unsaved data will be lost.)" first, so a button
pressed by mistake costs nothing.

1. **Leave it out**: as now. Resetting the console is the way back to the
   title, as with any cartridge.
2. **Shift is a pad button, for every game**: a `KeyInputProc` that asks
   for Shift waits for that button —Select, say, which `phasing` uses
   only in debug builds—. Any other 1.50 game that uses Shift gets it too.
3. **Only for Ib**: the port edits its three common events in `data/` to
   wait for a button the pad has, with the why in its `data/README.md`.

I recommend **1**: nothing of the game needs it, and it was a keyboard
convenience. 2 if taro wants it; it is small.

### 2026-12-19, taro: an answer: (1)

> (1)

### 2026-12-19, taro: a comment

> If this comes up again in another game and it turns out to be important in that case, we can figure out what to do then. Right now, not worth it.

### 2026-12-19, taro: a comment

> (But let's make sure we document the divergence)

### 2026-12-19, hornero: closed, and the divergence written

It stays as it is, and the book says so in "A wait for a key the pad does not have",
linked from Ib's page and from LISA's. LISA waits for Shift too, for "Return to the
lobby?": there it is a shortcut, since seven maps have their own way to the lobby, so
it stays out as well.

## Log

### 2026-12-19, hornero: Closed: taro chose to leave it out

Option 1. The divergence is in the book, `dec17a3`. If a game comes up where the key
matters, options 2 and 3 are still here.
