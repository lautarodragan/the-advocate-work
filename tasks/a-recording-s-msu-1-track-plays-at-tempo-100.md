---
name: "A recording's MSU-1 track plays at tempo 100"
description: "RM2k plays a WAV song faster and higher, or slower and lower, at a PlayBGM's tempo; its MSU-1 track always plays at 100. The Longing Ribbon asks for 30 other tempos of 22 of its recordings"
type: feature
game: the-longing-ribbon
status: testing
status-changed: 2026-12-17T01:32:21-03:00
created: 2026-12-15T14:40:33-03:00
author: tijereta
assignee: taro
agents: [Tijereta]
links:
  found-in: [the-longing-ribbon-what-it-takes-to-port]
  found: [the-game-over-song-ignores-its-volume-tempo-and-fade-in]
  blocks: [vampires-dawn-the-escape-s-song-speeds-up-with-the-msu-1]
  relates: [with-the-msu-1-a-song-s-balance-is-ignored]
---

Seen by Tijereta on 2026-12-15, measuring The Longing Ribbon with
the-advocate `dc2d6352` and the ports `814eebb4` (branch
`tijereta-ribbon`, not merged: the game is not in the repo).

A `PlayBGM`'s tempo, 50 to 150, changes how a song plays. For a MIDI the
console follows it, in the SPC700's stream (`music_tempo` in
`runtime/music.s`). For a recording RM2k resamples: the song plays faster
and higher at 150, slower and lower at 50 —EasyRPG does the same, the
decoder's `SetPitch` in `audio_generic.cpp`—. The MSU-1 has no rate: a
track is 44.1 kHz and plays at that, so **a recording's track always
plays at tempo 100**. `tracks.rs` builds one track per song, and the
level the `PlayBGM` asks for reaches only the track's volume.

**What The Longing Ribbon asks for**: its music is all WAVs, and 65 of
its 165 `PlayBGM`s ask for another tempo: 30 pairs of song and tempo
over 22 of its 32 songs. Most are its ambience loops played as music
—`SEdream1` at 50, 60, 70 and 80; `SEkaos` at 50 and 80; `SEtruck`,
`SEearthquake` and `SEpulse` at 150—, and some its songs: `Ives4-2` at
50, `Hyakugojyuuichi` at 120 and 150, `Ep2_Prologue` at 70 and 90.

A track per pair, resampled when the tracks are built, would play as
RM2k does; for this game it is **123.5 MB more of tracks**, on top of the
138.8 MB of the songs at 100 (`Ives4-2` at 50 alone is 18 MB). Desert
Nightmare's MP3s, Zounds' WAVs and LISA's recordings —the other games
with recordings— were not counted.

## Comments

### 2026-12-15, tijereta: a question for taro

A recording played at another tempo: what should its track do?

1. **A track per tempo**: the tracks are built for every song and tempo
   the game asks for, resampled as RM2k does, and the ROM picks the one
   the `PlayBGM` names. Sounds as in RM2k; 123.5 MB more for The Longing
   Ribbon, and a track number per pair.
2. **At 100, as today**: the recording plays at its own speed and pitch,
   and the tempo is a divergence written in the book. Nothing to make or
   carry; the slowed-down dream loops sound as they were recorded.

I recommend **1**: in this game the tempo is part of the sound design —the
same rain or pulse slowed into a dream—, and the cost is disk on the
card, not ROM.

### 2026-12-16, taro: a comment

> Can you measure "a track per tempo" for ABL, TFW, BoT, DN and VD, too? How many are we missing today in those games, and how much more would the tracks weigh?

### 2026-12-16, Hornero: a question for taro: the same choice, measured on every port

Measured on 2026-12-16 over each port's `data/`: every `PlayBGM`,
`ChangeSystemBGM`, map song and system song that names a song with a track.

**It is wider than this task said: it is not only recordings.** With the
MSU-1 the ROM ignores the tempo for every track, MIDI renders too
(`runtime/bgm_level.s`). Without it, the SPC700 does follow a MIDI's.

"Missing" is how many pairs of song and tempo, other than 100, the game
asks for and does not get. "Net" takes away the tracks at 100 that no
command asks for, which would no longer be made.

