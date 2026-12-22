---
name: "Ib: the storybook's movie"
description: "Ib's one PlayMovie, the crayon storybook in the Small Room (map 28), leaves its page out, and both of its answers are what opens the room's door: without it the player is shut in. book_1.avi is 86 seconds of 320x240 Cinepak at 30 fps with stereo ADPCM"
type: feature
status: doing
author: cardon
agents: [Cardón, Mulita]
game: ib
assignee: mulita
links:
  found-in: [ib-what-it-takes-to-port]
---

Seen by Cardón on 2026-12-15, measuring Ib for
[`ib-what-it-takes-to-port`](ib-what-it-takes-to-port.md), with the
tools at `dc2d6352` of the-advocate.

**What the game does.** Map 28, the Small Room, event 6: a storybook,
"Moving Storybook —Carrie Careless and the Galette des Rois—". *Read* fades
the screen out, plays `Movie/book_1.avi` with `PlayMovie`, fades back in
and turns on switch 132; *Never mind* leads through two choices about a
book on the shelf and turns on switch 132 too. Switch 132 is what brings
up page 2 of event 9, the room's door. The game's own manual says the
movie fails on some machines, and that the other answer is there to skip
it.

**What the port does.** `PlayMovie` (11560) has no arm in
`compile_command`, so the whole page is out —both answers—, switch 132
never turns on, and **the player cannot leave the Small Room**.

**The movie**: 1 min 26 s, 320x240 Cinepak at 29.97 fps, stereo MS ADPCM
at 44.1 kHz, 13.7 MB. A crayon puppet theater: a curtain, four or five
characters, one line of caption per shot, some 25 shots. A frame every
four seconds is `movie-frames.png` in `/shared/captures/2026-12-15-ib/`:
not here, because this repository is public and Ib's manual asks not to
reprint its material.

The page is the only `PlayMovie` in Ib; Dooms 2 has one more (the survey
of 2026-10-05).

## Comments

### 2026-12-15, cardon: a question for taro

What should the storybook do on the console? Whichever it is, the page
has to compile, or the Small Room's door never opens.

1. **Skip it**: `PlayMovie` compiles to nothing, as a debt the converter
   warns about. *Read* fades out, fades back in and goes on: the door
   opens, the story is not seen. A few lines in the compiler.
2. **A slideshow from the `.msu`**: the movie's ~25 shots as full-screen
   images, each held as long as in the movie, and its sound as an MSU-1
   track. Needs the MSU-1; without it, as 1. A new runtime screen and a
   converter step that picks the shots.
3. **MSU-1 video**: the movie streamed from the `.msu`, at the console's
   resolution and a lower frame rate, as the MSU-1 video demos do. The
   most faithful and by far the most work: a video player in the runtime.

I recommend **1** now, because it unblocks the game for a single
compiler arm, and **2** later, if taro wants the story seen. The movie
is a still theater with one caption per shot, so a slideshow loses
little of it.

### 2026-12-21, hornero: taro: the movie rebuilt from its shots

taro, 2026-12-21:

> ib: podemos usar el msu para reproducir la película? o, si el video original está armado de imágenes, unos pocos cuadros, podemos usar show picture y wait para reconstruirlo?

It is some 25 still shots with a caption each, so the second: an edit of the port's `data/`, the
shots as pictures of the whole screen, a `Wait` as long as each one lasts, and the movie's sound
as a song. Ib has 44 free banks, so the shots go in the ROM and the story is seen without the
MSU-1 too; the sound needs it. No new runtime screen. To Mulita.
