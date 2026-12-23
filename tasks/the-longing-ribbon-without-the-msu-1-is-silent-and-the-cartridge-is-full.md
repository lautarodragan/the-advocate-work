---
name: "The Longing Ribbon: without the MSU-1 it is silent, and the cartridge is full"
description: "Its 32 songs are WAVs, so the SPC700 plays none; and with 110 of its 112 maps it already takes 119 of the 126 data banks, pictures first. Whether a port requires the MSU-1 decides both"
type: feature
game: the-longing-ribbon
status: testing
status-changed: 2026-12-18T01:54:34-03:00
created: 2026-12-15T14:40:33-03:00
assignee: taro
author: tijereta
agents: [Tijereta]
links:
  found-in: [the-longing-ribbon-what-it-takes-to-port]
  part-of: [the-longing-ribbon-becomes-a-port]
---

Seen by Tijereta on 2026-12-15, measuring The Longing Ribbon with
the-advocate `dc2d6352` (plus `tijereta-ribbon`) and the ports `814eebb4`
(branch `tijereta-ribbon`, not merged: the game is not in the repo).

**The music.** Its 32 songs are WAVs, none a MIDI: 786.6 s in all, loops
of 0.6 to 79 s at 11 to 24 kHz, most 8-bit; 14 are ambience. The SPC700
plays MIDIs only, so **without the `.msu` the game has no music at all**
—every song is an empty stream—; its 163 sound effects play. With the
`.msu` the 32 songs are tracks, 138.8 MB (`TRACKS=1 just build`). One
`PlayBGM` names `Asylum`, which is in neither the game nor the RTP.

**The room.** With maps 12 and 77 left out
([`a-map-with-more-than-1024-distinct-blocks-stops-the-build`](a-map-with-more-than-1024-distinct-blocks-stops-the-build.md))
it takes **119 of the 126 data banks**, no whole one free, 7 halves; the
first port to fill the 8 MB. What fills it: the pictures, some 3.2 MB
(111 of them, 16 full-screen); the maps' tiles, 1.3 MB; the poses, 0.67
MB. The two maps left out, and the ~440 pages that do not compile yet,
will ask for more. Spilling to the `.msu` is what `msu = "required"`
allows: then the packing sends the biggest pieces there (Vampires Dawn
does).

**The ambience could live in the SPC700.** A loop played as a song is a
sample to the SPC700: at 6 kHz in BRR, the floor the sound effects play
at, a second is 3.4 KB, so `SEtruck` (0.6 s), `SErain2` (2.4 s),
`SEearthquake`, `SEwind`, `SErain`, `SEinsiderain`, `SEswamp`, `SEclock`
and `SEbats`/`SEdream1`/`SEkaos` (7 to 8 s, 24 to 27 KB) would fit a
package. The 18 songs, 8 to 79 s, and the three longer loops would not.

## Comments

### 2026-12-15, tijereta: a question for taro

If The Longing Ribbon is ported, what does it need besides the ROM?

1. **The MSU-1 is required**: like Vampires Dawn, the cartridge asks for
   the `.msu` and its tracks; the music plays as recorded, and the
   packing may send pictures to the `.msu` when the ROM is full. 139 MB
   of tracks, more with the tempos.
2. **Optional, silent without it**: as in the other ports, the cartridge
   alone has the sound effects but no music; the ROM has to fit on its
   own, which with every map and page may not happen.
3. **Optional, with the ambience on the SPC700**: as 2, but the short
   ambience loops play as looping samples without the `.msu` —a new
   kind of song for the tools— and the songs stay silent.

I recommend **1**: the music is recordings no MIDI would stand in for,
and the cartridge is already full with two maps and the battles still
out.

### 2026-12-16, taro: an answer: (1)

> (1)

### 2026-12-16, Hornero: (1), for when it is ported

The MSU-1 is required if The Longing Ribbon becomes a port. It is not one yet, so there is nothing to change today: this stays a draft, decided, and waits for that.

### 2026-12-17, taro: a comment

> Let's port it!

### 2026-12-17, Hornero: it has its task

It has its task now: the-longing-ribbon-becomes-a-port, queued, with the MSU-1 required, which is this one's part of it. It starts from the survey's project and builds it again, because what stopped it in the survey, the start that looped in the black among it, has been fixed since.

## Log

### 2026-12-18, Tijereta: The port requires the MSU-1, and its tracks

`msu = "required"` in the port's `advocate.toml`, the model LISA's. Without
the `.msu` it shows the engine's screen and does not start: a golden on both
cores, `test_longing_ribbon.py`. The decision, in the book:
`ports/the-longing-ribbon/decisions/the-msu-1-is-required-for-the-music-and-the-room.md`.

**The room**: with every map in and the battles still out, 126 of 126 data
banks and 4,967 B of gaps, and 55 pieces, 1,875,358 B, in the `.msu`. What
no longer fits goes there by itself. Bank 1, the runtime's, is at 181 B, as
in LISA's (178 B).

**The tracks**, `TRACKS=1 just build`, alone: **60, 269.0 MB**, each
recording at its own level. 33 songs, the 32 WAVs and the RTP's
`GameOver3`, a MIDI; 27 of the tracks are other tempos, of
19 songs, 119.5 MB of it. Those with many:

| song | tempos |
|---|---|
| `SEdream1` | 50, 60, 70, 80, 100 |
| `SEpulse` | 80, 100, 150 |
| `SEkaos` | 50, 80, 100 |
| `Hyakugojyuuichi` | 100, 120, 150 |
| `Ep2_Prologue` | 70, 90, 100 |
| `Ambience2` | 80, 100, 110 |

Twelve more have two, and `Asylum`, which is in neither the game nor the
RTP, none. They play in snes9x: the title, the three scenes of the intro and
the crashed car all have sound.

The ambience as samples on the SPC700 is not done, nor needed: it was the
option not chosen.

### 2026-12-18, Hornero: Merged and verified

Merged into main and pushed: the-advocate ce7b8dc9, ports 5f5aceab, docs 3147251f. The merged trees are Tijereta's branches', so the runs of the report hold.
