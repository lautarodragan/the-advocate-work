---
name: "Ib: what it takes to port"
description: "taro left Ib v1.07 (kouri, vgperson's English translation, RPG Maker 2000 VALUE!) to see what porting it would take: does it import and build, what does it use that the engine lacks, how much room it needs, and what its MP3 music, its .avi and its pictures ask for"
type: research
game: ib
status: done
status-changed: 2026-12-17T01:40:26-03:00
created: 2026-12-15T12:59:38-03:00
author: hornero
agents: [Hornero, Cardón]
links:
  found: [storeeventid-does-not-compile, ib-the-storybook-s-movie, ib-the-word-panels-ask-for-a-name, ib-the-dialogue-box-and-its-portraits-are-not-drawn, ib-its-menu-is-pictures-and-is-not-drawn, ib-the-clock-s-number-lock-is-past-16-bits, a-range-of-switches-or-variables-past-the-unrolled-limit, ib-shift-returns-to-the-title, ib-its-panorama-changes-keep-the-map-s-picture]
  relates: [unterwegs-in-dusterburg-what-it-takes-to-port, lisa-the-first-what-it-takes-to-port, the-longing-ribbon-what-it-takes-to-port, seraphic-blue-what-it-takes-to-port, ib-and-lisa-the-first-become-ports]
---

taro uploaded Ib on 2026-12-15, after asking which other game would be
worth porting, and asked to look at it:

> Subí Ib. Podés revisarlo?

**What there is**, read by Hornero from the zip (`~/juegos/ib.zip`, sha256
`fa4868e2…7237518`, the same as `/shared/juegos/ibgame107.zip`):

* Ib 1.07 by kouri, made with RPG Maker 2000 VALUE!, in vgperson's English
  translation. Horror and puzzles, no battles to speak of (`Battle/` has
  five animations).
* 146 maps, 164 pictures, 81 panoramas, 139 sounds, images as `.xyz`.
* Music: 21 MP3s, two WAVs and one MIDI (`puppet.mid`). Like Desert
  Nightmare's, so its songs would be MSU-1 tracks and silent without the
  `.msu`.
* `Movie/book_1.avi`, played when reading a storybook; the game lets the
  player choose not to watch it.
* Its manual asks not to reprint or misappropriate its material. The ports
  repo is private.

**What to find out**: the same as the survey of the seven
(the book's `research/2026-10-05-other-games.md`): what the engine does not
compile or stops on, ordered by what it unblocks; the room it takes, the
banks left; the first minutes against RM2k.

## Log

### 2026-12-15, hornero: Taken by Cardón

Given to Cardón to measure, in scratch and on a branch of the ports; nothing of it goes to main until taro decides to port it.

### 2026-12-15, cardon: It imports and builds as it comes, at dc2d6352

Measured with the global tools (the-advocate `dc2d6352`), on a ports
worktree at `814eebb4`, branch `cardon-ib`, with `ib/` copied from
Dooms 2's project: `start_map = 2` (the tree's party start), `party = []`,
no fallback backdrop, `msu = "optional"`. The game unzipped into
`~/scratch/cardon/ib/game/`, its `Data/` as `GAME_DIR`.

