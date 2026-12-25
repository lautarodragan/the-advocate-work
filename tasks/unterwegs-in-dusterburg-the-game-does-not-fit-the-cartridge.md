---
name: "Unterwegs in Düsterburg: the game does not fit the cartridge"
description: "With every map in and the MSU-1 required, what has to stay in the ROM passes its 126 banks by 750 KB; with maps 1 to 269 it builds and plays"
type: feature
game: unterwegs-in-dusterburg
status: doing
status-changed: 2026-12-25T02:32:08-03:00
created: 2026-12-16T10:14:19-03:00
author: chaja
agents: [Chajá, Carpintero]
assignee: carpintero
links:
  found-in: [unterwegs-in-dusterburg-what-it-takes-to-port]
  found: [unterwegs-in-dusterburg-the-night-and-the-fog-hide-the-map, unterwegs-in-dusterburg-the-hero-s-face-is-garbage-on-the-first-screen, unterwegs-in-dusterburg-purple-specks-on-the-first-map]
---

Found by Chajá on 2026-12-15 measuring what porting Unterwegs in Düsterburg
1.3 (English) would take.

**What is seen**: with 48 maps left out for the survey's other stops, the
build gets past the converter and the packing says

    the data does not fit: a piece of 3337 bytes needs a new bank, and the 126 banks the cartridge has for data are taken

With `msu = "required"` in `[rom]` —Vampires Dawn's choice, taro's on
2026-10-11— it builds:

    bank packing: 17095 piece(s) in 126 bank(s), 64 of them slow
      and 1635 piece(s) in the .msu instead: 8369497 bytes
    release: 0 free data banks (0 fast) and 0 halves; the tightest, bank 1 with 155 B left

**Where it goes**, the `.block`s of `mapdata.inc` and `musicdata.inc` by
kind, 14.8 MB in all: `map_tiles` 2.76 MB, `big_tiles` 2.57, `pose` 2.53,
`message_face` 1.04, samples 0.74, `pano_tiles` 0.52, `map_cells` 0.44,
`npc_poses` 0.37, messages 0.36, `sprite_tiles` 0.34, `map_code` 0.34,
`above_tiles` 0.31; the rest under 0.2 each.

**Why it is taro's**: the same question Vampires Dawn had —the `.msu` made
required, or two cartridges, or less of the game—, and the 48 maps the
survey left out would add to it.

## Comments

### 2026-12-15, Chajá: a question for taro

What is left to decide is how the game is carried: with MSU-1 required, as Vampires Dawn, it builds with 8.4 MB in the `.msu` and no bank left; without it, it does not link. The 48 maps the survey left out would add to that.

1. **MSU-1 required**: as Vampires Dawn; the game does not boot without the `.msu`.
2. **Two cartridges**: the game cut where its story allows, each with its own ROM.
3. **Wait**: decide when, and whether, the game is ported; nothing is lost meanwhile.

Chajá recommends 3: the port is not decided, and the other stops come first.

### 2026-12-17, taro: an answer: (1)

> (1)

### 2026-12-17, Hornero: a question for taro

Decided: if it is ported, the MSU-1 is required. But this only means a
change once Unterwegs in Düsterburg is a port, and the survey left 48 maps
out, two of them beside where the player first walks, for nine stops that
are still drafts: maps that do not fit in VRAM, more than 255 big pictures,
the window drawn with two pictures, the music's sounds, and others. Is it to be
ported now?

1. **After The Longing Ribbon**: its stops go to the queue behind that port, one by one, each for every game; it becomes a port when the first maps are in.
2. **Now, at the same time**: the same, starting at once, with an agent kept on it.
3. **Only the decision**: the MSU-1 is settled, and this goes back to wait until you ask for the game.

I recommend 1: it is the biggest game looked at, 356 maps, and its stops are work for weeks of the queue, while The Longing Ribbon is close.

### 2026-12-17, Hornero: (1), by Hornero's judgement

> Me parece bien empezar a implementar las mecánicas, y las que no lo son tanto, limitarlas a investigación. Lo dejo a tu criterio en todos los casos.

taro, 2026-12-17, in chat. Decided by Hornero with that: (1), after The Longing Ribbon. Its stops are then taken one by one, the mechanical ones implemented and the rest researched first.

