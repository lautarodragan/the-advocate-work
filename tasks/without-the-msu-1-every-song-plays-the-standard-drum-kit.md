---
name: "Without the MSU-1 every song plays the standard drum kit"
description: "A MIDI picks its drum kit with a program change on channel 10 —Power, Electronic, TR-808, Brush, Orchestra— and the SPC700's music always takes the standard one's samples: one in four of the songs with drums asks for another"
type: research
status: testing
status-changed: 2026-12-22T03:30:50-03:00
created: 2026-12-19T17:28:42-03:00
author: huron
agents: [Hurón, Chajá]
assignee: taro
links:
  found-in: [without-the-msu-1-the-drums-all-sound-in-the-middle]
  found: [without-the-msu-1-some-instruments-are-out-of-tune, without-the-msu-1-the-six-toms-are-the-same-tom]
---

Found by Hurón on 2026-12-19, measuring where the kits place their drums;
the-advocate `f31deb27`.

**What is heard**: a song written for the Orchestra kit has a bass drum where
the timpani should be, and one for the TR-808 has an acoustic kit. With the
MSU-1 the track has the right one, since fluidsynth follows the program
change, as a GS synthesizer does.

**Why**: `build_drum`, in rm2k-snes-audio's `samples.rs`, asks for program 0 of
bank 128 whatever the song says, and a `Key` of a hit carries no kit.

**How many**: of the 267 songs with drums of the thirteen ports, 64 have a last
program change on channel 10 for a kit the ports' SoundFont has and whose
samples are not the standard's. Vampires Dawn 29, A Blurred Line 17, Dooms 2
eight, Zounds six, The Frozen World two, The Book of Three and The Way one
each. Room and Jazz have the standard's samples there, and do not count.

**Examples**: Vampires Dawn's `Fight`, on the Electronic kit, and Zounds'
`Zounds_Boss_00`, on the Orchestra's. Read in the MIDIs and in the SoundFont,
not compared by ear.

**How far the kits are from the standard one**, in keys whose sample differs,
of 61: Orchestra 22, TR-808 18, Electronic 10, Brush 3, Power 2 —the bass drum
and the snare—.

**What is not known**: what it costs in ARAM. A kit's samples of its own do not
add to a package with one song, but two songs with different kits in the same
package would stop sharing them.

## Comments

### 2026-12-19, Hurón: a question for taro

Without the MSU-1 every song has the same acoustic drums. 58 ask for others: 26 of
Vampires Dawn, 15 of A Blurred Line, 8 of Dooms 2, 6 of Zounds, 2 of The Frozen World
and one of The Way. Do they play with their own? Three songs, as they are now, with
their kit and as the track, in `/shared/audio/2026-12-19-each-song-with-its-drum-kit/`.

1. **Each song with its kit**: nobody else's instruments lose quality, and no sound
   effect is left out. A few of those songs come out quieter whole, `Fight` the most,
   0.6 dB. Going into some maps takes up to 9 frames longer, and Dooms 2's credits 40.
   A Blurred Line spends 14.5 KB and its last free bank; its gaps have 40 KB.
2. **All but the Power kit**: it only changes the bass drum and the snare, for others
   as acoustic as today's, and it is 23 of the 58 songs. A Blurred Line spends 1.6 KB.
   `Fight` is as quiet.
3. **The standard kit for all**: nothing changes, and it goes down as a divergence.

I recommend **1**: it is the instrument the song was written for, and in Vampires Dawn
its drums come out at three times today's rate. If you said 1 to the drums in their
places too, both fit in A Blurred Line, with some 13 KB to spare.

### 2026-12-20, taro: a comment

> (1). I listened to the versions in 2026-12-19-each-song-with-its-drum-kit and the correct drum kit does make a lot of difference.

### 2026-12-20, hornero: option 1, and it waits its turn

Noted: the right kit for each song. It goes in with the drums in their places, whose
branch touches the same files, and heard again on top of the tuning, which both samples
were made before. Not started: The Longing Ribbon's bugs go first.

## Log

### 2026-12-19, huron: written

Not part of the drums' pan, where it was seen.

### 2026-12-19, hornero: Taken: what it costs, and something to listen to

By Hornero: one song in four has the wrong drums without the MSU-1, so it is
worth its measurement. As with the pan, a branch that waits and three songs.

### 2026-12-19, Hurón: what it costs, and something to listen to

Tried in the branch `huron-kits` of the-advocate, from `f31deb27`: `4c487c7c`.
**Not merged: it waits for the answer.** Beside it, the same branch in the ports,
`041cc620` —one wait of a test—, and in the book, the paragraph of
`internals/audio.md`.

#### The kit is not only other samples

