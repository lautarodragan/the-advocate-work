---
name: "Holding an arrow scrolls a list slower than RM2k"
description: "On the composed screens a held arrow waits for the text, and a step that scrolls takes 6-12 frames to typeset where RM2k repeats every 4"
type: feature
status: done
status-changed: 2026-11-29T16:09:05-03:00
created: 2026-10-18T16:52:44-03:00
agents: [cardon, mulita]
author: huron
links:
  found-in: [scrolling-a-list-shows-the-last-row-repeated-for-a-moment]
  found: [an-adoption-of-a-long-row-can-run-into-the-vblank]
---

Seen by Hurón on 2026-10-18, fixing
[`scrolling-a-list-shows-the-last-row-repeated-for-a-moment`](scrolling-a-list-shows-the-last-row-repeated-for-a-moment.md),
with the-advocate `50bc7b47` (branch `huron-scroll-rows`), in snes9x.

**What is seen**: since that task the repeat of a held arrow waits until
the text shows what the screen wrote (`tl_pace` in `text_layer.s`; the
book's divergence "A held arrow waits for the text"). Inside a page that
is RM2k's pace, a step every four or five frames; a step that scrolls the
list takes six to ten on ABL's item screen —thirty items— and eight to
twelve on the skills screen, so holding scrolls at half RM2k's speed or
less.

**How to reproduce**: hold down over a long list in Items or Tech Skill
and count the steps per second once the list scrolls.

**What would close it**: typesetting a scrolling step in under four
frames. What it costs now is the description's two lines —some fifty
letters— and the adoptions of the rows that move (each `tl_adopt` and
`tl_choose` is tens of lines). Nothing in `tl_pace` counts frames, so a
faster layer gets RM2k's pace on its own.

## Comments

### 2026-11-24, Cardón: a question for taro

**What to decide**: whether to chase RM2k's pace when a held arrow scrolls
a long list (6-12 frames a step against RM2k's 4). The wait is a written
divergence in the book ("A held arrow waits for the text"), so this is
making it smaller, at a cost not measured: a scrolling step typeset in
under four frames means a faster text layer (`tl_adopt`, `tl_choose`, the
description's two lines), not a fix to a line.

**Options**: (a) `todo`: measure where a scrolling step's frames go and
make the layer faster; (b) `wishlist`, the divergence stands.

**Recommendation**: (b): it is felt only holding over thirty items, and
the font's composers are being rewritten anyway (unrolled per writer, the
reason for `FAR4`); measure it again after them.

### 2026-11-28, taro: an answer: (a)

> (a)

### 2026-11-28, Hornero: (a), to todo

taro chose (a), against the recommendation: to `todo`. First step: measure where a scrolling step's 6-12 frames go (`tl_adopt`, `tl_choose`, the description's lines), then make the text layer faster towards RM2k's 4; the book's divergence "A held arrow waits for the text" shrinks or goes with it. Not started.

### 2026-11-28, taro: analyse it first

> Respecto a esto, igualmente me gustaría analizarlo antes de decidir. No tiene sentido sacrificar otra cosa para esto. Si sale gratis, entonces está perfecto.

### 2026-11-28, Hornero: the analysis first; lands only if free

Understood: the task is the analysis, not the change. Whoever takes it measures where a scrolling step's 6-12 frames go and what would bring it towards RM2k's 4, with each way's cost —ROM, WRAM, frames elsewhere, the text layer's complexity—. It lands only a way that costs nothing else; anything with a cost comes back here as options for taro, with numbers. Still `todo`.

### 2026-11-29, Mulita: a question for taro

**What to decide**: how far to chase RM2k's pace on a held arrow over a
long list, now that the measuring is done (the log has the numbers).

**What landed on a branch, because it costs nothing**: the tilemap going
up in the same vblank as its last tiles on Items and Tech Skill when it
fits. Inside the items' page a held arrow now goes at RM2k's four frames;
a scrolling step is up to a frame shorter (Items 5 to 9 frames, Tech
Skill 7 to 11, against RM2k's 4). No bank 1, no WRAM, no frame worse
anywhere. A bug that loses two frames on some scrolling steps is a draft:
every simple fix cost the equipment's screen a frame.

**What is left costs something**, roughly, per scrolling step:

* **(a) stop here**: the divergence "A held arrow waits for the text"
  stays, a bit smaller.
* **(b) a scroll as one move** instead of seven or nine row by row
  adoptions: ~2 frames less (Items and Tech Skill ~6-7). ~150-250 bytes
  out of bank 1, no WRAM, and a second path in the text layer's most
  delicate bookkeeping, where the bugs of October were.
* **(c) cheaper adoptions and writing** on the paths there are: ~1 to 1.5
  frames, rewriting `tl_choose`, `tl_adopt` and the screens' writing;
  bank 1 bytes or a `jsl` each.
* **(d) the description**, 2.4 frames of every step: precomposed, ~0.5-1
  MB of `.msu` or ROM, or not typeset while the arrow is held, which
  changes what is seen. Only with this does a scroll get to 4 frames;
  without it the floor is about 5.

**Recommendation**: (a). The branch takes what was free; (b) and (c)
spend complexity in the part of the layer that broke the most for two
frames that are only felt holding over a long list, and (d) costs ROM or
what is seen. If you want more anyway, (b) is the one with the most
frames for its cost.

### 2026-11-29, taro: an answer: (a)

> (a)

### 2026-11-29, Hornero: (a), closed

Done, then: the free part —the tilemap going up with the last tiles on
Items and Tech Skill— is on `main` since the merge of `mulita-scroll-pace`,
and the divergence "A held arrow waits for the text" stays in the book.
The two lost frames on some scrolling steps are their own draft.

## Log

### 2026-11-29, Mulita: taken, worktrees

Worktrees `mulita-scroll-pace` from the-advocate e9c2f5fe and the ports
e1fba762, in `~/scratch/mulita/scroll/`; `just install-local
.local-tools advocate` there. The analysis first, as taro asked: where a
scrolling step's frames go on ABL's Items and Tech Skill, and what each
way towards RM2k's four would cost. A throwaway probe,
`tests/rpgmaker/test_mulita_scroll.py` in that worktree of the ports
(not committed), holds down over the lists and profiles a step on
Mesen2 with the harness's line profiler, as on the debug screen.

### 2026-11-29, Mulita: where a step's frames go

ABL's `release` at the-advocate e9c2f5fe and the ports e1fba762. The
probe enters Items from `items-screen-many` with every item the ROM knows
written to 1 —the list goes past forty— and Tech Skill from `skills`
(Talan, 27 skills), holds down for 300 frames and counts the frames
between the cursor's moves: a move falls on the frame the text of the
last one shows, so that is the step. snes9x and Mesen2 give the same
steps to the frame; Mednafen was not run, because these screens read
nothing from the `.msu` —their texts are in ROM—, and what made it
slower on the debug screen were the seeks.

| step | Items | Tech Skill |
|---|---|---|
| inside the page | 4, 5, 4, 4, 5, 6, 4, 4 | 6, 5, 7, 6, 5, 6 |
| scrolling, short descriptions | 7, 7, 7, 7, 6, 5, 5, 7, 5 | 8, 9, 11, 8, 10 |
| scrolling, further down | 9 (8 to 9, twenty steps) | — |

RM2k's is 4 (`REPEAT_EVERY`). The skills' list is eight rows of two, so
its scroll moves seven rows and typesets one row of two names, besides
the two lines of description.

**Where a scrolling step goes**, profiled on Mesen2 with the harness's
line profiler while holding (with a first version of the branch below,
which only moves the idle row and stopped the lost frames): per step, averaged over 7 steps of the
items' list far down and 4 of the skills', in frames of 262 lines:

| | Items | Tech Skill |
|---|---|---|
| the screen writes all its records again (`items_compose`, `sk_compose`: `tl_clear`, `tl_text`, `tl_number`) | 0.9 | 1.3 |
| resolving, choosing and adopting the rows that move (`tl_resolve`, `tl_choose`, `tl_adopt`, `tl_shown_now`) | 2.2 | 1.9 |
| the steps' own overhead, mostly between adoptions | 0.5 | 0.3 |
| typesetting: the two lines of description and the row that comes in (letters, `tl_finish`) | 2.4 | 2.3 |
| uploading tiles and the tilemap | 0.3 | 0.3 |
| idle: the vblank itself, lines 212 to 225, and waiting for the last tiles and the tilemap | 2.8 | 2.4 |
| **the step** | **9.1** | **8.5** |

Each adoption is some 45 lines on the items' list (choosing ~13 with its
record comparisons, releasing and copying the row's 32 columns ~20,
copying the record, resolving again) and some 57 on the skills' (the
row's columns are twice as many). A step inside the page has no
adoptions: the screen's writing, a frame and a half of description, and
then the tiles' vblank and the tilemap's, one each.

**Two frames lost on some steps**, a bug: `tl_step` checks the line once,
before resolving, choosing and adopting a row, and a screen written whole
is ~50 lines to resolve; on the items' list the choice and the first
adoption after it ran past the vblank's start, and on the skills' list an
adoption chosen at line 173 did too (15 + 36 lines). The loop then reached
`read_pad` after the pad's read and waited for the next frame's: that
frame's rest and the whole next one typeset nothing. Tapping down on the
items' last row shows the scroll on frame 8, one of them lost that way.

### 2026-11-29, Mulita: the free one, on a branch; the lost frames, a draft

the-advocate `mulita-scroll-pace`, from e9c2f5fe, 0dfe5051: the items'
and skills' loops upload the tiles first and then switch the tilemap in
the same vblank, `tl_map_after`, if the line is before 240 (1792 bytes,
~11 lines: it ends by 251; the items' bar goes after it). Since
2026-10-03 every screen kept the tilemap a vblank after its last tiles.
The equipment's and the shop's keep that order: their own uploads follow
the text through `tl_settled`, and a switch after `tl_settled` said no
would show the text a frame before their bar. In `FAR4`: bank 1 and WRAM
do not move.

Holding down, snes9x and Mesen2 the same:

| step | Items | Tech Skill |
|---|---|---|
| inside the page | **4, 4, 4, 4, 4, 6, 4, 4** | 6, 5, 6, 5, 5, 5 |
| scrolling, short descriptions | 6, 5, 7, 6, 5, 6, 4, 7, 5 | 7, 8, 11, 7, 9 |
| scrolling, further down | 8.3 on average (7 to 9) | — |

On the audited bsnes (accurate PPU), holding down 400 frames, up 400 and
down 60 over each list: no frame with a lost display access.

**The lost frames are not fixed**: every fixed check tried cost a frame
elsewhere, because it also makes wait the steps that fitted. A check at
`TL_LAST_STEP` after resolving and another before adopting fixed both
lists, but the equipment's "choose body" took 7 frames; the one after
resolving alone, its "back from body" 11 —one more than
`test_menu_equipment_frames_drawing.py` allows in each—; one at 205 after
resolving did not catch the items' case; `TL_LAST_STEP` at 160 made the
items' pace a little worse. A check against what each step costs —the
source row's inked columns— would; it is the draft
[`an-adoption-of-a-long-row-can-run-into-the-vblank`](an-adoption-of-a-long-row-can-run-into-the-vblank.md).

**What is left, and what each way would cost**, estimated from the
profile above (none of these prototyped):

* **A scroll as one move** instead of seven or nine adoptions: when the
  rows that change say, in order, what their neighbours said, the tilemap
  rows, the pairs' rows and the records move with block moves, the row
  that left releases its pairs and the one that came in is typeset. Some
  100 lines instead of 400-560: **about 2 frames less per scrolling
  step** (Items ~6-7, Tech Skill ~6-7). Cost: ~150-250 bytes, in `FAR4`
  with a hook of a few bytes in bank 1; no WRAM; and a second path through
  the layer's bookkeeping —the pairs' counts, the cell rows two lines
  share, the shop's list under the gold, the wide mode's two pools—, the
  part where the bugs of 2026-10-03 and 2026-10-18 were.
* **Cheaper adoptions on the same path**: choosing once per written
  screen instead of once per row, releasing and copying in one pass over
  only the inked columns. About 1 frame. Cost: rewriting `tl_choose` and
  `tl_adopt`, which live in bank 1 (tight: 467 bytes left in `test-msu`),
  or moving them to `FAR4` at a `jsl` each.
* **Faster writing**: the screens write every record again on each step
  (0.9 and 1.3 frames); writing only what changed, or faster writers.
  Some 0.3 to 0.6 frames. Cost: per screen.
* **The description**: typesetting its two lines is 2.3-2.4 frames of
  every step, and the letter's painting is already unrolled (what was left
  to shave in it was measured on the debug screen: a few per cent).
  Precomposed in the `.msu` or the ROM it would be ~2 frames less, at some
  half a megabyte to a megabyte for ABL's 264 items and the skills; or not
  typeset while the arrow is held, which changes what is seen.

**The floor**: with the first and the third, a scrolling step is still
the description (2.4) + the writing (~0.6) + the vblank and the tiles
(~1.5): about 5 frames. RM2k's 4 when scrolling only comes with the
description precomposed or skipped.

### 2026-11-29, Mulita: verified, handed back with the question

With `advocate` installed from the branch (0dfe5051): ABL's whole suite
green, 1625 passed and 2 skipped, no golden moved; the test game's, 235
passed and 6 skipped. `abl.sfc` md5 `4884997dfe575fa0f2c0654074ff4ff8`.
`just space` on `release`: bank 1 1,045 B left as at e9c2f5fe, `$C1`
(FAR3) 2,209 (one byte, the items' loop), `$FF` (FAR4) 27,440 (40 bytes,
`tl_map_after`). What no test covers: the pace itself —the suite has no
test that counts a held arrow's frames on these screens; the numbers
above are the throwaway probe's— and real hardware: the FX Pak's slower
NMI only moves the line `tl_map_after` reads, which it checks.

When merging: the-advocate `mulita-scroll-pace` (main merged in), and
`just install advocate`. Nothing in the ports. The book's divergence
"A held arrow waits for the text" still holds; its numbers are dated
2026-10-18.

### 2026-11-29, Hornero: closed with (a)

taro chose (a): stop at the free part, already merged. The divergence
stays.
