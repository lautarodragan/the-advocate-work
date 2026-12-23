---
name: "Ib: the storybook's movie"
description: "Ib's one PlayMovie, the crayon storybook in the Small Room (map 28), leaves its page out, and both of its answers are what opens the room's door: without it the player is shut in. book_1.avi is 86 seconds of 320x240 Cinepak at 30 fps with stereo ADPCM"
type: feature
status: testing
status-changed: 2026-12-21T23:41:49-03:00
created: 2026-12-15T13:27:36-03:00
author: cardon
agents: [Cardón, Mulita]
game: ib
assignee: taro
links:
  found-in: [ib-what-it-takes-to-port]
  found: [a-big-picture-that-replaces-another-blinks, dooms2-the-sacrifice-s-movie, the-big-pictures-of-one-map-are-drawn-one-after-another, one-edited-image-expires-every-image-s-answer]
  relates: [an-msu-1-video-player-tried-on-ib-s-storybook, playmovie-plays-the-movie-from-the-msu]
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

## Log

### 2026-12-21, mulita: the shots, and two gaps in the tools

The movie is more alive than its survey said: every caption is a shot, but
between them the curtain opens and closes five times, Carrie's friend comes
and goes, the mother enters, the saw falls. Looked at frame by frame, it is
70 different pictures shown 76 times, the captionless half seconds between
two lines left out because each would be one more black blink.

Two things were missing in the-advocate, each its own commit in
`mulita-movie`:

* `PlayMovie` compiles to nothing, with the converter's warning and a
  `movie-not-played` in the degradations (`f2af2f9a`), so a page with one is
  not left out whole in any game;
* a song the game never had had nowhere to go: the build read `Music/` from
  the `.zip` alone. Now what a port adds in `data/Music/` and `data/Sound/`
  is read together with the game's (`09ae6409`).

### 2026-12-21, mulita: seventy pictures, a song, and the door opens

In the ports, branch `mulita-movie`: an edit of `ib/data/`, told in its
`README.md`. *Read* replaces `PlayMovie` with 76 `ShowPicture`s of the whole
screen, each with its `Wait`, and a `PlayBGM` of the movie's sound,
`data/Music/storybook.mp3`. It is replaced and not kept in a branch for
RPG_RT: those are commands RPG_RT has. RPG_RT itself was not run.

* **What it takes**: 23 of Ib's 44 free data banks, 21 left; 583 tiles in
  each of the two layers measured, 18 KB. In the repository, 1.7 MB of PNGs
  and 2.2 MB of MP3; the track is 14 MB.
* **The captions are whole and readable** scaled from 320x240 by the
  converter, raw and through blargg's composite filter: their strokes are two
  pixels wide. Nothing was cropped nor redrawn.
* **Without the MSU-1 it is silent**, as the rest of Ib's MP3s; the pictures
  are in the ROM and the timing is the same.
* **Picture against sound**, on snes9x with the MSU-1, the sound found in the
  capture by correlation: the song keeps its place from beginning to end. A
  change of picture takes some 1.45 frames more than its `Wait`, 1.8 s over
  the whole story, so the `Wait`s count it. Since then the pictures are
  between 0.10 s early and 0.12 s late.
* **Black between pictures**: 2 frames in 41 changes, 3 in 33, 4 in one:
  [`a-big-picture-that-replaces-another-blinks`](a-big-picture-that-replaces-another-blinks.md).
* **The first build of the pictures is dear**: twenty minutes on a loaded
  machine, a minute and a half from the cache. Two drafts say why:
  [`the-big-pictures-of-one-map-are-drawn-one-after-another`](the-big-pictures-of-one-map-are-drawn-one-after-another.md)
  and
  [`one-edited-image-expires-every-image-s-answer`](one-edited-image-expires-every-image-s-answer.md).

`PlayMovie` compiled to nothing also lets Dooms 2's one page with it in:
[`dooms2-the-sacrifice-s-movie`](dooms2-the-sacrifice-s-movie.md), with a
question for taro. That page was compiled, not played.

The test, `tests/test_ib_storybook.py`, reads the story to its end and goes
out by the door, and the same for *Never mind*, on both cores; red on the
ports' `main` with its tools.

What to look at: `/shared/captures/2026-12-21-ib-storybook/`, a video of the
whole scene with its sound, every shot, and the captions through composite.

### 2026-12-22, mulita: main merged, and what ran

With `main` of the three repos merged into the branches:

* the-advocate: `just test`, `just lint`, and the crate tests of
  `rm2k-project` and `rm2k-snes-events`; the whole `just rust-test` ran
  before the merge. Not `just test-game`, nor A Blurred Line's suite: no
  file of the runtime changes.
* the ports, only Ib and Dooms 2 built: `test_ib_*`, `test_dooms2*`, and the
  two games' part of `test_boot`, `test_title_first` and
  `test_message_frames`.

To install when merging: `advocate`, before building the ports. The build of
Ib after the merge drew the seventy pictures again, twenty minutes: what
`main` brought had expired the images' answers.

### 2026-12-22, hornero: In main

Merged and pushed, the-advocate `31add718`, the ports `e658dbee`, with the whole verification green on
the merged tree: `just test` 41, lint, `just boot` 332, ABL 660, the test game 2534, the crates
project and events. Only Ib and Dooms 2 change.

### 2026-12-23, hornero: Its pictures go when PlayMovie plays the movie

taro's, 2026-12-23; the why and how are in [`playmovie-plays-the-movie-from-the-msu`](playmovie-plays-the-movie-from-the-msu.md).
