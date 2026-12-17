---
name: vampires-dawn-the-escape-s-song-speeds-up-with-the-msu-1
description: "Vampires Dawn's escape asks for one song ever faster, 60 to 150; with the MSU-1 it does not speed up. To be made in the port's data with tracks rendered for it, not in advocate"
type: feature
status: draft
author: Hornero
agents: []
assignee: taro
links:
  blocked-by: [a-recording-s-msu-1-track-plays-at-tempo-100]
---

What the escape does, and what was played and measured of it, is in the
comments of
[`a-recording-s-msu-1-track-plays-at-tempo-100`](a-recording-s-msu-1-track-plays-at-tempo-100.md):
`MW-Battle` at 60 from the magical key on map 176, then 70 to 150, a step
every 964 ticks (16.1 s), and the explosion 144.6 s after the first step.

It is done in the port: songs of their own, named by the `PlayBGM`s of maps
172 to 176 in `data/`, and nothing in `advocate` (taro's). A command that
names the song already playing does not start it again.

**The MSU-1 cannot start a track in the middle.** Its registers take a track
number, a volume and play, repeat and resume. Resume goes on from where a
track was stopped, for the last one stopped with that bit (`$2007`, bit 2);
the seek of `$2000-$2003` is the data file's. Read in ares, bsnes, mesen2 and
the FX Pak's firmware (`src/msu1.c`).

## Comments

### 2026-12-16, Hornero: a question for taro

taro, in chat:

> hmm ok. la mejor solución para esto es dos versiones: una clavada en 60, otra horneada.
>
> mi pregunta iba por este lado: si el tema da la vuelta, entonces se puede escuchar más de una vez en tempo 150, así que en realidad necesitamos 3 versiones:
> - una clavada en 60
> - una clavada en 150
> - otra con los cambios horneados

> hmm dale. pero no la lancemos aún. es imposible hacer el seek con msu?

1. **Three versions**: 60 fixed; one baked from 70 to 150, whose loop point
   is a whole turn at 150 added at its end; and 150 fixed, for map 172.
   Some 72 MB, and 13 more for that turn. It starts over once, from 60 to
   the baked one; after a battle the baked one starts again at 70, whatever
   the counter says.
2. **One track per step**: the baked song cut where the counter cuts it, so
   each step's `PlayBGM` starts the track that goes on from where the last
   one was. Starting at a step is the seek the MSU-1 lacks: after a battle or
   on map 172 the song comes back at the tempo asked for. Some 26 MB for the
   nine steps, 33 for the one at 60, and some seconds more on each so none
   runs out early. The risk is a gap at each of the eight cuts, while the
   track is opened; not measured, and on the FX Pak it reads the card.

I recommend **2** if the gap is not heard, so the first step is to make it
and listen, on the emulators and on the console; and **1** if it is. In both
the step from 60 to 70 is heard as a cut, since the messages before it last
what the player takes.

## Log

### 2026-12-16, Hornero: opened

After the tracks per tempo are merged. Not to be launched yet (taro's).
