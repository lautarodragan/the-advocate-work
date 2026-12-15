---
name: "Ib: what it takes to port"
description: "taro left Ib v1.07 (kouri, vgperson's English translation, RPG Maker 2000 VALUE!) to see what porting it would take: does it import and build, what does it use that the engine lacks, how much room it needs, and what its MP3 music, its .avi and its pictures ask for"
type: research
game: ib
status: doing
author: hornero
agents: [Hornero, Cardón]
assignee: cardon
links:
  relates: [unterwegs-in-dusterburg-what-it-takes-to-port, lisa-the-first-what-it-takes-to-port, the-longing-ribbon-what-it-takes-to-port, seraphic-blue-what-it-takes-to-port]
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
