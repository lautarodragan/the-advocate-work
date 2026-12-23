---
name: "A box with another face closes the window between"
description: "Two boxes in a row keep the window up since 2026-12-09, but not when the second draws another face, another side, another place or another background: there it still closes and opens again, where RM2k keeps it up and redraws it at once"
type: bug
status: done
status-changed: 2026-12-10T22:53:31-03:00
created: 2026-12-09T22:58:53-03:00
assignee: taro
author: carpintero
agents: [Carpintero]
links:
  found-in: [two-messages-in-a-row-close-the-box-between-them]
  found: [a-box-elsewhere-closes-the-window-between, a-line-at-line-latest-ends-inside-the-margin]
---

Found by Carpintero on 2026-12-09, fixing
[`two-messages-in-a-row-close-the-box-between-them`](two-messages-in-a-row-close-the-box-between-them.md),
in the test game, at the-advocate's branch `carpintero-msgrow` (its commit
"A box the page opens on the tick it closed the one before keeps the
window").

**What is seen**: in a dialogue whose boxes alternate faces —two speakers,
each with their face—, the window still goes away for some five frames
between each two boxes and comes back, as every box did before. The same
for a box after a `MessageOptions` that moves the window or takes its
background away, and for one the hero's dodge puts elsewhere. RM2k keeps
the window up in all of these: `InsertNewPage` moves it and draws the new
face at once (easyrpg's `window_message.cpp`).

**Why it was left out**: kept up, the change is not clean. The window's HDMA
tables are rebuilt only when the new box is done blanking its four lines
(`msg_hdma_build`, in the vblank where it opens), and a face's cells and
colours go up one step a vblank over those lines (`msg_face_vblank`). With
the window up across a face change, the test game's `faces` case showed
three or four frames of the old face in the new face's colours and of the
new one in the old's —the left column of each box below, kept up before
the condition went in; the rows are ticks from the A, the first the box
as it was—:

![Kept up across a face change: the faces case, tick by tick](images/a-box-with-another-face-closes-the-window-between/kept-up-across-a-face-change.png)

So `msg_keep`, in `runtime/message_place.s`, keeps the window only when the
new box has the same place, background, face and side as the one before.

**How to reproduce**: the test game's case `boxes-in-a-row`, its last box
—another face—, or `faces`, any box after the first. `tests/test_boxes_in_a_row.py`
asserts the window closes there, so the day this is done that assertion
flips.

## Comments

### 2026-12-09, Carpintero: a question for taro

What changes is what is seen between two boxes of a dialogue with
alternating faces, so it is yours. The options:

1. **Leave it**: the window closes and opens between boxes with different
   faces (or places, or backgrounds), some five frames without a window, as
   every box did until 2026-12-09; same face, or none, stays up as RM2k.
   It goes to the book as a divergence. No cost.
2. **Keep it up and accept the mixed frames**: drop the face condition in
   `msg_keep`; for three or four frames the old face shows in the new
   face's colours and the new one in the old's (the capture above). One
   line of runtime.
3. **Keep it up cleanly**: have the new box take the window with its text
   area blank at once —for instance its four line bands pointed at a blank
   background while they are blanked, and the face's channel switched in
   the same vblank as its cells—, and only then type. Work in
   `message_place.s`, `message_face.s` and the HDMA tables; some bank 1 and
   vblank time; a new test of the transition, frame by frame.

My recommendation: 1 now (it is already what the build does), and 3 if the
blink between two speakers bothers you while playing Vampires Dawn; 2 looks
worse than the blink.

### 2026-12-10, taro: a comment

> Let’s do 3 now. Doing it when the background changes has lower priority — since there’s a ton of pixels changing in the screen, those situations aren’t as obvious; nor are they as frequent, either. If it costs more, we can leave it out of this task (and create a draft for it).
>
> The face change is important.

### 2026-12-10, Hornero: your answer, taken

Option 3, the clean one, for a change of face and side; a change of place or background stays closing and opening if it costs more, with a draft of its own. Taken for Carpintero, who found it.

## Log

### 2026-12-10, Hornero: taken for Carpintero

taro chose option 3 on 2026-12-10, place and background lower priority; taken for Carpintero.

### 2026-12-10, Carpintero: started

Started from the-advocate 59ff4aba, ports 5e855b09, docs ce45f01, on branches carpintero-face in ~/scratch/carpintero/face/. Building every cartridge at 59ff4aba for the baseline of space.

### 2026-12-10, Carpintero: option 3, how

The text area has no blank copy in VRAM —the window's background under the text is in the text's own 240 tiles—, so "the four bands pointed at a blank background" has nothing to point at, and blanking the four lines at once does not fit a vblank. What was done instead, in `face_swap_begin` (runtime/message_face.s), from `msg_keep` when the face or its side changes:

* the four lines are blanked **with no face**, and in each line's vblank the old side's rows that line carries go back to palette 0: the old face goes with the text, a line a frame, never in other colours;
* with no cell left in palette 1, the main loop composes the new face's colours in channel 5's table (the old ones still being read show nowhere);
* a vblank points the channel at them; the next puts the face's 36 tiles straight from the ROM into the text area and its side's cells in palette 1, at once (`msg_face_put`, called from `flush_video` before a box opens, which holds the opening until it is done);
* then the box is typed.

Measured on the test game: the new face is up whole 6 frames after the A on snes9x and bsnes, for each of the four changes. Place and background changes still close and open: draft [`a-box-elsewhere-closes-the-window-between`](a-box-elsewhere-closes-the-window-between.md).

The test, `test_boxes_in_a_row.py`, extended with four changes —another face on the same side, the same face on the other side, none (an empty box, the window's background, which is the blank reference), a face after none—, frame by frame: window up on every frame, each face cell row on either side the box before's or blank until the new face is up whole with the other side blank, and the new face unchanged after. Red before the change (59ff4aba's runtime with the new case: "frame 0 after the A: the window is not up", both cores), and red with option 2 (the face condition dropped, no swap steps: "frame 1: the left side's face row 0 is neither the box before's nor blank"); green with the change on both cores.

### 2026-12-10, Carpintero: verified; to testing

#### Branches

the-advocate `carpintero-face` (480afb96 the test, 9d0c8e03 the runtime, 8ace42ca the goldens); ports `carpintero-face` (07f611b7, Zounds' golden); docs `carpintero-face` (c47953f). `main` had not moved in any of the three. To install when merging: `advocate` (runtime only; no Rust touched).

#### Cost, measured on every cartridge (`space.json`, before at 59ff4aba / after)

Bank 0: 6 B less on every one (the `jsl`/`bcs` in `flush_video`). Bank 1, bank $C0, far RAM, free banks: unchanged (Vampires Dawn's bank 1 stays at 45 B, its far RAM at 351 B). FAR3, bank $C1: 236 B less on the cartridges without faces (ABL, Book of Three, El Dorado, Frozen World, Sunset), 515 to 531 B less on those with them; the tightest $C1 is Desert Nightmare's, 3,428 → 2,913 B. Vblank: each line's vblank in a swap clears two to four rows of six words, within `LINE_LATEST_FACE`; the put is some fifteen lines, started on 242 at the latest (`FACE_PUT_LATEST`): `test_face_sides.py` caught the first value, 244, ending on 259.

#### What was run

* The test game, whole, with this branch's tools: 1,644 passed and 11 red, all of `test_msu_versions.py` and `test_music_package.py`, because the build used another SoundFont than CI's; rebuilt with FluidR3_GM as CI does, those 11 passed (`--lf`). `just lint` (Goombario) green.
* ABL's suite (`just tests` in `abl/`): 665 passed.
* The ports' `just build` and `just boot`: 253 passed and one red, `test_zounds_ship_messages.py`'s golden of Kazar's box, whose face goes from the left to the right in a window now kept: 107 pixels, all in the furnace's animated tile, because the box opens later; golden moved in its own commit, then green.
* `test_face_sides.py` with stalls 241 to 252: 245 and 246 end on 259 and 260 on 59ff4aba too, not this change's: draft [`a-line-at-line-latest-ends-inside-the-margin`](a-line-at-line-latest-ends-inside-the-margin.md).

Frame-by-frame captures of the four changes, the new goldens and Zounds' before and after: `/shared/captures/2026-12-10-a-face-changed-in-a-window-kept-up/`.

#### Not covered

A change of place or background (still closes; draft [`a-box-elsewhere-closes-the-window-between`](a-box-elsewhere-closes-the-window-between.md), and the book's divergence says so); a face change beside a band sharing channel 5 (the storm case has a face, not a change; `test_storm.py` is green); the put's forced-blank path after `WAIT_CEILING` late vblanks, which no test reaches; the console's own timing.

### 2026-12-10, Hornero: merged

Merged on the-advocate 99d9a286, ports b92837e9, docs da23937. Verified on the merged tree: just test 31, just lint, test game 1655 passed 52 skipped 1 xfailed, ports build and boot 254, ABL 665 passed 2 skipped. Zounds' golden for Kazar's box looked at side by side: only the furnace's animated tile differs. The two drafts stay drafts: the place or background change is the part taro asked to split off; the margin of a line at LINE_LATEST hangs on the console's timing, which nobody has measured.

### 2026-12-10, Hornero: delivered

Delivered with Chajá's merge, the-advocate 2f91ccdb: every game and ABL in /shared/builds/.

### 2026-12-10, Hornero: done, by taro

taro closed it on 2026-12-10.
