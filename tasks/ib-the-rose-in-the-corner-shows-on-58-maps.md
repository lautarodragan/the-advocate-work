---
name: "Ib: the rose in the corner shows on 58 of the 146 maps"
description: "The rose with its number of petals, Ib's health, and Garry's, are pictures two common events keep in the corner: the rose fits on 58 maps and Garry's on 46, and on the rest nothing says how much life is left without opening the menu"
type: bug
status: testing
status-changed: 2026-12-25T11:00:52-03:00
created: 2026-12-23T00:24:37-03:00
author: huron
assignee: taro
game: ib
agents: [Chajá]
links:
  found-in: [ib-what-the-build-leaves-out]
  found: [ib-the-rose-in-the-corner-has-no-room-on-three-maps]
---

Common events 5 and 6 keep the rose —Ib's and Garry's— in the top left corner, with the petals left in
a digit: it is the player's health, and with none left the game is over. The converter says "common events 5:
their small pictures fit on 58 of the 146 maps", and 46 for 6; on the others the corner is empty. The
menu, on cancel, shows the rose too, so the number can be asked for.

The-advocate `94e742b0`, ports `55fbfaae`. Seen on the console: it is there on maps 13, 16 and 23, and not
on 20 nor 27. `degradations.json` counts it as `pictures-not-drawn`, one per map, together with the portraits.

![Map 13, with it, and map 20, without](images/ib-the-rose-in-the-corner-shows-on-58-maps/map-13-and-map-20.png)

**What it takes to be there**: one free sprite palette and room for its tiles, 128 for Ib's five roses and 192 for
Garry's ten, since the whole set goes up at once. Of the 88 maps without Ib's, 37 lack only the palette, 41 lack
both and 10 only the tiles. (What this said until 2026-12-23, that most lacked only a palette, was wrong.)

![Map 20: the statue takes petals. Today, with a palette kept, and the original](images/ib-the-rose-in-the-corner-shows-on-58-maps/losing-petals.png)

## Comments

### 2026-12-23, Hurón: a question for taro

The rose does not fit on 88 of the 146 maps for Ib, 100 for Garry, and on map 20 a statue takes her petals with
nothing on screen to say so. What should it cost to show it? Measured on 2026-12-23; the captures are in
`/shared/captures/2026-12-23-ib-rose/`, and the numbers below, in the log.

1. **A palette kept for it, and one rose loaded at a time**: it would show on some 112 maps, and Garry's on as
   many. The characters lose very little: on the worst map one drawing moves 4.3 in Lab, and half of them under 1.
   With the palette alone, and the whole set loaded as today, it is 89.
2. **Like 1, and where there is still no room, in the layer above the characters**: some 130 maps. That layer is empty on most maps;
   on the 19 where something of it can pass behind the rose, it would vanish there while the camera moves, so not on those. It is
   the most work: two ways of drawing the same picture.
3. **In Ib's own colours**: the rose drawn with her palette, which is always loaded. No character loses anything, and with one
   loaded at a time it is some 117 maps. It is a duller red with an olive leaf and a grey number, and Garry's goes from
   blue to violet.
4. **Leave it**: the menu shows it.

I recommend 1: beside the original I could not see what the characters lost, on the worst five maps nor on three usual
ones. 2 can be added later on top of it.

### 2026-12-23, taro: an answer: (1)

> (1)

### 2026-12-23, hornero: taken as (1)

Going with (1): a palette kept for the rose, and one rose loaded at a time, for the common events the game's
`advocate.toml` names. (2) stays written here, in case the maps still without it bother you.

## Log

### 2026-12-23, Hurón: Found going through what Ib's build leaves out

### 2026-12-23, Hurón: Measured: a palette costs little, the tiles are the wall

the-advocate `huron-rose-measure`, `90dd98bf`, not to be merged, over `711e29b7`; ports `8152c729`. Every map keeps one
sprite palette the way an inn's gold window already asks for one: the timer and the rain are lent colours first, and
then the pair of the characters' palettes that loses least becomes one. The message arrow goes after the rose.

