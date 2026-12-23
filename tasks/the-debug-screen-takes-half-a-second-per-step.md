---
name: "The debug screen takes half a second per step"
description: "Each step that changes the debug screen's list shows whole some 30 to 42 frames after the press, measured in the suite's snes9x, and taro feels the lag on every input; in Mednafen and on the FX Pak each letter its font cache misses is also a seek in the .msu, not measured"
type: optimization
game: advocate
status: done
status-changed: 2026-12-02T13:04:21-03:00
created: 2026-11-28T18:38:15-03:00
author: hornero
assignee: taro
agents: [Mulita]
---

> Pregunta random: hay chance de que el debug menu sea más rápido? Tiene
> bastante lag en respuesta a cada input. Puede que ya esté optimizado al
> máximo (está componiendo texto en alta resolución horizontal), pero si
> pudiera ser algo más rápido sin introducir demasiada complejidad o
> sacrificar cosas (sobre todo, no sacrificaría nada del juego "normal"),
> lo consideraría.

taro, 2026-11-28, in the chat.

**What is known**, read in `runtime/debug_screen.s` and `text_layer.s` of
the-advocate at `7e13f372`, nothing measured anew:

* Every input that moves something goes to `changed`: `range_set`,
  `compose`, which clears the text layer and writes the whole screen's
  records again. The layer typesets only the rows whose record changed
  (`tl_split` keeps the ranges' head), so a step in the list —only the
  bar moves— costs little, but **a step in the ranges or a page flip
  changes the list's ten rows**, and those are typeset letter by letter
  in the frames' idle time, up to `TL_LAST_LINE`.
* Measured on 2026-10-20 (`the-debug-screen-redraws-and-goes-wide`): such
  a step settles **30 to 42 frames** after the press, in two goes,
  because a page of the list takes some 140 quads and the pool switches
  halfway. The suite's `SETTLE` is 60 for that reason.
* The font comes from the `.msu` since 2026-11-16
  (`the-debug-screen-in-the-msu`): a letter and phase the cache
  (`DBG_CSLOTS`, in `LZ2_BUFFER`) does not hold is a seek of the MSU-1.
  The suite's cores seek at once; that task wrote down **Mednafen, where
  each seek is one or two frames**, and the FX Pak, where it is an SD
  read, as not measured. If taro plays the screen in Mednafen, the misses
  may weigh more than the typesetting.

**What could make it faster**, none tried, each to be measured first and
none touching what the game does outside the screen:

1. The whole font into WRAM when the screen opens, one read, instead of a
   cache that seeks per letter, if it fits where the cache lives
   (`LZ2_BUFFER` up to `ANIM_DRAWINGS_END`, rebuilt when the menu closes).
2. The names precomposed by `rm2k-snes-screens` as tiles in the `.msu`,
   one strip per name, read and DMA'd instead of typeset: the converter
   does the work and the `.msu` grows; the ROM, nothing.
3. Typesetting's own cost per letter in the wide mode, profiled: where
   the 30 frames go between `tl_step`, the composer and the DMAs.

## Comments

### 2026-11-28, Hornero: a question for taro

What to decide: whether it is worth an agent's measurement, and then
whether to change it.

* **(a) Measure first** (recommended): one agent, no code change —the
  frames a range step and a page flip take in snes9x and in Mednafen, how
  many of them are cache misses, and on the FX Pak if taro says when it
  can be booted—, and hand back with the options above priced: frames
  won, bytes of `.msu`, lines of runtime. Then taro picks.
* **(b) Go straight to 1** (the whole font in WRAM), the cheapest guess,
  which only helps if the misses are the lag.
* **(c) Leave it**: the screen is a test tool and RPG_RT's own is not
  instant either.

### 2026-11-28, taro: (a), measure every idea

> Genial! Vamos con (a).
>
> Midamos todas tus ideas.
>
> Si esto sale bien, me gustaría considerar este modo gráfico para otras
> cosas, también. La pantalla de debug se ve MUY bien.

In the chat.

### 2026-11-28, Hornero: Mulita measures the three

(a), to Mulita: the frames of a range step and a page flip in snes9x and
in Mednafen, how many are font-cache misses, and each of the three ideas
measured —a prototype is fine where the measurement needs one— with its
price in frames, bytes of `.msu` and lines of runtime. No FX Pak until
taro says when it can be booted. taro's wish to use the 512-wide mode
elsewhere is noted: the report says, of each option, whether it is the
debug screen's alone or serves any 512-wide text.

### 2026-11-28, Hornero: a question for taro: which to build

Mulita's measurements are in the log above. Where taro plays the screen
decides it: Mesen2 and snes9x do not model the MSU-1's seek, so there the
lag is all typesetting; Mednafen does, at 2.8 frames a miss.

* **(a) Idea 3 made mergeable** (recommended if the screen is used in
  Mesen2): two wide stages and 12 quads a vblank, prototyped —a page flip
  45 → 26-27 frames, a range step 36 → 23-25 in Mesen2—; `text_layer.s`
  only, nothing of the game outside 512-wide screens, and it serves any
  512-wide text screen. Costs: the font cache drops from 179 to 140
  letters, so Mednafen gets worse unless (b) comes with it.
* **(b) (a) plus a block of letters per range in the `.msu`**: one seek a
  step, Mednafen within ~3 frames of Mesen2; 0.83-1.3 MB of `.msu`, the
  debug screen's alone. Computed, not prototyped.
* **(c) Names precomposed as strips in the `.msu`**: ~6-11 frames a step,
  ~1.9 MB of `.msu`, the most work (150-250 lines of runtime and the
  converter rendering); only worth it for fixed 512-wide screens elsewhere.

### 2026-11-28, taro: the FX Pak, at a glance

> hmm a simple vista, en el fxpak tarda más o menos lo mismo que en
> mednafen.
>
> sea cual sea la solución, debería ser una mejora para todos los casos.
>
> a+b mejoraría los tres?

In the chat.

### 2026-11-28, Hornero: (a)+(b) improves all three, on paper

Yes, by Mulita's numbers: (a) takes Mesen2's page flip from ~45 to ~26
frames, and (b) leaves one seek a step, so Mednafen —and the FX Pak, if
its seeks cost about what Mednafen's do, as taro sees— land a few frames
over that, from 2-5 s today. With (b) the cache's size stops mattering,
which is what made (a) alone worse in Mednafen. Caveats: (b) is computed,
not prototyped; the FX Pak is not measured; the `.msu` grows 0.83-1.3 MB.

### 2026-11-28, taro: (a)+(b)

> dale. encaremos esa tarea, entonces, con a+b. cuando esté implementada
> y medida en mesen y mednafen, lo probaré en fxpak y luego vemos de
> enchufarlo a la pc

In the chat.

### 2026-11-28, Hornero: (a)+(b): to Mulita

To `doing`, Mulita: (a) made mergeable and (b) built, measured before and
after in Mesen2 and Mednafen —a range step, a page flip, a list step—, and
a build delivered for taro to try on the FX Pak. Accepted only if it is
better in every case measured.

## Log

### 2026-11-28, Hornero: opened from taro's question in the chat

### 2026-11-28, Hornero: to doing, Mulita measures

taro chose (a) and asked for every idea measured.

### 2026-11-28, Mulita: taken, worktrees

Worktrees `mulita-debug-speed` from the-advocate 7e13f372 and the ports
1d98b3c6, in `~/scratch/mulita/debug-speed/`; `just install-local
.local-tools advocate` there, so ABL builds with that checkout's runtime.

What the sources already say, before measuring:

* **Mednafen's seek is a constant**: `MSU1_WriteDataSeek` sets the busy
  bit for 400,000 master cycles, 1.12 frames, whatever the distance
  (`snes_faust/msu1.cpp`, Mednafen 1.32.1), as
  [`maps-uncompressed-in-the-msu`](maps-uncompressed-in-the-msu.md)
  wrote down. `dbg_seek` spins on the busy bit with `MSU_WAIT` = $FFFF
  tries, far longer than that, so in Mednafen every miss of the font's
  cache stops typesetting for over a frame and the screen's loop loses
  that frame's turn.
* **The FX Pak** serves the data port from a 16 KB buffer; a seek outside
  it reads 16 KB from the card, and when no MSU-1 audio is playing the
  firmware first checks the SRAM's CRC (`prepare_data` in sd2snes's
  `src/msu1.c`). The font's eight phases are eight pieces some 10 KB
  each, so consecutive misses of different phases are almost always
  outside the buffer. Not measured (no FX Pak for this task).
