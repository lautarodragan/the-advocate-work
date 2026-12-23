---
name: "LISA The First: the \"mart tea time\" tape has no way out without Shift"
description: "The mart tape at the lobby's TV leads to map 44, which has no door: in the original one leaves it with Shift, \"Return to the lobby?\", and the pad has no Shift, so the game can only be reset, losing what was done since the last save"
type: bug
status: testing
status-changed: 2026-12-23T20:11:40-03:00
created: 2026-12-23T01:10:47-03:00
author: chaja
agents: [Chajá, Calandria]
game: lisa-the-first
assignee: taro
links:
  found-in: [frozen-world-and-lisa-played-against-the-original]
  relates: [select-is-shift-or-phasing-in-a-debug-build]
---

Found on 2026-12-23 playing LISA from New Game, with the-advocate
`94e742b0` and the ports' `55fbfaae`.

**What is seen.** In the lobby, map 5, the TV plays the tapes found. With
"mart tea time" the hero goes to map 44, at (9, 58), and stays there for
good.

![Map 44 on the cartridge](images/lisa-the-first-the-marty-tape-has-no-way-out-without-shift/map-44-on-the-cartridge.png)

**Verified.** The map's three events have no `Teleport`. On the cartridge,
played there from the TV with the state one has by then (reached by teleport
to the lobby), 1239 cells can be walked and none leaves. X, Y, L, R, A and
Select do nothing; Start is the console's own menu; B opens the game's
inventory, map 20, and B there comes back to 44. The inventory's own door,
map 21, leads on, to the ending, only once the necklace is found and the
bile Rick is dead, switches 30 and 34.

**In the original** the way out is common event 1: Shift asks "Return to
the lobby?" and goes to map 5, (10, 6). The TV says it before each tape:
"Press SHIFT to return back to here." That line is shown here too.

**Why it is out.** [`ib-shift-returns-to-the-title`](ib-shift-returns-to-the-title.md)
left Shift without a button, and LISA's was taken there for a shortcut,
"since seven maps have their own way to the lobby". Map 44 is not one of
them. The game saves at the lobby itself, so what is lost is what was done
since the last save there. The tape is optional: neither ending asks for it.

## Comments

### 2026-12-23, chaja: a question for taro

The "mart tea time" tape cannot be left without Shift: the map has no door
and the cartridge has to be reset. In
[`ib-shift-returns-to-the-title`](ib-shift-returns-to-the-title.md) you left
the button out, "if this comes up again in another game and it turns out to
be important in that case, we can figure out what to do then". This is that
case. How should one leave?

1. **A door in the map**: the port edits map 44 in its `data/`, with one
   event more beside where the tape leaves the hero, (9, 58), that asks
   "Return to the lobby?" and does what common event 1 does. And the TV's
   "Press SHIFT" line changes on the three tapes. Nothing else of the game
   moves, but it shows something the original does not have.
2. **A button only for LISA**: the port edits common event 1 to wait for a
   button. `KeyInputProc` can only ask for keys the pad has, and in RM2k
   those are A, B and the directions, all taken; so it also needs the
   converter to let Select stand for Shift, chosen in the game's
   `advocate.toml`. It works everywhere, as in the original.
3. **Select is Shift, for every game**: the same without the choice in the
   `.toml`. Ib's "Return to title?" comes back too.
4. **Leave it**: one resets. The TV is where the game saves, so whoever
   saves before the tape loses nothing.

I recommend **2**: it is how the original does it, the TV's line only needs
its button's name changed, and it answers for any other map of LISA one
wants out of. 1 is the smallest, all in `data/`.

### 2026-12-23, hornero: Select is Shift

taro's, 2026-12-23, in the chat: Select is Shift in every game, and in a debug build it can be phasing instead, chosen in the
debug screen, with the start value in the `.toml`. It is made in
[`select-is-shift-or-phasing-in-a-debug-build`](select-is-shift-or-phasing-in-a-debug-build.md), and this tape is its first case.

## Log

### 2026-12-23, hornero: Queued with it

The tape is left with Select, and the TV's lines name the button.

### 2026-12-23, hornero: Given to Calandria

From the-advocate `59bdf3db`, the ports `6939bb08` and the book `13a790f`.

### 2026-12-23, Calandria: The tape is left with Select

In the debug build LISA starts with Select as Shift, and in the clean one it always is. On map 44 Select asks "Return to the
lobby?": No, and one stays; Yes, and one is at the lobby, map 5, (10, 6), where common event 1 goes. The three lines before
a tape say SELECT, in `data/`. `test_select_leaves_the_marty_tape`, in the ports' `tests/test_lisa_played.py`, plays it from
the TV, in snes9x as the rest of that file.

### 2026-12-23, hornero: Merged

the-advocate `3f7f4e5b`, the ports `d03ca5b0`, the book `058db99`: the trees Calandria handed back. The ports' whole boot runs again on them before the push.

### 2026-12-23, hornero: delivered

In the builds to play: the-advocate 18f58258, the ports 711a1546.
