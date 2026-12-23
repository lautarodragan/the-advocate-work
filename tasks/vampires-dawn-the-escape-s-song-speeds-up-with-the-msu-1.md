---
name: vampires-dawn-the-escape-s-song-speeds-up-with-the-msu-1
description: "Vampires Dawn's escape asks for one song ever faster, 60 to 150; with the MSU-1 it does not speed up. To be made in the port's data with tracks rendered for it, not in advocate"
type: feature
status: draft
status-changed: 2026-12-17T00:29:43-03:00
created: 2026-12-16T23:55:37-03:00
author: Hornero
agents: []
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
   nine steps and 33 for the one at 60, and what each needs to go on while
   the menu is open: with 30 s more on each before it loops, some 106 MB in
   all. The risk is a gap at each of the eight cuts, while the
   track is opened; not measured, and on the FX Pak it reads the card.

I recommend **2** if the gap is not heard, so the first step is to make it
and listen, on the emulators and on the console; and **1** if it is. In both
the step from 60 to 70 is heard as a cut, since the messages before it last
what the player takes.

### 2026-12-16, Hornero: the menu stops the counter and not the song

Asked by taro. Played on bsnes, on map 173 with the counter at 14: the menu
open for some 1,900 frames, the counter stayed at 14, and the MSU-1 got no
write, so the track went on. In easyrpg the same: the map does not update
under `Scene_Menu`. The menu is not forbidden on these maps.

In RM2k that is harmless, the song just goes on at its tempo. Here:

- **Three versions**: the baked one speeds up with the menu open, and stays
  ahead of the counter for the rest of the escape.
- **One track per step**: the step's track has to go on at its own tempo for
  as long as the menu is open. A few seconds more were not enough, as the
  question first said: it needs a loop. The next step puts the song back in
  its place.

The recommendation stands: the second is the only one that recovers.

### 2026-12-17, Hornero: closed: a whole track per tempo instead

taro, in chat:

> Hmm bueno, entonces hagamos las 9 o 10 versiones que necesitamos y ya. Más simple. Si eso se vuelve un problema en algún momento, lo revisaremos.

`advocate` makes a track at each tempo, in `a-recording-s-msu-1-track-plays-at-tempo-100`, and the port changes nothing. What was found here serves if it comes back: the song starts over at each step, where RM2k goes on.

### 2026-12-17, Hornero: a question for taro: open again, how the escape speeds up

Open again: a whole track per tempo does not serve the escape, since a song
that starts over at each step is unlistenable (taro's, on the mock-up), and
one that does not change track does not speed up.

1. **One track per step**: option 2 above, in the port's `data/`: each step
   starts the track that goes on from where the last one was. It would sound
   like `4-mockup-going-on-as-rm2k.wav`, in
   `/shared/audio/2026-12-16-vampires-dawn-escape/`, if the cuts are not
   heard. First step: make it and listen to the cuts.
2. **Leave it**: the song plays through the escape at the tempo it started
   with, 60, and takes the one asked for only when it starts again: after a
   battle and on map 172.

I recommend **1**. With it the nine whole tracks of this song are not made.

### 2026-12-17, Hornero: left for another day

taro, in chat:

> hmm nou. el 4 suena bien, pero sospecho que es imposible que suene así en runtime en la snes, y aún así, tendríamos el problema del menú de pausa. no sé qué conviene hacer. tal vez la opción de mantener MIDI en estos casos esa la mejor. pero no quiero invertir mucho en esto ahora. sí me interesa cubrir los casos fáciles, y podemos dejar este caso en lo que salga. si queda a 60 por el fix de los casos que no tienen cambio de tema, que quede a 60. lo solucionamos otro día.

So nothing is made for the escape now: it plays at 60 from the key on, and
at the tempo asked for when the song starts again. When it is taken up,
taro leans towards the MIDI on the SPC700, which follows the tempo and goes
on through the menu. `2-spc700-speeding-up.wav`, in
`/shared/audio/2026-12-16-vampires-dawn-escape/`, is how that sounds; what it
has against it is that the song does not fit in the ARAM beside these maps'
effects, and goes up with a pause when asked for.

## Log

### 2026-12-16, Hornero: opened

After the tracks per tempo are merged. Not to be launched yet (taro's).