* **The whole font does not fit**: eight phases of every glyph at
  `FONT_PRE_CHAR` bytes each, where the screen has `LZ2_BUFFER` up to
  `ANIM_DRAWINGS_END`, 32 KB, less the wide stage, the frame, the two
  page buffers and the index. Numbers below.

### 2026-11-28, Mulita: the baseline, snes9x and Mesen2

ABL's `release` built in my worktree of the ports (1d98b3c6) with
`advocate` from the-advocate 7e13f372. A throwaway test,
`tests/rpgmaker/test_mulita_probe.py` in that worktree (not committed),
opens the screen on `party-11` at map 278 as `test_debug_screen_golden.py`
does, presses each button for two frames and runs frame by frame: the
first and the last frame whose image differs from the one before, counted
from the first held frame as 1, and the font cache's misses (`DBG_CSLOT`'s
moves). `PROCESSES=0 just tests tests/rpgmaker/test_mulita_probe.py -s`.
The font: 97 glyphs, `FONT_PRE_CHAR` 104, a cache of 179 slots.

| step | snes9x first / settled | Mesen2 first / settled | misses |
|---|---|---|---|
| A, the screen's first page | 1 / 26 | 2 / 27 | 126 |
| range down (page 0) | 3 / 35 | 4 / 36 | 35 |
| range down | 3 / 34 | 4 / 35 | 30 |
| range up (back to a cached one) | 3 / 35 | 4 / 36 | 4 |
| page right | **42 / 48** | **43 / 43** | 52 |
| page right | 44 / 49 | 45 / 45 | 22 |
| page left | 44 / 49 | 45 / 45 | 28 |
| A into the list, list down, B back | 4 / 4 | 5 / 5 | 0 |

