---
name: "Ib: the timer keeps colours on maps where it cannot run"
description: "The converter reserves the timer's colours on every map of Ib, because it cannot tell where the timer can be running; following the game by hand may leave most maps out, with what the .toml already has for it"
type: research
status: testing
status-changed: 2026-12-24T10:56:04-03:00
created: 2026-12-23T15:01:50-03:00
author: taro
assignee: taro
game: ib
agents: [Chajá]
links:
  found-in: [ib-a-character-is-drawn-in-five-colours-to-make-room-for-the-timer]
---

taro's, 2026-12-23:

> We still can't correctly calculate where the timers can really run — we both under- and over-estimate in our static
> analysis, and I'm guessing there's no way to complete analyze it statically. It would need simulations, and it's
> 100% not worth it. But if you can refine that number "by hand", we could use our existing .toml features to manualy
> leave more maps out, which would further improve how some maps look.
>
> This is basically two tasks in one, so let's instead create a new one for the manual analysis of Ib, to see whether
> we can reduce the amount of maps that reserve colors _at all_

**What there is to do**: find each place where Ib starts, shows, hides and stops a timer, and follow by hand which
maps the player can be on while it is shown. What comes out goes in Ib's `advocate.toml`, with `timer_stays_in` or
what there is, and its why beside it. **A map left out where the timer does run loses its digits**, so each one left
out needs its reason, and the scenes with a timer are played afterwards.

**What to measure**: how many maps reserve the colours before and after, and what the characters on the maps let go
get back.

## Log

### 2026-12-23, hornero: Opened from taro's comment, and queued

It waits for Tijereta's credits: by day, one agent at a time. It goes before the timer's own colours, whose maps it makes fewer.

### 2026-12-23, Chajá: Ib never shows its timer: from 146 maps to none, in the converter

**Every timer Ib starts, it starts hidden.** There are ten: the common event that takes a petal, 4, and nine copies of
it in the traps of maps 123, 131 and 136. All are `TimerOperation [1, 0, 3, 0, 0]`: three seconds in which a second hit
does not count, with the fourth parameter —whether it shows— at zero. Nothing else starts one, no page has a condition
on it but those same branches, and the game declares no counter. RM2k draws nothing for it, and neither did the ROM,
which has always obeyed the parameter (`op_timer`).

So there was no list of maps to write by hand. What was wrong is `timer_reach`, the walk that hands out the digits: it
took any start as one that shows. It now reads the parameter, and a hidden start hides, as in RM2k. `[graphics]
timer_never_runs_in` and `timer_stays_in` were not needed, and no map of Ib is left out on somebody's word.

**Measured**, on Ib's debug cartridge, with the-advocate `18f58258` before and `chaja-timer` after, the ports at
`711a1546`:

| | before | after |
|---|---|---|
| maps that reserve the digits | 146 of 146 | 0 |
| characters brought down to five or six colours | 43 | 0 |
| maps where the timer was lent a palette | 13 | 0 |
| maps that asked for battle animations and had none | 9 | 0 |

The nine are 20, 27, 44, 47, 62, 63, 68, 110 and 134: the box that draws them wants a palette of its own.

![Six places of the first maps, before and after](images/ib-the-timer-keeps-colours-on-maps-it-cannot-run-on/before-and-after.png)

The whole screens are in `/shared/captures/2026-12-23-ib-without-the-timer-s-colours/`.

**One thing came with it.** With the box in, map 44 left out its event 8, a character a route dresses: the converter
counted against it the palette of *its own second pose*. `worn_when_dressed`, in Wally's `map.rs`, now takes every
graphic only that event wears as its own cost, and it is drawn. On map 134 the events 43 and 47, left out before, are
now drawn; the log warns that up to ten events could wait for six slots, counted by where they start, but their pages
do not show together: the ten are never on screen at once.

**Palettes, for the rose and Mary, who come next**: no palette of any map of Ib is held by the timer any more. The
rose —common event 5— fits on 66 maps where it did on 58, Garry's —6— on 56 where it did on 46, and common event 24's
pictures, which fitted on none, on 13. Sprite palettes nobody takes now, counting the characters, the pictures and the
box; where none is free, in brackets, the most entries left free in one of those in use, if any. The rain's three
greys are already counted, on every map:

| free | maps | which |
|---|---|---|
| 6 | 13 | 10, 28, 43, 56, 70, 76, 91, 96, 99, 108, 111, 137, 151 |
| 5 | 18 | 6, 9, 18, 24, 25, 77, 80, 82, 83, 84, 87, 89, 97, 101, 120, 126, 129, 141 |
| 4 | 14 | 1, 16, 19, 26, 41, 48, 51, 71, 86, 109, 112, 132, 150, 152 |
| 3 | 13 | 13, 15, 32, 64, 69, 79, 81, 90, 95, 115, 128, 139, 149 |
| 2 | 15 | 12, 29, 50, 55, 61, 72, 78, 85, 98, 100, 104, 122, 124, 135, 143 |
| 1 | 5 | 22, 23, 34, 40, 54 |
| 0 | 68 | 2 (6), 4 (7), 5 (8), 7, 8, 11 (4), 14 (12), 17 (3), 20 (4), 21 (11), 27 (2), 30 (3), 31, 33, 35, 36 (8), 37, 38 (12), 39 (8), 42 (1), 44, 45, 46 (1), 47, 49 (8), 52 (12), 53 (2), 57 (12), 58 (2), 59 (4), 60 (1), 62, 63 (1), 65 (8), 66 (8), 67 (2), 68 (2), 73, 74 (2), 75 (12), 88 (12), 92, 93 (1), 94, 102, 103, 105 (2), 106 (2), 107, 110 (3), 117, 119, 121, 123 (1), 127 (3), 130 (2), 131, 133 (3), 134 (1), 136 (12), 138, 140 (12), 142 (2), 144, 145 (1), 146, 147, 148 |

### 2026-12-23, Chajá: The other games, and what was run

A hidden start asks for no digits in any game, so two more change. **Zounds**, from 152 maps to one, 187, the only one
whose timer shows: the walk went out of map 30, whose timer is hidden. Its common event 47 starts one shown while the
hero runs, but its switch, 156, is only ever turned off. Three characters have their fifteenth colour back, and map 49
its battle animations. **The Longing Ribbon**, from 81 to 74: 17, 30, 31, 38, 63, 103 and 107 only had hidden ones.
One corner is left there, by reading and not seen: its menu, common event 17, starts the timer again when it closes,
and shown if switch 246 is on, which map 95 turns on and nothing turns off. Closing the menu on 103 during its hidden
fifteen seconds, after 95, would show digits in the original, and the ROM draws none.

Book of Three, Desert Nightmare, Dooms 2, El Dorado, Frozen World, LISA and Vampires Dawn are the same byte for byte
(`advocate compare`) with both tasks' changes.

**Ib, played whole by its tests**: 208 pass and two goldens changed, looked at and committed: the green portrait of
`ib-frame-of-four`, and a vase and a sign in `ib-lights-second`. The vase has its shades back; the sign, a tile, borrows
another brown.

### 2026-12-24, Chajá: coded

The runs are in the log of [`ib-a-character-is-drawn-in-five-colours-to-make-room-for-the-timer`](ib-a-character-is-drawn-in-five-colours-to-make-room-for-the-timer.md): the two were run together. To install when merging: `advocate`.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 78fb867a, the ports 1911f9c2.
