---
name: "PlayMovie plays the movie from the .msu"
description: "The video player tried on the FX Pak goes in the tools: a converter stage that decodes a game's movie with ffmpeg into the .msu and a track, and a screen of the runtime that plays it. Without the MSU-1 a movie stays as it is today"
type: feature
status: testing
status-changed: 2026-12-24T10:56:04-03:00
created: 2026-12-22T11:39:25-03:00
author: hornero
assignee: taro
agents: [Aguará]
links:
  found-in: [an-msu-1-video-player-tried-on-ib-s-storybook]
  relates: [dooms2-the-sacrifice-s-movie, ib-the-storybook-s-movie]
---

The experiment holds 224x144 and 256x144 at thirty pictures a second on taro's FX Pak, and taro chose
**ffmpeg** to decode the movies. What it takes was counted there, in "what PlayMovie would take":

* **The converter**: a stage that decodes with ffmpeg, scales, calls Adeleine and packs, cached by
  movie. The pictures go behind the rest of the `.msu`, the sound is one more track. Size and rate are said
  in the port's `.toml`, and refused if they do not fit. Without ffmpeg, a game that converts a movie
  fails saying so; one without movies does not need it.
* **The runtime**: a screen of its own, like a battle, that gives the map back. The song stops and comes
  back; the music's IRQ by line is taken and given back.
* **After a seek the player skips pictures**, or it stays behind the sound; the prototype does not.
* **The screen comes back on in the horizontal blank**: the prototype's white line on the console, in
  the experiment's log, is settled before this.
* A game without movies pays as little as can be, by `.ifdef`.
* The book: the divergence —the picture in the middle, at the size that fits—, the `.msu`'s page, and
  ffmpeg's new use.

**Which game plays its movie is its port's choice.** Ib has the storybook made of pictures, which also
works without the MSU-1; Dooms 2 skips its own.

## Log

### 2026-12-22, hornero: opened in todo

taro answered who decodes. Nobody has taken it.

### 2026-12-23, hornero: Queued for tonight, with Ib's movie back in its data

taro, 2026-12-23, asked whether to do it:

> Dale! Va a quedar más lindo Ib así, y el experimento del storybook ya confirma que se puede.
>
> Y podríamos revertir los cambios de Ib

So Ib's page gets its `PlayMovie` back, and the seventy pictures, `Music/storybook.mp3`, their part of
`data/README.md`, the golden and what of `test_ib_storybook.py` is theirs go. **In a commit of its own, and only once the movie
is seen and heard on the cartridge**, with its place in the scene right before and after. What is lost with it: without the
`.msu` the movie is skipped, where the pictures were seen in silence; the scene has to go on well all the same.

taro has not played Ib whole and does not want it told: the delivery's text says what to try without telling the scene.

### 2026-12-23, Aguará: the design, as it is being written

From the-advocate `18f58258`, the ports' `711a1546` and the book's `cc96cf4`,
on branches `aguara-movie` of each. What is decided, before it is measured:

* **A crate of its own, `rm2k-snes/movies`**: the arithmetic of what fits
  (`Layout`), one picture's colours and tiles (Adeleine's
  `merge_least_visible` to 255 and black, then each pixel to the nearest
  colour left, as the experiment's `colours`), and the conversion, which
  runs `ffmpeg` and keeps its answer in the disk cache under the movie's
  bytes, the size, `ffmpeg` and the code of the crate and of Adeleine, by a
  `build.rs` of its own. Not one of the stages `stage::call` caches: its
  answer is megabytes, kept as they are.
* **The project asks for movies with `[movie] width, height, fields`**, and
  without it every `PlayMovie` is skipped as before and nothing needs
  `ffmpeg`: nothing else can choose between a bigger picture and a faster
  one. A size that does not fit stops the build.
* **`OP_MOVIE` is 0x6D**, the next after `OP_ENTER_NAME`, and goes only in a
  cartridge with `MOVIES > 0`, as that one with `NAME_SCREEN`.
* **In the `.msu`, an entry per movie** behind the samples' versions: the two
  tilemaps and the pictures, each row of tiles and each palette behind its
  number. In ROM, a row of `movie_table` per movie, in `musicdata.inc`.
* **The sound is an MSU-1 track numbered from 1000**, by the movie's place
  among the game's, far from the songs', which the music's stage refuses if
  they ever get there. A movie without sound has none.
* **The runtime, `movie.s`, in `FAR3`**: the line under the picture is the
  clock —the vertical IRQ, taken from `irq_music` with interrupts masked and
  a `wai`—, the NMI's count says which field each wake is, and a picture
  that is late is not shown: the ones up to where the sound is are skipped
  with a seek. A row with a wrong number does the same.
