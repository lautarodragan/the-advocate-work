---
name: "A recording's MSU-1 track plays at tempo 100"
description: "RM2k plays a WAV song faster and higher, or slower and lower, at a PlayBGM's tempo; its MSU-1 track always plays at 100. The Longing Ribbon asks for 30 other tempos of 22 of its recordings"
type: feature
game: the-longing-ribbon
status: draft
author: tijereta
assignee: taro
links:
  found-in: [the-longing-ribbon-what-it-takes-to-port]
---

Seen by Tijereta on 2026-12-15, measuring The Longing Ribbon with
the-advocate `dc2d6352` and the ports `814eebb4` (branch
`tijereta-ribbon`, not merged: the game is not in the repo).

A `PlayBGM`'s tempo, 50 to 150, changes how a song plays. For a MIDI the
console follows it, in the SPC700's stream (`music_tempo` in
`runtime/music.s`). For a recording RM2k resamples: the song plays faster
and higher at 150, slower and lower at 50 —EasyRPG does the same, the
decoder's `SetPitch` in `audio_generic.cpp`—. The MSU-1 has no rate: a
track is 44.1 kHz and plays at that, so **a recording's track always
plays at tempo 100**. `tracks.rs` builds one track per song, and the
level the `PlayBGM` asks for reaches only the track's volume.

**What The Longing Ribbon asks for**: its music is all WAVs, and 65 of
its 165 `PlayBGM`s ask for another tempo: 30 pairs of song and tempo
over 22 of its 32 songs. Most are its ambience loops played as music
—`SEdream1` at 50, 60, 70 and 80; `SEkaos` at 50 and 80; `SEtruck`,
`SEearthquake` and `SEpulse` at 150—, and some its songs: `Ives4-2` at
50, `Hyakugojyuuichi` at 120 and 150, `Ep2_Prologue` at 70 and 90.

A track per pair, resampled when the tracks are built, would play as
RM2k does; for this game it is **123.5 MB more of tracks**, on top of the
138.8 MB of the songs at 100 (`Ives4-2` at 50 alone is 18 MB). Desert
Nightmare's MP3s, Zounds' WAVs and LISA's recordings —the other games
with recordings— were not counted.

## Comments

### 2026-12-15, tijereta: a question for taro

A recording played at another tempo: what should its track do?

1. **A track per tempo**: the tracks are built for every song and tempo
   the game asks for, resampled as RM2k does, and the ROM picks the one
   the `PlayBGM` names. Sounds as in RM2k; 123.5 MB more for The Longing
   Ribbon, and a track number per pair.
2. **At 100, as today**: the recording plays at its own speed and pitch,
   and the tempo is a divergence written in the book. Nothing to make or
   carry; the slowed-down dream loops sound as they were recorded.

I recommend **1**: in this game the tempo is part of the sound design —the
same rain or pulse slowed into a dream—, and the cost is disk on the
card, not ROM.

### 2026-12-16, taro: a comment

> Can you measure "a track per tempo" for ABL, TFW, BoT, DN and VD, too? How many are we missing today in those games, and how much more would the tracks weigh?