| Maps of the 146 | Ib's | Garry's |
|---|---|---|
| today | 58 | 46 |
| a palette kept, the set whole | 89 | 68 |
| a palette kept, one rose at a time (64 tiles) | 112 | 112 |
| the leader's palette, the set whole | 95 | 67 |
| the leader's palette, one at a time | 117 | 117 |
| BG2 free of cost, alone | 88 | not counted |
| today and BG2 | 105 | not counted |
| a palette kept, one at a time, and BG2 | 130 | not counted |

Only the first two rows were built; the rest is counted from each map's room. "One at a time" is a change in
`picture_common.s`, not written: 34 maps have less than 64 tiles even so.

**The 31 maps won, by what moved**: 11 give up nothing of their characters. On the other 20, 67 drawings change, 30 of them
characters and 37 tiles; the mean distance over their pixels grows by 0.8 Lab in the median, by 2 or more in 11 and by 3 or
more in 5. The worst of each map:

| Map | Lab | Drawing | | Map | Lab | Drawing |
|---|---|---|---|---|---|---|
| 146 | 4.3 | `braun:0` | | 20 | 1.8 | a tile |
| 92 | 4.0 | `mary_2:2` | | 102 | 1.7 | `black:0` |
| 119 | 3.7 | a tile | | 142 | 1.3 | `yellow_02:0` |
| 53 | 3.0 | a tile | | 138 | 1.1 | `ore_02:7` |
| 74 | 2.2 | a tile | | 73 | 1.0 | `garry:0` |
| 148 | 2.0 | `ore:6` | | 45 | 0.9 | `red_01:2` |
| 47 | 1.9 | `rose:0` | | 7 | 0.9 | `garry_02:2` |
| 30 | 1.9 | `garry:2` | | 110 | 0.4 | `rose:0` or `rose:1` |
| 44 | 1.8 | `rose:0` | | 42 | 0.1 | `rose:1` or `rose:5` |
| 103 | 1.8 | a tile | | 57 | 0 | one pixel's worth |

The rain, the timer and the arrow lose a colour or their place on a few. And 20, 44, 47 and 110 gain the battle animations
they do not draw today. On 7 maps with tiles enough —19, 27, 34, 52, 65, 68 and 88— the freed palette let in the map's own picture or its
animation, which took the tiles: there the rose has to choose before them. A rule that ships would also leave alone the maps
where the rose has no tiles anyway; here they were joined too.

**The rose in the leader's palette** is a drawing by a script, not the console: with the fifteen colours read from Ib's on map 13,
it lands 3.9 to 8.7 Lab from the original, against 1.1 to 2.6 in the one it has today. Garry's was tried with all the
colours of his CharSet and not his fifteen, so it can only look worse than that violet.

**The layer above, on paper.** The machinery exists: `runtime/band.s` points BG2, on a picture's lines, at spare rows
of the window's tilemap. The rose, 30x40 at the corner, is 4 by 6 cells, so 24 tiles of 4 bits —120 for Ib's five—, on the
screen's first 48 lines, with one background palette of fifteen. An empty layer above leaves 127 tiles.

* BG2 scrolls whole on each line, so on those 48 a layer above cannot scroll beside a rose that stands still: it is
  lost while the camera moves. 33 maps have one, 19 with ink that can reach those lines.
* 45 maps have no background palette wholly free, by the list the faces keep.
* A message at the top hides it, and one with a face wants the same palette: its colours have to be put back.
* Common events' pictures are not bands today, and a band's cells are the map's sprite tiles, which is what is short here:
  these would go in the layer above's own.

**As a rule for any game**: not guessed. The converter can tell which pictures might be a HUD —a parallel common event's, at a
constant place, fixed to the screen and never moved— but not that one is worth a character's colours, and in the other ports
Zounds, Desert Nightmare, The Longing Ribbon and Vampires Dawn have sets like it, of which I did not look at what they are. So a line of the game's
`advocate.toml` that names the common events that come first, `hud = [5, 6]` here, and nothing changes for who does not write it.

### 2026-12-23, hornero: Queued, for Hurón

It waits for the timer's two tasks: all three change who gets a sprite palette, and the timer taking less leaves the rose more.

### 2026-12-24, Chajá: It shows on 116 of the 121 maps where it can be up

