---
name: "A map load still decompresses inside its tick"
description: "Inside a teleport's fade, the grid, the background, the ChipSet animation, the upper layer and the sprites still decompress in the load's own tick: some four to nine frames a load, every game"
type: refactor
status: testing
status-changed: 2026-12-15T09:00:25-03:00
created: 2026-10-18T20:54:31-03:00
agents: [cardon, Hurón]
author: cardon
assignee: taro
links:
  found-in: [maps-load-faster-without-losing-anything]
  relates: [lashe-city-transitions-lag]
  found: [the-storm-s-banner-stays-on-screen-after-it-is-erased-at-stall-260-on-bsnes, desert-nightmare-s-loads-are-its-grid-and-panorama-on-an-erased-screen]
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

### 2026-12-15, Hurón: started

Starting points: the-advocate `80dda272`, the ports `8cbbbdba`, the book
`3733ee2`; branches `huron-loads` in the three, worktrees in
`~/scratch/huron/loads/`.

The measure, rewritten after Cardón's (his scripts are gone): every map of
a game reached with a door fade from the one before it in the cartridge's
order, requested as `go_to_map` does, counting hardware frames one at a time
from the request to the frame `fade` goes back to zero; what is kept is
**frames minus ticks**, what every tick that lasted more than a frame added.
In snes9x, without MSU-1 tracks, Vampires Dawn with its `.msu`.

First thing seen, at `80dda272`: after Desert Nightmare's boot a teleport's
fade lasts 25 ticks, not 68 —its show transition is the cut, so the fade
ends on the load's tick and there are no black ticks after the load to put
anything in—. Its real doors are `EraseScreen`, `Wait`, `Teleport`,
`ShowScreen`: the jump with the screen erased also ends on the load's tick.
So for Desert Nightmare this task gains nothing by construction; what it
spends there is the other two tasks' (the carried bytecode).

### 2026-12-15, Hurón: first measure

