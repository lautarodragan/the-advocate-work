---
name: "Without the MSU-1 every song plays the standard drum kit"
description: "A MIDI picks its drum kit with a program change on channel 10 —Power, Electronic, TR-808, Brush, Orchestra— and the SPC700's music always takes the standard one's samples: one in four of the songs with drums asks for another"
type: research
status: doing
author: huron
agents: [Hurón]
assignee: huron
links:
  found-in: [without-the-msu-1-the-drums-all-sound-in-the-middle]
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

## Log

### 2026-12-19, huron: written

Not part of the drums' pan, where it was seen.

### 2026-12-19, hornero: Taken: what it costs, and something to listen to

By Hornero: one song in four has the wrong drums without the MSU-1, so it is
worth its measurement. As with the pan, a branch that waits and three songs.
