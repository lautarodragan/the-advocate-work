---
name: "A bush on a map with more than four character palettes"
description: "The hero's feet in a bush stay opaque on a map whose characters take sprite palettes 4 to 7: the color math would blend them too"
type: bug
status: testing
status-changed: 2026-12-25T11:00:52-03:00
created: 2026-11-01T19:19:27-03:00
assignee: taro
author: aguara
agents: [Aguará, cardon, Hurón]
links:
  found-in: [terrains-encounter-rates-and-bushes]
  relates: [an-event-in-a-bush-is-drawn-whole]
---

Found by Aguará on 2026-11-01, doing
[`terrains-encounter-rates-and-bushes`](terrains-encounter-rates-and-bushes.md),
with the-advocate `e1627246` and the ports `e0659e1`.

**What is seen**: on The Book of Three's map 56, *Tylwyth Teg*, the hero
walks into the water —terrain 11, "Water in Tylwyth", `bush_depth` 2— and
is drawn whole; in the original its lower half is half transparent. The
same on Vampires Dawn's maps 201, 236 and 240 with the Giftwasser (depth 1)
and on A Blurred Line's map 5, *Core Retrospective*, in the forest (depth
1). On The Book of Three's 84 and Vampires Dawn's 435 it is drawn.

**Why**: the console draws a bush with the color math, which blends every
object in sprite palettes 4 to 7, and on those maps the characters take
eight or seven palettes: blending would turn the ones in 4 to 7 half
transparent too while the hero stands in the bush, so `bush_oam` refuses.
See "What a bush does not model" in the book's divergences.

**What would do it**: limiting the math to the feet —a color window for
the columns and an HDMA channel for the lines—, which needs a channel free
while a message is up, or the leaders' palette in 4 to 7, which is where
the pictures and their color math are. Each has its own cost.

**How to see it**: the debug map to Book of Three's 56 and a step into the
water; or ABL's `tests/rpgmaker/test_bush.py`, which guards that the feet
stay whole there.

## Comments

### 2026-11-24, Cardón: a question for taro

Still so: ABL's `tests/rpgmaker/test_bush.py` guards that the feet stay
whole on those maps, and the book's divergence "What a bush does not
model" says why. It changes what is seen towards RM2k, but each way has a
cost to choose: a colour window plus an HDMA channel for the lines, which
must be free while a message is up; or the leaders' palette in 4 to 7,
where the pictures and their colour math live.

1. **Leave it as the written divergence**: five maps in three games,
   half-transparent feet, unless taro sees it while playing.
2. **A colour window plus an HDMA channel** for the lines, which must be
   free while a message is up. It touches no palette.
3. **The leaders' palette in 4 to 7**, where the pictures and their colour
   math live.

**Recommendation**: 1; if not, 2, which touches no palette.

### 2026-12-24, taro: a comment

> First of all, let's see if we can have the converter log this as a warning. we could keep it simple: "Map X has a bush tiles that can't make characters transparent due to palettes 4 to 7 being shared by more than one object" or something like that.
>
> Then, let's try (2), if it doesn't introduce more/different issues. If it's too costly or has too big a downside, then we stick with (1).

### 2026-12-24, taro: a comment

> Also: related to an-event-in-a-bush-is-drawn-whole, right?

### 2026-12-24, hornero: The warning first, then the window; and yes, they are related

In that order, and queued for tonight:

1. **The warning**, by map: it has bush tiles, and its characters take
   palettes 4 to 7, so nobody's feet go transparent there. Close to your
   words.
2. **The colour window with its HDMA channel**, as a trial: what it costs in
   the frame, and which channel is free with a message, a tint or a picture
   up. If the downside is big, the warning stays and the window does not.

And yes, it is related to
[`an-event-in-a-bush-is-drawn-whole`](an-event-in-a-bush-is-drawn-whole.md):
there it is the events, which are never transparent, on any map. What stopped
both is the same, that the blending goes by palette. With the window it goes by
place on the screen, so it might serve an event too, though the console has only
two windows: how many characters at once is part of what the trial looks
at. That one waits for its result.

## Log

### 2026-12-11, hornero: Its question's options, numbered

Hornero rewrote the options of Cardón's question of 2026-11-24 as a numbered list (README, "A task's comments"). The question gave them in prose, and the tasks page could not show them as options. What they say did not change.

### 2026-12-24, hornero: What it waits for: an agent free tonight

Its colour math is near Cardón's bare letters, which goes first.

### 2026-12-24, Hurón: the warning, and the window works

The-advocate's branch `huron-bush`; the ports' and the book's, the same name.

**The warning**, in a commit of its own that can be merged alone: a map with
a bush somebody can stand in, whose characters take more than four sprite
palettes, says so in the log and in `degradations.json`, `bush-not-drawn`.

**Option 2 works**, and not by the palette: inside the PPU's window 2 —the
rectangle of the feet, an HDMA on channel 7— the main screen has no objects,
the subscreen has the map with them, and the colour math halves the two. It
does not matter which palette the hero is in, so the maps that take all eight
have it too, and the rows are RM2k's, 10 and not 8. The Book of Three's map
56, Vampires Dawn's 201, 236 and 240 and A Blurred Line's 5 are done, and
also Vampires Dawn's world map, whose forests are a bush and which was not
in the list. The maps that fit in four palettes go on as they were.

