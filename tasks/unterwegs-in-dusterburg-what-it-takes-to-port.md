---
name: "Unterwegs in Düsterburg: what it takes to port"
description: "taro left Unterwegs in Düsterburg 1.3 in English (Grandy; Aranael's fan translation, RPG Maker 2000) to see what porting it would take: does it import and build, what does it use that the engine lacks, how much room it needs"
type: research
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-16T11:02:21-03:00
created: 2026-12-15T13:00:32-03:00
author: hornero
agents: [Hornero, Chajá]
assignee: taro
links:
  relates: [ib-what-it-takes-to-port]
  found: [unterwegs-in-dusterburg-a-map-past-1024-background-tiles-stops-the-build, unterwegs-in-dusterburg-a-pose-s-colour-without-a-palette-entry, unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram, unterwegs-in-dusterburg-more-than-255-big-pictures, unterwegs-in-dusterburg-a-band-past-bg2-s-reach-on-map-56, unterwegs-in-dusterburg-a-map-that-substitutes-more-than-16-blocks, unterwegs-in-dusterburg-the-debug-screen-s-windows-do-not-fit, unterwegs-in-dusterburg-a-band-of-more-than-255-cells-stops-the-build, unterwegs-in-dusterburg-the-message-window-is-two-pictures, unterwegs-in-dusterburg-the-music-s-sounds-pass-one-bank, unterwegs-in-dusterburg-change-face-graphic-in-troop-pages, unterwegs-in-dusterburg-the-game-does-not-fit-the-cartridge, unterwegs-in-dusterburg-the-first-question-shows-other-text-and-loops, unterwegs-in-dusterburg-the-msu-sound-effect-tables-pass-a-bank]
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

### 2026-12-15, Chajá: The stops after the VRAM ones, one per build

The next build named fifteen maps that stop for VRAM (draft [`unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram`](unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram.md)), 2 and 4 beside the first map and 17 in the intro among them. Excluded, the stops come one at a time, each a build of five to fifteen minutes with the machine shared:

* map 56, Schlucht: `a band's tile 256 of the sprite bank is past BG2's reach in layout WINDOW_ABOVE` (draft [`unterwegs-in-dusterburg-a-band-past-bg2-s-reach-on-map-56`](unterwegs-in-dusterburg-a-band-past-bg2-s-reach-on-map-56.md));
* the whole game: `the maps show more big pictures than the 255 the cartridge's table names`; a throwaway count gives some 440 over 141 maps. Nine cutscene maps out —353, 351, 350, 255, 325, 354, 202, 289, 208— and it goes through (draft [`unterwegs-in-dusterburg-more-than-255-big-pictures`](unterwegs-in-dusterburg-more-than-255-big-pictures.md));
* maps 36, 157 (and 35 by a count of the data): more than `SUB_MAX`'s 16 substituted blocks (draft [`unterwegs-in-dusterburg-a-map-that-substitutes-more-than-16-blocks`](unterwegs-in-dusterburg-a-map-that-substitutes-more-than-16-blocks.md));
* the debug screen, which The Way's toml had on: `the debug screen's windows take 390 tiles and BG2 names 256` (draft [`unterwegs-in-dusterburg-the-debug-screen-s-windows-do-not-fit`](unterwegs-in-dusterburg-the-debug-screen-s-windows-do-not-fit.md)); off for the rest of the survey;
* `Backdrop/duesterburg1.xyz: not a PNG`: 25 backdrops are `.xyz`, which the tools do not read on purpose. Converted in the branch's `data/` with EasyRPG's `xyz2png`, as The Way's port did; 4-gang and xelram-villa already carry a PNG, which RPG_RT reads first, and keep it.

On the way the converter also warns: troop 99 has 10 members and a battle holds 8; backdrop `battlelair` is neither in the game nor in the RTP; common events 6 and 13 do not compile.

### 2026-12-15, Chajá: The window pictures, and a stale HP check

* `map 14: too many objects`, and 22, and thirteen more by the converter's log, and 190: the game's window pictures, `xrahmen` and `xfarbe`, go as a band of BG2 of 392 to 430 cells, and a picture's entry counts its objects in a byte (draft [`unterwegs-in-dusterburg-a-band-of-more-than-255-cells-stops-the-build`](unterwegs-in-dusterburg-a-band-of-more-than-255-cells-stops-the-build.md)). On some 280 other maps the same pictures, shown by common events, are not drawn at all: no VRAM layout fits them.
* `actor 7 has 757 HP and the ROM's healing computation is sized for 655`: a whole-game stop, and a stale one —both of the ROM's healings stopped overflowing, the battle's on 2026-10-04 (`ea6a6bc1`)—. Fixed on the-advocate's `chaja-uid`, `5d96b882`, with `just crate-test mapdata`; it changes no ROM that built.

