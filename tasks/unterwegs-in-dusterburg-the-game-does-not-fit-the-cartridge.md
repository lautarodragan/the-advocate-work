---
name: "Unterwegs in Düsterburg: the game does not fit the cartridge"
description: "With every map in and the MSU-1 required, what has to stay in the ROM passes its 126 banks by 750 KB; with maps 1 to 269 it builds and plays"
type: feature
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-25T19:30:54-03:00
created: 2026-12-16T10:14:19-03:00
author: chaja
agents: [Chajá, Carpintero]
assignee: taro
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

With the messages' faces in the `.msu`, as you chose, the ROM is still 2.7 MB over with every map in: it holds 231 maps, the ones numbered below 240 of 356. What was measured on 2026-12-19 counted more room than there is, and since then the battle animations at their size and the tall pictures that scroll take 2.4 MB. No one thing is enough alone:

1. **Two cartridges**: the game cut where its story allows, each with its own ROM and its `.msu`, and the save carried from one to the other. Nothing of it is lost, and it is the only one that is sure to be enough.
2. **The poses first**: they are 3.05 MB, the biggest thing there is, and they are uploaded in the vblank from the ROM. Investigate reading a map's into WRAM or compressing them, for every game; whether it is enough is not known.
3. **The songs only with their tracks**: 1.86 MB. A card without the `.pcm` is silent; not enough without something more.
4. **As it is, to play the maps that are in**: wait to decide until those maps are played.

Carpintero recommends 4 now, and 2 as the next thing to measure: it is what every full game would gain from.

### 2026-12-25, taro: an answer: (2)

> (2)

### 2026-12-25, hornero: (2): the poses are measured first

Carpintero measures the poses, for every game: [`the-poses-in-less-rom-compressed-or-read-into-wram`](the-poses-in-less-rom-compressed-or-read-into-wram.md). Only the measure: what to do with it comes back here as a question, with its numbers.

### 2026-12-25, Carpintero: a question for taro

The poses were measured ([the task](the-poses-in-less-rom-compressed-or-read-into-wram.md)): they can leave the ROM, and **with them out every map that has room in the VRAM fits, 344 of
356, with some 0.3 MB to spare**. They would be read from the `.msu` into memory as each map loads, with the tables that point
at them. Nothing is seen different. Each load, and each return from a battle, takes up to 1.3 frames more and one
read of the `.msu`. It would be for the games that require the MSU-1, and Vampires Dawn and The Longing Ribbon
would get room too, 1.6 and 0.7 MB. The numbers are worked out: no cartridge was built with it.

1. **The poses from the `.msu`**: 2.92 MB, for the 2.60 that are over. The 344 maps in one cartridge, with little room for what comes later.
2. **The poses, and the songs only with their tracks**: 1.88 MB more to spare, and a card without the `.pcm` is silent.
3. **Two cartridges**: each with room to spare, the engine as it is, and the save carried from one to the other.
4. **As it is**: 231 maps, and wait until they are played.

Carpintero recommends 1: it is enough, nothing is lost, and 2 is still there if the room runs out. Compressing the poses, which
would also do for a game without the MSU-1, frees 1.4 MB at most and is not enough.

### 2026-12-25, hornero: (1): the poses go to the .msu

Asked in chat on 2026-12-25 whether to start moving Unterwegs in Düsterburg's poses to the `.msu`, option 1, taro answered:

> Dale!

Carpintero takes it. Which games use it is a decision of each game's `advocate.toml`: only this one asks for it now, and the
others' cartridges stay as they are. What it would give Vampires Dawn and The Longing Ribbon is measured on the way.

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

### 2026-12-25, Carpintero: The faces can go to the .msu, and the ROM is 2.7 MB over

Done for any game that requires the MSU-1, the-advocate `carpintero-dusterburg`: a box that changes
face reads it whole into WRAM, one seek, and takes it from there; nothing is seen different, frame by
frame, against a cartridge with the same faces in the ROM. The WRAM is the screens' text layer's,
since Vampires Dawn has 63 bytes of far RAM left. **The faces a troop's page or a common event names
stay in the ROM**, 109 of this game's 879: a battle uploads them a piece a vblank. Vampires Dawn and
The Longing Ribbon keep all theirs in the ROM, since faces are the last to go.

**It was not enough, and the measure of 2026-12-19 was short by two things.** The room for data is
7,634,944 bytes and not 8,257,536: of the 126 "banks" 19 are halves. And since then a battle
animation goes at its size, 1.12 MB of rows, and a picture taller than its layer is fed from the ROM,
1.24 MB, for any game. What has to stay in the ROM, with the faces out, on main `edfaf04d`:

| maps | what the ROM keeps | over |
|---|--:|--:|
| every one with room in the VRAM, 344 of 356 | 10,307,871 | 2,672,927 |
| below 270, 261 | 8,032,281 | 397,337 |
| below 245, 236 | 7,652,691 | 17,747 |
| **below 240, 231** | **7,629,864** | **it fits, with 5 KB to spare** |

Of the 10.3 MB, by kind: the poses 3.05, the songs' streams 1.86, the fed pictures 1.24, the battle
animations' rows 1.12, the messages 0.47, the events' pose tables 0.46.

The twelve that have no room in the VRAM are in `excluded` with their numbers, those that are below
the cut: the converter leaves them out on its own, but the slowest takes three quarters of an hour to
be told no.

**With those 231 maps it builds and plays**: 12.9 MB in the `.msu`, 769 of the 878 faces its maps name
among them, and no bank left in the ROM. The intro to its end and maps 2 and 4 from map 1's own doors
are a test of the ports' branch, `tests/test_unterwegs_in_dusterburg.py`, green on this cartridge.

