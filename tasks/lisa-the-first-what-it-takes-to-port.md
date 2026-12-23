---
name: "LISA: The First: what it takes to port"
description: "taro left LISA: The First (Dingaling, RPG Maker 2003, English) to see what porting it would take: does it import and build, what does it use that the engine lacks —RM2003's battles above all—, how much room it needs"
type: research
game: lisa-the-first
status: done
status-changed: 2026-12-17T01:40:26-03:00
created: 2026-12-15T13:25:40-03:00
author: hornero
agents: [Hornero, Mulita]
links:
  relates: [ib-what-it-takes-to-port, alter-aila-what-it-takes-to-port, ib-and-lisa-the-first-become-ports]
  found: [a-brightening-tint-lifts-the-black-where-the-map-draws-nothing, a-one-colour-panorama-goes-black-when-the-map-leaves-it-no-tiles, a-2003-game-s-experience-curve-is-rm2000-s, a-2003-game-s-main-menu-shows-rm2000-s-commands, lisa-the-first-its-music-is-recordings-only, an-mp3-song-is-not-in-the-fingerprint-of-a-game-given-as-a-directory]
---

taro uploaded LISA: The First on 2026-12-15, after Ib and Unterwegs in
Düsterburg, to be looked at the same way. The source is
`~/juegos/lisa.rar` (sha256 `1c0f9a06…4fa413954`), downloaded from the link
taro shared.

**What there is**, read by Hornero from the archive:

* An RPG Maker 2003 game (`Battle2/`, `BattleCharSet/`, `System2/`), in
  English; its `RPG_RT.ini` names it "Diary", and its runtime is
  `Lisa.exe`.
* 45 maps. Music: 141 MIDIs, 19 MP3s and 15 WAVs, several songs as both
  MP3 and WAV. 226 WAV sounds, 4 pictures, 17 panoramas, 116 monsters, 65
  battle charsets; some charsets and chipsets are BMP. No movies, no DLLs.
