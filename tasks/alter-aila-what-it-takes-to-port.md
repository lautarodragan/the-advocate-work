---
name: "Alter Aila: what it takes to port"
description: "taro left Alter Aila (RPG Maker 2003, English) to see what porting it would take: does it import and build, what does it use that the engine lacks —RM2003's battles and its patched RPG_RT—, how much room it needs"
type: research
game: alter-aila
status: doing
author: hornero
agents: [Hornero, Calandria]
assignee: calandria
links:
  relates: [lisa-the-first-what-it-takes-to-port]
---

taro uploaded Alter Aila on 2026-12-15, after Ib, Unterwegs in Düsterburg
and LISA: The First, to be looked at the same way. The source is
`~/juegos/alter-aila.rar` (sha256 `450dc0bc…df11a7f36`), downloaded from
the link taro shared.

**What there is**, read by Hornero from the archive:

* An RPG Maker 2003 game (`Battle2/`, `System2/`, `Frame/`), in English,
  in chapters per character.
* 302 maps. Music: 22 MIDIs and 15 WAVs; 97 WAV sounds; 182 pictures, 29
  panoramas, 107 monsters, 107 battle animations, 26 frames. No movies, no
  DLLs. Windows' `Thumbs.db` in several folders.
* **Its `RPG_RT.exe` is patched**: it ships `RPG_RT.exe.bak` beside it,
  512 bytes shorter and some 37,000 bytes different. Which patch, and what
  the game uses it for, is part of what to find out.

**What to find out**: the same as the survey of the seven
(the book's `research/2026-10-05-other-games.md`) and as
[`lisa-the-first-what-it-takes-to-port`](lisa-the-first-what-it-takes-to-port.md),
the other RM2003 game measured today.

## Log

### 2026-12-15, hornero: Taken by Calandria

Given to Calandria to measure, in scratch and on a branch of the ports; nothing of it goes to main until taro decides to port it. Cardón (Ib), Chajá (Düsterburg) and Mulita (LISA) measure at the same time.
