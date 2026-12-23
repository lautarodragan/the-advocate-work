---
name: "Seraphic Blue: what it takes to port"
description: "taro left Seraphic Blue (RPG Maker 2000, English translation) to see what porting it would take: does it import and build, what does it use that the engine lacks —its battles and menus built from thousands of pictures above all—, how much room it needs"
type: research
game: seraphic-blue
status: testing
status-changed: 2026-12-15T19:03:24-03:00
created: 2026-12-15T13:44:48-03:00
author: hornero
agents: [Hornero, Aguará]
assignee: taro
links:
  relates: [ib-what-it-takes-to-port, a-system-whose-font-colours-are-gradients-does-not-fit-the-menu-s-palette, controlvars-into-the-variable-another-one-points-to]
  found: [a-game-that-names-switches-past-2047-is-refused, a-character-pose-without-a-palette-entry-stops-the-build, more-than-255-big-pictures-stop-the-cartridge, seraphic-blue-s-messages-pass-the-512-kb-op-message-reaches]
---

taro uploaded Seraphic Blue on 2026-12-15, after Ib, Unterwegs in
Düsterburg, LISA: The First, Alter Aila and The Longing Ribbon, to be
looked at the same way. The source is `~/juegos/seraphic-blue.zip`
(sha256 `dc2a0290…bb8aa8d2d`), downloaded from the link taro shared
(`Seraphic Blue English.zip`).

**What there is**, read by Hornero from the archive:

* An RPG Maker 2000 game, Japanese, in an English translation; a 2.7 MB
  `RPG_RT.ldb` and a playing manual in HTML.
* **729 maps and 4,122 pictures**, by far the most of any game measured:
  `Monster/` is empty, so its battles —and likely its menus— are built
  from pictures and events.
* Music: 81 MIDIs, 49 MP3s and 4 WAVs; 269 WAV sounds; 171 panoramas.
* Its `RPG_RT.exe` differs from the `RPG_RT.exe.bak` beside it in 9
  bytes only.
* Two panoramas have Japanese names that `7z` cannot decode from the zip
  (`Ep30_…`, `Ep37_…`): the names are in Shift-JIS, to be read with that
  code page.

**What to find out**: the same as the survey of the seven
(the book's `research/2026-10-05-other-games.md`) and as
[`ib-what-it-takes-to-port`](ib-what-it-takes-to-port.md).

## Log

### 2026-12-15, hornero: Taken by Aguará

Given to Aguará to measure, in scratch and on a branch of the ports; nothing of it goes to main until taro decides to port it. Five others measure games at the same time.

### 2026-12-15, Aguará: Extracted, imported, and the first wall: switches

Worktrees at the-advocate `dc2d6352` and the ports `814eebb4`, both on
`aguara-seraphic-blue`; the game unzipped into
`~/scratch/aguara/seraphic-blue/game/` and imported to `data/` of a
`seraphic-blue/` project copied from Ib's (start map 1, `below = 830`:
map ids go up to 829, 729 of them).

* **The zip**: the two Panorama names are mangled in the zip's central
  directory —Shift-JIS read as cp437 and written back flagged UTF-8, so
  Python's `zipfile` refuses them— but right, in UTF-8, in their local
  headers: `Ep30_屋上遠景.png` and `Ep37_青空.png`. Extracted by local
  header (`scripts/extract.py` in the scratch folder).
* **`advocate import`** reads the game in 9 s, 6,013 files.
* **The database**: 5,000 switches, 5,000 variables, 1,200 common events,
  300 troops, 210 enemies, 15 actors. **No `EnemyEncounter` anywhere**:
  every battle is built out of pictures and events.
* **The first build stops on the switches**: the game names 1,382 of them,
  up to 5,000, and 793 past the 2,048 the ROM's table holds (`SWITCHRAM`,
  `compar_table`'s byte). 906 `ControlSwitches` pick the switch **by a
  variable**, so renumbering them densely is not a fix. To measure past
  it, `data/` (not committed) had its 793 high switches renumbered into
  free ones below 2,048.

