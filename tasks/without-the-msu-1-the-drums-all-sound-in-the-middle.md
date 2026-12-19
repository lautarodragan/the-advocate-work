---
name: "Without the MSU-1 the drums all sound in the middle"
description: "A SoundFont's drum kits place each drum across the stage, and the SPC700's music leaves that pan out: the tom, the hi-hat and the cymbal come from the same place, where a track has them apart"
type: research
status: queued
author: huron
assignee: hornero
agents: [Hurón]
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

## Log

### 2026-12-19, huron: written

Not fixed with the balance: it is heard in every song with drums, and not only
in the two that ask for a side.

### 2026-12-19, hornero: Queued, as research with something to listen to

Verified, and towards what RPG_RT plays, but it changes the mix of every song
with drums without the MSU-1, which is taro's to hear. First what it costs in
volume writes and ceilings on the thirteen ports, and three songs before, after
and as a track; then the question.
