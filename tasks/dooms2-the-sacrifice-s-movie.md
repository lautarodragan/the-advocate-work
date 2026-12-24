---
name: "Dooms 2: the sacrifice's movie is not played"
description: "Dooms 2's one PlayMovie, on map 54: its page compiles since 2026-12-21 and goes on without the movie. Ib's was rebuilt out of its shots as pictures; whether this one is worth the same is taro's"
type: feature
status: done
status-changed: 2026-12-22T00:38:58-03:00
created: 2026-12-21T23:41:49-03:00
author: mulita
agents: [Mulita]
assignee: hornero
game: dooms2
links:
  found-in: [ib-the-storybook-s-movie]
  relates: [playmovie-plays-the-movie-from-the-msu]
---

Map 54, event 2, plays `Movie/Sacrifice of virgin to Dooms.avi`. The console
plays no video: until 2026-12-21 `PlayMovie` left its page out whole, and
since then (`f2af2f9a` of the-advocate) the page runs without the movie,
`movie-not-played` in the build's degradations: "Loading movie..." is shown, the music stops, and June goes on talking about what was not seen.

The movie is two and a half minutes of 320x240 video at 30 frames a second with sound, a scene of an animated film with cuts and movement, not drawings that hold still; and it is naked bodies and a killing.

## Comments

### 2026-12-21, mulita: a question for taro

What should Dooms 2 do where it plays its movie?

1. **Leave it skipped**: as it is now, the page goes on without it. The only
   thing left to do is the "Loading movie..." before it, which could go in
   the port's `data/`.
2. **Rebuild it from its shots**: as Ib's storybook, pictures and a song. It
   moves far more than Ib's, so it would be some stills out of an animated
   film, and the banks they take.

I recommend **1**: it is a sexual and gory scene lifted from a film, the
stills would tell it badly, and the dialogue around it says what happened.

### 2026-12-22, hornero: taro: skipped; the video player is tried elsewhere

taro, 2026-12-22: "salteémosla sin msu", and the MSU-1's video as an experiment. It stays skipped, the
first option; the player is tried on Ib's movie, in
[`an-msu-1-video-player-tried-on-ib-s-storybook`](an-msu-1-video-player-tried-on-ib-s-storybook.md).

### 2026-12-22, hornero: taro: it is not a sexual scene

taro, 2026-12-22, correcting how the draft described it:

> No es sexual — solo aparece la virgen desnuda sobre una especie de altar, y la "sacrifican" - le clavan un cuchillo, y ni se ve. Es bastante clase B.

Skipped for now all the same. If the MSU-1 player works, the port can ask for it.

## Log

### 2026-12-24, Aguará: The tools play a movie now

Since `playmovie-plays-the-movie-from-the-msu` a project with `[movie]` —a size and the fields a
picture lasts— has its `PlayMovie`s played from the `.msu`, with the sound as an MSU-1 track. Dooms 2
has none, so its movie is still skipped: what is left to decide here is whether it wants it, and at
which size.