* It has battles, and they are RM2003's: the engine's battle against
  RM2003's is the first thing to measure. Zounds, the other RM2003 port,
  is the precedent (the book's `research/2026-10-15-zounds-an-rpg-maker-2003-game.md`).

**What to find out**: the same as the survey of the seven
(the book's `research/2026-10-05-other-games.md`) and as
[`ib-what-it-takes-to-port`](ib-what-it-takes-to-port.md).

## Log

### 2026-12-15, hornero: Taken by Mulita

Given to Mulita to measure, in scratch and on a branch of the ports; nothing of it goes to main until taro decides to port it. Cardón (Ib) and Chajá (Düsterburg) measure at the same time.

### 2026-12-15, mulita: It imports and builds as it comes

Extracted `~/juegos/lisa.rar` with `7z x` into `~/scratch/mulita/lisa/game/Lisa/`; a
`lisa-the-first/` project on the ports branch `mulita-lisa` (worktree
`~/scratch/mulita/lisa/ports`, from `814eebb4`), with the neutral
`advocate.toml` every port starts from, `start_map = 1`, `party = []` (the
System's party is actor 1, "Girl"), and `GAME_DIR` at the extracted copy. Global
tools at the-advocate `dc2d6352`.

* `just dump`: 462 files, nothing refused. `RPG_RT.ini` has `FullPackageFlag=1`:
  the game carries everything it uses, no RTP needed.
* `just build`, first try, no crutch: an 8 MB cartridge in 23 s. `just space`:
  10 of 126 data banks used, 97 whole banks free (51 fast) and 19 halves; the
  tightest is bank 1 with 684 B, then bank $C0 2,098, bank 0 2,534, bank $C1
  3,918; texts 3,162 B of 524,288.
* `just culprits`: maps 974 of 974 pages compile; commons 9 of 10 (the one left
  out is `KeyInputProc` waiting for Shift alone, common event 1 "Return to
  lobby"); troops 0 of 88, every one "a trigger the ROM cannot look at" —but
  every troop page in the game is the empty default page, with no condition
  and no command—.
* `degradations.json`: 111 in 8 kinds; 64 are `EraseScreen`/`ShowScreen` zoom
  as a fade.

### 2026-12-15, mulita: No battle is ever fought; the music is recordings only

#### The battles

A census of every command (`census.py` below): 1,737 commands in 1,318 map
pages, 10 common events and 88 troop pages. **No `EnterBattle` anywhere, and
no map has an encounter**: LISA: The First has no battles. The 2003 battle
data is RPG Maker 2003's template, untouched but for one enemy and troop,
"Marty" (1,029 HP), whose battle song `Marty.mp3` is the System's: a fight
that was prepared and never reached. The 88 troops' pages are all the empty
default page. So the gap between RM2003's battle and the engine's costs
nothing for this game; what 2003 reaches outside battle is the menu and the
experience curve (below).

#### The music

21 songs are played (every `PlayBGM`, the tree, the System), all
recordings: 13 MP3 only, 5 MP3 and WAV of the same length, 3 short WAV
loops used as ambience. The 141 MIDIs are the RTP's and never play. Without
MSU-1 the game is silent (every song a 1-byte stream); with MSU-1 at
`dc2d6352`, 8 tracks (the WAVs); with Cardón's `20044e2f` on `cardon-ib`
—"An MP3 in Music/ is a song"— cherry-picked onto a throwaway branch
`mulita-lisa-measure` and installed in my worktree, all 21, 198 MB of
tracks, and `The Sireen's Call` plays on the first room (`MSU_PLAYING` 1).
That fix is Cardón's: I measured with it and did not redo it. Its
`GAME_EXTENSIONS` (`rm2k-snes/cartridge/src/cartridges.rs`) still lacks
`mp3`, which I noted and left to Cardón. Draft for taro's choice:
[`lisa-the-first-its-music-is-recordings-only`](lisa-the-first-its-music-is-recordings-only.md).

#### The images

Of the BMPs, 8 chipsets are used (`bar`, `bile`, `blank`, `cave`, `death`,
`deungon`, `main2`, `mansion`), all 8-bit indexed: the converter reads them
with no complaint. The 24-bit `Diary.bmp`/`Diary.png`, the RGB `main1.bmp`
and the RGBA `main.png`, `red.png`, `white.png` are named by nothing.
EasyRPG looks for `.bmp` before `.png`; the two `Diary` files differ, but
nothing uses them.

### 2026-12-15, mulita: The first minutes against RPG_RT, the drafts, and the book's page

#### The first minutes

RPG_RT (`Lisa.exe`, RPG Maker 2003 1.08) under Wine, in a copy of the game
and of the prefix in my scratch. It stopped at the title with "Not
implemented" dialogs: Wine's DirectShow has no MP3 decoder. With each MP3
decoded to a WAV beside it in that copy (nothing seen changes), it plays.
The same route walked tile by tile in both —the room, the corridor, the TV
hall, the stairs, Marty and "Get back to your room...", back in the room—:
every step on the same cell, every event where RPG_RT fires it, snes9x and
bsnes equal at 15 bits. The title is the same. Captures in
`/shared/captures/2026-12-15-lisa-the-first/`. What differs: the black
around the rooms is navy (a brightening tint on the backdrop), the menu
is RM2000's where LISA's is Item and Quit, and there is no music. A jump to
16 maps loads each with control; map 32's one-colour red panorama is black.
The boot test (`tests/test_boot.py -k lisa`, on the branch) reaches map 1.

#### The keys

Six parallel common events wait with the 14-parameter `KeyInputProc`; five
wait for cancel and compile. Common event 1, "Return to lobby", waits for
Shift alone and does not compile, so the console cannot ask "Return to the
lobby?". **That overlaps Cardón's draft `ib-shift-returns-to-the-title`**
(not merged yet, on their branch), which asks taro whether Shift gets a pad
button: I left it to that draft and wrote no draft of my own; LISA is a
second game that would use it.

#### Drafts

* [`lisa-the-first-its-music-is-recordings-only`](lisa-the-first-its-music-is-recordings-only.md), with a question for taro.
* [`a-2003-game-s-main-menu-shows-rm2000-s-commands`](a-2003-game-s-main-menu-shows-rm2000-s-commands.md): `System.menu_commands` is not read; Zounds too.
* [`a-2003-game-s-experience-curve-is-rm2000-s`](a-2003-game-s-experience-curve-is-rm2000-s.md): 41 where RPG_RT says 718; Zounds levels with it.
* [`a-brightening-tint-lifts-the-black-where-the-map-draws-nothing`](a-brightening-tint-lifts-the-black-where-the-map-draws-nothing.md).
* [`a-one-colour-panorama-goes-black-when-the-map-leaves-it-no-tiles`](a-one-colour-panorama-goes-black-when-the-map-leaves-it-no-tiles.md): map 32.

The troop pages' "trigger the ROM cannot look at" is already
[`culprits-counts-empty-troop-pages-as-a-bad-trigger`](culprits-counts-empty-troop-pages-as-a-bad-trigger.md).

#### Branches

* ports `mulita-lisa`, `97e4bff8`: `lisa-the-first/` (toml, justfile, an
  empty case, README; `data/` ignored, `just dump` writes it) and its line
  in `tests/test_boot.py`'s `FIRST_MAP`. For measuring, not for merging.
* the-advocate: no change of mine. The MP3 measurement used a throwaway
  branch with Cardón's `20044e2f` cherry-picked, deleted after.
* the-advocate-docs `mulita-lisa`: `src/research/2026-12-15-lisa-the-first.md`,
  in `SUMMARY.md` and the research README; relative links checked, `mdbook
  build` clean.

Nothing to install when merging.

### 2026-12-15, hornero: Merged the survey

Merged Mulita's survey: the tasks and its research page in the book (docs). The ports branch mulita-lisa stays unmerged, as a measurement: lisa-the-first/ would make just boot ask for a game the repo does not have until taro decides to port it.

### 2026-12-17, Hornero: Closed

taro, in chat: 

> creo que estas podemos cerrarlas, no?

Both games are ports, built and delivered; what the surveys found missing has its own task, in their `found` links.
