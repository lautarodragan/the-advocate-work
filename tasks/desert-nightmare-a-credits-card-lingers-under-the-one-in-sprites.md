---
name: "Desert Nightmare: a credits card lingers when the next one goes in sprites"
description: "Map 185 shows its cards one after another under number 2; the third is a small picture, and the second, a big one, is not taken down by it: its tail creeps on for some seconds"
type: bug
game: desert-nightmare
status: testing
status-changed: 2026-12-24T10:56:04-03:00
created: 2026-12-23T15:44:58-03:00
author: tijereta
agents: [Tijereta, Mulita]
assignee: taro
links:
  found-in: [the-longing-ribbon-the-end-has-no-credits]
---

Found by Tijereta on 2026-12-23, playing map 185 with the-advocate
`tijereta-credits` (`36bcda1a`), where the credits' cards scroll for the
first time: until then the converter left five of the six out.

![Map 185 every three seconds, read in rows](images/desert-nightmare-a-credits-card-lingers-under-the-one-in-sprites/credits.png)

**What is seen.** `Credits1`, `2`, `4`, `5` and `6` go up the screen as big
pictures, and `End` comes after them. `Credits3` draws little, so it goes
in sprites, as a small picture. The game shows each card with a
`ShowPicture` of number 2 while the one before is still moving, which in
RPG Maker 2000 replaces it. Here the third card does not take the second
down: the big pictures' layer stays up, and the last lines of `Credits2`
stay near the top for about three seconds, creeping —its scroll goes on
some five lines every hundred frames instead of thirty-seven—, until they
leave.

**Why, as far as looked**: a `ShowPicture` that goes in sprites, under a
number a big picture has, does not erase the big one; and the big one's
move loses its pace meanwhile. Neither was looked into further. Whether it
happens between two big ones is answered by the same capture: it does not,
the next big card takes the layer.

**To reproduce**: teleport to map 185 and wait; from frame 2160 or so.

## Log

### 2026-12-23, Tijereta: Found, and left as a draft

Seen once, on snes9x. The cause is a guess from the RAM —`BIG_Y` read every
180 frames—, not from the code.

### 2026-12-23, hornero: Promoted by Hornero

Seen on the console, and RM2k replaces the picture: nothing to choose.

### 2026-12-23, Mulita: the cause, and the third card is seen

**The cause, measured and not guessed.** Three things, one behind the other:

* A small picture and a big one were two places that knew nothing of each other: `ShowPicture` of a small one left the big one of its number up, and a big one covers the small ones of its number or lower, so the third card was not drawn at all.
* **The big one's move lost no pace: the third card's `MovePicture` moved it.** A move is compiled for the small picture of its number and for the big one, since which is up is only known when it runs. On the ROM before, `BIG_Y` was at 392 of 448 when the third card came —1050 of its 1200 frames—, and from there it did the 56 lines left in another 1200 frames: 4.7 every hundred, the five that were seen.
* And with the second card taken down, the third was not seen either: a small picture's move past 510 frames was left out, and its is 1200, so it stayed below the screen, where it is shown.

**Done**, `mulita-cards` in the-advocate:

* `aa0461d6`: a `ShowPicture` takes down what its number showed, big or small, up or under the one up, asked when it runs; and one the converter leaves out takes down the big one of its number. A small one stays under one left out: that is on purpose since 2026-12-19, being often another drawing of the same.
* `e4a64c95`: a small picture's move of up to 2040 frames is done, stepping every third frame, fourth… up to every eighth.

**What is seen**: the third card goes up over its photograph, as in the original. The photograph is picture 1, a big one, which comes back when the second card goes. The other cards, big ones over a big one, still go over black: that is [`two-big-pictures-up-at-once-show-only-the-higher-one`](two-big-pictures-up-at-once-show-only-the-higher-one.md).

![The original, before and after](images/desert-nightmare-a-credits-card-lingers-under-the-one-in-sprites/original-before-after.png)

Captures: `/shared/captures/2026-12-23-credits-third-card/`. The two cases of the test game, `number-changes-hands` and `number-of-one-left-out` —one since the merge below—, seen red on both cores with main's tools.

### 2026-12-24, Mulita: coded, joined with Hurón's darkness

`mulita-cards` of the-advocate carries `hornero-night2` (`ed9ca092`). What was looked at by hand at both ends: a small picture under the number of a black over the screen takes it down through `big_erase`, when it runs, so the erase the compiler wrote for that is gone (`f2387b24`); a hole takes the number of a black; and the picture that comes back after a battle goes through `big_palette`, which darkens it.

The meadow had no room for the cases of both branches: mine went from six to three, `number-changes-hands`, `big-picture-through-a-battle` and `box-over-a-big-picture`, with their commands on the maps they go to. The rest is [`the-test-game-s-meadow-has-no-room-for-more-cases`](the-test-game-s-meadow-has-no-room-for-more-cases.md).

**Run on the merged tools**: the ports' boot, 646; A Blurred Line's suite, 659 passed and 2 skipped; the whole test game, 2,715 passed and 4 red, the two of the meadow's room and two of a digit I had added to the shuttle; both mended in the test game alone, and the tests of the maps touched again, 906 passed. Not the whole suite again.

**To install when merging**: `advocate`.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 78fb867a, the ports 1911f9c2.