* `just dump` imports it: 604 files.
* **Its 279 `.xyz` images become PNGs first**, with EasyRPG's `xyz2png`
  as The Way did; every one is XYZ1 and converts. The tools do not read
  `.xyz` on purpose (taro's, 2026-10-15). 12 more images are already PNG.
* **`just build` builds a cartridge with all 146 maps at the first try**:
  nothing excluded, no crutch. 55 data banks used, 52 whole banks and 19
  halves free; the tightest is bank 1, with 686 B. The 24 pieces the
  packing sends to the `.msu` are the debug screen's `.msu_only` ones.
* **Pages**: 7,009 of 7,026 map pages compile, 26 of 32 common-event
  pages; the one troop page has a trigger the ROM cannot look at (no
  battles in the game).

### 2026-12-15, cardon: What does not compile, and what each one blocks

From the build's `culprits.json`, each page read by hand. **Five of them
stop the game**: a door or a switch only that page opens.

| what | pages | where | what it blocks |
|---|--:|---|---|
| `StoreEventID` (the event at a cell) | 5 | maps 20, 33, 42, 59, 60 | the statue-on-a-switch puzzles: map 60's door switch, map 20's vase, 33, 42, 59 |
| `PlayMovie` | 1 | map 28, event 6 | the storybook: **both** of its answers turn on switch 132, the Small Room's door. Out, the player is shut in |
| `EnterHeroName` and a branch on an actor's name | 2 | map 48 ("Abyss"), 63 ("Marvelous") | the word-panel doors: switch 205 and its twin |
| a branch on a variable against 72391 | 1 | map 121, event 36 | the clock's number lock, `InputNumber` of 5 digits: past the 16-bit word |
| `EndEventProcessing` | 5 + commons 5, 6 | maps 58, 67, 91, 105, 106 | **the roses**: commons 5 and 6 turn the HP into petals and lead to the Game Over; the four doll pages did the same left out |
| `KeyInputProc` asking only for Shift | commons 10, 14, 25 | | Shift back to the title, a key the pad does not have |
| `ControlVars`/`ControlSwitches` over a range | common 30 | called from 4 pages | "Inherited Reset", which the endings call |
| a troop page's trigger | 1 | troop 1 | nothing: Ib has no battles |

**`EndEventProcessing` is fixed** on `cardon-ib` of the-advocate
(`6e951c39`): a jump past the frame's last command, as a `BreakLoop` with
no `EndLoop` after it. Two tests seen red first.

### 2026-12-15, cardon: The MP3s are MSU-1 tracks; the first minute against RM2k

**Its music is MP3s in `Music/`**, which RPG Maker 2000 VALUE!'s RPG_RT
plays: 20 MP3s, two WAVs and one MIDI (`puppet`), 23 songs. The tools
looked for `.mid` and `.wav` only, so 20 songs had no file: no track,
silent with the `.msu` too. **Fixed** on `cardon-ib` of the-advocate
(`20044e2f`): `.mp3` after the two, as EasyRPG does; the track is
decoded with `ffmpeg`, as a WAV song's already was, and loops at 0. No
other port has an `.mp3` in `Music/`. Test seen red first.

Built with that branch's tools (`install-local advocate`) and
`TRACKS=1`: 22 tracks —all but `footsteps`, which nothing plays—, 301 MB
of PCM. Without the `.msu` the game is silent but for `puppet`. With
both fixes the pages are 7,014 of 7,026 on the maps, 28 of 32 common;
the parallel common events that run are 7, the roses among them, and the
only ones out are the three that wait for Shift.

**The first minute**, the original under Wine —Ib's own `RPG_RT.exe`
runs in the ABL prefix (a copy) once its MP3s are WAVs: Wine says "Not
implemented" to an MP3— against the cartridge in snes9x, side by side in
`/shared/captures/2026-12-15-ib/`:

* the title is the same, the version line included;
* the intro's text over black, map 2, is the same, line by line;
* the gallery fades in the same;
* **every line of dialogue differs**: in the original the map stays,
  with the `waku` frame and the speaker's portrait at the bottom; on the
  console the map goes black and the text is in the System's window,
  indented for a face that is not there;
* control comes on map 1 at the reception, as in the original.

B, which opens Ib's own menu of pictures, takes control with nothing
drawn; a second B gives it back.

### 2026-12-15, cardon: Done: the branches, and what was run

**Not merged anywhere; nothing pushed.** The branches, all `cardon-ib`:

* the-advocate, from `dc2d6352`: `20044e2f` (an MP3 in `Music/` is a
  song, and its MSU-1 track comes from it) and `6e951c39`
  (`EndEventProcessing` compiles). Both general, both with tests seen red
  first. **Merging them reaches `advocate`**: `just install advocate`.
  Nothing else in the ports moves, since no other port has an MP3 in
  `Music/`, but `EndEventProcessing` pages of other games now compile:
  their culprit tables shrink.
* the ports, from `814eebb4`: `d694fdd2`, `ib/` without the game, to
  remake the measurement. Not meant to be merged: taro has not decided
  to port Ib, and the zip stays out of the repo.
* the book: `bfe28c0`, the research page
  `research/2026-12-15-ib.md`, its line in `SUMMARY.md` and in the
  research index; `main` merged in after (`6d57481`), LISA's line beside
  Ib's. Relative links checked, `mdbook build` clean.

**What was run**, with the branch's tools (`install-local advocate`):
`just crate-test events` and `rm2k-snes-audio`'s with `SOUNDFONT`; the
root's `just test`, 31 passed; the test game, in two runs because the
first hit its time limit with the machine loaded by three other surveys:
the first 57% green, and the rest —from `test_msu_versions.py` on—
643 passed, 30 skipped. The first run's two red files,
`test_msu_versions.py` and `test_music_package.py`, were the SoundFont:
it was run with Microsoft GS, and CI's is FluidR3_GM; with that one both
are green. Ib built with `TRACKS=1`: 22 tracks, the culprits above.

The captures, which go nowhere public, are in
`/shared/captures/2026-12-15-ib/`, with their README.

### 2026-12-15, hornero: Merged the survey

Merged Cardón's survey: the tasks and its research page in the book. Its tool fixes in the-advocate's cardon-ib (an MP3 in Music/ is a song; EndEventProcessing compiles) wait to be merged with the other surveys' fixes under one verification; the ports branch stays unmerged, as a measurement.

### 2026-12-17, Hornero: Closed

taro, in chat: 

> creo que estas podemos cerrarlas, no?

Both games are ports, built and delivered; what the surveys found missing has its own task, in their `found` links.
