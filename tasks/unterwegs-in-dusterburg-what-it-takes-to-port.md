---
name: "Unterwegs in Düsterburg: what it takes to port"
description: "taro left Unterwegs in Düsterburg 1.3 in English (Grandy; Aranael's fan translation, RPG Maker 2000) to see what porting it would take: does it import and build, what does it use that the engine lacks, how much room it needs"
type: research
game: unterwegs-in-dusterburg
status: doing
author: hornero
agents: [Hornero, Chajá]
assignee: chaja
links:
  relates: [ib-what-it-takes-to-port]
  found: [unterwegs-in-dusterburg-a-map-past-1024-background-tiles-stops-the-build, unterwegs-in-dusterburg-a-pose-s-colour-without-a-palette-entry]
---

taro uploaded Unterwegs in Düsterburg on 2026-12-15, after Ib, to be looked
at the same way. The source is `~/juegos/unterwegs-in-dusterburg.rar`
(sha256 `3ccf9429…6179d7df`, the same as `/shared/juegos/UiDeng1_3.rar`).

**What there is**, read by Hornero from the archive:

* Version 1.3 of the English translation, an RPG Maker 2000 game by Ingmar
  "Grandy" Hahnemann, with battles.
* 356 maps; 338 songs, all MIDI except 5 WAVs; 309 sounds; 435 pictures;
  58 panoramas; 159 monsters; 98 battle animations; 76 face sets; all
  images PNG. `Movie/` is empty.
* Its `Harmony.dll` is RM2k's own (473,600 bytes). The `harmony.log` left
  beside it names Ineluki's v1.2 with KeySupport, from the author's
  machine. It ships `Font/RM2000.fon` and `RMG2000.fon`.

**What to find out**: the same as the survey of the seven
(the book's `research/2026-10-05-other-games.md`) and as
[`ib-what-it-takes-to-port`](ib-what-it-takes-to-port.md).

## Log

### 2026-12-15, hornero: Taken by Chajá

Given to Chajá to measure, in scratch and on a branch of the ports; nothing of it goes to main until taro decides to port it. Cardón is measuring Ib at the same time.

### 2026-12-15, Chajá: Imported; the switches stop the build

Unpacked with `7z x` into `~/scratch/chaja/uid/game/uid` (the folder in the archive, `UiD eng 1_3`, renamed without spaces). A project on the ports' `chaja-uid` branch, `unterwegs-in-dusterburg/`, copied from The Way's: start map 41 (the tree's start), `fallback_backdrop = "1-wahn-ani-1"`, the stock ExFont, the empty case. Its `GAME_DIR` names the unpacked copy; the archive is not in the repo.

**`just dump` imports it whole**: 2,042 files, 356 maps, in two seconds.

**`just build` stops at once**: `the game names switch 4002 and the ROM's table holds 2048`. The game reads 2,503 different switches —page conditions, branches, common events' triggers—, 1,279 of them past 2047, from 249 maps and common events, the intro (map 41) among them; seven of its nine parallel common events hang on one past 2047. Compacting them would not do: 2,615 named. Its 320 variables are under `VAR_SLOT_MAX`.

The cap was one byte in one table: `compar_table` kept the byte of the switch table a parallel common event's switch is in in a byte. Every other reader —`switch_on`, `set_switch`, the troop pages, the custom menu, the debug screen, the save— already indexes it at sixteen bits. Fixed on the-advocate's `chaja-uid`: the byte a word (`COMPAR_ENTRY` 7), `SWITCH_TABLE_MAX` RM2k's 5000, with a test each, seen red. It moves every ROM with a parallel common event by a byte per entry.

### 2026-12-15, Chajá: Map 200 stops Wally; the original under Wine

With the switch table widened (the-advocate `fa416e60` on `chaja-uid`), the build goes past the events and stops in Wally: `map 200: wally: the picture needs more than 1024 distinct tiles; a tilemap entry has ten bits for the tile number` (map 200, KLIPPING, 80x33). Excluded, the next build stops on map 216 (55x60) the same way. A cold build is twenty minutes, a cached one five.

Every map is converted before the first stop is said, so the converter now names every map that stops, not only the first (`every_map_that_stops` in `maps.rs`, with its test): a game with many such maps no longer takes a build per map to find them.

The original runs under Wine with its own `RPG_RT.exe` (2000, 2004) and its own `Harmony.dll`, in a copy of the prefix in `~/scratch/chaja/uid/wine/`, on its own Xvfb. It needs no RTP (`FullPackageFlag=1`). New Game asks three questions over a picture of the three heroes —movement speed, "Measure time with clock?", "Play Intro?"— and then the intro plays on its own: pictures over a storm, Lazalantin and Rank on the castle wall with faces in the boxes, flashes, a credits roll over the cliffs.

### 2026-12-15, Chajá: Four maps stop Wally, and map 2 has no room for the window

With every Wally stop named (the-advocate `46928dec`), the first full sweep says four maps stop there: 200 (KLIPPING, 80x33) and 216 (zeitreise, 55x60), `the picture needs more than 1024 distinct tiles`; 246 (Zanns Zimmer) and 266 (Mutter mit Kind), `colour [r, g, b] of pose N has no palette entry` in `pose_tiles` (`wally/src/sprites/character.rs`) —a character's pose whose colour the palette built from its other poses never mapped—. A ChipSet variant of 216 repeated its stop: said once now.

Excluded, the build goes on to the next stage and stops on **map 2, Krötenwald**, the forest beside where the player first walks (map 1, Die Ostmark): `this map can't carry a message window: it spends 596 background tiles, 862 sprite tiles and 149 upper tiles`. With `baked_events` and `decorative_events` on —what ABL and Vampires Dawn use, and what 45 maps past the 120 events ask for— it is 625, 734 and 161, and still stops. That stage went map by map and stopped at the first; it keeps going now too (`0bf2118c`), so the next build names them all.

The intro, traced by its teleports: 41 (Intro) to 6, 16, 17 and the castle scenes; the player first walks on 1 (Die Ostmark), whose neighbours are 2, 4 (Gasthaus) and 7 (Dankwarts Hof).