Measured before, at `80dda272` (snes9x, frames minus ticks per load, every
map from the one before it in the cartridge's order):

* Desert Nightmare, 189 loads: mean 19.9, max 30 (map 48). Every load 25
  ticks: nothing black after the load. Its real doors (`doors.py`, 55 plain
  doors walked into, `EraseScreen` … `Teleport` … `ShowScreen`): mean 21.3,
  max 28 (map 114).
* Vampires Dawn, 438 loads: mean 21.0, max 62 (map 225; 169 and 249 61).
  Almost all of it in the load tick: 17.4 frames a load on average.

With the decompressor polling (commit `a8926ca2` in the-advocate, branch
`huron-loads`), Vampires Dawn: mean 15.9, max 59. The load tick went to
2.8, but on the slowest maps one tick still lasted 20 to 33 frames. A
profile of 224→225 on Mesen2's core (`~/scratch/huron/loads/loadprof.py`,
profiler.py's analyser over the frames of one load) says what was left
unpolled: the streams that travel in the `.msu` (`lz2_msu_7e`/`7f`, some
17 frames, a decompressor of their own) and the song's samples, which
`song_ensure` uploads whole inside the load (some 21 frames). Both get
polled next.

### 2026-12-15, Hurón: the rest polled, and measured

`a50938b9`, on `huron-loads`: the `.msu` streams get polling copies of
their two bodies (in FAR4, chosen there, so bank 1 pays 4 bytes for the
choice instead of the 14 it paid before), and the song's samples poll
between two blocks (`load_poll_if`, from `upload_one`).

**Vampires Dawn, same method** (438 loads, snes9x with its `.msu`):

| | mean | max |
|---|---|---|
| `80dda272` | 21.0 | 62 (map 225) |
| `a8926ca2`, the decompressor polls | 15.9 | 59 |
| `a50938b9`, the `.msu` and the song too | 11.9 | 58 |

The load's own tick is down from 17.4 frames a load to 1.8. **Where it
breaks now**: on the slowest maps the load is longer than the black. Map
225's (Mesen2, `loadprof.py`) is some 49 frames —the sprites' streams from
the `.msu`, the song's samples, some 21 of them, the grid— against 19
black ticks; once those are spent the rest runs uncounted on the last
black tick, then the load's tail (`tail_pump`, some 12 frames drawing the
map's columns) and the package's settle. On 225 that leaves 31 + 13
frames on the two last black ticks. The mean is made of: the last black
tick 3.4 a load, its next 3.2, the tick the fade is requested on 2.7 —what
the load before left to `package_finish`, once the fade had ended, which
this measure charges to the next load—, the load's tick 1.8.

Nothing shown changes but the length: the ticks counted are black, the
animations' clock does not move with them, and the harness counts one
tick a frame (`load_poll_end`).

Desert Nightmare does not move with this, as said: no black after its
loads. Draft for that:
[`desert-nightmare-s-loads-are-its-grid-and-panorama-on-an-erased-screen`](desert-nightmare-s-loads-are-its-grid-and-panorama-on-an-erased-screen.md).

### 2026-12-15, Hurón: verifying the merged tree

Three more commits, found verifying: `7ab99168` clears `LOAD_POLL`,
`LOAD_COUNTS`, `TAIL_LEN` and `TAIL_PENDING` at boot —far RAM starts with
garbage on the console and in bsnes, and `lz2_decompress` reads
`LOAD_POLL` on every stream—; `969649d4` moves `load_poll` after the bodies
that call it, because ABL's `test_jumps_between_banks.py` took the bodies'
`lda a:0, x` for a call to it when it sat at the start of `FAR4` (it costs
nothing at run time; the reason is on the routine); `9d2c079d`: the test
game's `test_transitions.py` asked the cut's load to end on the jump's next
tick, and with the load's frames counted as black ticks it ends some ticks
later: it now asks where the load starts, which is what it meant.

One golden moved, in the ports (`4d616125`): Zounds' ExFont box, taken a
fixed 240 frames after the title, catches the box's waiting arrow in the
other half of its blink, because the case's teleport ends sooner; side by
side in `/shared/captures/2026-12-15-loads/`.

A red left as a draft:
[`the-storm-s-banner-stays-on-screen-after-it-is-erased-at-stall-260-on-bsnes`](the-storm-s-banner-stays-on-screen-after-it-is-erased-at-stall-260-on-bsnes.md).
With the polling, `test_storm.py`'s stall 260 on bsnes is red on every
run; with the polling off by hand it is green, and with the polling on and
a `Wait` of 1, 2 or 3 before the case's jump it is green too: one
alignment of the arrival against the stalled vblanks, the family of
`the-storm-s-banner-is-wrong-on-one-frame-in-bsnes-now-and-then`.

Costs, measured on the merged tree with `just space`'s numbers: Vampires
Dawn's bank 1 74 → 48 B (this task 10, the carried tail 10, the rest
main's), its far RAM 235 → 172; the test game's `lint` cartridge, bank 1
10 B left.

### 2026-12-15, Hurón: verified on the merged tree, to testing

Merged main again (the-advocate `2c9dfed4`, ports `0978a8ff`, docs
`8c30dc2`) and ran, with this branch's `advocate` from `install-local`:
`just test` (31 passed); `just lint-rust`; `just rust-test` with
`DITTO_CORPUS` and the MS GS SoundFont, `--no-fail-fast`, green;
`just test-game -n 6` with FluidR3 (as CI): 1740 passed, 2 red —the
storm's bsnes-260, the draft above, and `test_retro.py::test_a_frame_nobody_looks_at_is_not_drawn[bsnes]`,
which is main's `6a978b2c` asking for a bsnes core built with
`cores/bsnes-frame-skip.patch`; this machine's core was not rebuilt, not
this branch's—; `just lint-runtime` green; the ports' `just boot` 269
passed; ABL's `just tests` 659 passed.

Not covered by a test: the polling's timing itself beyond
`test_transitions.py` and the frame counts in the log above; ABL's map 66
was not measured.

### 2026-12-15, hornero: Merged and verified

Merged into main and pushed (the-advocate dc2d6352, ports 814eebb4, docs fa480c1). The loads' merge with the three batches went through the whole chain (just test, lint, rust tests, the test game on both cores with the patched bsnes, the ports' boot, ABL's suite): green but for the storm at stall 260, which Hurón's dc2d6352 fixed on top with main unmoved and its own full run green (test game 1742 passed, boot 269, ABL 659).