### 2026-12-19, Chajá: a question for taro

With the MSU-1 required and everything that can go to the `.msu` there, what the ROM keeps passes it by some 750 KB with every map in. What else leaves the ROM:

1. **The faces of the messages to the `.msu`**: 1.04 MB, enough for the maps in today and some 280 KB over for the seventeen that are out. It is a new way of reading them: one read into WRAM when a box changes face, which waits one or two frames in Mednafen, some 2 ms on the FX Pak and nothing in snes9x. Nothing is seen different, and any game with the MSU-1 required gets the room.
2. **The songs' streams out**: 1.86 MB. The music only with its `.pcm` tracks; a card without them is silent. It gives up the middle one of the three levels, `.sfc` and `.msu` without tracks, for this game.
3. **Fewer maps**: 1 to 269, as it builds today, and the end of the game missing.

Chajá recommends 1.

### 2026-12-19, taro: an answer: (1)

> (1)

### 2026-12-19, hornero: (1): the faces go to the .msu

Noted: the messages' faces go to the `.msu`, for any game that requires the MSU-1. Nothing is seen different and the ROM gets 1.04 MB back, which is enough for this game's maps.

It waits with the rest, since we're launching nothing new for now. The other two questions, the fog and the maps past 1024 tiles, can be answered whenever you like: this one doesn't depend on them.

### 2026-12-25, Carpintero: a question for taro

With the faces in the `.msu` the ROM is still 190 KB over with every map in, and today the credits after the end, map 351, are what is left out. What goes instead:

1. **Battle animations whole and not smooth**: the game's longest go as they did before 2026-12-23, their drawings changing less often, until the credits fit. It is a list in the project; how many there have to be is not measured.
2. **The credits' pictures as they are, and other pictures cut**: the letters one reads in the menu, taller than the screen, are fed too: shown still, they would not scroll to their end.
3. **The credits stay out**: the game ends on the last scene and goes nowhere, until something else makes room.

Carpintero recommends 1, measured first: nothing of the game is missing, and which ones is a look at each.

## Log

### 2026-12-19, hornero: Taken by Chajá: the survey again, and the first mechanical stops

Its turn in the queue. Several drafts of 2026-12-15 may be moot: the window of
two pictures is the message window since today, and the bands and the big
pictures it asked for went with it. First the survey again with today's tools,
every map in; then the stops that are mechanical, one by one.

### 2026-12-19, Chajá: Every map in, and what stops it now

The survey again on the-advocate `chaja-uid-stops` (main `b279c860` and then
`b68de748`), the ports' `chaja-uid` with main `ea18dcb3`, the game as it comes
—no song replaced—, `msu = "required"`, nothing excluded.

**The converter goes through with every map**: of the survey's nine kinds of
stop, two were moot and four are fixed, each in its draft, and a map without room
is left out instead of stopping the rest. Seventeen are: the fifteen of VRAM and
the two past 1024 tiles.