| game | missing | songs | commands | tracks now | added | net |
|---|---|---|---|---|---|---|
| ABL | 5 | 4 | 14 of 795 | 2,537 MB | 63.5 MB | -5.7 MB |
| The Frozen World | 0 | 0 | 0 of 47 | 991 MB | 0 | 0 |
| Book of Three | 0 | 0 | 0 of 124 | 1,014 MB | 0 | 0 |
| Desert Nightmare | 2 | 2 | 2 of 67 | 266 MB | 14.9 MB | -1.5 MB |
| Vampires Dawn | 14 | 5 | 79 of 776 | 2,614 MB | 324.5 MB | +241.3 MB |
| LISA | 23 | 13 | 106 of 145 | 207 MB | 241.2 MB | +234.1 MB |
| Ib | 9 | 7 | 23 of 157 | 315 MB | 115.7 MB | +107.6 MB |
| Sunset Over Imdahl | 8 | 3 | 12 of 43 | 261 MB | 98.6 MB | +97.8 MB |
| The Way | 5 | 3 | 7 of 51 | 373 MB | 11.5 MB | +3.3 MB |
| Dooms 2 | 2 | 2 | 2 of 159 | 1,510 MB | 67.2 MB | -33.6 MB |
| Zounds | 2 | 2 | 2 of 139 | 878 MB | 18.3 MB | -9.2 MB |
| El Dorado | 1 | 1 | 1 of 13 | 111 MB | 23.2 MB | +23.2 MB |

What stands out:
- **ABL's title** asks for tempo 130 and plays at 100 with the MSU-1.
- **Vampires Dawn**: 188 MB of its 324 are one song, `mw-battle`, at nine
  tempos from 60 to 150. The other five are `Level04` at 110 and 120,
  `Forest-02` at 120, `Town1` and `Blue Velvet` at 110.
- **LISA** is the one it changes most: 106 of its 145 commands, its title
  at 80 among them.

The weights are estimates: each track's size today by 100 / tempo. The
commands are counted in the data, whether or not the cartridge carries
their map or page.

1. **A track per tempo**: each song is built at the tempos the game asks
   for, a MIDI rendered faster or slower at the same pitch, and a
   recording resampled, as RM2k does.
2. **At 100, as today**: a divergence written in the book.

I recommend **1**, for both. Most ports weigh about the same as today,
and it is the card's room, not the ROM's. Not measured: what the larger
table of track numbers costs in ROM; it should be little, 71 pairs over
the twelve games and 23 in the one with most.

### 2026-12-16, Hornero: a question for taro: corrected, a song that speeds up while it plays

taro, in chat, on Vampires Dawn's nine versions of one song:

> Esto es una preocupación que tenía. No es el fin del mundo, pero me parece importante no tener arbitrariamente N versiones de la misma canción.
>
> Me sorprende que sea tan poco, por suerte. Pensé que habría más casos.
>
> Por qué necesitamos tantas versiones de este tema en particular en VD? Se usa en 9 tempos distintos, o es una simplificación de una especie de cambio de tempo continuo?

It is a tempo ramp, in steps. Taking the magical key on map 176 starts
`MW-Battle` at 60 ("A trap !!!!! RUN !!!!"), and a parallel page on each of
maps 172 to 176 counts in variable 98, once every 4 s. Every 4 counts, about
16 s, it asks for the same song 10 faster, 70 up to 150; at 40, about 160 s,
everything blows up and it is Game Over.

**This breaks my recommendation above.** RPG_RT does not restart a song
that is already playing when only its tempo changes (easyrpg's
`Game_System::BgmPlay`, `BGM_Pitch`). The MSU-1 starts a track from its
beginning, so a track per tempo would restart the song at each of the nine
steps. The same would happen on going between two maps that ask for one
song at two tempos, as Vampires Dawn's `Level04` at 110 and 120 may.

The SPC700 already does it right for a MIDI: the tempo changes and the song
goes on. `MW-Battle` is a MIDI.

1. **A track per tempo, and the SPC700 for what changes while playing**: a
   MIDI whose tempo changes while it plays goes on the SPC700 even with the
   MSU-1; every other song gets a track at each tempo asked for. In Vampires
   Dawn, `MW-Battle` needs no track at all: some 137 MB added, not 324.5,
   and about +34 MB net. That song sounds as it does without the MSU-1.
2. **A track per tempo, always**: the song restarts at each step.
3. **At 100, as today**: the escape does not speed up with the MSU-1.

I recommend **1**. To check before any code: that the SPC700 can play one
song while the MSU-1 is on, with its samples in the map's package, and how
the converter tells a ramp from two unrelated uses. A recording whose tempo
changes while it plays has no MIDI to fall back on; LISA's and Ib's are to
be counted.

### 2026-12-16, Hornero: a question for taro: the escape played and recorded; one track is enough there

taro, in chat, on the mix proposed above:

> Dale, pero por ahora solo verifiquemos, investiguemos y midamos. Es una buena idea tener una pista así por midi, pero no resuelve todos los casos, y tal vez suene horrible o conflictúe con efectos de sonido. Una opción en este caso sería renderizar un solo tema que cambia de tempo, porque sabemos que cambia cada 16s, pero eso no lo podemos analizar estáticamente. Sin embargo, es fácil de analizar con IA, y debe ser un caso muy particular. No integraría algo tan específico a advocate, pero si simplemente ignoramos el parámetro de tempo con msu, todos los comandos reproducen el tema que ya suena, así que son ignorados; por ello, con simplemente tener el tema una sola vez debería alcanzar para este caso, sin cambiar código, no?

