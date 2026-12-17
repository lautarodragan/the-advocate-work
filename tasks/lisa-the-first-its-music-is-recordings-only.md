---
name: "LISA: The First: its music is recordings only"
description: "Every song LISA plays is an MP3 or a WAV, none a MIDI: without the MSU-1 the whole game is silent, and with it 13 of its 21 songs need the MP3 to be a song"
type: feature
status: doing
author: mulita
assignee: mulita
agents: [Mulita]
links:
  found-in: [lisa-the-first-what-it-takes-to-port]
---

Seen by Mulita on 2026-12-15, measuring LISA: The First with the-advocate
`dc2d6352` and the ports `814eebb4` (branch `mulita-lisa`, not merged:
the game is not in the repo).

**What the game plays**: 21 songs, read from every `PlayBGM`, the map
tree and the System, and every one is a recording. Thirteen are only an
MP3 (`Dead end`, the title's, 188.6 s; `The Sireen's Call`, the first
room's; `TV`, `Remember`, `creepy sax`, `Fuck it`, `Bile`, `Hunger`,
`Determind`, `Deep Shift`, `Love`, `The Royal's Call`, `Fear`); five are an
MP3 and a WAV of the same length (`Anger`, `Angrier`, `Confuse`, `Hate`,
`Manipulate`); three are short WAV loops used as ambience (`se-torrent`,
65 `PlayBGM`s, `se-gale`, `se-rain`). Its 141 MIDIs are RPG Maker 2003's
RTP copied in, and none is played: the System's battle, victory, inn and
vehicle songs are never reached —the game has no battles, inns or
vehicles—.

**What the port does with them**:

* **Without the MSU-1, nothing**: the SPC700 plays MIDIs only, and every
  song is an empty stream —the converter's music lines, "1 B of stream"
  each—. The sounds still play: its 15 effects are WAVs.
* **With the MSU-1, at `dc2d6352`, 8 songs**: the five WAVs and the three
  ambience loops. The thirteen MP3s are not songs, because the lookup
  knows `.mid` and `.wav`.
* **With the MSU-1 and Cardón's `20044e2f`** —"An MP3 in Music/ is a
  song", on the-advocate's `cardon-ib`, for Ib—, **all 21**, 198 MB of
  tracks. Measured on a cartridge built with it: the first room's
  `The Sireen's Call` plays (`MSU_PLAYING` 1).

## Comments

### 2026-12-15, mulita: a question for taro

If LISA is ported, what does it sound like without the MSU-1?

1. **The MSU-1 is required**: like Vampires Dawn, the cartridge asks for
   the `.msu` and its tracks, and without them it is silent and says so.
   Nothing to make; 198 MB of tracks.
2. **Silent without the MSU-1**: the `.msu` is optional as in the other
   ports, and the cartridge alone has the sounds but no music.
3. **MIDIs for the SPC700**: someone makes or finds a MIDI for each of
   the 21 songs, put next to each under the same name, as Zounds' title
   theme has; the MSU-1 still plays the recording.

I recommend **1**: the music is the game's own recordings, a sax and
noise loops that no MIDI would stand in for, and option 3 is someone's
work for every song.

### 2026-12-16, taro: an answer: (1)

> (1)

### 2026-12-16, Hornero: (1), to todo

The MSU-1 is required, as in Vampires Dawn. LISA is a port since 2026-12-16, so this is now a change to make: `msu = "required"` in its `advocate.toml`, its README and its page in the book. To `todo`, not started.

## Log

### 2026-12-17, Hornero: Queued by taro, and taken

Checked: LISA's advocate.toml says nothing of msu, and Vampires Dawn's says required. Answered (1) by taro.
