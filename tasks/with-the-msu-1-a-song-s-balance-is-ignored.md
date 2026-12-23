---
name: "With the MSU-1 a song's balance is ignored"
description: "A PlayBGM's balance moves the song to a side on the SPC700, but the MSU-1 has one volume for both and its track always plays centred: LISA's TV, Vampires Dawn's MW-Battle, and a song each of A Blurred Line and The Way"
type: bug
status: done
status-changed: 2026-12-20T00:01:11-03:00
created: 2026-12-17T08:54:49-03:00
author: hornero
agents: [Hornero, Hurón]
assignee: taro
links:
  relates: [a-recording-s-msu-1-track-plays-at-tempo-100]
  found: [lisa-s-tv-stays-on-the-left-in-its-own-room, without-the-msu-1-a-midi-s-balance-follows-a-recording-s-curve]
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

### 2026-12-19, Hurón: a track per tempo and balance, with RPG_RT's pan

**The curve, measured**: the 2000 `RPG_RT.exe` under Wine, with its
`Harmony.dll` given a MIDI device that writes down its messages. For a MIDI it
sends every one of the sixteen channels a CC10 of 64 plus twice what the
balance is from 50, held in 0 to 127, and adds the same to each CC10 the song
says: at 40 a channel at 30 goes to 10. It is `AudioDecoderMidi::ChannelPan`'s
sum. `at_balance` (`midi.rs`) writes that into the MIDI before rendering it,
also after a reset the song carries. **A recording's was not measured**
—there is no sound device under Wine for DirectSound—: it is easyrpg-player's,
the far side 6 dB lower every 10.

**The ROM picks by the two** (`msu_track_pick`). It did not know the balance:
the level's bytes were the gain of each side. They are now the volume's gain
and the balance, as many, and `bgm_level_set` works out the sides for the
SPC700 from `side_drops`. At 50 they come out as before; at another, the gain
of the far side can differ in its last 256th, because it is rounded once
instead of twice.

**A song that plays keeps its track**, as with the tempo: a `PlayBGM` that only
moves the balance is heard the next time the song starts. **LISA shows it, in
its first minutes, and one room comes out worse than before**: the house's hall
asks for `TV` at 10, and the room of the TV, two doors later, at 50 with the
song going on. Walked in snes9x with the MSU-1, the RMS of each side:

| where | asked for | before, left and right | now | RM2k |
|---|---|---|---|---|
| the hall | 50 at 10 | 1366, 1173 | 1366, 74 | on the left |
| the corridor | 80 at 10 | 3320, 2751 | 3320, 173 | on the left |
| the TV's room | 100 at 50 | 5823, 5070 | **5823, 319** | in the middle |

It was centred in the three, and is on the left in the three. What to do is
taro's, asked in
[lisa-s-tv-stays-on-the-left-in-its-own-room](lisa-s-tv-stays-on-the-left-in-its-own-room.md).

**The tracks, with `TRACKS=1` on the thirteen ports**:

| game | tracks | MB | which change |
|---|---|---|---|
| LISA: The First | 39 to 40 | 441.0 to 445.9 | `TV` at 10, at tempos 90 and 100; the centred one at 100 stays |
| Vampires Dawn | 116 | 2,854.9 | `MW-Battle` at its ten tempos |
| A Blurred Line | 108 | 2,531.6 | `Pretty_Good_Year_2_JW` |
| The Way | 23 | 376.5 | `Lfire4sec` |
| the other nine | the same | the same | none |

Every other track is byte for byte the one of before. In LISA three of `TV`'s
change number, so **its tracks have to be copied again**. The room: 36 bytes of
`FAR3`, 11 of `FAR4` and the 51 of `side_drops`, on every cartridge, with the
other two tasks in it.

**Before and after, to hear**: `/shared/audio/2026-12-19-a-song-on-one-side/`.

**The test**: the side stage, map 601, and `test_msu_balances.py`, on both
cores: which track starts, with each turned into a tone; after a battle and a
load; and the two sides of what is heard, with the MSU-1 —red before— and
without it, which was right.

### 2026-12-19, Hurón: to testing

On the merged tree, the-advocate at main `4dd5b901` and the ports at `6d930cd5`:
`just lint`, `just test` (41), `just rust-test` (1584), `just test-game` (2423
passed, 7 skipped, 1 xfailed), the thirteen builds with `TRACKS=1`, `just boot`
(326) and ABL's suite (660 passed, 2 skipped), with no golden changed.
`advocate compare` says nothing here: the runtime changes in every cartridge.

**To install when merging**: `advocate`. Saves of before do not load.

### 2026-12-19, hornero: Merged

the-advocate `cfb7038f`, ports `69c98489`, with the whole verification
green on the merged tree: boot 326, A Blurred Line 660, the test game 26
2423.
Saves of before do not load. Not in the builds delivered on 2026-12-19.