On the way, `culprits.json` from the build that stopped at map 14 (all maps converted): 28,519 of 29,005 map pages compile and 121 stop whole; 200 of 866 troop pages, of which 1,348 `ChangeFaceGraphic` in battle are the culprit of most; 109 of 115 common event pages.

### 2026-12-15, Chajá: It builds with the MSU-1 required, and stops at its first question

**It builds, with crutches.** After the HP fix the converter stopped at `the music's sounds go over one bank: 76884 B` (draft [`unterwegs-in-dusterburg-the-music-s-sounds-pass-one-bank`](unterwegs-in-dusterburg-the-music-s-sounds-pass-one-bank.md)): in a retouched copy of the game, `~/scratch/chaja/uid/game/uid-retouched`, the 23 MIDIs with the most distinct notes, none on the first maps, are `Inn1.mid` (18 left it at 65,724 B). Then the packing: `the data does not fit: a piece of 3337 bytes needs a new bank, and the 126 banks the cartridge has for data are taken` —the `.block`s add up to 14.8 MB— (draft [`unterwegs-in-dusterburg-the-game-does-not-fit-the-cartridge`](unterwegs-in-dusterburg-the-game-does-not-fit-the-cartridge.md), a question for taro). With `msu = "required"` the assembler stopped at `MSU_MISSING does not have a bit for every song`: 150 songs, 128 bits. Fixed on the-advocate's `chaja-uid`, `bf44ca63`, 256 bits.

With 308 of 356 maps (48 left out), `just space`: 126 of 126 data banks, none free, 1,635 pieces and 8,369,497 B in the `.msu`; bank 0 2,091 B, bank 1 155 B (the tightest), BSS 17 B, texts 364,868 B of 524,288.

**It does not play past its first question** (draft [`unterwegs-in-dusterburg-the-first-question-shows-other-text-and-loops`](unterwegs-in-dusterburg-the-first-question-shows-other-text-and-loops.md)): snes9x, the ports' harness, A every 8 ticks for 30,000 ticks and then by hand every 60. The options of "Movement Speed" show pieces of other messages, A never moves the page, and the question opens again on map 41. Captures in `~/scratch/chaja/uid/caps/play-snes9x/` and `caps/q1/`.

`culprits.json` of the build: maps 28,519 of 29,005 pages compile; troops 200 of 866, `ChangeFaceGraphic` the culprit on 570 (draft [`unterwegs-in-dusterburg-change-face-graphic-in-troop-pages`](unterwegs-in-dusterburg-change-face-graphic-in-troop-pages.md)); commons 109 of 115. And the game's dialogue box is two pictures from common events 34-41, 3,909 calls, not drawn on about 280 maps (draft [`unterwegs-in-dusterburg-the-message-window-is-two-pictures`](unterwegs-in-dusterburg-the-message-window-is-two-pictures.md)).

### 2026-12-16, Chajá: Main merged, the branch verified, the book's page

The host ran out of RAM on 2026-12-15 and killed the first run of the test game and a build; both were run again, one at a time.

With the-advocate's local `main` (`051ba587`) merged into `chaja-uid`, `e53e40b6`, and installed locally: `just crate-test mapdata` and `events` green; `just test` 36 passed; `just test-game -n 4` (SOUNDFONT FluidR3_GM) 1,773 passed, 2 failed, both in `test_retro.py` —`test_bsnes_skipping_leaves_the_same_console` and `test_a_bsnes_console_hears_only_its_own_audio`, which came with main that day (`5ebb168f`, `6a978b2c`) and ask for a bsnes core with `bsnes-audio-queue.patch`; the installed core is from 2026-12-15 09:19—. ABL's suite was not run: the switch table's new `compar_table` entry is covered by the test game alone.

With that main, maps 246 and 266 go through Wally (Tijereta's `e56a5da9`): their draft closed. And the build stops earlier than before, at `the .msu sound effect tables go over a bank: 94546 B`, with 246 and 266 in or out (draft [`unterwegs-in-dusterburg-the-msu-sound-effect-tables-pass-a-bank`](unterwegs-in-dusterburg-the-msu-sound-effect-tables-pass-a-bank.md)); not bisected. The room and the first minutes were measured with `bf44ca63`.

The book's page, `src/research/2026-12-15-unterwegs-in-dusterburg.md` on the docs' `chaja-uid` (`f4130a1`). The ports' project on the ports' `chaja-uid` (`29ed2de4`, main merged in `c85f8ca7`), without `data/` and with no default `GAME_DIR`: its README says how to remake both, the retouched songs included. Nothing left running.

### 2026-12-16, Hornero: Merged and verified

Chajá's four general fixes are merged into main: the-advocate c4dc5f6c. Verified on the merged tree, with Tijereta's, Calandria's and Chajá's branches together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1804 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). The book's research page is merged too. The ports' project stays on the ports' chaja-uid branch and is not merged, as the page says: the root's just build builds every directory with an advocate.toml, and this one does not build.
