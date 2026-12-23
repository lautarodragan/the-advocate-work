---
name: "A recording's track is normalized to full scale"
description: "Every MSU-1 track is brought to a peak of 0.97, a recording too: The Longing Ribbon's quiet ambience loops come out up to 22 times louder than the game recorded them, as loud as its songs"
type: feature
game: the-longing-ribbon
status: testing
status-changed: 2026-12-17T05:17:41-03:00
created: 2026-12-15T14:40:33-03:00
author: tijereta
assignee: taro
agents: [Tijereta]
links:
  found-in: [the-longing-ribbon-what-it-takes-to-port]
  found: [a-recording-asked-for-below-volume-100-plays-louder-than-in-rm2k]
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

### 2026-12-17, Tijereta: only the MIDI renders are normalized: what changes in each port

the-advocate, branch `tijereta-level`: `tracks.rs` normalizes only what
fluidsynth renders. A recording, at any tempo, goes out as it was decoded.
The build's line for one says `as recorded, peak 0.21` where it said
`normalized x4.68`.

**What else went through `PEAK` with a recording**: every one of them, WAV
and MP3, the game's own, behind a `.link.wav` and replacements, at each
tempo. There is one place, `Tracks::one`.

**A mono recording would have come out 3 dB low.** ffmpeg's `-ac 2` puts a
mono file on both sides at 0.707; the normalization hid it. It is decoded
as mono and put whole on both, as easyrpg-player does. 20 of the ports' 76
recordings are mono.

**The resampling keeps the level.** Over every recording and tempo of the
ports, the peak at another tempo is within 2% of the one at 100, but for
The Way's `Lfire4sec`, 10% down, whose file peaks past full scale. Nothing
that does not clip at 100 clips at another tempo. Some files do clip when
decoded to 16 bits, and did before: ABL's `USTravelling` and
`ExplosForTeaser`, a few samples of `TV`, `Endkampf`, `clock` and others.

**Nothing in the ROM compensated for the normalization of a recording.**
`MSU_VOLUME_MAX` (`runtime/msu1.s`), 0.85, is headroom for the sound effects,
measured with MIDI tracks, and is the same for every track. So a recording
keeps its relation to the others, and over it goes the volume asked for.
**That volume is not right below 100**: it is a MIDI's curve, up to 5.5 dB
louder than RM2k's for a recording. It was so before this change. Its draft:
[`a-recording-asked-for-below-volume-100-plays-louder-than-in-rm2k`](a-recording-asked-for-below-volume-100-plays-louder-than-in-rm2k.md).

Peaks, 1 being full scale. "Raised by" is of what ffmpeg gave, 3 dB low for
the mono ones.