### 2026-12-15, Aguará: The converter asked for hundreds of gigabytes, and a fix

Past the switches, `advocate build` was killed by the kernel twice (40 GB
resident in 30 s, on a machine others share). Under gdb with a 16 GB cap,
with symbols: `walked_pages` in `rm2k-snes/convert/src/scan.rs`, which
`timer_reach` and the weather walks use, inlines every `CallEvent` to a
common event eight deep into one vector per page. Seraphic Blue's battle
system is ~1,050 common events that call each other: counted without
building them (`scripts/expansion.py`), the pages come to **35.9 billion
commands** —8.6 billion for one page of map 6—, some 267 GiB of
references.

The walkers only read `Teleport`, `WeatherEffects`, `TimerOperation` and
the calls to counters, so on branch `aguara-seraphic-blue` of
the-advocate `walked_pages` now keeps only those and skips a body whose
reach, within the eight, keeps nothing (memoized by body and depth). Same
answer by construction; 838,978 commands on this game. Two tests, shown
red with the filter turned off; the crate's 105 green.

### 2026-12-15, Aguará: Three more stops, and what the converter said of every map

With the walk fixed (`12e6c44d`) the build went on, ~15–22 min a try on
the loaded machine, 8 GB resident at most:

1. **`map 2: rm2k-snes-images: a 320x1 picture centred at (-160, 120) is
   256x0 on the console's screen`**: a one-pixel line between two of the
   console's lines stopped the cartridge. Fixed on the same branch
   (`show_picture.rs`, the plain road falls to the one that already draws
   nothing for a picture under a pixel), with a test shown red.
2. **`map 710: wally: colour [9, 9, 10] of pose 3 has no palette entry`**:
   left as draft
   [`a-character-pose-without-a-palette-entry-stops-the-build`](a-character-pose-without-a-palette-entry-stops-the-build.md);
   map 710 excluded to go on.
3. **`the maps show more big pictures than the 255 the cartridge's table
   names`**: the maps' own pages show 492 distinct pictures past the
   plane of objects (`scripts/bigs.py`); a byte names them. Leaving out
   26 maps —2, the battle's, among them— brings it to 217; that build is
   running.

