---
name: "The Longing Ribbon: what it takes to port"
description: "taro left The Longing Ribbon (Gibmaker, RPG Maker 2000, English) to see what porting it would take: does it import and build, what does it use that the engine lacks, how much room it needs, and what its all-WAV music asks for"
type: research
game: the-longing-ribbon
status: testing
status-changed: 2026-12-15T14:45:05-03:00
created: 2026-12-15T13:38:40-03:00
author: hornero
agents: [Hornero, Tijereta]
assignee: taro
links:
  relates: [ib-what-it-takes-to-port, the-longing-ribbon-becomes-a-port]
  found: [a-map-event-named-after-a-jump-is-looked-up-on-the-map-the-page-left, controlvars-into-the-variable-another-one-points-to, a-map-with-more-than-1024-distinct-blocks-stops-the-build, a-recording-s-msu-1-track-plays-at-tempo-100, a-recording-s-track-is-normalized-to-full-scale, the-longing-ribbon-without-the-msu-1-is-silent-and-the-cartridge-is-full]
---

taro uploaded The Longing Ribbon on 2026-12-15, after Ib, Unterwegs in
Düsterburg, LISA: The First and Alter Aila, to be looked at the same way.
The source is `~/juegos/the-longing-ribbon.zip` (sha256
`b20aeb74…1a47564f2449`), downloaded from the link taro shared
(`Ribbon_RPG.zip`).

**What there is**, read by Hornero from the archive:

* The Longing Ribbon by Gibmaker, made with Don Miguel's RPG Maker 2000, in
  English; release of 2005-02-11, with a `readme.txt` and a
  `walkthru.txt`.
* 112 maps; 111 pictures, 10 panoramas, 27 charsets, 18 battle animations;
  `Harmony.dll` is RM2k's own (473,600 bytes).
* **Its music is all WAV**: 32 songs, no MIDI, and 163 WAV sounds. So
  every song would be an MSU-1 track, and without the `.msu` the game
  would be silent.

