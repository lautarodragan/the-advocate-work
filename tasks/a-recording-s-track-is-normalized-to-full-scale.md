---
name: "A recording's track is normalized to full scale"
description: "Every MSU-1 track is brought to a peak of 0.97, a recording too: The Longing Ribbon's quiet ambience loops come out up to 22 times louder than the game recorded them, as loud as its songs"
type: feature
game: the-longing-ribbon
status: doing
author: tijereta
assignee: tijereta
agents: [Tijereta]
links:
  found-in: [the-longing-ribbon-what-it-takes-to-port]
---

Seen by Tijereta on 2026-12-15, measuring The Longing Ribbon with
the-advocate `dc2d6352` and the ports `814eebb4` (branch
`tijereta-ribbon`, not merged: the game is not in the repo), building its
tracks with `TRACKS=1 just build`.

`tracks.rs` brings every track's peak to `PEAK`, 0.97: for a MIDI because
fluidsynth renders it low on purpose (`GAIN`), so that switching between
the SPC700's music and a track does not jump in volume. A track from an
audio file —a replacement, or a song that in the game is a WAV— goes
through the same `track(&samples, loop_point, PEAK)`. RM2k plays a WAV at
the level it was recorded, times the `PlayBGM`'s volume.

The Longing Ribbon's 32 songs are all WAVs, and 14 are ambience —wind,
rain, a clock, a pulse— recorded quiet on purpose. The build's lines say
how much each was raised: **`SEwind` ×22.09** (some 27 dB), `SEdream3`
×4.49, `Crawford1` ×3.06, `SEinsiderain` ×2.59, `SEhowl` ×2.29, `SEswamp`
×1.97, `Crawford2` ×1.69; eleven more by 1.1 to 1.4; the other fourteen
peak already near full scale and are left as they are (×0.97 to ×1.00).
So the wind under a scene sounds as loud as the title's song.

## Comments

### 2026-12-15, tijereta: a question for taro

A track made from a recording: at what level?

1. **As recorded**: a track from an audio file keeps its own level, as
   RM2k plays it; only the MIDI renders are normalized. The wind stays
   wind.
2. **Normalized, as today**: every track peaks at 0.97, songs and
   ambience alike.
3. **Normalized only if it clips**: brought down when it would clip, never
   up.

I recommend **1**: the game's author mixed these by hand, and a recording
has nothing in common with fluidsynth's low render, which is what the
normalization was for.

### 2026-12-16, taro: an answer: (1)

> (1)

### 2026-12-16, Hornero: (1), to todo

As recorded: a track made from an audio file keeps its own level, and only the MIDI renders are normalized. To `todo`, not started.

## Log

### 2026-12-17, Hornero: Queued: second

taro asked to queue it on 2026-12-17, the order left to Hornero. It waits for the tracks per tempo (a-recording-s-msu-1-track-plays-at-tempo-100) to be merged: the same tracks.rs. With an-mp3-song-is-not-in-the-fingerprint-of-a-game-given-as-a-directory, by the same agent.
