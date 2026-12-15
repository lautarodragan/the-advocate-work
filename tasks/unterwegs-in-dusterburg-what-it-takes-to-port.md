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
