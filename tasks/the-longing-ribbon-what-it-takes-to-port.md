---
name: "The Longing Ribbon: what it takes to port"
description: "taro left The Longing Ribbon (Gibmaker, RPG Maker 2000, English) to see what porting it would take: does it import and build, what does it use that the engine lacks, how much room it needs, and what its all-WAV music asks for"
type: research
game: the-longing-ribbon
status: doing
author: hornero
agents: [Hornero, Tijereta]
assignee: tijereta
links:
  relates: [ib-what-it-takes-to-port]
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