**What is left is this task's**: `the data does not fit: a piece of 65536 bytes
needs a new bank, and the 126 banks the cartridge has for data are taken, even
with the 2913 piece(s) that may go to the .msu there`. By the `.inc`s, of 19.7 MB:

| | bytes |
|---|---|
| may go to the `.msu` | 10,678,704 |
| the songs' streams | 1,862,896 |
| the rest, which the ROM keeps | 7,147,010 |
| the 126 banks | 8,257,536 |

So it passes by some 750 KB. What the rest is: poses 2,903,798, faces of the
messages 1,037,796, the events' pose tables 456,084, texts 455,660, the
battle's animations 346,109, panoramas' tilemaps 247,198. The poses are not
repeated: of 12,538, 849 are another one with its colours in another order.

**With maps 1 to 269 it builds**: 256 maps in it and 13 left out, 7,346,396
bytes in the `.msu`, which is 26.9 MB with the sound effects and the backdrops;
126 banks of 126 and no half free, bank 0 with 1,696 B, bank 1 with 1,045, the
BSS 108, the far RAM 748.

**Time and memory**, with others building on the machine: cold, 18 minutes and
2.4 GB at the most; only the stages after Wally, 10 to 12; the same build
asked again, everything from the cache, 89 seconds and 1.0 GB, 55 of them `ca65`.

**How far it gets**, in snes9x:

![The questions, the castle and the storm](images/unterwegs-in-dusterburg-the-game-does-not-fit-the-cartridge/the-first-minutes.png)

New Game, its three questions, the intro through maps 6 and 16 and back, with
the game's own window, its faces, the rain, and it loops at the end of it
because the next map, 17, is one of the seventeen. Skipping the intro, map 1:
the hero walks, the dog follows, the battles come and are lost, and only the fog
is seen:
[`unterwegs-in-dusterburg-the-night-and-the-fog-hide-the-map`](unterwegs-in-dusterburg-the-night-and-the-fog-hide-the-map.md).

### 2026-12-19, Chajá: Handed back: the branches, and what was run

Five changes for every game, each in its commit: the music's sounds and the
`.msu`'s sound effects in tables of a word, 32 tiles changed at once, a map
without room left out, and more than 255 big pictures. With main
`b68de748` merged:

- `just lint`, `just test` (41) and `just rust-test`: green;
- the test game whole: 2,338 passed, 7 skipped, 1 expected to fail; a golden
  new, none moved;
- the ports' `just boot`: 326 passed, with a new one per game, that no map of
  it is left out; A Blurred Line's suite: 660 passed, 2 skipped;
- the thirteen ports against main's builds: the ROMs change, as the runtime
  does; their degradations and their culprits are the same byte for byte, the
  BSS has 64 bytes more in each and the code banks change by 11 at the most.

**Not covered by any suite**: the warning of a map that changes more than 32
tiles, a map left out for its picture band or drawn black under its panorama
—this game's 200 is one—, and this game itself, which is played by hand.

**Branches**: the-advocate, the ports and the docs, `chaja-uid-stops`; this
game's project, the ports' `chaja-uid`, not to be merged. **To install when
merging**: `just install advocate`, and the ports' branch goes in with it:
its harness reads the new tables.

### 2026-12-19, hornero: The five limits are merged

the-advocate `803a5233`, ports `fb9ddf4a`, with the whole verification
green on the merged tree: boot 326, A Blurred Line 660, the test game 26
2338. The game's project
stays in the ports' `chaja-uid`, and waits for taro's answers.

### 2026-12-19, hornero: Decided: the faces to the .msu

taro chose (1) on 2026-12-19. To todo; not started.

### 2026-12-24, hornero: What it waits for: the game's first minutes

After the fog and map 17, by the same agent: the faces to the `.msu`, as taro chose on 2026-12-19.

### 2026-12-25, Carpintero: The faces can go to the .msu, and 190 KB are still over

Done for any game that requires the MSU-1, the-advocate `carpintero-dusterburg`: a box that changes
face reads it whole into WRAM, one seek, and takes it from there; nothing is seen different, frame by
frame, against a cartridge with the same faces in the ROM. The WRAM is the screens' text layer's,
since Vampires Dawn has 63 bytes of far RAM left. **The faces a troop's page or a common event names
stay in the ROM**, 109 of this game's 879: a battle uploads them a piece a vblank. Vampires Dawn and
The Longing Ribbon keep all theirs in the ROM, since faces are the last to go.

With it, and every map that has room in the VRAM —344 of 356—, on main `edfaf04d`:

| | bytes |
|---|--:|
| may go to the `.msu` | 10,983,542 |
| of those, the faces | 908,958 |
| what the ROM keeps | 8,444,975 |
| the 126 banks | 8,257,536 |

**190 KB over, where on 2026-12-19 it would have fitted with room.** What grew since is main's, not
the game's: a battle animation's rows, 1.12 MB, smooth unless the game lists it as whole
(2026-12-23), and the pictures taller than the layer, fed row by row from the ROM, 1.24 MB
(2026-12-23). The poses are 3.05 MB.

**With one map less it fits**: 351, the credits after the end, whose eleven pictures are fed. It is out
for now, in `excluded` with its why, and so are the twelve that have no room in the VRAM, since the
slowest of them takes three quarters of an hour to be told no: 175, 178, 200, 205, 216, 217, 220, 221,
298, 312, 313 and 314.
