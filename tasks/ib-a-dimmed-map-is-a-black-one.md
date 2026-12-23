---
name: "Ib: a dimmed map is a black one"
description: "Ib darkens the map with a black picture, translucent or fading in: the question of going back to the title and a scene of map 74; the console shows the black and not the map under it"
type: bug
status: queued
status-changed: 2026-12-23T15:13:46-03:00
created: 2026-12-23T00:24:37-03:00
author: huron
game: ib
assignee: huron
agents: [Hurón]
links:
  found-in: [ib-what-the-build-leaves-out]
  relates: [ib-the-candle-s-circle-in-the-dark-room-is-black, select-is-shift-or-phasing-in-a-debug-build]
---

`black`, a full-screen picture, over the map:

* **"Return to title?"**, common events 11, 15 and 26, at transparency 20: the original shows the map very
  dark behind the question, the console shows black. They run with switches 4, 8 and 518.
* **Map 74**, event 6 page 5: common event 20 brings the black in over 2.2 s; here the map goes at once.
* Map 121's `black_02`, which was listed here without looking, is a task of its own: with its hole it is the only
  light of a dark room, [the candle's circle](ib-the-candle-s-circle-in-the-dark-room-is-black.md).

The map can already be seen under a translucent picture of the whole screen —the veils, in the book's
"What a veil does not model"—, and why these are not taken as one was not looked at: the first and the second are
a common event's.

![The question, the console and the original](images/ib-a-dimmed-map-is-a-black-one/return-to-title.png)

The-advocate `94e742b0`, ports `55fbfaae`. Nothing is lost but the look.

## Log

### 2026-12-23, Hurón: Found going through what Ib's build leaves out

### 2026-12-23, hornero: Promoted, and queued right after Select

taro's priority, 2026-12-23. With Select as Shift, "Return to title?" can be opened again, so its black screen is what the
player would see. It is towards RM2k, which shows the map very dark behind the question. The first
thing to look at is why a common event's translucent full screen is not taken as a veil; map 74's fade is the second case.