| game | recording | tempos | raised by, before | peak before | peak now | change |
|---|---|---|---|---|---|---|
| abl | `ocean` (mono) | 100 | x3.44 | 0.97 | 0.40 | -7.7 dB |
| abl | `nightbg` (mono) | 50, 80, 100 | x1.78 | 0.97 | 0.77 | -2.0 dB |
| book-of-three | `nightbg` (mono) | 100 | x1.77 | 0.97 | 0.78 | -1.9 dB |
| desert-nightmare | `Windloop2` | 100 | x2.70 | 0.97 | 0.36 | -8.6 dB |
| desert-nightmare | `Mine.link` | 100 | x2.14 | 0.97 | 0.45 | -6.6 dB |
| desert-nightmare | `scary01` (mono) | 100 | x2.53 | 0.97 | 0.54 | -5.0 dB |
| desert-nightmare | `Intromusik.link` | 110 | x1.74 | 0.97 | 0.56 | -4.8 dB |
| desert-nightmare | `music13` (mono) | 110 | x2.44 | 0.97 | 0.56 | -4.7 dB |
| desert-nightmare | `musicpiano` (mono) | 100 | x2.16 | 0.97 | 0.63 | -3.7 dB |
| desert-nightmare | `Lagerhaus_Ding.link` | 100 | x1.34 | 0.97 | 0.72 | -2.5 dB |
| desert-nightmare | `Credits.link` | 100 | x1.33 | 0.97 | 0.73 | -2.5 dB |
| desert-nightmare | `Keller1.link` | 100 | x1.25 | 0.97 | 0.78 | -1.9 dB |
| desert-nightmare | `musiccreepy` (mono) | 100 | x1.76 | 0.97 | 0.78 | -1.9 dB |
| desert-nightmare | `RuhigeMomente.link` | 100 | x1.10 | 0.97 | 0.88 | -0.8 dB |
| desert-nightmare | `wind_Effekt2.link` (mono) | 100 | x1.50 | 0.97 | 0.91 | -0.5 dB |
| ib | `Goofball` | 100 | x2.63 | 0.97 | 0.37 | -8.4 dB |
| ib | `Dining_room` | 100 | x2.30 | 0.97 | 0.42 | -7.3 dB |
| ib | `SERain` (mono) | 120 | x3.15 | 0.97 | 0.44 | -7.0 dB |
| ib | `Ib_Uneasiness` | 90, 100 | x2.20 | 0.97 | 0.44 | -6.8 dB |
| ib | `spreludenew` | 100 | x1.93 | 0.97 | 0.50 | -5.7 dB |
| ib | `BlindAlley` | 100 | x1.86 | 0.97 | 0.52 | -5.4 dB |
| ib | `asioto` | 100, 110, 130 | x1.86 | 0.97 | 0.52 | -5.4 dB |
| ib | `title` | 100 | x1.70 | 0.97 | 0.57 | -4.6 dB |
| ib | `HideAndSeek` | 100 | x1.63 | 0.97 | 0.59 | -4.3 dB |
| ib | `olddoll` | 90, 100 | x1.54 | 0.97 | 0.63 | -3.7 dB |
| ib | `Noise` | 100 | x1.53 | 0.97 | 0.63 | -3.7 dB |
| ib | `Disappearance` | 100 | x1.42 | 0.97 | 0.68 | -3.0 dB |
| ib | `Inquiry` | 100 | x1.32 | 0.97 | 0.74 | -2.4 dB |
| ib | `CorelliLaFolia` | 100 | x1.25 | 0.97 | 0.77 | -2.0 dB |
| ib | `Departure` | 100 | x1.23 | 0.97 | 0.79 | -1.8 dB |
| ib | `Ib_Memory` | 80, 100 | x1.22 | 0.97 | 0.80 | -1.7 dB |
| ib | `NoOneInSight` | 100 | x1.10 | 0.97 | 0.88 | -0.8 dB |
| ib | `BGM008` | 70, 90, 100 | x1.05 | 0.97 | 0.92 | -0.4 dB |
| ib | `SEQuake` (mono) | 100 | x1.48 | 0.97 | 0.93 | -0.4 dB |
| lisa-the-first | `Fear` | 60 | x4.68 | 0.97 | 0.21 | -13.4 dB |
| lisa-the-first | `se-rain` (mono) | 50 | x3.09 | 0.97 | 0.44 | -6.8 dB |
| lisa-the-first | `Love` | 90, 100 | x2.03 | 0.97 | 0.48 | -6.2 dB |
| lisa-the-first | `Confuse` | 100 | x1.50 | 0.97 | 0.65 | -3.5 dB |
| lisa-the-first | `Dead end` | 80, 100, 150 | x1.43 | 0.97 | 0.68 | -3.1 dB |
| lisa-the-first | `Hate` | 50, 100 | x1.38 | 0.97 | 0.70 | -2.8 dB |
| lisa-the-first | `Anger` | 100 | x1.38 | 0.97 | 0.70 | -2.8 dB |
| lisa-the-first | `Angrier` | 150 | x1.35 | 0.97 | 0.72 | -2.6 dB |
| lisa-the-first | `The Sireen's Call` | 50, 100, 120, 130, 150 | x1.22 | 0.97 | 0.80 | -1.7 dB |
| lisa-the-first | `se-gale` (mono) | 50, 130 | x1.60 | 0.97 | 0.86 | -1.1 dB |
| lisa-the-first | `Manipulate` | 100, 150 | x1.12 | 0.97 | 0.87 | -1.0 dB |
| lisa-the-first | `Bile` | 100 | x1.05 | 0.97 | 0.92 | -0.4 dB |
| lisa-the-first | `Deep Shift` | 100 | x1.04 | 0.97 | 0.93 | -0.4 dB |
| sunset-over-imdahl | `crickets` (mono) | 50, 90 | x1.48 | 0.97 | 0.93 | -0.4 dB |
| the-way | `WindSoft` (mono) | 50, 80, 100, 110 | x10.99 | 0.97 | 0.12 | -17.8 dB |
| vampires-dawn | `VDtitel2` | 100 | x1.10 | 0.97 | 0.88 | -0.9 dB |
| vampires-dawn | `finalmusic` | 100 | x1.07 | 0.97 | 0.91 | -0.6 dB |
| zounds | `18 - Desert flower` | 100 | x1.06 | 0.97 | 0.92 | -0.5 dB |