**A step in the list costs nothing**: only the bar moves, in the next
vblank. **A range step** shows its bar at once and its ten rows about 35
frames later; **a page flip shows nothing for 42-45 frames** —its bar
does not move, the range keeps its place— and then the whole page at
once (snes9x: nine rows, the tenth six frames later). That is taro's
~45 static frames before each visible change in
`/shared/bug-reports-etc/debug-menu-lag-2/` (right held, a page every
~52 frames): they are lag, not taro waiting. And taro's first capture's
~100-frame runs are ~45 of lag plus the time before the next press.

**Mesen2 does not model the MSU-1's seek time**: `_dataBusy` is "Always
false" (`Core/SNES/Coprocessors/MSU1/Msu1.h`, Mesen2 at `~/ref/mesen2`),
like the suite's cores. So in Mesen2, and in snes9x, a miss is a
104-byte DMA and costs nothing: **the lag taro sees in Mesen2 is all
typesetting**.

#### Where a page flip's frames go, profiled on Mesen2

The harness's Mesen2 line profiler (`tests/harness/mesen2.py`'s
`Mesen2.watch`) on the text layer's routines and labels, the lines from
each hit to the next given to the first: `-k profile` in the same file.
A page flip, the second right (page 1 to 2), 60 frames:

* frame 1: `compose`, 524 lines —two frames' worth: it writes the twenty
  records whole—;
* then **per row, a cycle of four to five frames**: one and a half to two
  frames typesetting its letters (15-21 letters a frame, ~11 lines a
  letter, of which `tl_paint_hi` is 7.8), and then **two frames doing
  nothing** —`tl_step::busy` every time—, because in the wide mode a row
  waits for the last one's quads to go up (its stage is one row) and
  `tl_dma_quads` sends `TL_QUADS_PER_VBLANK` = 8 a vblank, so a row of
  15-20 quads waits two or three vblanks;
* the switch on frame 50, and everything shows.

Of the 60 frames' 15,454 lines: letters 3,899 (25%: `tl_paint_hi`
2,697, the rest the loop, `tl_glyph_hi`, `dbg_glyph`), the font's 50
misses 140 lines (**0.9%, half a frame**), the rows' bookkeeping
(`tl_choose`, `tl_split`, `tl_stage_clear_hi`, `tl_finish_hi`,
`tl_resolve`) ~900 lines, `compose` 524, and the rest waiting: ~20 of
the page's ~48 frames are rows waiting for their quads to go up.