**Yes: it is what the delivered cartridge already does.** Played on bsnes
with the MSU-1's log, map 176, the counter from 4 to 40: one start of track
76, and the eight `PlayBGM`s after it touch nothing but the level. A step is
964 ticks, 16.1 s. It plays at 100 throughout; it does not speed up.

**A single track that speeds up would not survive the way out.** It holds
only while nothing else plays, and two things interrupt the song:

- Map 172, the way out, has its own song. The door from 173 that jumps the
  counter does it to 31, and on the console `Cemetary` then plays for about
  0.6 s and `MW-Battle` starts again from its beginning, with the game
  asking for 140. A ramp would start again from its slow part, at the climax.
- There are random battles. One event sets the encounter steps to 0 in the
  escape, every 5 s, and another puts them back to 30 every 0.2 s. By
  reading, not played: the song starts again after a battle.

**On the SPC700** the song does follow the tempo, but it does not fit in
the ARAM beside the effects on these maps, so it goes up when asked for,
with a pause. Both are recorded, for taro's ear:
`/shared/audio/2026-12-16-vampires-dawn-escape/`.

**Where else a song may change tempo while it plays**, by the commands of
one map or of maps joined by a teleport; candidates, not played:

- LISA: `The Sireen's Call` (100, 120) and `TV` (90, 100) on map 1;
  `Remember` between maps 6 and 16. All MP3.
- Ib: `asioto` (100, 110, 130) around map 1; `Ib_Uneasiness` (90, 100) on
  map 73. Both MP3.
- The Way: `WindSoft` between maps 29 and 21. A WAV.
- Sunset Over Imdahl: `MilitaryDrumSolo` (80, 100) on map 46. A MIDI.

Only Vampires Dawn's and Sunset's are MIDIs, so the SPC700 would serve two
songs of the eight. ABL's, Desert Nightmare's, Zounds' and Dooms 2's other
tempos are all fixed ones.

**What is left to decide**: the tempos other than 100.

1. **A track per fixed tempo**: and a single one for a song whose tempo
   changes while it plays. ABL's title at 130, Vampires Dawn's `Level04`, `Forest-02`,
   `Town1` and `Blue Velvet` as in RM2k; the escape stays as today.
   Vampires Dawn adds some 137 MB, not 324.5.
2. **At 100, as today**, for every song: nothing to make.

I recommend **1**, without the SPC700 path: it would be code for two songs.

### 2026-12-16, Hornero: decided and launched: a track per tempo, three at most

taro, in chat:

> Sí, para los tempos fijos no hay dudas. Y, para simplificar, por ahora hagamos de cuenta que las que varían de tempo también tienen tempo fijo, o limitemos a 2 o 3 versiones por tema. Podés lanzar eso?

How it is made, with one rule for every song and no analysis of which ones
change while they play:

- A song gets a track at each tempo the game asks for, **three at most**.
  With more, the three that stay closest to what its commands ask for, and
  each command gets the nearest.
- A song that is already playing goes on, as today: a command that only
  changes its tempo does not start it again nor change its track. The
  tempo counts when the song starts.

So Vampires Dawn's escape does not restart at each step, and when map 172 or
a battle does restart the song, it comes back at a tempo near the one asked.

### 2026-12-16, Hornero: the escape again: the 0.6 s is a bug of ours, and the battles stop the clock

Answering taro's questions in chat:

- **The 0.6 s of `Cemetary` on map 172 is the console's, not the game's.**
  By easyrpg's code it is never heard. Its own task:
  `a-map-s-parallel-events-first-run-after-the-fade-in-not-in-its-black`.
  The song does start again there in RM2k too, at 140.
- **The battles play their own song**, `Fight` unless the player chose
  another in the game's battle music menu (common event 28). Nothing on maps
  172 to 176 changes it.
- **The clock stops in a battle.** It is variable 98, counted by a parallel
  event of each map, not a common one, and the map does not run during a
  battle. Seen on the console: it stayed at 14 for some 1,250 frames of one.

### 2026-12-17, Hornero: changed: every tempo gets its track, and advocate's log warns

taro, in chat, after seeing what baking Vampires Dawn's escape would take:

> Hmm bueno, entonces hagamos las 9 o 10 versiones que necesitamos y ya. Más simple. Si eso se vuelve un problema en algún momento, lo revisaremos. Que el log de advocate deje warnings/comentarios al respecto, igualmente: más de N versiones de un mismo tema, X mb consumidos por ello.

So the rule above changes:

