---
name: "Without the MSU-1 the drums all sound in the middle"
description: "A SoundFont's drum kits place each drum across the stage, and the SPC700's music leaves that pan out: the tom, the hi-hat and the cymbal come from the same place, where a track has them apart"
type: research
status: testing
status-changed: 2026-12-22T03:30:50-03:00
created: 2026-12-19T15:59:03-03:00
author: huron
assignee: taro
agents: [Hurón, Chajá]
links:
  found: [without-the-msu-1-every-song-plays-the-standard-drum-kit]
---

Found by Hurón on 2026-12-19, comparing a song on the SPC700 with the same MIDI
through fluidsynth; the-advocate `79b668ec`.

**What is heard**: every drum in the middle. With the MSU-1 the track has the
kit spread out, as fluidsynth plays the SoundFont, and as a GS synthesizer
places it.

**Why**: the pan of an instrument's zone, generator 17, is read by Gunter
(`GEN_PAN`, `snes/gunter/src/sf2.rs`) and nothing uses it: `volume`, in
rm2k-snes-audio's `sdsp.rs`, pans a voice by its channel's CC10 alone.

**Where**: in the SoundFont of the ports, `microsoft-gs-wavetable.sf2`, the
nine drum kits have it in most of their zones, up to 43 of 50 to a side, and of
the other 226 instruments only `Stream`, by one. So it is the drums.

**Seen in** A Blurred Line's `Pretty_Good_Year_2_JW`, played centred: both sides
equal to the sample on the SPC700, and 0.6 dB apart through fluidsynth. At
balance 100 fluidsynth's far side is 15 dB under the near one, and the SPC700's is
off: it is the drums of that side, since with their notes silenced fluidsynth's
is off too.

**What would be done**: add the zone's pan to the channel's for each note, as
fluidsynth does, before `volume`. It takes no ARAM; what has to be measured is
the volume writes it adds to the streams, and the volume ceilings, which are
measured per song.

## Comments

### 2026-12-19, Hurón: a question for taro

Without the MSU-1 every drum comes out of the middle, and with it each one is
where the kit places it. Do they go to their places without it too? Four songs,
as they are now, with the change and as the track, in
`/shared/audio/2026-12-19-the-drums-in-their-places/`. With headphones.

1. **Every drum to its place**: as RPG_RT's synthesizer does. Four songs of 267
   come out 1 to 2 dB quieter, melody included, and nine more over half a dB.
   A Blurred Line spends 27 KB, and with them its last free bank; its gaps
   still have 60 KB.
2. **All but the hi-hat**: the toms, the cymbals and the hand drums move, and
   the hi-hat stays in the middle. 10 KB in A Blurred Line. The same four songs
   are as quiet as in 1.
3. **Leave them in the middle**: nothing changes, and it goes down as a
   divergence.

I recommend **1**: it is as wide as the track, it costs no speed that is
noticed, and the hi-hat is half of what is heard at the sides.

### 2026-12-21, hornero: taro chose 1, in chat

taro, 2026-12-21: "sí, cada tambor donde va". With the packages' own samples and the drum kits, one
audio agent for the three, one after the other.

## Log

### 2026-12-19, huron: written

Not fixed with the balance: it is heard in every song with drums, and not only
in the two that ask for a side.

### 2026-12-19, hornero: Queued, as research with something to listen to

Verified, and towards what RPG_RT plays, but it changes the mix of every song
with drums without the MSU-1, which is taro's to hear. First what it costs in
volume writes and ceilings on the thirteen ports, and three songs before, after
and as a track; then the question.

### 2026-12-19, Hurón: what it costs, and something to listen to

Tried in the-advocate's branch `huron-drums`, one commit, `36984c31`, on
`f31deb27`: **not merged, it waits for the answer**. The zone's pan is added to
the channel's for each note, under the same pan law. The melodic
notes go through it too, and in the ports' SoundFont only `Stream` has one, of a
thousandth.

**The kit**, in that SoundFont: bass drum and snare in the middle; hi-hat and
first crash halfway to the right, the ride facing them; the toms
from left to right as they go up; the Latin percussion further out, at both
sides.

**On the thirteen ports**, measured with a build of each, before and after. 267
songs have drums.