A kit is a few samples at several pitches: the Orchestra's thirteen timpani are
one, 2 to 14 semitones under its own pitch, and the TR-808's bass drum is six
thousandths of a second of a wave that goes round while it fades. With only the
samples changed, as the standard kit's are played, that bass drum is a click and
the timpani one note, too high. So a kit's hits follow their zone: the pitch, the
loop and the envelope. Each sample goes to the ARAM once for all its keys. Against
fluidsynth, the timpani and the 808's toms are on its pitch to half a hertz.

**What is not played**: the fall of a synthesizer's tom, an octave in two thirds of
a second in the Electronic kit. It is played at the pitch where it is loudest. The
fall would be a pitch a frame in the stream.

#### It was 58 songs and not 64

Counted on the notes: 6 of the 64 ask for a kit and play no key where it has
another sample. Vampires Dawn 26, A Blurred Line 15, Dooms 2 eight, Zounds six,
The Frozen World two, The Way one. By kit: Power 23, Electronic 15, Orchestra 13,
TR-808 two, Brush two, and three that change it.

#### What it costs in ARAM, two ways

**In the allocation, with the rest** (measured, thrown away): everything fits, and
songs with no kit pay for it. Over 200 pairs of song and sample over 2% lower in
Dooms 2, and the worst ones at less than half: A Blurred Line's
`Bells_for_Her_2_CA`, its snare, from 22 to 9.5 kHz; Vampires Dawn's `Dark_Abyss`,
from 22 to 8.8.

**After it, in what it leaves**, which is the branch. The bank is allocated as
today and the kits take the room of the hits they replace, what the allocation
counts twice —the six toms are six keys and one sample— and its margin:

* **No sample of any song lowers its rate**, and no effect is left out: the losses
  of the thirteen ports are the same. The other songs write the same to the DSP,
  note by note, but for two that move by 0.1 dB or less, Vampires Dawn's
  `BloodRelations[1]` and The Frozen World's `albbalan`.
* **The kits' hits come out better than the ones they replace**, at 7.5 to
  22 kHz: most of Vampires Dawn's go from 5.6 to 15 or more. Below what they replace: the
  snare of A Blurred Line's `Wolfchild`, 14.8 kHz for 22, and the ones of Dooms 2's
  medley `darkligh`, 7.8 for 15 —its thirteen samples of its own have to share a
  map—.
* **Do not fit, and stay as today**: the snare and the timpani of Vampires Dawn's
  `3`, 57 hits each, and four single hits in Dooms 2's `darkligh` and `Credits`.

#### What gets worse

* **Quieter, whole, melody included**: `Fight` 0.6 dB, `boss_battle` 0.4 and
  `gothicintro` 0.3, in Vampires Dawn; Zounds' `Zounds_Oh-Oh` 0.4; A Blurred Line's
  `cd4` 0.4 and `Fire_Mustang` 0.2; Dooms 2's `Credits` 0.2; The Way's
  `B-Confrontation` 0.2. Seventeen come out louder, up to 1.1.
* **The upload of a map's package**, 1.45 frames a kilobyte: 141 of the 937 packages
  grow. The most: Zounds' map 2, 9 frames; A Blurred Line's 159, 9, and 179, 8;
  Vampires Dawn's, 4 or less, one in half of them; Dooms 2's credits, map 87, 40,
  and 36, 14.
* **In A Blurred Line with the `.msu` and without its tracks**, where each package has
  its own rates: four packages have no room left over and share it out. Maps 2, 3
  and 167 and the battle, 5 to 10% lower, `TRMPT73` of `Lunar_Pyramid` 20%, from
  21.9 to 17.5 kHz.

#### The cartridge

| port | streams | free banks | gaps |
|---|---|---|---|
| A Blurred Line | +15,533 | 1 -> 0 | 22,110 -> 40,363 |
| Dooms 2 | +509 | 73 -> 72 | 271 -> 11,188 |
| Zounds | +1,387 | 49 | 50,487 -> 43,457 |
| The Way | +698 | 64 | 29,089 -> 26,126 |
| The Frozen World | -88 | 49 | 42,772 -> 40,361 |
| Vampires Dawn | -3,296 | 0 | 2,301 -> 1,452 |
| the other seven | 0 | the same | the same |

A Blurred Line spends 14.5 KB in all. Vampires Dawn, which has no bank left, moves
some of its data to its `.msu`, which it requires. The 58 songs write 3.1% more to
the DSP, 17 writes a second the one that gains the most; `irq_music` was not
measured.

#### A kit that changes halfway

Dooms 2's `darkligh`, `Credits` and `Demons` do, up to five times. Each note plays
the kit its channel has when it starts, and the song needs the samples of all of
them. In the melodic channels only the first program counts, as before.

#### The cheaper one: without the Power kit

The Power kit is the standard one with another bass drum and another snare, and 23
of the 58 songs. Without it, built: A Blurred Line spends 1.6 KB and not 14.5, though
its last free bank goes either way, and `Fight`, `gothicintro` and `cd4` are as quiet.
The other kits are one to five keys each in most songs, and leaving keys out of them
saves nothing that is missed.