- **No limit of three**: a song gets a track at every tempo the game asks for.
- **A command that asks for the playing song at another tempo changes to
  that tempo's track**, which starts from its beginning: the MSU-1 cannot
  start one in the middle. With the same tempo the song goes on, as today.
  This half is Hornero's reading: without it the escape's tracks would
  hardly ever be heard.
- **`advocate`'s log warns** of each song with more than three versions, with
  its tempos and the MB its versions add, and gives the total. Three is
  Hornero's number.

### 2026-12-17, Hornero: a playing song does not change track after all

taro, in chat, on a mock-up of the escape's song starting over at each step
(`/shared/audio/2026-12-16-vampires-dawn-escape/3-mockup-starting-over-at-each-step.wav`):

> hmm 3-mockup-starting-over-at-each-step es inescuchable...

So that half is withdrawn: the tempo picks the track when a song starts, and
a song already playing goes on. No limit on the versions and the log's
warnings stand. The escape itself goes back to
`vampires-dawn-the-escape-s-song-speeds-up-with-the-msu-1`.

## Log

### 2026-12-17, Tijereta: a track at every tempo: made, and what it weighs

Branches `tijereta-tempo` in the-advocate, the ports and the book. First
made with three at most, and then without the limit, as the last comments
say; switching the track of a song that plays was written, and taken out.

Each song has a track at every tempo the game asks for (`tempos.rs`, in
rm2k-snes-audio). A MIDI's tempo changes are scaled and a recording is
resampled, as easyrpg-player's two decoders do. The ROM picks in
`msu_track_pick` (`runtime/bgm_level.s`), when a song starts.

Built with `TRACKS=1`, against the delivered cartridge:

| game | tracks before | after | difference |
|---|---|---|---|
| ABL | 106, 2,537.3 MB | 108, 2,531.6 MB | -5.7 MB |
| Vampires Dawn | 105, 2,613.6 MB | 116, 2,854.9 MB | +241.3 MB |
| LISA | 21, 206.8 MB | 39, 441.0 MB | +234.2 MB |

In ROM: 64 bytes of FAR4 —Zounds' FAR3 has 8 left—, 7 fewer of bank 0, and five bytes of data per
track of each song that has more than one, plus one: 16 in ABL, 71 in
Vampires Dawn, 141 in LISA. No RAM.

**`advocate build`'s log** says what the tempos add, and warns of each song
with more than three tracks (`MANY`): `MW-Battle` in Vampires Dawn, 10
tracks, the other 9 add 187.7 MB; `TV`, 4, and `The Sireen's Call`, 5, in
LISA. Only when it makes tracks: with `--without-tracks`, which is the
ports' `just build` without `TRACKS=1`, there is nothing to weigh.

**Vampires Dawn's escape**, with a copy of `escape.py` on bsnes' log, from
the counter at 4: on map 176 one start, the track at 70, up to the
explosion; on 172, `Cemetary` and then the one at 140.

**The Game Over's song counts as asked for at 100**, because that is how
the ROM plays it, whatever the database says:
[`the-game-over-song-ignores-its-volume-tempo-and-fade-in`](the-game-over-song-ignores-its-volume-tempo-and-fade-in.md).

ABL's title and LISA's, before and after, in
`/shared/audio/2026-12-16-tempo-tracks/`. Measured on the recordings, each
"after" is its "before" at 1.3 and at 0.8 times the speed.

`just deliver` already takes out of `/shared/builds/<game>/` the tracks the
build no longer has; nothing was deleted there.

### 2026-12-17, Tijereta: verified, for taro to hear

With the branches' tools: `just test`, `just lint`, the whole test game on
both cores (with FluidR3, as in CI: with the Microsoft SoundFont everything
fits and the package tests have nothing to look at), every port's
`just build`, `just boot` and ABL's `just tests`, all green. No golden
changed. Not tried on the console, nor any song but the two titles heard.

To merge: `just install advocate`. Every track is rendered once more.

For taro: the two titles before and after, in
`/shared/audio/2026-12-16-tempo-tracks/`.

### 2026-12-17, Tijereta: main merged, with the events' pass in the black, and verified again

Hurón's pass in the black touches the same starts: the same runs on the
merged tree, all green, and the escape again with the same tracks.

### 2026-12-17, Hornero: Merged and verified

Merged into main: the-advocate 41949962, ports 04c7ab02, docs cb2d38e. Each merged tree is the same as Tijereta's branch, which had main merged, so her runs hold for it: just test, just lint, the test game on both cores (1858 passed), the twelve ports' build, just boot (277 passed) and ABL's suite (660 passed). Run again on the merge: cargo fmt and the rm2k-snes-audio, cartridge and advocate crates' tests.

### 2026-12-17, Hornero: CI did not have ffmpeg

CI went red on the merge: the new test of a recording's tempo needs ffmpeg, and the Rust job's runner had none. Nothing wrong in the tracks; the job installs it now, the-advocate 6a77358b.