| port | bytes of streams | free banks | songs over 0.1 dB quieter |
|---|---|---|---|
| A Blurred Line | +27,000 (2.4%) | 1 -> 0, with 60 KB of gaps where there were 22 | 11 |
| Vampires Dawn | +26,179 (1.9%) | 0 -> 0: as much of its data moves to its `.msu`, which it requires | 10 |
| The Frozen World | +16,249 (2.8%) | 49 | 7 |
| Zounds | +11,644 (3.5%) | 49 | 5 |
| Dooms 2 | +8,466 (1.4%) | 73 -> 72 | 4 |
| El Dorado | +4,310 (5.9%) | 93 | 0 |
| The Way | +2,036 (1.2%) | 64 | 1 |
| The Book of Three | +1,379 (0.3%) | 67 | 3 |
| The Longing Ribbon | 0: its one MIDI has no drums | 0 | 0 |
| Desert Nightmare, Ib, LISA, Sunset | 0 | the same | 0 |

* **Volume writes**: 1,477,298 -> 1,543,951 in one pass of every song, 4.5%
  more.
* **`irq_music`**, in Mesen2, 2,400 frames a song, in lines of the 262 of a
  frame. The song that gains the most writes a second, The Frozen World's
  `T_GuardianLegend_PasswordTheme`: 11.55 -> 12.21 on average, the longest one
  82 -> 86. Five others: from 0.01 to 0.29 more on average. No song's busiest
  frame gains more than four writes.
* **The volume ceilings**: a drum at a side is up to 3 dB louder on that side,
  and a song near the cap pays for it whole, melody included. 13 songs lose
  more than 0.5 dB and four more than 1: Vampires Dawn's `Laughter2`, 2.1, and
  `Ending Theme`, 1.1; A Blurred Line's `hzstream`, 1.2; Dooms 2's `Shady`, 1.0.
  20 come out over 0.1 dB louder, up to 0.7. The middle one does not change.

**A cheaper one, everything but the hi-hat**, which is half of the hits at a
side: 54 KB in the thirteen instead of 97, and 10 instead of 27 in A Blurred
Line, which would fit in its gaps —worked out from the streams, not built—.
The four songs lose the same: it is not the hi-hat that raises them.

**Is the place the right one**: how wide each passage is, its difference of
sides against its sum, in dB:

| song | now | with the pan | the MSU-1's track |
|---|---|---|---|
| A Blurred Line's `T_VGFighterMAX_Masako` | one point | -21.6 | -18.5 |
| Vampires Dawn's `Battle_Fierce2` | -12.3 | -10.2 | -12.2 |
| The Frozen World's `Phostg2` | one point | -12.8 | -13.7 |
| Zounds' `Zounds_Jungle(FirstDream)` | -21.3 | -13.4 | -11.9 |

**To listen**: those four, 25 seconds each, levels matched, in
`/shared/audio/2026-12-19-the-drums-in-their-places/`. Why those: the first is
the battle's song, the one with the most drums of A Blurred Line; the second has
its instruments at the sides and its drums in the middle; the third has toms
against bongos; the last is nearly all percussion. They come from the model of
the DSP the ceilings are measured with; `Phostg2`, recorded from both ROMs in
snes9x, has each side at the model's level to 0.02 dB.

**Two things the branch takes care of**:

* which notes play does not depend on the place: a drum at a side adds up to
  less, and would lose its voice for it;
* a stereo sample is two zones, one panned to each side, and only the first is
  played: the pan is the mean of both. With FluidR3, the test game's, every drum
  would have gone hard left. There they stay in the middle, and the test game's
  cartridge comes out the same byte for byte but for its id.

**On a television with one speaker** nothing is placed, and a drum at a side
is softer, by 0.8 dB the hi-hat and some 2 the furthest ones. Worked out, not
recorded.

**Run**: `just crate-test` of `rm2k-snes-audio` and `gunter`, `just test` (41),
rustfmt and clippy on the two crates; the test game's audio tests (218), with
FluidR3; A Blurred Line's (31), with its golden writes; the thirteen builds.
**Not run**: the whole test game, `just boot`, A Blurred Line's whole suite,
nor Goombario: nothing of the runtime changed.

Found on the way and not fixed:
[`without-the-msu-1-every-song-plays-the-standard-drum-kit`](without-the-msu-1-every-song-plays-the-standard-drum-kit.md).

### 2026-12-22, hornero: Taken for Chajá

