---
name: "The Longing Ribbon: the credits after the end are black"
description: "The last scene scrolls a picture of 320x939 up the screen for 56 seconds; the console keeps the music and shows nothing, and the build does not list it"
type: bug
game: the-longing-ribbon
status: testing
status-changed: 2026-12-23T20:11:40-03:00
created: 2026-12-23T03:35:20-03:00
author: tijereta
agents: [Tijereta]
assignee: taro
links:
  found-in: [vampires-dawn-and-the-longing-ribbon-played-against-the-original]
  found: [desert-nightmare-a-credits-card-lingers-under-the-one-in-sprites]
---

Found by Tijereta on 2026-12-23, walking the game to its end at the-advocate
`66a1232e`.

![The picture the original scrolls, its first screen, and the cartridge at the same time](images/the-longing-ribbon-the-end-has-no-credits/credits.png)

After the escape the scene goes to map 40, and its event 6 ends with the
credits: `ShowPicture` 1, `CreditsFull` (320x939), centred at (160, 720)
—below the screen—, and a `MovePicture` to (160, -343) in 56 seconds. **The
screen stays black for all of it**, with the music, and then the game goes
back to its title. `Booyeah`, a full screen after them, shows for a moment.

**It is a silent loss**: neither `converter.log` nor `degradations.json`
names `CreditsFull` on map 40.

**Why**, by reading the code: it is a big picture, so it goes in a layer drawn
where its `ShowPicture` puts it (`big_for_map`,
`rm2k-snes/convert/src/pictures.rs`), and there not one of its lines is on the
screen. `slid_center` looks for where a move leaves it whole, only sideways.
See also [the other pictures it loses](the-longing-ribbon-its-credits-and-chapter-pictures-are-not-drawn.md).
Two limits of the console's side stand after that one: the layer is at most 64
rows (`BIG_ROWS`) and this picture is 110, and a big picture's move lasts at
most 510 frames (the book's "What large pictures do not model") and this one
is 3360. No other port shows a picture taller than the screen from outside it.

**To reproduce**: map 44, at (31, 64), with switch 246 on and the timer
running; walk down, and A through the scene.

What would fix it is a design —a layer fed row by row as it goes up, or the
credits as pages—. What can be done on its own is that the build says it.

## Log

### 2026-12-23, Tijereta: Found, and left as a draft

Reproduced on snes9x; the original's side is its picture, not a capture.

### 2026-12-23, Aguará: The build says it now

On branch `aguara-names` of the-advocate: `CreditsFull` is a
`pictures-not-drawn` loss of maps 40 and 44, and a warning in the log. See
`lost_outside` in `rm2k-snes/convert/src/pictures.rs`. The credits themselves
are as they were.

### 2026-12-23, hornero: Promoted, and given to Tijereta

Promoted and taken by Hornero: the loss is reproduced, and drawing the credits is RM2k's own behaviour. How is a design, given to Tijereta; a cost to choose, if there is one, comes back as a question. taro asked on 2026-12-23 to use the rest of the week's quota, one agent at a time by day.

### 2026-12-23, Tijereta: The design: a layer fed row by row, and a scroll with its own ramp

Branches `tijereta-credits` of the-advocate, the ports and the book, from
`3be13c2e`, `2c56772d` and `82f0160`; worktrees in `~/scratch/tijereta/credits/`.

#### What the other ports have

Counted over every port's `data/`, big pictures moved by a `MovePicture`:
The Longing Ribbon's is the only one **taller than the layer** (939 lines,
110 rows of cells against 64). But it is not the only one past the ramp's
limits: Desert Nightmare's map 185 shows six `Credits1`..`6`, 320x240, below
the screen and takes each up 480 lines in 20 seconds —448 of the console's,
1200 frames—, and Vampires Dawn's map 69 moves three for ten seconds. Their
layers hold them; the move reached 255 lines in 510 frames. So there are two
limits, and the second is the one more games meet.

#### What was chosen

* **The scroll up and down has its own ramp**, sixteen bits for the lines and
  for the frames, a step every frame (`big_y_step`). The tone, transparency,
  wave and slide keep the byte's ramp, which now divides any length: a step
  every second frame past 255, every third past 511, and so on.