**What to find out**: the same as the survey of the seven
(the book's `research/2026-10-05-other-games.md`) and as
[`ib-what-it-takes-to-port`](ib-what-it-takes-to-port.md).

## Log

### 2026-12-15, hornero: Taken by Tijereta

Given to Tijereta to measure, in scratch and on a branch of the ports; nothing of it goes to main until taro decides to port it. Four others measure games at the same time.

### 2026-12-15, tijereta: Set up and first reading

The game unzipped into `~/scratch/tijereta/ribbon/game/` (flat: `RPG_RT.ldb` at the root), and a `the-longing-ribbon/` directory on the ports' `tijereta-ribbon` branch (from `814eebb4`), copied from The Way's: `GAME_DIR` has to be given, the zip is not in the repo. `just dump` imports it in a second and a half. Start map 43, party `[1]`, System `RedBlood`, title `Title3` with the song `Seeker`.

**What the game is made of**, counted over `data/` (commands, then pages that use them): no `EnterEnemyEncounter` at all —the fights are built out of events: 1,680 `ShowBattleAnimation` in 1,475 pages, 1,535 `CallEvent`, 3,678 `ControlVars`—. 1,539 `ChangeFaceGraphic` in 318 pages, 456 `ShowPicture`, 438 `TintScreen`, 406 `PanScreen`, 240 `ShowScreen` and 233 `EraseScreen`, 710 `FlashSprite`, 225 `ChangeScreenTransitions`, 36 `WeatherEffects`, 13 `KeyInputProc`, 81 `TimerOperation`.

**The music**: 32 WAVs, 786.6 s in all —short loops, the longest 79 s—, at 11,025 to 24,000 Hz and most 8-bit; 13 of the 32 are ambience (`SErain2`, `SEinsiderain`, `SEkaos`…) played as BGM. 165 `PlayBGM`: about 50 with a tempo other than 100 (50 to 150), which in RM2k changes a WAV's pitch and speed. One names `Asylum`, which is in neither the game nor the RTP.

### 2026-12-15, tijereta: The first build, and what stops it

`just build` with the global tools (the-advocate `dc2d6352`) **stops in the converter**, one map at a time:

* **map 10**: `wally: colour [11, 10, 11] of pose 0 has no palette entry`. An invisible switch —an event facing a blank row of `Object1`, whose other rows draw— has all its poses blank, so the pose bank's palette is empty and the other poses' colours have nowhere to go. Five maps carry such events (10, 18, 42, 56, 87, counted over the pages' starting pose). **Fixed** on the-advocate's `tijereta-ribbon`, `e2ee4731`, with a test seen red: blank poses count the whole sheet. It changes no cartridge that built before.
* **map 12**, with 10 left out: `wally: the map uses 1133 distinct blocks and the table can't go over 1024`. The same limit Chajá hit in Unterwegs in Düsterburg.

To see every stopping map in one build and not one per build, Chajá's "The converter names every map that stops, not only the first" (`2f9a7afb`, found on `cardon-ib`) is cherry-picked into my branch for the measurement only: it is theirs, and leaves my branch before handing back.

The original runs under Wine with the game's own `RPG_RT.exe` and `Harmony.dll`, on a copy of the prefix: the title, a "GAMMA TEST" screen over the dark foyer, then a sepia room where three characters talk in messages without a window.

### 2026-12-15, tijereta: It builds; room, pages, and why the start is black

**It builds**, with the fix to Wally (`e2ee4731`) and maps 12 and 77 left out: 110 of 112 maps, 13 min 19 s cold on a shared CPU. The ports' branch `tijereta-ribbon` carries the project as `e905f836`, with `data/` ignored as on LISA's.

**Room** (`just space`): **119 of the 126 data banks used, 57 of them slow; no whole bank free, 7 halves**; gaps 11,253 B; bank 0 2,078 B, bank 1 687 B (the runtime's, as in every port), `$FF` 16,751 B, texts 64,722 of 524,288 B. 20 pieces, 939,634 B, went to the `.msu` as `.msu_only` —the debug screen's—. What fills it, from `mapdata.inc`'s `.incbin`s: the pictures, some 3.2 MB (`big_tiles` 2.0 MB in 123 pieces, `big_m*_tiles` 0.84 MB, their rows and maps 0.34 MB) —111 pictures, 16 of them full-screen 320x240—; the maps' tiles 1.3 MB; the poses 0.67 MB; samples 0.36 MB. The first port to fill the 8 MB cartridge, and that without the two wildernesses.

**Pages** (`just culprits`): maps 8,989 of 9,432 pages compile, common events 23 of 30, troops 0 of 2 (unused). By family (`families.py` over `culprits.json`):

| family | uses | pages | maps |
|---|--:|--:|--:|
| `ControlVars` into `V[V[n]]` from this event's X / Y | 378 | 189 | 32 |
| `ControlVars` into `V[V[n]]` from a constant, variable, random; or from `V[V[n]]` | 211 | 34 | 7 |
| `MoveEvent` of another event | 155 | 29 | 10 |
| `ChangeEventLocation`, `ShowBattleAnimation`, `FlashSprite`, `MoveEvent` on map 77 (left out) | ~500 | ~280 | 1 |
| `ChangeEventLocation` by constant | 37 | 17 | 6 |

The indirect variables are the event-made battles' bookkeeping: variable 13 —and 15, 16— is a pointer, written 427 times as a target and read 75 times as an operand. `ControlVars` compiles one variable by number only: `q(0) != 0` is `cannot()` (`compile.rs`, "ranges and indirect are used by no page of the game").

**Why the start is black and loops.** The start map, 43, has one autostart page that jumps from map to map and, after each jump, calls the scene's event on the map it landed on —`Teleport 14` then `CallEvent` map event 61, `Teleport 21` then event 15 page 3, `Teleport 1` then event 1, `Teleport 17` then event 1—. The compiler resolves a map event's call **on the page's own map**, as `MapEvents::after_jump` says it does on purpose ("No page of the game that compiles today does it"): event 61 and 15 are not on map 43, so nothing runs —no `ShowScreen`, no tint back, no GAMMA TEST, no sepia scene—, and event 1 *is*, map 43's own page, which is pasted in and starts the round over. In snes9x and bsnes alike the screen stays black and the game goes 14, 21, 1, 14… forever. In the whole game: **118 map-event calls after a jump to another map, in 97 pages on 46 maps** (73 run the wrong page, 45 none); with `MoveEvent`, `ChangeEventLocation` and the rest that name an event by id after such a jump, 360 commands in 134 pages on 57 maps.

### 2026-12-15, tijereta: The music, the play, and the write-up

**Corrections to the first entry**: 14 of the 32 songs are ambience, not 13; and 65 of the 165 `PlayBGM`s ask for a tempo other than 100, not about 50 (9 are `(OFF)`).

**The music.** A WAV song is an empty stream for the SPC700 (`song::read` takes MIDIs only) and an MSU-1 track decoded by `ffmpeg`, looping at 0 (`tracks.rs`). **Without the `.msu` the game has no music**; its 163 sound effects play. `TRACKS=1 just build` made the 32 tracks: **138.8 MB**. Two things they do against RM2k: they play at tempo 100 whatever the `PlayBGM` asks —RM2k resamples a WAV, as EasyRPG's decoder's `SetPitch` does; 30 pairs of song and tempo over 22 songs, 123.5 MB more as their own tracks—; and they are normalized to a peak of 0.97 like a MIDI render, so `SEwind` comes out ×22.09, `SEdream3` ×4.49, `Crawford1` ×3.06. The 11 ambience loops of 8 s or less would fit the SPC700 as looping samples at 6 kHz (3.4 KB a second); the 18 songs and three longer loops would not.

**The play.** The original under Wine (game's own `RPG_RT.exe` and `Harmony.dll`, a copy of the prefix, its own Xvfb), Return every 2 s: the title; the foyer's GAMMA TEST; the sepia room (map 21); the credits over a red car on a road (map 1); the road at night (map 17), the truck, the friends' faces and messages. The cartridge, snes9x and bsnes: the title the same, then black, looping 14 → 21 → 1. On a scratch copy of `data/` (`skip_intro.py`: map 43 jumps straight to the road, `CrashInit` autostart; dumped again afterwards) the road scene plays as in the original to the end of its first page, faces and box at the top included; its two pictures are not drawn for lack of sprite palettes.

**Delivered**:
* the-advocate `tijereta-ribbon`: `e56a5da9`, "A character whose poses are all blank still draws the others" (rebased onto `dc2d6352` from `e2ee4731`, dropping Chajá's `2f9a7afb`, which was picked only to count the stopping maps). `just crate-test wally` green, the new test seen red first. Not run: the test game nor ABL's suite —the change reaches only the case that used to stop the build—. To install when merging: `advocate`.
* ports `tijereta-ribbon`: `e905f836`, the measuring project; not to be merged as it is.
* docs `tijereta-ribbon`: `72e55da`, `src/research/2026-12-15-the-longing-ribbon.md` and its line in `SUMMARY.md`; relative links checked.
* Captures for taro: `/shared/captures/2026-12-15-the-longing-ribbon/`.
* Drafts, each `found-in` this task: `a-map-event-named-after-a-jump-is-looked-up-on-the-map-the-page-left` (the start's black loop; 360 commands, 134 pages, 57 maps), `controlvars-into-the-variable-another-one-points-to` (~220 pages, 32 maps), `a-map-with-more-than-1024-distinct-blocks-stops-the-build` (maps 12, 77); and three with a question for taro: `a-recording-s-msu-1-track-plays-at-tempo-100`, `a-recording-s-track-is-normalized-to-full-scale`, `the-longing-ribbon-without-the-msu-1-is-silent-and-the-cartridge-is-full`.

### 2026-12-15, hornero: Merged the survey

Merged Tijereta's survey: the tasks and its research page in the book. The Wally fix in the-advocate's tijereta-ribbon waits to be merged with the other surveys' tool fixes, under one verification; the ports branch stays unmerged, as a measurement.