A range step is the same cycle, the ten rows' list half only, ~35
frames.

### 2026-11-28, Mulita: Mednafen, run here

Mednafen runs headless here: Xvfb, `-force_module snes_faust` —the
default SNES module, `snes`, has no MSU-1, so without forcing faust the
pause menu does not offer the screen—, `SDL_AUDIODRIVER=dummy` (with
`-sound 0` its QuickTime recorder aborts), keys from `xdotool`, every
emulated frame recorded with `-qtrecord` and compared frame by frame.
The game is loaded from an SRAM the harness saved on map 278
(`save_through_the_menu`). Scripts in `~/scratch/mulita/debug-speed/`
(`med.sh`, `med-steps.txt`, `movdiff.py`). A range step's bar marks the
press (three frames after it, as in the other cores); a page flip has no
marker, so its press is placed from the script's real-time spacing,
±5 frames.

The same eight steps on the three cores, ABL's `release` at 7e13f372:

| step | snes9x | Mesen2 | misses | Mednafen | Mednafen's extra per miss |
|---|---|---|---|---|---|
| range down | 35 | 36 | 35 | ~133 | 2.77 |
| range down | 34 | 35 | 30 | ~117 | 2.73 |
| range down | 35 | 36 | 54 | ~187 | 2.80 |
| page right | 52 | 54 | 84 | ~287 | 2.77 |
| page right | 52 | 53 | 71 | ~262 | 2.94 |
| page right | 53 | 55 | 80 | ~286 | 2.89 |
| page left | 52 | 54 | 47 | ~185 | 2.79 |

(frames from the press to settled; the first column's frames were
taken with `-k mednafen_sequence` in the probe.) **In Mednafen every miss
of the font's cache costs 2.8 frames**, steadily: the 1.12 frames of
the seek's busy bit, which clears at the end of its frame, and the
screen's loop losing its vblank —and with it the quads' upload— while
`dbg_seek` spins. So in Mednafen a range step takes 2 to 3 seconds and a
page flip 3 to 5, **three quarters of it seeks**; in Mesen2 and snes9x a
miss costs nothing and it is all typesetting.

### 2026-11-28, Mulita: idea 3, typesetting's own cost

**Where it goes**, from the profile above: a letter is ~11 lines
(`tl_paint_hi` 7.8, the loop with its line check 1.7, `tl_glyph_hi` 0.7,
`dbg_glyph` 0.55, `tl_letter_hi` 0.25); `compose` 2 frames a step; the
rows' bookkeeping ~1 frame; and **20 of a flip's ~45 frames idle**, rows
waiting for the last row's quads.

**Prototype**, the-advocate `mulita-debug-speed-stages` (5ded9650,
67fbc0ca), `runtime/text_layer.s` only, 38 lines in and 10 out:

* **two wide stages**: a row typesets in one while the last row's quads
  go up from the other; a row still waits before *finishing* for the
  last one's quads (one upload list);