### 2026-12-25, hornero: The engine's part is on main

The engine's part —the faces in the `.msu`, the layout for a crowded map with its panorama in mode 1, a band of more than 255 cells— is on main, the-advocate `a1f647ad`, docs `4863ff5`. The game's project stays on the ports' `carpintero-dusterburg`, `af30d94c`.

### 2026-12-25, hornero: Queued

It waits for that measure.

### 2026-12-25, Carpintero: The poses are read into WRAM, and the 344 maps link

On the-advocate `carpintero-poses-wram` from `3baefc0e6`: `[rom] poses_in_msu = true`, off without it, and
the build stops if it is asked for without the MSU-1 required. Each map's poses and the table that points
at them are one piece of the `.msu`, laid out by the converter over what its grid and what lives behind it
leave of the two upper halves; the console reads them where the grid is decompressed, at a load and at the
way back from a battle, which are the only two that write there.

**It links, with the 344 maps**: 11,143 of the 13,082 poses are out, 2,521,966 of 3,041,812 B, and all
the tables but 306 rows. 19.9 MB go to the `.msu`, which is past what the ROM could name in it: 16 MB. So a
region that long counts in units of 512 bytes, in this cartridge alone.

The intro to its end and the first maps are green on it.

### 2026-12-25, Carpintero: What it leaves, and what it costs

**The margin is 0.35 MB**: with everything that may leave out, 10 halves of a bank and 18,026 B are free. The
estimate was 0.31. Bank 1 has 563 B, the loose code 2,483, the `BSS` 76, the far RAM 496.

**Every map has its poses**: a jump to each of the 344, in snes9x and in bsnes, and each of the 171,888
pointers of their tables points at the bytes the converter gives with the poses in the ROM. All 344 have
some in WRAM and some in the ROM.

**The debug screen** opens and shows its names, which are in the same region counted in 512s.

**Against a cartridge with the poses in the ROM**, 27 maps in both, the largest and the fullest among them
—348, 202, 315, 234, 356…—, a jump to each and 900 frames walking:

- **The load takes 0 to 3 frames more**, on loads of 72 to 141: 3 on 348, the largest, 2 on the others that
  read most.
- With everything else that may travel in the `.msu` there in both, 25 of the 27 are the same frame by frame
  in snes9x and 26 in bsnes. The others, 202 and 337, change by one or two ticks of some 750 and 510, and both
  ways: 202 loses two fewer with its poses in WRAM.
- **No tick is lost to where a pose comes from**: in one same cartridge, with its poses and its table put in
  WRAM from outside on arriving, maps 2, 202, 337, 348, 310 and 137 in snes9x, and 2, 17, 202, 337 and 348 in
  bsnes, are the same frame by frame, ticks included, as with them in the ROM. What moves those ticks is the
  rest: the load ends at another moment of its frame, and the map was already losing some.
- The first try, each cartridge with only what its ROM did not hold in the `.msu`, had map 2 lose ten more
  ticks. It was not the poses: with room in the ROM, other pieces stay there, and the samples go up at another time.

**What it would give the others**, measured on cartridges with all that may leave out, not turned on: 1.63 MB
to Vampires Dawn and 0.69 to The Longing Ribbon.

The thirteen ports come out the same as main's by `advocate compare`, `.msu` included.

### 2026-12-25, Carpintero: Handed back: what ran, and what is not covered

On the last commit of the-advocate `carpintero-poses-wram`: `just lint`, `just rust-test` and `just test` (41) green;
the test game whole, 2,941 passed, 8 skipped, 1 expected to fail; the ports' `just build`, and `just boot`, 669; A
Blurred Line's suite, 666 and 2 skipped. The only golden is new, `concourse-after-a-battle`. The thirteen ports are
the same as main's by `advocate compare`, so none of their suites could come out different.

In the test game, `test-msu-poses` against its twin with the poses in the ROM, on both cores: what each pointer of a
map's table points at after a teleport, a battle, a menu and a save loaded, and the concourse, map 920, tick by tick.
It is the fair's crowd on the plain's grid, which has no room for all of it. Seen red without the way back from a
battle, and without the pointers at the ROM.

On this game's branch, the intro, the first maps and six far ones, among them 348. The debug screen by hand.
The capture of twelve maps past 239: `/shared/captures/2026-12-25-dusterburg-every-map/`.

**No test covers**: a region of the `.msu` past 16 MB, which only this game has and its branch is not on main; a
battle and its return on this game —the jumps did not come across one—; a seek that takes time, Mednafen's and the
FX Pak's; the console. And the ports' tests that go over every game, `test_boot.py` and `test_debug_screen_room.py`,
do not know this one yet: its first control is on the title's questions, map 41, and three of them are red on its branch.

**To install when merging**: `just install advocate`.

**Branches**: the-advocate and the docs, `carpintero-poses-wram`, for every game; the ports have nothing to merge. This
game's project, not to be merged, the ports' and the docs' `carpintero-dusterburg`.

### 2026-12-25, hornero: On main, and to be delivered from its branch

the-advocate 7efd9a08a, docs cc4ce1d: test game 2941, A Blurred Line 666, boot 669, lint, just test and rust-test green on the merged tree. The game's project
stays on the ports' `carpintero-dusterburg`, `2840877f`. taro, asked whether to have a build of it to try: "dale :D".

### 2026-12-25, hornero: delivered

In the builds to play: the-advocate 7efd9a08a, the ports 2840877f, branch carpintero-dusterburg.