The other 24 recordings move by 0.3 dB or less. El Dorado and The Frozen
World have none.

**Against each game's MIDI tracks**: the RMS of the loudest half of each
track, the median of the tracks, in dB under full scale.

| game | recordings' tracks | MIDI tracks | MIDI | recordings before | recordings now |
|---|---|---|---|---|---|
| abl | 6 | 102 | -13.4 | -16.2 | -18.2 |
| book-of-three | 1 | 43 | -14.8 | -16.2 | -18.1 |
| desert-nightmare | 17 | 1 | -10.0 | -14.3 | -16.9 |
| dooms2 | 1 | 51 | -14.1 | -12.2 | -11.9 |
| el-dorado | 0 | 3 | -18.3 | - | - |
| frozen-world | 0 | 32 | -13.0 | - | - |
| ib | 28 | 1 | -14.5 | -16.4 | -20.1 |
| lisa-the-first | 39 | 0 | - | -14.1 | -14.5 |
| sunset-over-imdahl | 2 | 8 | -14.9 | -13.1 | -13.4 |
| the-way | 6 | 17 | -13.2 | -12.3 | -30.0 |
| vampires-dawn | 2 | 103 | -13.6 | -14.8 | -15.5 |
| zounds | 5 | 38 | -15.2 | -12.1 | -11.9 |

**The one far from its game's MIDIs is The Way's wind**, `WindSoft`: 17 dB
under them, where it was as loud. It is the case this task was opened for,
so nothing is corrected. Ib's recordings, its whole music but one song, go
down some 4 dB together.

### 2026-12-17, Tijereta: verified, for taro to hear

the-advocate c6e8f2cb, the book's "How loud a track is" in `internals/audio.md`.
Nothing in the ports.

Run with the branch's tools, before merging Calandria's choice: `just test`
(36), the rm2k-snes-audio, cartridge and advocate crates' tests, `just lint`,
the twelve ports' `just build`, `just boot` (277 passed) and ABL's `just
tests` (660 passed, 2 skipped). `advocate compare` on the twelve `release`
ROMs and their `.msu`, against the same commits' without the change: equal
but for the build's id. So the test game was not run. On the merged tree,
only `just test`, `just lint-rust` and those crates' tests.

The Way, whose tracks were kept from before: every MIDI's is the same file,
and only its recordings' changed. Built with `TRACKS=1`: The Way, LISA,
Desert Nightmare and A Blurred Line; the table's other games were measured
from the source files, decoded the same way.

To hear, in `/shared/audio/2026-12-17-recordings-level/`, before and after:
The Way's wind and the song after it, LISA's `Fear` and Desert Nightmare's
`Windloop2`. Not heard on the console.

To merge: `just install advocate`. Every track is made once more, the MIDIs'
too, since the key carries `tracks.rs`.

### 2026-12-17, Hornero: Merged

Merged into main and pushed: the-advocate eb11b58d, docs 6af2e1e4; nothing in the ports. On the merged tree: cargo fmt, just test, the rm2k-snes-audio crate's tests (with the real SoundFont), the cartridge and advocate ones, and just lint, all green. The test game was not run again: Tijereta compared the ports' ROMs and .msu before and after, equal but for the build's id.