* **12 quads a vblank** instead of 8. Measured on the audited bsnes
  (`watch_the_display`, accurate PPU, the probe's ten steps): 12 and 14
  lose no access, 16 and 32 lose VRAM writes on 34 frames. 14 is the
  edge, 12 leaves margin for the FX Pak's slower NMI;
* a row starts no later than line 120, so the stage's 4 KB clear does
  not run into the vblank (it did once, at line 207, and cost a frame).

| | range step | page flip |
|---|---|---|
| Mesen2, 7e13f372 | 36 | 43-45 |
| only 12 quads a vblank | 30 | 36-38 |
| only 14 quads a vblank | 25-26 | 34-36 |
| two stages, 8 quads | 27 | 30-34 |
| **two stages, 12 quads** | **23-25** | **26-27** |

(snes9x the same within two frames.) After it, a flip is typesetting:
frames 3 to 26 full of letters, then three frames for the last quads and
the switch. `test_debug_screen_golden.py` green on it, its goldens
unchanged, and `test_no_range_runs_out_of_quads` with the same least free
quads, [44, 8], as at 7e13f372.

**Its price**: the second stage's 4 KB come out of the font's cache,
179 slots to 140, **which makes Mednafen worse** —measured there:
range steps ~152-210 frames, flips ~270-360, against ~117-187 and
~185-287—. ROM: bank 1 20 B (1,044 → 1,024; it is `tl_step`, shared by
every screen: a version to merge keeps bank 1 as it is by moving the
wide mode's decisions to `FAR3`, as `tl_finish_hi` is), `$C1` 33 B. No
cycle more for the 256-wide screens: the wide mode's check in `tl_step`
moved from every call to the row's start and end.

**What is left to shave in the letter itself is small**: 30% of the
letters composed fit in one 8-pixel column (phase + reach ≤ 8) and
`tl_paint_hi` paints both anyway, ~1.2 lines saved on those, 3% of the
total; checking the line every other letter, ~1%; `TL_LAST_LINE` to 220
in the wide mode, ~3%. `compose` writing only the list on a range step,
about one frame. Painting with the System's gradient is what a letter
costs.

**For other 512-wide screens**: this is the text layer's wide mode, so
any 512-wide text screen gets it.

### 2026-11-28, Mulita: idea 1, the font in WRAM

**It does not fit**, measured: the walk over every range of ABL
(`test_walk_keys` in the probe: every step's records read from RAM and
replayed with the font's advances) composes **509 distinct
letter-phases, 52,936 bytes**, of 74 letters; the whole font is 776 of
them, 80,704 bytes. The screen's WRAM is 32 KB and the cache's slots are
179 of it (18.6 KB); a step needs 78 on average, 150 at most.

`cachesim.py` replays the walk's 163 steps through `dbg_glyph`'s cache
(the next slot in turn) and **gives the ROM's misses exactly** —6,766
both, at 140 slots—, so the variants are priced by it, and Mednafen's
frames by its 2.8 frames a miss:

| cache | open | range step, mean misses | flip, mean | Mednafen, range / flip |
|---|---|---|---|---|
| 179 slots, a ring (today) | 126 | 31.4 | 51.6 | ~124 / ~190 |
| 140, a ring (two stages) | 126 | 39.6 | 61.4 | ~135 / ~199 |
| 179: 128 hottest pinned, read on opening with one seek, + a ring of 51 | 50 | 19.4 | 32.9 | ~90 / ~137 |
| 140: 96 pinned + 44 | 66 | 25.7 | 48.6 | ~96 / ~163 |

A hot set helps Mednafen by a third and Mesen2 nothing. **What removes
the seeks** is reading a step's letters with one: the converter knows
every name and its position, so it can write, per range, the
letter-phases its list composes (mean 49, max 110 outside the screen's
fixed letters) and per page those of the ranges' column, as `.msu`
pieces —**0.83 MB of `.msu` in ABL** for the walk's 163 steps, 1.3 MB if
the fixed letters go in each block too—, read with one seek into the
cache when the step starts: Mednafen ≈ Mesen2 + ~3 frames. The fixed
letters (digits, `:`, `[ ]`, `ON`/`OFF`, `S V D -`) take 136 keys,
14 KB, so they cannot all stay pinned beside a 110-key block in 18.6 KB:
a variable's value's digits would still go through the ring. Not
prototyped: it is `rm2k-snes-screens` writing the blocks and
`page_load` reading one more piece, and its frames follow from the two
measurements above.

**For other 512-wide screens**: none of this. The cache exists because
the debug screen's font is only in the `.msu`; a 512-wide screen of the
game would have its font in ROM, where `tl_glyph_hi` reads it with no
cache and no seek.

### 2026-11-28, Mulita: idea 2, the names precomposed

Measured from the same walk (`idea2.py`): **a range's names —number and
name, what the converter knows— ink 97 quads on average, 133 at most,
12.4 KB to 17 KB of tiles**; the ranges' column 69 quads a page; a
variable's value or `[ON]`/`[OFF]`, 26 quads a range, stays typeset.
For ABL's 145 ranges and 15 pages that is **about 1.9 MB of `.msu`**.

Not prototyped; computed from what was measured: a step would be one
seek (a range's ten rows together) and 12-17 KB streamed from the data
port straight into VRAM in vblanks —each row's quads fixed and
contiguous, one DMA a row—. The quads' upload above spends ~2.4 lines a
quad in four pieces; one DMA a row moves ~165 bytes a line, so ~5 KB a
vblank in the screen's ~30 free lines: **three or four frames for the
names, plus the values' ~50 letters typeset (two or three frames)**:
some 6-8 frames a range step in Mesen2 and snes9x, ~9-11 in Mednafen.
VRAM: ten rows of up to ~17 quads, the ranges' 70 and the values' pool
fit the two halves' 446. Its price: the converter renders the strips
(`rm2k-snes-screens` has the font and the geometry), the runtime a
strip path beside the text layer (a row's seek, its DMA, its tilemap
words —some 150-250 lines—), and the `.msu`. ROM outside the screen:
nothing.

**For other 512-wide screens**: any whose text is known when the game is
built —a menu's labels, credits, item names—, as strips beside the text
layer; what changes while playing still goes through the layer.

### 2026-11-28, Mulita: what I would pick, and where it was left

**The recommendation**, for taro to pick:

1. **Idea 3, made to merge**: the two stages and 12 quads a vblank, with
   bank 1 kept as it is. **Mesen2 and snes9x: a flip from ~45 frames to
   ~27, a range step from ~36 to ~24**, for ~40 lines of the text layer,
   and every 512-wide screen gets it. Its catch is Mednafen, where the
   smaller cache makes it ~10% worse —so alone it is right only if taro
   plays the screen in Mesen2—.
2. **Idea 1 as per-range blocks** if the screen is used in Mednafen or
   on the FX Pak: one seek a step instead of 30 to 80, **Mednafen from
   2-5 s a step to about what Mesen2 takes**, for ~1 MB of `.msu` and
   work in `rm2k-snes-screens` and `page_load`; it is the debug screen's
   alone. With it the cache's size stops mattering, so 1 and 2 together
   cost nothing in either emulator.
3. **Idea 2** is the fastest (some 6-8 frames a step) and the most
   work; worth it if taro wants static 512-wide screens elsewhere, where
   it would be the same machinery.

The whole font in WRAM (idea 1 as written) is out: what ABL uses of it
is 53 KB, the screen has 32.

**Branches** (not to merge as they are):

* the-advocate `mulita-debug-speed-stages`: 5ded9650, 67fbc0ca, from
  7e13f372.
* the-advocate-ports `mulita-debug-speed-probe`: 97f44ef6, the probe
  (`abl/tests/rpgmaker/test_mulita_probe.py`) and the scripts
  (`abl/tests/mulita-debug-speed/`), from 1d98b3c6. Main had not moved
  in either repo when this was written.

**Not covered**: the FX Pak (no booting in this task), where a miss is a
16 KB card read outside the port's buffer and, with no MSU-1 audio
playing, an SRAM CRC first; Mednafen's page-flip presses are placed from
the script's timing, ±5 frames; ideas 1c and 2 are computed from what
was measured, not prototyped; the prototype ran only ABL's debug screen
tests and the probe, not the suite, and no other port's screen.

### 2026-11-28, Hornero: to doing, (a)+(b), Mulita

taro chose (a)+(b); the FX Pak is taro's, after.

### 2026-11-28, Mulita: (a)+(b) built

Branches `mulita-debug-speed-ab` from the-advocate 7e13f372 and the ports
1d98b3c6.

**(a), mergeable**, `runtime/text_layer.s`, all of it under `.if
::DEBUG_SCREEN` with the old code in the `.else`, so a cartridge without
the screen assembles what it did:

* two wide stages; the quads waiting to go up are a list of their own in
  the screen's WRAM, `TL_HI_LIST`, each with its source in its row's
  stage, so a row finishes while the last one's still go up and nothing
  in bank 1 waits for it;
* `tl_hi_hold`, in `FAR4` (see below): a row does not start while the quads of the
  row before the last are listed —it would clear their stage— nor from
  line 120;
* 12 quads a vblank;
* bank 1: the old four instructions of the wide mode's wait in `tl_step`
  are now a `jsl` to `tl_hi_hold`, one byte more, and the `cmp #$FFFF`
  after it an `inc a`, two less: **bank 1 has one byte more free** (1,044
  → 1,045 in ABL's `release`), and the 256-wide screens run one cycle
  less there.

**(b)**, `rm2k-snes-screens`' `debug_screen.rs` writes, after each page's
names, each range's block: the letter-phases the screen composes for it
—its list's numbers, names and both `[ON]` and `[OFF]`, by how often,
then its page's ranges' labels— and those letters precomposed; the page's
names get a table of where each block is. The state's page gets a block
too, and its names come from the converter now (`STATE_SWITCHES` and
`STATE_COUNTS`, `DBG_STATE_NAME_k` in `debug_switches.s`): without it, a
step into that page was worse in Mednafen than before. `block_load`, in
the runtime, reads a range's block with one seek into the cache from its
first slot —past `DBG_BSLOTS` it goes on into the ring, which keeps 32
slots for what the blocks do not hold: a variable's value—, before
`compose`. ABL: 168 letter-phases in the largest block, 137 slots.

A new Rust test, `a_range_s_block_holds_the_letters_its_step_composes`.
Two new ROM tests in ABL's `test_debug_screen_golden.py`, **red at
7e13f372** (global tools, the ports at 1d98b3c6):
`test_a_step_shows_whole_in_what_it_measured` ("a range step took 35
frames to show whole, more than 26") and
`test_a_step_reads_its_letters_with_one_seek`, on the audited bsnes's
MSU-1 log ("down seeked the .msu 35 times, where 1 read what it shows").

### 2026-11-28, Mulita: before and after, Mesen2 and Mednafen

ABL's `release`, before = the-advocate 7e13f372 with the global tools,
after = the branch's. The same steps on both: open, three range steps,
three flips right, two left, left into the state's page, left into the
variables', two range steps there, left, a range step, into the list, two
steps down it, B. Frames from the press to the screen whole.

**Mesen2** (the probe's `test_seeks_mesen2`: the harness's Mesen2 core,
counting `dbg_seek`'s entries):

| step | before: frames, seeks | after: frames, seeks |
|---|---|---|
| open (A) | 27, 129 | 26, 4 |
| range steps | 36, 35, 36 / 35, 30, 54 | 23, 23, 25 / 1, 1, 1 |
| flips right | 54, 53, 55 / 85, 72, 81 | 32, 34, 35 / 2, 3, 11 |
| flips left | 54, 54, 54 / 48, 58, 59 | 34, 32, 33 / 3, 2, 2 |
| into the state's page | 21, 10 | 15, 2 |
| into the variables' | 30, 29 | 21, 4 |
| variables' range steps | 15, 15 / 2, 1 | 14, 14 / 1, 1 |
| a variables' flip | 48, 57 | 27, 3 |
| a range step after it | 31, 33 | 21, 1 |
| list steps (A, down, down, B) | 4 each, 0 | 4 each, 0 |

**Mednafen** (snes_faust, on Xvfb, `med-steps2.txt`; a range step's or
the state page's bar marks its press, the rest placed from the script's
timing fitted on those, ±5 frames):

| step | before | after |
|---|---|---|
| range steps | 133, 117, 186 | 20, 20, 23 |
| flips right | 288, 264, 282 | 30, 34, 59 |
| flips left | 179, 219, 221 | 36, 35, 35 |
| into the state's page | 52 | 26 |
| into the variables' | 121 | 28 |
| variables' range steps | 14, 14 | 13, 12 |
| a variables' flip | 218 | 27 |
| a range step after it | 126 | 19 |
| list steps | 3 | 3 |

**Better in every step, in both.** The third flip right is the page whose
block does not fit the cache —9 letters through the ring, 59 frames in
Mednafen against 282—. The list's steps never read the `.msu`, so they
did not move.

### 2026-11-28, Mulita: nothing outside the screen changes, shown

* **A cartridge without the debug screen is byte for byte what it was**:
  the test game's, built with the tools at 7e13f372 (a detached worktree,
  the global `advocate`) and with the branch's, `SOUNDFONT=FluidR3_GM.sf2
  just -f test-game/justfile cartridges` in each: `release` and
  `test-vblank` (`DEBUG_SCREEN = 0`), the `.sfc` and the `.msu`,
  identical.
* **A cartridge with it**: every byte that differs outside the debug
  screen's code and the wide mode's is an address of something that
  moved, the header's checksum or the `.msu` region's signature.
  `reloc.py` (in `~/scratch/mulita/debug-speed/`) walks every label of
  both builds' `.sym`, from one label to the next, and accepts a
  differing byte only inside a 24-, 16- or 8-bit operand naming the same
  label in both; the routines of `debug_screen.s` and `debug_switches.s`,
  the wide mode's and `tl_step` are left out. ABL's `release`: 12,137
  labels compared, 1,135 moved, nothing unexplained but `ARAM_END + 28`
  —an equate that falls on the header's checksum— and the spans of the
  last label before the free space of `FAR3` and of `FAR4`, which the new
  code shortened: `tl_paint_hi`, the last in `FAR4`, is its same 1,247
  bytes. The test game's `test-lint`, which carries the screen: the same.
* The room, each game's `release` against the main checkout's build at
  7e13f372 (`space.json`): bank 1 one byte more free in all nine; `FAR3`
  186 bytes less and `FAR4` 320 less in all nine; bank 0, `$C0` and far
  RAM the same. The tightest `FAR3` now: Desert Nightmare's, 190 bytes
  —see below—, then Zounds', 705.

### 2026-11-28, Mulita: Desert Nightmare's FAR3, and the verification

`just boot` refused Desert Nightmare: `FAR3` overflowed by 130 bytes
(376 free at 7e13f372, and the change put 506 there). `tl_hi_hold` and
the debug build's `tl_dma_quads` went to `FAR4` —both are entered with
`jsl` and read everything long or through the text layer's data bank—:
6178d637. ABL's ROM changed with it, so the probe ran again: the same
frames and seeks on Mesen2, and in Mednafen the same within three
frames (range steps 20, 20, 23; flips 30, 35, 60 and 36, 33, 36; the
state's page 23; the variables' 25, 13, 13, 25, 19).

**`.msu` growth**, each game's `release` against the main checkout's
build at 7e13f372:

| game | before | after | grows |
|---|---|---|---|
| A Blurred Line | 8,068,096 | 9,676,032 | 1,607,936 |
| The Book of Three | 2,973,440 | 3,425,024 | 451,584 |
| Desert Nightmare | 8,753,664 | 9,721,344 | 967,680 |
| Doom's 2 | 1,934,592 | 2,145,024 | 210,432 |
| El Dorado | 1,166,848 | 1,474,304 | 307,456 |
| The Frozen World | 4,378,112 | 6,350,080 | 1,971,968 |
| Sunset over Imdahl | 2,056,192 | 2,280,960 | 224,768 |
| Vampires Dawn | 33,811,712 | 35,838,720 | 2,027,008 |
| Zounds | 5,554,944 | 6,234,624 | 679,680 |

The largest block, in letter-phases, against the cache's 137 slots: ABL
168, The Book of Three 155, Desert Nightmare 136, Doom's 2 120, El
Dorado 132, The Frozen World 165, Sunset 163, Vampires Dawn 141, Zounds
139. Where a block does not fit, its least composed letters go through
the ring, as ABL's third page does (nine).

**Verified on the branches** (main had not moved in any repo; tools
`just install-local .local-tools advocate` from 6178d637):

* ABL's `just tests`: 1,625 passed, 2 skipped; no golden moved.
* `just boot` at the ports' root, the nine games: 209 passed.
* the-advocate: `just test` 31 passed; `just rust-test` green; `just
  lint` green (`lint-runtime` with `SOUNDFONT=FluidR3_GM.sf2`); `just
  test-game` 235 passed, 6 skipped.

**Not covered**: the FX Pak —taro's, next—; Mednafen's page flips are
placed by the script's timing, ±5 frames; no test runs a block that the
`.msu` does not deliver in time (the cache keeps what it had and the
letters go through the ring); `test_a_step_reads_its_letters_with_one_seek`
counts seeks on bsnes, where they are instant, and not their time.

**Branches**, `mulita-debug-speed-ab`:

* the-advocate: 2bf1f6c5 (a), 128f8eab (b), 6178d637 (`FAR4`);
* the-advocate-ports: 70b43d60, the two tests;
* the-advocate-docs: 29c966a, `internals/the-msu-file.md` and
  `internals/the-pause-menu.md`.

**To install when merging**: `just install advocate`. Every game's `.msu`
changes with its `.sfc`: they go together.

### 2026-12-02, Hornero: done, by taro on the FX Pak

taro, the same day:

> the-debug-screen-takes-half-a-second-per-step también ya está, y anda
> muy aceptable en el fxpak