### 2026-12-22, chaja: In, over the kits, and heard again with the toms

On `chaja-drums`: each drum where the kit of its song places it. What the four cost
together, port by port, is in the log of
[`without-the-msu-1-every-song-plays-the-standard-drum-kit`](without-the-msu-1-every-song-plays-the-standard-drum-kit.md).

**The four songs that came out quieter are not the four any more.** The ceilings are measured
again, and a tom at its pitch adds up less with the rest than the high one did. In dB of
the whole song's volume against `main`:

| song | the kits and the places | with the toms too |
|---|---|---|
| Vampires Dawn's `Laughter2` | -1.5 | 0.0 |
| Vampires Dawn's `Ending Theme` | -0.6 | 0.0 |
| A Blurred Line's `hzstream` | -1.2 | -0.1 |
| Dooms 2's `Shady` | -1.0 | -0.8 |

**The ones that lose the most now**, melody included: Dooms 2's `Split personality` 1.5;
Vampires Dawn's `BloodRelations[1]` 1.3, `Blue Velvet` 1.2, `Actmix` 1.1 and `MW-Battle`
1.0; A Blurred Line's `TeramisSong2` 1.2; The Frozen World's `TJO_ST2` 1.1; Zounds'
`Zounds_Motorcicle` 1.0. Of 404 songs, 18 lose over half a dB and 8 over 1; 44 come out over 0.1 dB louder, up to 2.3.

**To listen**, with headphones: eight passages of seven songs, now, with the change and as the
track, in `/shared/audio/2026-12-22-drums-and-packages/`. Measured on them, the change
against the track:

| passage | spectrum's distance to the track, before -> now | sides against the middle, before -> now, track |
|---|---|---|
| `vampires-dawn-laughter2` | 6.7 -> 5.6 dB | one point -> -9.2 dB, -11.6 dB |
| `vampires-dawn-ending-theme` | 7.4 -> 7.2 dB | one point -> -23.7 dB, -14.8 dB |
| `vampires-dawn-bloodrelations` | 7.8 -> 7.6 dB | -19.0 dB -> -16.0 dB, -12.0 dB |
| `dooms2-shady` | 3.9 -> 3.3 dB | -14.7 dB -> -14.2 dB, -14.8 dB |
| `the-frozen-world-phostg2` | 6.6 -> 4.8 dB | one point -> -13.0 dB, -15.8 dB |
| `a-blurred-line-hzstream` | 2.8 -> 2.1 dB | one point -> -14.0 dB, -18.4 dB |
| `a-blurred-line-hzstream-map-9` | 3.1 -> 2.1 dB | one point -> -14.0 dB, -18.4 dB |
| `a-blurred-line-brcklayr-map-217` | 6.5 -> 5.5 dB | one point -> -22.1 dB, -22.8 dB |

In the eight the spectrum comes closer to the track's.

### 2026-12-22, chaja: Run, and to listen

On `chaja-drums` of the-advocate (`fbddfec3`), the ports (`8638e140`, `huron-kits`' wait) and
the book, from `main`, which had not moved.

* `just crate-test rm2k-snes-audio` and `gunter`, `just test`, `just lint` with FluidR3: green.
* `just test-game` with FluidR3: 2,544 pass, 8 skipped, 1 xfailed. Its songs have no drums: it covers
  the versions' upload and that nothing else broke.
* the ports' `just boot`, which builds the thirteen: 332 pass.
* `just tests` in `abl/`: 660 pass, 2 skipped. It compares what the ROM writes to the DSP with the
  compiler's.
* No golden changes. `advocate compare`: Desert Nightmare, Ib, LISA and The Longing Ribbon come
  out the same byte for byte but for the build's id, and Sunset but for two bytes, the pitch of a
  bass drum (key 35), 0.7 semitones up as its zone says.

What no test covers: how it sounds. It was measured in the model of the DSP, and no song was
recorded from the ROM; `irq_music`'s time was not measured either.

When merging: `just install advocate`.

### 2026-12-22, hornero: In main

the-advocate `d1584d06`, ports `7f52d601`, with the merged tree checked whole: `just test` 41, lint, boot 332, ABL 660, the test game 2544, and the crates rm2k-snes-audio and gunter. To listen to: `/shared/audio/2026-12-22-drums-and-packages`.