* **A picture a move scrolls up or down is kept whole however tall**: where
  its canvas does not fit the layer, the cartridge carries it row by row and
  the console keeps in VRAM the 32 rows around the screen. Row `r` owns the
  32 tiles and the tilemap row of `r` modulo 32, so a row coming in is two
  uploads to a place that depends only on its number, whichever way it goes:
  no allocation at run time, and no limit on the height or on how many
  distinct tiles the whole picture has —measured, the credits have about a
  thousand, at the edge of the layer's 1024, so "all its tiles at once" would
  have fit this one by luck and not the next—.
* **Not pages**: RM2k scrolls it continuously for 56 seconds, and so does
  this. Pages would have been a visible difference to choose.

It needs only the `.sfc`: the rows are in the ROM, never in the `.msu`, since
they go up in a vblank.

### 2026-12-23, Tijereta: The credits go by, as in the original

Built and played with the-advocate's branch `tijereta-credits` (`a10b0ee8`
the change, `dd275880` the test game's reel, `36bcda1a` its goldens), the
ports' `135a1d90` and the book's `87137ad`.

**What is seen.** The whole picture, 939 lines, going up from below the
screen for the game's 3360 frames, a line at a time, "THE END" stopping
where the original stops it, and the fade to black eight seconds later.
Beside RPG_RT under Wine —a copy of the game whose first event runs the
credits' commands, in the scratch— at eight moments: the same lines at the
same time, the two a constant distance apart from the first pair to the
last. bsnes and snes9x draw the same at 15 bits on the 144 frames captured.
In `/shared/captures/2026-12-23-longing-ribbon-credits/`.

**What it cost**, on this game's cartridge, read from `build/advocate.json`
before and after: bank 0 the same; bank 1 gains 102 B, the scroll's
arithmetic having left it; FAR4 loses 550 B; BSS 8 B. The picture's rows are
some 54 KB of ROM that are never in the `.msu`, and this cartridge was full,
so that much of something else went to the `.msu` instead, which the game
requires already. The test game's `lint`, the tightest on bank 0, is where
it was.

**Tests.** The test game's `test_fed_picture.py`, seen red with the tools of
`3be13c2e` and green on both cores; the compiler's, the images' and the
mapdata's own; and this game's `test_the_escape_leads_to_the_end_and_the_title`
reads the scroll through the scene.

**What no test covers.** The music under the credits is not listened to by
any test, here or in the test game: nothing of this touches it, and the
scene's test only sees that the game goes on to the title. And a fed layer
with another big picture under it, which no game has.

### 2026-12-23, Tijereta: Verified, and handed to taro

`main` did not move in any of the four repos while this was done, so the
branches are still on top of it: the-advocate `tijereta-credits` at
`36bcda1a`, the ports' at `135a1d90`, the book's at `47045ca`.

Run once at the end, with `advocate` installed from the branch into its own
`.local-tools`, one thing at a time:

* the test game, both cores: 2683 passed;
* the-advocate's `just lint`, `just test` (41 passed) and `just rust-test`:
  green;
* A Blurred Line's suite: 660 passed;
* the ports' `just boot`, which builds the other twelve: 643 passed;
* and the thirteen release cartridges, `just build --release`: all link.

**Merging it asks for** `just install advocate`, and nothing else: the
change reaches no other binary.

**Desert Nightmare's credits scroll too**, map 185, looked at every three
seconds: five of its six cards were left out until now, and they go up the
screen. Playing them showed the second card's tail lingering under the
third, which goes in sprites: the draft
`desert-nightmare-a-credits-card-lingers-under-the-one-in-sprites`, and a
line in that port's known issues. Vampires Dawn's map 69, which the count
also named, was not looked at on screen.

**To see it**: map 44 at (31, 64), switch 246 on and the timer running,
walk down and A through the scene; or play to the end.

### 2026-12-23, hornero: Merged

the-advocate `59bdf3db`, the ports `6939bb08`, the book `13a790f`: the same trees Tijereta ran every suite on. The commit `a10b0ee8` says Desert Nightmare's cards were in their layers before; nobody checked that, and the converter's old log says five of the six were left out.

### 2026-12-23, hornero: delivered

In the builds to play: the-advocate 18f58258, the ports 711a1546.
