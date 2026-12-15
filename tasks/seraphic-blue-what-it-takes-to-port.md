---
name: "Seraphic Blue: what it takes to port"
description: "taro left Seraphic Blue (RPG Maker 2000, English translation) to see what porting it would take: does it import and build, what does it use that the engine lacks —its battles and menus built from thousands of pictures above all—, how much room it needs"
type: research
game: seraphic-blue
status: doing
author: hornero
agents: [Hornero, Aguará]
assignee: aguara
links:
  relates: [ib-what-it-takes-to-port]
---

taro uploaded Seraphic Blue on 2026-12-15, after Ib, Unterwegs in
Düsterburg, LISA: The First, Alter Aila and The Longing Ribbon, to be
looked at the same way. The source is `~/juegos/seraphic-blue.zip`
(sha256 `dc2a0290…bb8aa8d2d`), downloaded from the link taro shared
(`Seraphic Blue English.zip`).

**What there is**, read by Hornero from the archive:

* An RPG Maker 2000 game, Japanese, in an English translation; a 2.7 MB
  `RPG_RT.ldb` and a playing manual in HTML.
* **729 maps and 4,122 pictures**, by far the most of any game measured:
  `Monster/` is empty, so its battles —and likely its menus— are built
  from pictures and events.
* Music: 81 MIDIs, 49 MP3s and 4 WAVs; 269 WAV sounds; 171 panoramas.
* Its `RPG_RT.exe` differs from the `RPG_RT.exe.bak` beside it in 9
  bytes only.
* Two panoramas have Japanese names that `7z` cannot decode from the zip
  (`Ep30_…`, `Ep37_…`): the names are in Shift-JIS, to be read with that
  code page.

**What to find out**: the same as the survey of the seven
(the book's `research/2026-10-05-other-games.md`) and as
[`ib-what-it-takes-to-port`](ib-what-it-takes-to-port.md).

## Log

### 2026-12-15, hornero: Taken by Aguará

Given to Aguará to measure, in scratch and on a branch of the ports; nothing of it goes to main until taro decides to port it. Five others measure games at the same time.