the-advocate `chaja-rose`, over `hornero-night2`; ports the same branch: `[graphics] hud = [5, 6]` in Ib's
`advocate.toml`. Beside the original, `/shared/captures/2026-12-24-ib-rose/`.

| Maps of the 146 | Ib's | Garry's |
|---|---|---|
| before, with the timer's colours out | 66 | 56 |
| now | 125 | 125 |

* **The maps where neither can be up do not pay**: the converter follows the two common events' switches over the maps'
  teleports, and errs by too many. It leaves 18 out on its own; seven more are in `hud_never_in` with why: the gallery, 1
  and 4 to 8, whose way in closes before she finds the rose and is open again with it gone, and 107.
* **Of the 121 left, five have no room**: 62, 63, 121, 131 and 134. On the first two, 121 and 131 what is missing is tiles, a
  bank that fills its layout; on 134 too. Option 2, the layer above, is what is left for them.
* **What it costs**: on 35 maps two of the characters' palettes share one. I looked at the twelve that move the most
  beside the original and could not see it. No map loses anything but shades, by rule; and on twelve the battle
  animations have a row of blocks less past the bank, where the game's need one and have it.
* **15 tiles and not 64**: one rose at a time, in 8x8 objects, which reserve what they draw. The table above said 112 with
  64.
* The message's arrow yields its palette to it where there was one left: there it is drawn in the window's cells, as
  on the maps that never had one.
* When a petal falls the rose is off for the frame its tiles take to go up.

**Tijereta's pictures in turns were read and not built on**: they are a map's own, in its bank, and two under the same number
count as up together, since one replaces the other on the spot; the rose is that very case, and its common events' sets
already went up when shown. The two do not meet: this does not need that merged first.

### 2026-12-24, Chajá: Merged with the evening's main, and measured again: 118 of the 121

With the-advocate `00b9c597` and Ib's still events drawn into the map, what each map has had moved. Built alone, that main draws Ib's
rose on 8 maps and Garry's on 5: the pictures of the common events every map runs a copy of take turns since that day, and
their 276 tiles fill the bank.

| Of the 121 maps where it can be up | Ib's and Garry's |
|---|---|
| this branch, before that merge | 116 |
| merged with it | 116: 62 and 63 have it now, 35 and 110 had lost it to those pictures |
| the project's `hud` before those copies' pictures too | 118 |

Missing on 121, 131 and 134, whose banks fill their layout. On 32 maps two palettes share one. Eight of the maps that moved are
beside the original in `sheet-4.png` and `sheet-5.png` of the same folder.

What is not run every frame went to a loose segment, and `MSU_MISSING` takes a bit per song of the cartridge instead of 256: the test
game's far RAM was full.

### 2026-12-25, Chajá: Merged with the own routes that change graphic: 118 still

the-advocate `edfaf04d`, ports `66fea7ff`: the same maps have it and the same three lack it, and the same 32 share a palette.

What yields to a character without being only a drawing, Mary's puddles in the other task, does it now only where a character
gains and none pays: on The Way's map 47 four drawings on the ground cost the hero's looks their colours, seen comparing the builds' logs.

To install when merging: `just install advocate`.

### 2026-12-25, hornero: What the rose leaves out on 35 and 110 is not seen there

taro, on the pictures those two maps lose to the rose:

> Eso suena como algo que podría ser importante para el juego

They are not the maps' own, which stay: the converter gives every map a copy
of the pictures of the automatic common events, 24 and 27 to 29, since it cannot
tell where they run. Read in `data/`: common 23 starts all four, over 80 seconds, by
switch 532, which only event 4 of map 1 turns on, page 3. From there map 35 is 14
doors away at the least and 110 is 32, so within that time neither is reached. The
number of doors is of the teleports alone, without what each asks for; it was not
played.

### 2026-12-25, hornero: On main

the-advocate `a1f647ad`, ports `15ed96f3`, docs `4863ff5`, with tonight's other branches. On the merged tree: the test game 2906 passed, A Blurred Line 665, the ports' boot 669, `just lint`, `just test` and `just rust-test` green.

### 2026-12-25, hornero: delivered

In the builds to play: the-advocate 3baefc0e6, the ports 78c9753e.
