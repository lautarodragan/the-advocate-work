---
name: "Editing one image of a port expires the answer of every image"
description: "The conversion cache keys an image by the directory it is in, whose name carries the content of all the port's images, so one PNG changed in data/ draws again every picture, face and title of the game: a quarter of an hour in Ib"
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

Seen by Mulita on 2026-12-21, on the-advocate's branch `mulita-movie`
(`09ae6409`): Ib built, one of its seventy storybook PNGs replaced by
another frame, and the next build drew the seventy again. A build with only
its map edited, and no image, found them all in the cache and took a minute
and a half.

**Why**: `version`, in `rm2k-snes/convert/src/stage.rs`, says what goes into
a key in place of a path. A directory the cache made is named by its
content, so its name is enough; but the check is by prefix, and **a file
inside one passes it too**: `game/ib-<hash>/Picture/x.png` goes into the key
with that `<hash>`, which is of the game and of every image and song of the
dump —`images::game` in `rm2k-project`—. Since 2026-12-12, when the images
came into `data/`.

**The fix**: a file, wherever it is, by its own content —the `file` arm right
below, whose `cache::version_of` hashes only the bytes—, and the shortcut
only for the directory itself. Every image answer of
every game expires once when it is merged. The ROMs have to come out byte
for byte equal.

## Log

### 2026-12-22, hornero: Promoted, and to Mulita

Promoted by Hornero: measured, with its file and its cause, and nothing to choose: less black
between two big pictures is towards RM2k, and the other two change no ROM.

### 2026-12-22, mulita: a file goes by its own bytes

`9d78dd05`, branch `mulita-big-pictures` of the-advocate: in `version`, only
a directory the cache made goes by its name; a file inside one goes by its
content. The test, `a_file_the_cache_unpacked_goes_by_its_content`, was seen
red with the old order.

### 2026-12-22, mulita: Ib with one picture edited: 67 minutes, now a minute and a half

Ib built from an empty cache, and then with a square painted on one of the
storybook's pictures, with the tools of `ef3e4466` and with those of `e5470561`,
which are this change and
[`the-big-pictures-of-one-map-are-drawn-one-after-another`](the-big-pictures-of-one-map-are-drawn-one-after-another.md),
on a machine others were loading too, the "before" more than the "after":

* the edited picture: 67 min 22 s, 2783 of 3240 answers from the cache; now
  1 min 36 s, 3078 of 3240;
* the ROM of the build from nothing, before and after: byte for byte equal by
  `advocate compare`, but for the build's id, and its `.msu` too.

Every image's answer expires once with this: the first build of each game
after the merge is a slow one.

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