![before, after and the original: The Book of Three's Tylwyth Teg](images/a-bush-on-a-map-with-more-than-four-character-palettes/book-of-three-map-56.png)

![Vampires Dawn's Giftwasser](images/a-bush-on-a-map-with-more-than-four-character-palettes/vampires-dawn-map-201.png)

![Vampires Dawn's world map](images/a-bush-on-a-map-with-more-than-four-character-palettes/vampires-dawn-world-map-forest.png)

#### What it costs

0.018 of a frame standing in the bush and 0.004 on the same map out of it,
with the ports' profiler on The Book of Three's 56; 18 bytes of low RAM, and
the code only in a cartridge with such a map. No object, palette nor VRAM.
Channel 7 and window 2 are the ones a message leaves free: with a box up the
feet stay as they were.

#### Where it breaks

* **It mixes by place, so it would mix whoever else is there.** The
  rectangle gives up the columns another's frame takes, and goes when one
  takes them all: right above someone, whose head covers the feet, the hero
  is opaque.
* **While somebody else has the colour math, whole**: a veil up —the world
  map's clouds, which the converter's warning now names—, shades, the map's
  own translucent events; and with a picture up or a battle animation, as
  before. The dimming of the screen and the tint do not touch it: they are
  in the palettes and in the brightness.
* The rain's drops that cross the feet are mixed with them.

#### An event's feet

[`an-event-in-a-bush-is-drawn-whole`](an-event-in-a-bush-is-drawn-whole.md)
could take the same road on any map: the table can carry one rectangle after
another down the screen. What it cannot is two on the same lines, one window
being one stretch a line: window 1 is the message's, free only while there is
none. It would also need each event's terrain, which is looked up only for
the hero.

The captures: `/shared/captures/2026-12-24-bush-palettes/`.

### 2026-12-24, Hurón: Vampires Dawn's frame

Which is near its limit: on the world map's forest and in 201's Giftwasser
the work of a tick is the same with the window as before it, 0.87 and 0.89
of a frame, and the frames lost are the same two of sixty on 201.

### 2026-12-25, Hurón: who else wants the window, the RAM and the two cores

**Who wins over the feet: everyone**, and they are opaque meanwhile. A shadow
and a hole in the black take the same window and channel: with a shadow there
is a picture up, which already meant no bush, and with a hole
`bush_window_hero` does not start. Zounds' windows and a picture's band do not
touch window 2 nor channel 7, but have the mask that says where the window
counts, so on their lines it counts nowhere; Zounds has no map with a bush.
A veil up and a translucent picture come first in `pic_blend`, and without
the colour math the window goes too, `BUSH_WIN_LIT`. A message in a frame of
its own, Ib's and the test game's theatre, keeps the feet as they are, like
any other: its mask gets the bush's bits too. Two of Ib's maps are among
those that have it now.

**The RAM is the low one, not the far**: the test game's `lint`, with
everything on, has no far byte left since the status and the order screens,
and did not link.

**The goldens are one per core for the known difference, checked**: only the
green differs, by one, in 20 pixels of the feet in the four captures, and
none outside. snes9x mixes in RGB565, filling green's sixth bit with a copy
of its highest; so two greens of 16 or more round an odd sum up, and the chip
and bsnes down. `half`, in the test, says it exactly for each core, pixel by
pixel.

### 2026-12-25, Hurón: coded: the whole suites on the merge

With main merged, the-advocate 9851ec3bb and the ports 363d3852: `just test`,
`just lint`, the tests of `rm2k-snes-convert` and `rm2k-snes-mapdata`; the
test game, 2884 passed; ABL's suite, 661; and the ports' boot, 658 passed and
one red, Vampires Dawn's Tradan under the tree, the ground's animation a tick
on. Main's arrival there loses one tick in its first 120 frames and this one
none, measured on both ROMs; the screen is the golden from before 66fea7ff,
which went back, and that test passes.

Free in Vampires Dawn: 36 bytes of far RAM, none of them taken by this, and
74 of low RAM, 18 taken.

Not covered by any test: the feet on a map whose panorama goes in BG3, which
no port with a bush has; a `ShowWindow`, a band, a hole or a shadow up with
the hero in such a bush, which is read in the code; and the console itself.
To install: `advocate`.

### 2026-12-25, hornero: Its question cost every map a box's frame, now and then

On the merge with Chajá's, `test_anchored` of the test game was red on bsnes about one run in two: the bush's question at the end of the vblank, a call on every map, made a box that opened there miss its line and wait a frame. Asked in place now, as the hole in the black is; 48 runs green.

### 2026-12-25, hornero: On main

the-advocate `a1f647ad`, ports `15ed96f3`, docs `4863ff5`, with tonight's other branches. On the merged tree: the test game 2906 passed, A Blurred Line 665, the ports' boot 669, `just lint`, `just test` and `just rust-test` green.

### 2026-12-25, hornero: delivered

In the builds to play: the-advocate 3baefc0e6, the ports 78c9753e.
