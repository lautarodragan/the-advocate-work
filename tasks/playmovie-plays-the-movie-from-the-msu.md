---
name: "PlayMovie plays the movie from the .msu"
description: "The video player tried on the FX Pak goes in the tools: a converter stage that decodes a game's movie with ffmpeg into the .msu and a track, and a screen of the runtime that plays it. Without the MSU-1 a movie stays as it is today"
type: feature
status: doing
status-changed: 2026-12-23T20:30:34-03:00
created: 2026-12-22T11:39:25-03:00
author: hornero
assignee: aguara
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