* **The song that sounds stops and comes back from its start**; one already
  faded out does not come back.

### 2026-12-23, Aguará: The movie plays in the test game, every field measured

Branches `aguara-movie` in the-advocate, the ports and the book; not merged yet.

**The opcode is `OP_MOVIE = 0x6D`**, the next after the last, with the movie's place among the ones
the cartridge plays. It is assembled only with `MOVIES > 0`, as `OP_ENTER_NAME` with `NAME_SCREEN`.

What the test game's `tests/test_movie.py` measures on `release`, with its `.msu` and tracks beside
it, on snes9x and bsnes, at 256x144 and thirty pictures a second —the size with fewest lines to spare—:

* every field of the four seconds shows one whole picture of the `.msu`, at 15 bits, each for its two
  fields, in order: 120 of 120, none skipped, no wrong row;
* each of the four beeps starts within a frame of the flash it goes with;
* the longest part took **117 of the 118 lines** a field has without picture, the prototype's number.
  The first build took 118: the first line of each picture was the one before's for a field. What
  bought the line back was taking out of the gap everything that can wait for the screen to be on
  —the counts, the next place— and giving the palette a DMA channel of its own;
* a `.msu` with a row's number damaged: that picture is shown, the ones a seek cannot bring in time
  are skipped, and from there every picture is on the screen in the fields it would have been;
* the map comes back as it was, and its song from the start; after a `FadeOutBGM` and an
  `EraseScreen` the pictures are seen and the silence stays;
* without the MSU-1, or with a `.msu` signed as another build's, the page goes on.

The clip is ours: `test-game/Movie/Countdown.avi`, generated by `tests/movie_clip.py` with `ffmpeg`
alone, each picture carrying its number as eight squares.

### 2026-12-23, Aguará: Ib plays its movie, and the pictures are gone

Ports `fcab6076` (`[movie]` in `ib/advocate.toml`: 192x160, two fields a picture), `643cf45e` (the
page as the game has it, `PlayMovie` in its place; the seventy pictures, the song and their section of
`data/README.md` gone) and `15229403` (the goldens). The revert was committed only after the movie was
seen and heard on the cartridge built with its tracks, in snes9x:

* 2585 pictures of 2585, none skipped, no wrong row, in 5172 frames —86 seconds—; the longest part took
  99 of the 102 lines that size leaves;
* the sound the core gives, against the file's own decoded by `ffmpeg`: correlation 0.95, two frames
  after the frame the command starts in, which is when the first picture is on the screen;
* four frames of it looked at: whole, in the middle, its text sharp.

The movie is 80.8 MB of the `.msu` and its sound is track 1001: the tracks of the movies are numbered
from 1000 by their place among every movie the game and the RTP have, and the RTP has one.

`tests/test_ib_storybook.py`, on both cores: with the `.msu` every picture in its turn and the room
back with its door open; **without the MSU-1 the movie is skipped and the door opens all the same**
—the story is then not told, where the pictures in the ROM told it in silence—; and the other answer.

A port's test found `MV_STATE` reading garbage before the first movie: nothing clears it at boot. The
tests clear it (the-advocate `25bdc8cd`).

**What no test covers**: a card that falls behind and a seek that takes time, which the suite's cores
do not have; the dash above the picture, which they do not draw; and a movie played over a map with
colour math or a mask on BG1 —it goes through `pano_mode3`, as every screen that opens over a map,
but no case plays one there—.

### 2026-12-24, Aguará: Verified whole, on the branches

the-advocate `aguara-movie` at `6f311645`, ports at `15229403`, the book at `47c7c29`; `main` of the
three had not moved, so there was nothing to merge in.

Run with the branch's tools, installed in its worktree:

* `just test-game`: 2710 passed, both cores, the movie's fifteen among them;
* `just test` and `just lint` —rustfmt, clippy, Goombario over every cartridge of the test game—: green.
  `just test` was red once, on the names test reading the clip as text, fixed in `274f4f3f`;
* `just rust-test` with the real SoundFont: every crate green, after a doc example rustdoc took for
  Rust (`6f311645`, a comment: the suites above ran on the binary from before it);
* the ports: `just build` links every game, `just boot` 648 passed, and ABL's `just tests` 659 passed.

**A game without movies pays nothing**: Dooms 2 built by `main`'s tools and by these is byte for byte
equal but for the build's id, by `advocate compare`, the `.msu` too. Dooms 2 keeps skipping its movie:
its project has no `[movie]`.

Captures of the test game's clip playing, for the look: `/shared/captures/2026-12-24-playmovie-from-the-msu/`.
A gradient of every hue shows steps at 255 colours a picture; Ib's movie, a drawing, does not.

To install after the merge: `just install advocate`.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 78fb867a, the ports 1911f9c2.