What the converter said with every map but 710 (`converter-7.log` in the
scratch folder, 144,206 lines, 142,000 of them "takes N of a line's 34
slivers"):

* 803 pictures on 13 maps (4, 5, 8, 10, 16, 17, 25, 26, 216, 217, 362,
  607, 766) under numbers past the 16 the console keeps;
* small pictures not drawn: on 352 maps for sprite palettes, on 187 for
  VRAM; the common events' (113 and 173, copied into 725 maps) not drawn
  on 725;
* common events 59, 110 and 173 lose their big pictures: several numbers
  up at once, the layer holds one; 96 pictures go to the background layer
  over a black screen;
* 36 pictures 320x180 "bigger than the plane of objects";
* maps 2, 3 and 8 have more than 120 events (135, 124, 204).

### 2026-12-15, Aguará: Past the big pictures: the text block, and the database's Japanese

To see past each stop without fixing it, a binary only for measuring
(`.measure-tools/` in the-advocate worktree, built from the branch with
the edits reverted right after, never committed): the big-picture stop
turned into a count, and the image byte taken modulo 255; then the
`OP_MESSAGE` cap turned off. Every map but 710:

4. **The big pictures are 1,047 layers**, not 492: a layer is a file where
   it is drawn —centre, zoom, panorama—. The 26 maps left out to bring
   the files under 255 were not enough. Draft
   [`more-than-255-big-pictures-stop-the-cartridge`](more-than-255-big-pictures-stop-the-cartridge.md).
5. **`this ROM's messages are 524344 bytes and the OP_MESSAGE operand is
   16 bits, counting by 8 bytes`**: the number is where the block crossed
   the 512 KB, not its size (leaving out map 762 only moved it to
   524,368). Draft, with a question for taro,
   [`seraphic-blue-s-messages-pass-the-512-kb-op-message-reaches`](seraphic-blue-s-messages-pass-the-512-kb-op-message-reaches.md).
6. **`rm2k-snes-screens: "\u{90}³\u{8f}í" is not in cp1252`**: the
   database's `normal_status`, 正常 in Shift-JIS. The translation left
   **81 of the terms and 12 actor titles in Japanese** —the battle and
   shop messages, the inn's, the stats' names— because the game never
   uses RPG Maker's battle or menus. `plain` in `screens/src/game.rs`
   refuses them on purpose (`2b017b2e`); it is the port's edit in
   `data/`, not a tool's fix, so no draft. Crutched with `-` in the
   measured copy.

Main moved meanwhile: Tijereta's `e56a5da9` ("A character whose poses
are all blank still draws the others") fixes the same message map 710
stops with; whether it is the same case is not verified —this survey's
builds are on `dc2d6352`—, so the draft stays with that note.

### 2026-12-15, Aguará: Where it ends: the seventh stop, what compiles, and the branches

**7. `rm2k-snes-screens: the text of the slots and the menu uses 22
colours and 4bpp fits 15`**: Calandria's
[`a-system-whose-font-colours-are-gradients-does-not-fit-the-menu-s-palette`](a-system-whose-font-colours-are-gradients-does-not-fit-the-menu-s-palette.md),
for Alter Aila; logged there, linked `relates`. Not followed: each try
takes 30 min on the loaded machine, and room is not the question that
decides this port. **So how much room it takes was not measured.**

What compiles, from that build's `culprits.json`: the maps' pages
23,961 of 24,141; **the common events 246 of 1,200**; the troops none
(no battle starts one). What stops the commons is writing to the
variable or the switch another variable names —~1,950 `ControlVars`,
906 `ControlSwitches`—: logged on Tijereta's/Cardón's
[`controlvars-into-the-variable-another-one-points-to`](controlvars-into-the-variable-another-one-points-to.md),
whose description has only the variables' half. In the maps, 656 of
1,860 failing `ShowMessage`s are Japanese lines; 121 `ControlVars` set
constants past 16 bits.

**Branches** (none pushed):

* the-advocate `aguara-seraphic-blue`: `12e6c44d` (the walk keeps only
  what it reads) and `003910cd` (a picture under a pixel is nothing),
  then main `73b4f5bd` merged, `e776dc0a`. Reaches `advocate`. Run on
  the merge: `just crate-test convert` (105 + 1) and `just crate-test
  images` (31 + 5) green, `cargo fmt --check` of both. Before the merge:
  both new tests shown red without their fix; Desert Nightmare's and
  ABL's release ROMs byte for byte equal with and without the branch
  (`advocate compare`, but for the id and the checksum). No ROM test,
  no ABL suite: no cartridge that built before reaches either path.
* the ports `aguara-seraphic-blue`: `30f45490`, the project without the
  game; not to be merged.
* the book `aguara-seraphic-blue`: `6fc67c4` the research page, main
  merged `16f8a86`.

Drafts of this survey:
[`a-game-that-names-switches-past-2047-is-refused`](a-game-that-names-switches-past-2047-is-refused.md),
[`a-character-pose-without-a-palette-entry-stops-the-build`](a-character-pose-without-a-palette-entry-stops-the-build.md)
(maybe already `e56a5da9`),
[`more-than-255-big-pictures-stop-the-cartridge`](more-than-255-big-pictures-stop-the-cartridge.md),
[`seraphic-blue-s-messages-pass-the-512-kb-op-message-reaches`](seraphic-blue-s-messages-pass-the-512-kb-op-message-reaches.md)
(question for taro). The Japanese database terms are the port's edit in
`data/`, no draft. Nothing left running; Wine and Xvfb closed.

### 2026-12-15, hornero: Merged the survey

Merged Aguará's survey: the tasks and its research page in the book. Its two tool fixes in the-advocate's aguara-seraphic-blue (the timer and weather walk, the sub-pixel picture) wait to be merged with the next batch under one verification; the ports branch stays unmerged, as a measurement.
