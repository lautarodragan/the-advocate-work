---
name: "Without the MSU-1 the six toms are the same tom"
description: "The standard kit's toms are one sample at six pitches, and the SPC700 plays them all at the sample's own: a roll that goes down stays on one note. The cymbals and some percussion are off too"
type: bug
status: testing
status-changed: 2026-12-22T03:30:50-03:00
created: 2026-12-19T19:36:04-03:00
author: huron
agents: [Hurón, Chajá]
assignee: taro
links:
  found-in: [without-the-msu-1-every-song-plays-the-standard-drum-kit]
  found: [a-soundfont-s-cents-per-key-are-not-read-for-the-instruments]
---

Found by Hurón on 2026-12-19, measuring the drum kits; the-advocate `f31deb27`.

**What is heard**: a roll that goes from the high tom to the floor tom is the
same tom hit many times, as high as the highest.

**Why**: the note of a hit picks its sample, and `pitch`, in rm2k-snes-audio's
`voices.rs`, plays it at its own rate on purpose: "transposing it would turn a
bass drum into something else". That holds if each key has its sample, and in
the ports' SoundFont 27 of the 61 keys share theirs with another, each zone with
its root key to tell them apart. 104 songs of the thirteen ports play a tom.

**Read in the SoundFont**, `microsoft-gs-wavetable.sf2`, how far each key of the
standard kit is from its sample, in semitones:

| keys | sample | from its own pitch |
|---|---|---|
| 41, 43, 45, 47, 48, 50: the toms | `TOM__60` | -16, -12, -9, -5, -2, +2 |
| 49, 57, 55: crash, crash 2, splash | `CRASH60B` | +1, +2, +10 |
| 53: the ride's bell | `RDBEL64B` | -6 |
| 56: the cowbell | `COWBL66` | -5.5 |
| 64, 66, 68: low conga, timbale, agogô | their high one's | -7, -10, -7 |

The bass drums, the snares and the hi-hats are within one semitone.

**And they are cut short**: the toms, the open hi-hat and the cymbals loop while
they fade, for one to three seconds, and the SPC700 plays the sample once, half a
second at most.

**What would be done**: what the branch `huron-kits` does for the other kits,
`kit_hit` in `samples.rs`, for the standard one too: the zone's pitch, its loop
and its envelope. It takes no ARAM —the loop is inside the sample—, but a cymbal
that rings holds its voice for longer, and that has to be measured.

## Log

### 2026-12-19, huron: written

Left out of the kits, which touch one song in five: this is another 104.

### 2026-12-19, hornero: Promoted, after the kits

Promoted by Hornero: it is `huron-kits`' own code for one kit more, so it waits for
taro's answer on them.

### 2026-12-22, hornero: Taken for Chajá

### 2026-12-22, chaja: Every hit follows its zone

On `chaja-drums` too, over the kits: the zone's pitch, loop and envelope for the
standard kit as for the others, `hit_zone` in `samples.rs`.

**The first try took from the melody.** The loop is rounded to a block, which moves a
tom's size by one or two; that changed which copies the bank makes, and Dooms 2's
`Spookydance` had its bass from 22.4 to 15.2 kHz, in a song with no such hit. So the
room is shared out by what the hit takes without its loop, and the bank's margin takes
the rounding. With it no instrument of Dooms 2 loses anything.

**gunter did not read the cents per key** of a zone (generator 56), which other
SoundFonts use in their drums: read now for the hits. The ports' never says it.

### 2026-12-22, chaja: What it costs

Against the kits and the places without it, on the thirteen ports:

* **ARAM**: nothing; the six toms are still one sample. Its loop, rounded to a block, takes
  up to 3% off a tom's rate, half a percent off the others', and up to 6.4% off the
  metronome's bell. No effect is left out.
* **Voices**: a cymbal rings for as long as its zone says, up to 1.8 s where it was cut at
  0.4, and holds its voice until the note's end in the MIDI. The note-time lost for lack
  of voices goes up by less than a thousandth on average; the worst, Vampires Dawn's `ToD-Evil
  Leon`, 33.5 to 35.7%, and A Blurred Line's `T_ProjectJustice_DiscLoad`, 21.5 to 23.5.
* **Streams**: a hit that goes round is released, which one that ran out was not: 29,838 B
  more in A Blurred Line, 33,369 in Vampires Dawn.

**What is not played**: the open hi-hat goes on under the closed one. The ports' SoundFont
does not say that one cuts the other (generator 57, in none of its kits), so the track does the
same.

The whole of it, port by port and with the volumes, is in the logs of
[the kits](without-the-msu-1-every-song-plays-the-standard-drum-kit.md) and
[the places](without-the-msu-1-the-drums-all-sound-in-the-middle.md).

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
