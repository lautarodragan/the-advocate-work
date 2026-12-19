---
name: "With the MSU-1 a song's balance is ignored"
description: "A PlayBGM's balance moves the song to a side on the SPC700, but the MSU-1 has one volume for both and its track always plays centred: LISA's TV, Vampires Dawn's MW-Battle, and a song each of A Blurred Line and The Way"
type: bug
status: doing
author: hornero
agents: [Hornero, Hurón]
assignee: huron
links:
  relates: [a-recording-s-msu-1-track-plays-at-tempo-100]
---

Found by Hornero on 2026-12-17, reading, when taro asked whether the songs'
panning is respected; the-advocate `c2f4579f`, the ports `cf9a7c40`. **Not
heard nor measured.**

**What happens**: `Level::new` (`rm2k-snes/bytecode/src/level.rs`) gives a
song a gain per side, the side away from the balance dropping 6 dB every
10. The SPC700 plays both. The MSU-1's `$2006` is one volume for the two
sides, and `bgm_level_set` takes the louder one, which its header says:
the track plays centred. A song's own panning, each MIDI channel's CC10 and
a recording's stereo, is in the track and is not touched by this. Nor are
the sound effects, which the DSP plays with their balance in either case.

**Who asks for it**, counted over every `PlayBGM` of the twelve ports, the
`(OFF)`s left out; no `ChangeSystemBGM` does:

| game | song | balance | at tempo | times |
|---|---|---|---|---|
| Vampires Dawn | `MW-Battle` | 40 | each of 60 to 150 | 46 |
| LISA: The First | `TV` | 10 | 90 and 100 | 5 |
| A Blurred Line | `Pretty_Good_Year_2_JW` | 100 | 100 | 2 |
| The Way | `Lfire4sec` | 60 | 90 | 1 |

`TV` is an MP3, so without the MSU-1 there is nothing to hear: its balance
is lost in both.

**The fix**: the balance goes in the track, as the tempo does: a track per
tempo and balance a song is asked for at. It costs almost nothing, because
of those pairs only `TV` at 100 is asked for both centred and at a side: one
more track in all. `msu_track_pick` picks by the two, and the ROM's volume
is then the volume's alone. A song already playing keeps its track, as with
the tempo, so a `PlayBGM` that only moves the balance would not be heard.

**To check**: the curve. `level.rs`'s is easyrpg's for audio that is not a
MIDI; for a MIDI easyrpg moves each channel's CC10 instead, and a track is
rendered, so it can do that exactly.

## Log

### 2026-12-17, Hornero: written, and to todo

> Pregunta: el paneo de las canciones lo respetamos?

taro's question. To `todo` by Hornero: the code says it ignores it, the fix
is doing what RM2k does and it costs one track. Not started.