#### To listen

`Fight`, `Zounds_Boss_00` and A Blurred Line's `Parallax-Loader` —the TR-808, the
one that changes the most—, in
`/shared/audio/2026-12-19-each-song-with-its-drum-kit/`. From the model of the DSP;
none recorded from the ROM. In the three the spectrum comes closer to the track's
with the kit: 13.9 dB apart to 13.1, 8.7 to 7.7, and 14.4 to 12.9.

#### With the drums in their places, `huron-drums`

Both at once: two conflicts, in `samples.rs` and in `voices/tests.rs`, where both
sides stay. **And one git says nothing about**: `pan` asks the standard kit where a
key is, and has to ask the note's. The volume ceilings are measured again on their
own. In A Blurred Line the two are 41 KB of the 54 there are: worked out, not
built.

#### Run

Before merging `main`: `just test` (41); ABL's suite, 659 pass and one red, a wait of
the harness, fixed, and with it the 15 tests that use it; the thirteen builds and
`just boot` (326); the test game with FluidR3 (2,487), whose songs have no drums, so
it only says that nothing else broke; `just lint`; `just rust-test`. `abl.sfc`:
`78383032…`. No golden changes. After merging `main`: the tests of `rm2k-snes-audio`
and `gunter`, and `just test`.

New tests: the kit of each note, the pitch and the envelope of a kit's hit, which hits
share a sample, and that a song with a kit changes no other song's samples, at five
sizes of the ARAM.

**The red was a race**: on arriving at a sector of Lashe, the test looked whether a
page was running one tick before the page started. Map 38's package is 1,350 bytes
larger beside `cd4`, and the look landed there.

**Found and not fixed**, both heard in more songs than this:
[`without-the-msu-1-some-instruments-are-out-of-tune`](without-the-msu-1-some-instruments-are-out-of-tune.md)
and
[`without-the-msu-1-the-six-toms-are-the-same-tom`](without-the-msu-1-the-six-toms-are-the-same-tom.md).

### 2026-12-22, hornero: Taken for Chajá

### 2026-12-22, chaja: Brought to main, with the drums in their places on top

On the branch `chaja-drums` of the-advocate, from `43956659`, and of the ports and the
book: `huron-kits` merged first and `huron-drums` on it. Two things git does not say:

* `main` had turned the sign of the samples' tuning around on the same day, inside the
  function the branch had split in two: the melodic samples keep `main`'s;
* a note's place is asked of the kit it plays, and not always of the standard one.

### 2026-12-22, chaja: The four together, measured on the thirteen ports

`main` (`43956659`, ports `3e90daa1`) against `chaja-drums`, from each build's audio job.

**The kits and the places together do what each did alone**: of the 4,119 (song,
instrument) of the thirteen ports, 149 are a standard hit a kit's takes the place of and
the other 3,970 keep their rate to the last hertz; no sound effect is left out, and
no package loses a song. A Blurred Line's streams take 40,854 B more, what the two were
worked out at.

**With the toms too**, the only rates that go down are of the hits that got their loop,
which is rounded to a block: a tom 3% at most, the cymbals and the rest half a percent, and
the metronome's bell (key 34) up to 6.4%, in ten songs. No melodic instrument goes down.

| port | streams | free banks | gaps |
|---|---|---|---|
| A Blurred Line | +70,692 | 1 -> 0 | 20,585 -> 21,082 |
| Vampires Dawn | +57,635 | 0; its `.msu` 104 KB larger | 1,683 -> 1,377 |
| The Frozen World | +33,366 | 49 -> 48 | 30,496 -> 62,734 |
| Zounds | +29,996 | 49 | 49,675 -> 18,505 |
| Dooms 2 | +21,844 | 72 -> 71 | 64,761 -> 56,589 |
| El Dorado | +7,144 | 93 | 19,874 -> 12,748 |
| The Way | +5,189 | 64 | 23,077 -> 15,485 |
| The Book of Three | +5,036 | 67 | 41,484 -> 36,394 |
| the other five | 0 | the same | the same |

In A Blurred Line it is two banks more and one of the halves, 18 to 17: **it has no
whole bank left**, and what grows next has to go in the halves or the gaps. The
other five are Desert Nightmare, Ib, LISA, Sunset and The Longing Ribbon.

**A map's package**, 1.45 frames a kilobyte: the most, Dooms 2's credits, map 87, 28,269
B or 40 frames; Zounds' map 2, 6,570 B, 9; the others under 3.6 KB, 5.

**Writes to the DSP**: 5.3% more over all the songs, and the song that gains the most,
Vampires Dawn's `F1k`, 66 a second. The busiest frame of all has the same, 59; a song's
own gains 12 at the most. `irq_music`'s time was not measured.

Two hits do not fit and play as the standard kit's, where the first branch had more: Vampires
Dawn's `3`, its bass drum and its snare.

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
