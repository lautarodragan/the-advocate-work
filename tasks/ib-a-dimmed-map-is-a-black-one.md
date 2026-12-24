---
name: "Ib: a dimmed map is a black one"
description: "Ib darkens the map with a black picture, translucent or fading in: the question of going back to the title and a scene of map 74; the console shows the black and not the map under it"
type: bug
status: testing
status-changed: 2026-12-24T10:56:04-03:00
created: 2026-12-23T00:24:37-03:00
author: huron
game: ib
assignee: taro
agents: [Hurón]
links:
  found-in: [ib-what-the-build-leaves-out]
  relates: [ib-the-candle-s-circle-in-the-dark-room-is-black, select-is-shift-or-phasing-in-a-debug-build]
  found: [ib-the-floor-is-black-behind-return-to-title-where-it-is-the-panorama]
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

### 2026-12-23, Hurón: why it was not a veil, and the map darkened by its palettes

**Why the converter did not take them as veils.** A veil is a layer Wally draws into one map, from the shows of that
map's own pages, for a transparency from 25 to 75, and it comes out at half. The question is a common event's, over any
map, at 20; map 74's is a common event's too, and goes through 0. So they were big pictures: BG1, with the map off.

**No picture is needed.** Black at transparency `t` is what is under it at `t` per cent, so the console draws nothing
and scales the palettes, through the tint's tables: `runtime/screen_dim.s`. What each way costs:

| Way | What it gives | Which maps cannot |
|---|---|---|
| The palettes, as the tint | exact at any percentage, the message whole; some 750 bytes of FAR3, 100 of bank 1 and 24 of bank 0, only in a game that has one | none |
| The screen's brightness | sixteen steps, and the message goes dark with the map | none |
| The colour math | half or black, not a fifth | those that have it taken: a veil, a hole, a translucent picture |
| A veil | half, with the map flattened | those whose panorama is seen |

![Before, now and the original](images/ib-a-dimmed-map-is-a-black-one/question-now.png)

No map of Ib is left out: common events 11, 15 and 26 over any of them, and maps 48, 74 and 121's opaque `black`.

**Every black over the screen, in every game.** Four cartridges change, Ib, Desert Nightmare, The Longing Ribbon and The
Way; the other nine are the same byte for byte (`advocate compare`). In Desert Nightmare 54 maps fade in and out
through one, and were black for the whole fade; on 160 and 167 the scene itself played on black. Looked at in 18 scenes
of it, before and after at the same ticks: the timing is the same.

**The bar on the answer.** The gallery's floor at 20 % is 41 and the bar was 43. RM2k takes turns between the System's
two drawings, 43 and 72, and the console draws the first. In the port's data both are the second. `advocate.toml` is not
touched.

The captures are in `/shared/captures/2026-12-23-ib-dimmed-map/`; the original's are EasyRPG Player's, not RPG_RT's.

### 2026-12-23, Hurón: what was run, and what no test sees

Branches `huron-dimmed-map` in the-advocate, the ports and the book.

* **The test game**: whole, 2707 passed, before the last edit of `dim_erase`, which only asks again for what it pulled
  off the stack; with it, the tests of the darkness, of the big pictures and of the branches. The new ones,
  `test_screen_dim.py`, are 12, on both cores, and were red with the tools before. One new golden.
* **The ports' boot**: whole, 645 of 648. The three reds were goldens of Ib whose bar is the lighter now, looked at,
  changed in their own commit and run again. After the last edit, 153 of the
  four games that change, green. `test_ib_return_to_title.py` asks for the map at 20 % behind the question.
* **ABL's suite was not run**: its cartridge is the same byte for byte, and so are eight more ports'.
* `just test`, `rust-test`, `lint-rust` and Goombario.

![The three goldens of Ib: before, after and the difference](images/ib-a-dimmed-map-is-a-black-one/goldens.png)

**What no test sees**: map 74's own scene, looked at by hand; a darkness over a battle animation, over the pieces of
Ib's menu, or over the sandstorm; a third one at once; coming back from a battle or a menu with one up; and the real
console. The screen flash under it is held up to one level of 31.

To install when merging: `just install advocate`.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 78fb867a, the ports 1911f9c2.
