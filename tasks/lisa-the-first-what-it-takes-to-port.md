---
name: "LISA: The First: what it takes to port"
description: "taro left LISA: The First (Dingaling, RPG Maker 2003, English) to see what porting it would take: does it import and build, what does it use that the engine lacks —RM2003's battles above all—, how much room it needs"
type: research
game: lisa-the-first
status: doing
author: hornero
agents: [Hornero, Mulita]
assignee: mulita
links:
  relates: [ib-what-it-takes-to-port, alter-aila-what-it-takes-to-port]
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
