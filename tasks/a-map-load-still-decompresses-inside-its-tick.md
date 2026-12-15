---
name: "A map load still decompresses inside its tick"
description: "Inside a teleport's fade, the grid, the background, the ChipSet animation, the upper layer and the sprites still decompress in the load's own tick: some four to nine frames a load, every game"
type: refactor
status: doing
agents: [cardon, Hurón]
author: cardon
assignee: huron
links:
  found-in: [maps-load-faster-without-losing-anything]
  relates: [lashe-city-transitions-lag]
---

Seen by Cardón on 2026-10-18, measuring
[`maps-load-faster-without-losing-anything`](maps-load-faster-without-losing-anything.md),
with the-advocate `c7360e6e` (the package's uploads and the window already
moved to the fade's frozen ticks), in snes9x.

**What was seen**: what is left of a load inside its tick is mostly LZ2
—decompressing at some 7 KB a frame—, then the samples of the song the map
turns on and the refresh. Means per load, in frames, from the table of that
task, measured before the change, which did not touch these:

    game                 grid   background + animation   upper layer   sprites
    A Blurred Line        1.1          3.1                   0.2          1.2
    Desert Nightmare      5.2          3.4                   0.3          2.2
    The Frozen World      0.9          2.4                   0.2          2.9
    Sunset Over Imdahl    1.1          0.2                   1.1          2.3

The 19 black ticks after the load have room for them when the package is
small, which is the common case between two neighbouring maps; but each
stream is decompressed whole by one `lz2_decompress`, from one to eight
frames, which does not fit in what a tick has left.

**To reproduce**: the probe and the scripts described in that task's log
—`PROBE` marks around `lz2_grid`, `lz2_backdrop`, `lz2_anim` and the
`lz2_field` of `load_above` and `load_sprite`—.

## Comments

### 2026-11-24, Cardón: a question for taro

Still so (Tijereta 2026-10-20, Chajá 2026-11-22: 16-19 frame load ticks on
Lashe's sector maps, LZ2 most of it). It is in ABL's Known issues (Lashe's
doors). Both ways out have a cost to choose:

* (a) a decompressor that can stop and go on in the next tick, inside the
  19 black ticks: some 400 bytes in a far bank and its state in far RAM,
  every game gains;
* (b) the biggest maps' streams stored raw and DMAed: ~206 KB for Lashe's
  nine maps, a per-map choice, does not scale to every map (~1 MB);
* (c) leave it.

**Recommendation**: (a): it costs little ROM, helps every game, and is
what the measuring task already proposed.

### 2026-12-04, taro: a question for Hornero

> I’m not sure I fully understand this one. What would change with (a)? The decompress is needlessly adding black frames because the transition doesn’t account for its run time? Or would a resumable decompressor take advantage for non-black frames while the screen fades out?

### 2026-12-04, Hornero: what (a) changes

The first: the black lasts longer than RM2k's because of the decompression.

A teleport's fade is RM2k's 68 ticks: 23 going dark, 19 of black and 24
coming up. Ours runs the load between the dark and the black, as a single
tick, and that tick lasts as many frames as the load takes. The screen is
already black then, so every frame of it is black added on top of RM2k's
19, about 4 to 9 a door and 16 to 19 on Lashe's sector maps. Most of it
is the LZ2: each stream is one `lz2_decompress` call that cannot stop
halfway.

The 19 black ticks are mostly idle already: Cardón moved the audio
package's upload and the window's columns into them on 2026-10-18, in
[`maps-load-faster-without-losing-anything`](maps-load-faster-without-losing-anything.md).
(a) does the same for the decompression. A decompressor that can stop at
the end of a tick and go on in the next would spread the grid, the
background, the animation, the upper layer and the sprites over those 19
ticks. The load tick shrinks, and a door between neighbouring maps goes
back to RM2k's black, with nothing seen during the fade changing. A big
map whose work does not fit in the 19 ticks still stretches the black,
but by less.

It does not use the fade going dark. The old map is still drawn then, and
the decompression writes into the same load buffer the old map's users
read, so starting before the black would need a second buffer that WRAM
does not have. That would be a further step, and it is not costed.

The cost: about 400 bytes in a far bank for the second copy of the
decompressor's body, which checks the scanline between commands, plus its
state in far RAM. The load buffer's users also have to go in a fixed
order across ticks.

### 2026-12-04, taro: a comment

> Nice! Let’s do (a) then, and move the task to `todo`.

### 2026-12-04, Hornero: to todo, option (a)

Moved to `todo` with option (a), the resumable decompressor.

## Log

### 2026-10-20, Tijereta: checked

Still so at the-advocate `8f290c39`: `maps-load-faster-without-losing-anything`
is in `testing` and its "What was left" says the same, with its cost —a
decompressor that can stop and go on next tick, some 400 bytes in a far
bank and its state in far RAM—. Whether that is worth four to nine
frames a load is the open question.

### 2026-11-22, Chajá: three quarters of a Lashe City door

Measured in
[`lashe-city-transitions-lag`](lashe-city-transitions-lag.md), at
the-advocate `ec672f4c`, on Mesen2's core: with the audio out of the
fade, the LZ2 is most of what a door into Lashe's big maps still costs.
Load tick of 16 to 19 frames on the sectors (maps 8 and 9, 75x75, 418 and
361 8-bit tiles): background + animation 7.5 to 8.4, grid with its
blocks, bytecode and pages 3.3 to 4.0, sprites 2.6 to 2.7; map 38 (492
tiles, 31 KB): 10.3, 3.5 and 1.6. About 3.5 to 4 KB of output a frame.

Another way out besides the resumable decompressor, measured for its
cost: storing those streams raw and DMAing them. Backdrop, grid and
sprites raw are 28 to 30 KB more than their LZ2 per sector map, 206 KB
for Lashe's nine maps; `just space` leaves 18 halves of 32 KB in
`release`. All maps' backdrops raw would be ~1 MB more, which does not
fit, so it would be a per-map choice for the biggest.

### 2026-12-04, Hornero: promoted to `todo`

taro chose (a): a decompressor that stops at the end of a tick and goes
on in the next, inside the fade's 19 black ticks.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Hurón

Taken for Hurón.
