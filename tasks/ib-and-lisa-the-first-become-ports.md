---
name: "Ib and LISA: The First become ports"
description: "Both surveys built a cartridge as the game comes; taro asked for builds to play, so each becomes a port in the-advocate-ports like the others: its .zip in its directory, its data/ dumped, in the root's build, boot tests and deliveries"
type: feature
status: done
status-changed: 2026-12-17T01:40:26-03:00
created: 2026-12-16T16:47:20-03:00
author: taro
agents: [Hornero, Mulita]
links:
  relates: [ib-what-it-takes-to-port, lisa-the-first-what-it-takes-to-port, an-mp3-song-is-not-in-the-fingerprint-of-a-game-given-as-a-directory]
---

**Why**: Cardón's survey of Ib and Mulita's survey of LISA: The First
both built a cartridge the first time, with no crutches. They are the
only surveyed games that do. taro asked to play them, and the only way
a game reaches `/shared/builds/` is as a port.

**Where they start**:
- The survey projects are on the ports' branches `cardon-ib` (`d694fdd2`)
  and `mulita-lisa` (`97e4bff8`). Each one has no game and no `data/`.
- The games: `~/juegos/ib.zip` (also `~/scratch/hornero/ib/ibgame107.zip`)
  and `~/juegos/lisa.rar`. The ports keep each game as `<port>.zip` in its
  directory, so LISA's `.rar` has to be repacked as a zip. Extract it
  into an empty directory of its own and run nothing from it.

**Done when**: each one is a port like El Dorado or The Way.
- Its `.zip` sits in its directory, and the `justfile` points `GAME_DIR`
  at it.
- Its `data/` was dumped with `just dump`.
- It is in `tests/games.py` and in the root's `just build`, `just boot`
  and `just deliver`.
- It has a README.
- It has an entry in the book, under `src/ports/<game>/`.
- Its known issues are taken from its survey: what the survey found and
  what is seen.

## Log

### 2026-12-16, Hornero: Taken for Mulita

taro, in chat, when asked whether to add Ib and LISA: The First as ports and deliver their builds:

> Dale

### 2026-12-16, Mulita: Both games in their directories, dumped

Worktrees `~/scratch/mulita/ports-new/ports` and `…/docs`, branch
`mulita-new-ports` from ports `9d9d0ccd` and docs `79d708a`; global tools,
the-advocate `c4dc5f6c`, which already carries Cardón's two survey fixes
(an MP3 in `Music/` is a song; `EndEventProcessing` compiles).

* `cardon-ib` and `mulita-lisa` merged into the branch, as the start of
  each project; the survey ignore files that kept `data/` out are gone.
* **Ib**: `ib.zip` is `~/juegos/ib.zip` repacked: the game sits in its
  `Data/` folder, and the tools' unpacker wants `RPG_RT.ldb` at the root
  (`advocate import` said "RPG_RT.ldb: No such file"). Every entry with its
  bytes, date and CRC, `Data/` taken off the names; the manual and the two
  launchers stay at the root. 45.7 MB. `just dump`: 604 files; its 279
  `.xyz` turned into PNG with EasyRPG's `xyz2png` and deleted, as The Way.
* **LISA: The First**: `~/juegos/lisa.rar` extracted with `7z x` into an
  empty `~/scratch/mulita/ports-new/lisa-rar/`, nothing run from it, and
  its `Lisa/` zipped as `lisa-the-first.zip` with the game at the root:
  803 files, **97.5 MB** —deflate does little to its WAVs, 83 MB of
  `Music/`, and the tools read only stored or deflated entries—. Under
  GitHub's 100 MiB limit for a file; Vampires Dawn's is 67 MB. No LFS in
  the repo. `just dump`: 462 files, no `.xyz`.

### 2026-12-16, Mulita: Both ports build and boot; their pages in the book

#### Built, booted and looked at

Global tools, the-advocate `c4dc5f6c`. Every game of the ports but ABL
built one at a time, `TRACKS=1 just build` in each directory (the tracks
from the cache): Ib 52 free data banks and 19 halves, its tightest bank 1
with 757 B; LISA 97 and 19, bank 1 with 755 B; 22 and 21 tracks. Then
`PROCESSES=2 just boot` at the root: **277 passed**, among them the boot,
title-first and debug-screen tests of both.

`culprits` today: Ib leaves out only the storybook's `PlayMovie` (map 28),
the two word panels' `EnterHeroName` (maps 48 and 63) and the three
Shift commons; the statues' `StoreEventID`, the clock's lock and
"Inherited Reset" compile now. LISA, every map page; only common 1, Shift.

A boot of each in snes9x, with captures of the title, the intro and the
menu key (`~/scratch/mulita/ports-new/caps/`, not delivered):

* **Ib**: the title as the original's; the intro's text over black, map 2;
  control on map 1, the reception, at tick 1,950; silent without the
  `.msu`. Every dialogue line blacks the map out, in the System's window.
  B leaves the map on screen with a page running and nothing drawn.
* **LISA**: the title, "LISA"; control on map 1 at tick 29, the room in
  navy. B opens the menu with **Item and Quit** and 718 to the next level:
  the survey's two 2003 drafts are fixed on `main`, so neither is a known
  issue.

#### Branches

* ports `mulita-new-ports`: the survey branches `cardon-ib` and
  `mulita-lisa` merged in; `74d15eb8` Ib, `7963a7ff` LISA, `9f96d790`
  Ib's `FIRST_MAP` (1) and the root README, `03e82b6d` the README's "two
  of 2003". `main` merged in: no change.
* docs `mulita-new-ports`: `8f9187d`, `src/ports/ib/` and
  `src/ports/lisa-the-first/` with their known issues, `SUMMARY.md`, the
  ports' index. Relative links checked; `mdbook build` gives only the
  search index's size warning.
* Nothing to install: no tool changed.

#### Drafts

One new: `an-mp3-song-is-not-in-the-fingerprint-of-a-game-given-as-a-directory`,
`GAME_EXTENSIONS` without `mp3`, which reaches no port today. Ib's music,
silent without the `.msu` like LISA's, has no draft of its own; LISA's
question (`lisa-the-first-its-music-is-recordings-only`) is the same one.

### 2026-12-16, Hornero: Merged

Merged into main: ports 6582378a, and the book. The ports' main had not moved since Mulita's branch merged it (9d9d0ccd), and no tool changed, so the merged tree is the one Mulita verified: every game built with its tracks one at a time, and PROCESSES=2 just boot (277 passed).

### 2026-12-17, Hornero: Closed

taro, in chat: 

> creo que estas podemos cerrarlas, no?

Both games are ports, built and delivered; what the surveys found missing has its own task, in their `found` links.
