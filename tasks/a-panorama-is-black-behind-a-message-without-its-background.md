---
name: "A panorama is black behind a message without its background"
description: "On a map whose panorama is BG2 —mode 3—, a line of text without its window takes the panorama off the whole width of the screen and leaves a black band: A Blurred Line's farewell to Lashe City, map 64"
type: bug
status: testing
status-changed: 2026-12-23T01:09:25-03:00
created: 2026-12-22T22:27:30-03:00
author: taro
agents: [Hornero, Calandria]
game: abl
assignee: taro
links:
  relates: [a-panorama-is-black-beside-a-message-s-own-frame]
  found: [the-letters-of-a-bare-message-go-on-black-over-a-panorama]
---

Reported by taro on 2026-12-22, playing A Blurred Line in Mesen: map 64, "Leaving Lashe City
Scene", event 2, "They're probably already dead...".

![The scene: the text's lines are black where the sky should be](images/a-panorama-is-black-behind-a-message-without-its-background/the-scene.png)
![The panorama without the map's ground: the band goes from edge to edge](images/a-panorama-is-black-behind-a-message-without-its-background/the-panorama-alone.png)

**What it should be**: the page asks for that box with `MessageOptions [1, 0, 0, 0]`, without a
background. RM2k writes the text straight over the sky.

**Why**, read in the code and in the build's log: map 64's panorama, `lashepan`, goes in mode 3,
where it **is** BG2, and on a line of text BG2 is the window's tilemap from edge to edge. The wall at
the left stays because it is BG1. For the layer above a map this was solved by copying its cells into
the window's, `runtime/message_layer.s`; `bake`, in `rm2k-snes/mapdata/src/layer_text.rs`, leaves out
every map whose panorama is not in mode 1. The book says so in "The window without a background does
not cover the characters".

**Where**, counted over A Blurred Line's `data/` against its converter's log: 16 maps have the
panorama in mode 3, and five of them have boxes of this kind: 13 (1 box), 64 (3, one for each way the
scene can go), 205 (8), 241 (1) and 303 (1). Read, not played, but for 64. The other games were not
counted; the book names Vampires Dawn's intro, "Skip Intro ?".

**What to find out first**: whether the window's cells can carry the panorama's as they do the layer
above's. Two halves: the cells without letters, which only copy tilemap entries, and those with
letters, which need the text's colours in the panorama's palettes. A panorama that scrolls by itself
is off the grid of cells, and is apart. If it costs something to be chosen, it goes back to taro.

It is the same cause as [`a-panorama-is-black-beside-a-message-s-own-frame`](a-panorama-is-black-beside-a-message-s-own-frame.md),
Ib's: they are better done together.

## Log

### 2026-12-22, hornero: Opened, straight to todo

Verified, and towards RM2k with nothing to choose yet. Not started.

### 2026-12-23, Calandria: the sky goes on beside the letters

The same as [`a-panorama-is-black-beside-a-message-s-own-frame`](a-panorama-is-black-beside-a-message-s-own-frame.md):
the cells without letters carry the panorama's, through what already carried
the layer above, `runtime/message_layer.s`. The second half, the cells with
letters, breaks, and is a question for taro in
[`the-letters-of-a-bare-message-go-on-black-over-a-panorama`](the-letters-of-a-bare-message-go-on-black-over-a-panorama.md).

Seen on map 64, "They're probably already dead...": the black is as wide as the
words. 205's camera and sky stop on the grid too, computed and not played. On
13, 241 and 303 the panorama scrolls on its own and the line is as it was.
Vampires Dawn's "Skip Intro ?" too: it is a choice, and its boxes type colours.

A `ChangePBG` with such a box up leaves its lines black until the next box.

### 2026-12-23, hornero: In main

the-advocate `4c2b6398`, ports `4ab30121`, with the rest of the night's branches. Run on the merged tree: the
test game, 2633; ABL's suite, 660; just test, rust-test and lint; and the ports' boot, 599 of 601, whose two reds, one
chapter of Ib's walk on both cores, were fixed and all of Ib's 200 run again.
