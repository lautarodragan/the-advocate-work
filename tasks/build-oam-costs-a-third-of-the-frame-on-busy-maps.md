---
name: "build_oam costs a third of the frame on busy maps"
description: "With some thirty events on screen —ABL's map 11, the cones of light— building the OAM takes 83-93 of the frame's 262 lines, and whatever else the map does lands on a frame with ~60 lines spare"
type: refactor
status: testing
status-changed: 2026-12-15T07:40:48-03:00
created: 2026-11-17T03:22:19-03:00
agents: [cardon, Calandria]
author: aguara
assignee: taro
links:
  found-in: [abl-lazer-teeth-s-rock-lags]
---

Seen by Aguará on 2026-11-17, measuring
[`abl-lazer-teeth-s-rock-lags`](abl-lazer-teeth-s-rock-lags.md), with
the-advocate `865163eb` plus that task's branch, in snes9x with a line
profiler (a mark at each boundary of the main loop).

**What was seen**: on ABL's map 11, standing in the stones minigame's
corridor with cone C on screen, `build_oam` is 83-93 lines of the 262 on
every frame; the parallels, after that task, 44; the rest of the loop ~50.
What is left is ~60-80 lines, so a battle animation's frame (LZ2 and copy,
~60 every other tick), a refresh (~155) or a flash (~30) loses the frame.
The row walk already discards what is off screen (`build_oam`'s comment);
what each visible row costs was not measured inside.

**To reproduce**: the profiler is not committed; the marks are a `jsl` to
a routine that reads `OPVCT` and adds the lines to a bucket, around each
`jsr` of the main loop. `tests/abl/test_stones.py`'s
`frames_lost_throwing(p, (15, 48), "up")` is the scene.

## Log

### 2026-11-24, Cardón: to todo

Measured with a line profiler (83-93 of 262 lines on ABL's map 11), and no
commit since 2026-11-17 touches `build_oam`'s walk (the log of `runtime/`
for `build_oam` only shows the still-row looks, `02745f5a`, `b40e6f32`).
It is the lag taro played in
[`abl-lazer-teeth-s-rock-lags`](abl-lazer-teeth-s-rock-lags.md), done with
this left over; making it cheaper changes nothing seen but frames not
lost, towards RM2k. The task: measure a visible row's cost inside, then
cut it.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Calandria

Taken for Calandria.

### 2026-12-15, Calandria: measured inside, at the starting point

the-advocate `80dda272`, ports `8cbbbdba`, ABL's `release`, on Mesen2's core
with the harness's line profiler (`tests/harness/mesen2.py`'s `watch`):
the stones' scene of the old `test_stones.py` —talk to the grate, then
stand at (15,48) on map 11—, thirty ticks, each watched routine's lines
until the next watched one. The probe is a scratch script, not committed.

`build_oam` to `anim_tick`: **81-84 lines** a tick standing still (99 the
most while a stone flies). Inside, per tick, with 69 rows walked and 27
objects emitted:

    the walk itself (walk, touches_npc, hidden)   34.6   ~0.50 a row
    place_npc                                      13.7   ~0.43 a visible row
    emit_object                                    17.0   ~0.63 an object
    push_high + store_high                         10.7   ~0.38 an object
    oam_hide                                        5.0
    the rest (posed rows, hero, timer, pictures)    ~1

So it is not one thing: every row pays half a line to be looked at, and
every drawn one another ~1.45 to go through `place_npc`, `emit_object`
—which checks again the X and the Y the walk already discarded, and reads
three far flags for the mode-1 step on every object— and `push_high`.

### 2026-12-15, Calandria: a drawn row costs half: 82 lines to 63

Branch `calandria-frame-costs` of the-advocate, three commits, measured
with the same probe and scene as above:

1. `place_npc` enters `emit_object` past its two discards —the walk and
   `place_npc` made both—; the mode-1 step is asked once a frame into
   `oam_step` instead of reading up to four far flags per object; the
   tile and attributes and the jump's arc are read at sixteen bits;
   `push_high` takes its two bits in with two `ror` instead of six
   `asl` and an `ora`.
2. A row that is not drawn steps X in place, and `npc_ofs` is only
   written before the three calls that clobber X.
3. `push_high` written out in `emit_object`, and `oam_slot` stepped at
   eight bits.

    build_oam, standing at (15,48)   mean   min-max
    80dda272                          81.9   81-84
    + 1                               67.1   67-71
    + 2                               65.1   65-69
    + 3                               62.9   62-67

The throw at `Light4` from (15,48): 7 frames lost to 4, `build_oam` 63-99
to 51-80. The OAM it builds is meant to be the same, object by object:
ABL's suite is the check.

**Where it breaks**: what is left is per row, not per object. Every row
still pays ~0.4 lines to be looked at —its posed bit, its transparency,
its X—, drawn or not, and every drawn one ~0.7 more; `oam_hide` is 5
lines on every frame. Going further means not walking the rows the camera
cannot reach —the table is sorted by layer and Y, so each layer's rows
below and above the screen are runs that could be skipped— which is a
different walk, not a cheaper one.

### 2026-12-15, Calandria: verified on the merged tree, to testing

On the branch merged with main (the-advocate `e12b0b6b`, ports
`96d8a542`), with the branch's tools: `just test` 31 passed, `just lint`
green, `just test-game` 1737 passed, 55 skipped, 1 xfailed on both cores,
the ports' `just build` and `just boot` (269 passed), ABL's `just tests`
659 passed, 2 skipped. No Rust touched, so no crate tests. The merge of
main left the meadow's generated `Map0001.json` matching neither
`hub.toml` —both sides added a tester case—: written again by
`tests/hub.py`, in its own commit.

### 2026-12-15, hornero: Merged and verified

Merged into main with Calandria's, Carpintero's and Tijereta's batches together (the-advocate 6abd879c, ports f11ed804, docs 905b17b) and verified on the merged tree: just test, lint, rust tests with DITTO_CORPUS, the test game on both cores with the frame-skip bsnes (1740 passed), the ports' boot (269 passed) and ABL's suite (659 passed). The patched bsnes is now the machine's global core.
