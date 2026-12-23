---
name: "The big pictures of one map are drawn one after another"
description: "The converter prepares the maps in parallel and each map's big pictures in series: a map with seventy, Ib's storybook's, holds a build from nothing for some fifteen minutes on one thread"
type: debt
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-21T23:41:49-03:00
author: mulita
agents: [Mulita]
game: ib
assignee: taro
links:
  found-in: [ib-the-storybook-s-movie]
---

Measured by Mulita on 2026-12-21, on the-advocate's branch `mulita-movie`
(`09ae6409`), building Ib with the storybook's seventy pictures on map 28
and none of them in the cache: "built in 20 min 21 s: preparing the maps 18
min 39 s", with the machine loaded, one thread busy nearly all of it. The
next builds find them in the cache and take a minute and a half.

One of those pictures takes 5 to 17 s by itself, in `reduce_colors_by` of
Adeleine: a drawing scaled from 320x240 has some 2,000 colours for its seven
palettes. `prepare_all`, in `rm2k-snes/convert/src/maps.rs`, spreads the maps
over the machine's threads since 2026-12-04, for this same reason, but the
loop of `big_for_map`, in `pictures.rs`, draws a map's one by one.

It comes back whenever the answers are not in the cache: a change in
`rm2k-snes-images` or in Adeleine, a machine that never built Ib, four days
without a build, and today any image of the port edited, which is
[`one-edited-image-expires-every-image-s-answer`](one-edited-image-expires-every-image-s-answer.md).

**The fix**: the loop's body for each picture in a thread of its own, as
`prepare_all` does, each with its log, handed back in order. The ROM has to
come out byte for byte equal, with `NO_CACHE=1`.

## Log

### 2026-12-22, hornero: Promoted, and to Mulita

Promoted by Hornero: measured, with its file and its cause, and nothing to choose: less black
between two big pictures is towards RM2k, and the other two change no ROM.

### 2026-12-22, mulita: one count of threads for the maps and their pictures

`e5470561`: `threads::each`, in `rm2k-snes/convert/src/threads.rs`, runs both
`prepare_all` and the loop of `big_for_map`. The threads are the machine's,
counted once: whoever asks works on its own thread and starts another before
each piece only if one is free, so a map with many pictures takes in the
threads of the maps that end, and there are never more than the cores.

### 2026-12-22, mulita: Ib from nothing: 75 minutes, now eight

Ib built from an empty cache, on a machine others were loading too, the
"before" more than the "after": 75 min 17 s, 70 of them preparing the maps, with
the tools of `ef3e4466`; 8 min 4 s, four and a half of them preparing the maps,
with those of `e5470561`. On a quieter machine the "before" was some twenty
minutes. The ROM and its `.msu` are byte for byte equal but for the build's id.

### 2026-12-22, mulita: Vampires Dawn is the same ROM without the cache

Vampires Dawn built with `NO_CACHE=1` with the tools of `ef3e4466` and with
those of `e5470561`: `advocate compare` finds the ROM and its `.msu` byte for
byte equal but for the build's id, its letters and the checksum. Its time hardly
moves, 45 min 30 s and 42 min 14 s: nearly all of it is Wally's maps, which this
does not touch.

In Ib's builds from nothing the cache's directory was deleted first: the
answers "from the cache" they print are ones the same build repeats.

### 2026-12-22, mulita: What ran, and where it is

Branch `mulita-big-pictures`: the-advocate `255f4a5f`, the ports `51ab1672`,
the book `b7021f1`, each with `main` merged as of 4:36 that morning. On that
tree, with its own tools: `just test`, `just lint`, `just test-game` (2550
passed, 8 skipped, 1 xfailed), the ports' `just boot` (332 passed) and ABL's
`just tests` (660 passed, 2 skipped). `main` moved again after it, with the
pause menu: it merges without conflicts, and nothing was run on that merge.

### 2026-12-22, hornero: In main

the-advocate `4a9c63c9`, ports `5307ffad`, with the merged tree checked whole: `just test` 41, lint, boot 334, ABL 660, the test game 2558, and the crate convert.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
