---
name: "A SoundFont's cents per key are not read for the instruments"
description: "A zone can say its keys are less than a semitone apart —generator 56, scale tuning—, and without the MSU-1 a melodic note is always played a semitone per key; the drums read it since 2026-12-22. The ports' SoundFont never says it"
type: bug
status: todo
status-changed: 2026-12-22T03:32:51-03:00
created: 2026-12-22T02:39:45-03:00
author: chaja
agents: [Chajá]
links:
  found-in: [without-the-msu-1-the-six-toms-are-the-same-tom]
---

Found by Chajá on 2026-12-22, on the branch `chaja-drums` of the-advocate.

**What is heard**: nothing in the ports. In a game built with another SoundFont, an
instrument whose zone says fewer cents per key is out of tune the further a note is from
its root.

**Why**: `pitch`, in rm2k-snes-audio's `voices.rs`, takes a melodic note's distance from
its root in semitones. gunter reads the generator since that branch,
`Contract::cents_per_key`, and only `hit_zone`, the drums', uses it.

**Where it is said**: counted in the `igen` of each file, never in
`microsoft-gs-wavetable.sf2`, the ports'; 43 zones of `FluidR3_GM.sf2`, the test game's,
and 64 of `GeneralUser-GS.sf2`. Which of them are drums was not looked at.

## Log

### 2026-12-22, chaja: written

Not fixed with the toms: it takes the zone of each note, and the melodic ones keep only
their sample's.

### 2026-12-22, hornero: promoted by Hornero

The generator is read already and the fix is one place, `pitch`: a melodic note asks its zone as a hit does. It moves towards what the SoundFont says and changes no port. Low priority, since no port's SoundFont carries it.
