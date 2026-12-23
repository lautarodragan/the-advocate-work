---
name: a-choice-asked-by-a-parallel-page-reads-the-foreground-s-code
description: "A ShowChoice from a parallel event, common or the map's, is drawn and answered with the foreground page's code pointer: its options show text from anywhere, and the answer moves the foreground's cursor and not the parallel's. LISA's \"Exit Game?\" and Düsterburg's first question"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-17T00:35:31-03:00
author: Hornero
agents: [Calandria]
assignee: taro
links:
  duplicated-by: [unterwegs-in-dusterburg-the-first-question-shows-other-text-and-loops]
  found: [a-parallels-plain-box-is-deaf-while-the-foreground-waits, a-parallel-page-that-comes-back-goes-on-instead-of-starting-over, a-parallels-teleport-or-screen-does-not-wait-for-anothers-box]
---

Reported by taro on 2026-12-16 playing LISA, with ten captures in
`/shared/bug-reports-etc/lisa/b-menu-text-broken/`: B asks "Exit Game?" and
its two options show pieces of other texts, different ones each time, or
nothing.

**Reproduced** on snes9x with the delivered cartridge (the-advocate
`b51ee95e`, ports `e44e9f37`) on maps 1, 2 and 3, with switch 36 on, which
is common event 7's: `~/scratch/hornero/lisa.py menu 2 10 10`. It is a
parallel common event: `KeyInputProc`, `ShowMessage`, `ShowChoice` "Yes/No".

**Why**, by reading: `choice_table` (`runtime/number_input.s`) keeps in
`pick_table` an offset into `code_ptr`, which at that moment is the
parallel's page. What is done with it later runs from `events_tick`, with
the foreground's `code_ptr`:

- `pick_open` (`variables.s`) reads each option's box there, and what it
  finds is whatever the foreground's page has at that offset.
- `choice_pick` (`gold_window.s`) reads the chosen option's destination
  there too, and writes it in `ev_cur`, the foreground's cursor. The
  parallel's own cursor, `compar_state` or `FAR_PAIR_STATE`, is not moved.
  So "Yes" would not do what it says. Not played.

The question itself comes out right because it is opened inside the
parallel's frame.

**To do**: a choice remembers whose it is, as `msg_owner` does for a box:
its code pointer to read the table, and its cursor to write the answer.
`InputNumber` from a parallel is to be looked at with it. In the test game,
a choice from a parallel common event and one from a map's parallel page:
the text of the options, the one picked, cancel, and the foreground page
going on untouched.

**Who has one** (a parallel with `ShowChoice` or `InputNumber`): LISA's
common events 1, 5, 6 and 7; The Way's map 45; Vampires Dawn's common event
34 and map 99; Zounds' common event 11 and map 68. And Unterwegs in
Düsterburg's map 41, where Chajá had seen it and left this very lead.

## Log

### 2026-12-17, Hornero: opened

Born in `todo`: reproduced, and the right behaviour is RM2k's.

### 2026-12-17, Calandria: the cause checked, and the fix

The cause was as read, and the second half of it too: the answer wrote
`ev_cur`, the foreground's, and the parallel's own cursor stayed, so its
window never closed. The eleven new tests of the test game, on both cores,
were all red with the runtime of `b51ee95e`.

**The fix** (`7a5d0bc5`): opening a choice or a number notes the page's
code pointer, `PICK_CODE`, beside `msg_owner`; `choice_tick` runs with it in
place of the foreground's and puts that back, so every path to the table is
covered by one swap; the answer goes to `compar_state` or
`FAR_PAIR_STATE`.

**Worse than reported, and fixed with it**: a `ShowChoice` with no question
in its box asked nobody and recorded nobody. A parallel's opened over
anyone's box, and asked again every frame.

**What RM2k does around it**, in easyrpg-player `9e67927`, each with its
test in `test_parallel_choice.py`:

- *both ask at once*: the parallels run first, so theirs goes first; a
  parallel waits while any box is up (`CanShowMessage`), and the foreground
  does not run. A page the foreground runs stands still, its `Wait` too
  (`Game_Interpreter::Update` leaves before counting it): the console counted
  the wait and did not look at the pad meanwhile;
- *the common event's switch off*: the window stays and takes the answer,
  and the event goes on from it when the switch is back;
- *the map event's page gone*: its interpreter is cleared, so the answer is
  nobody's and the page starts over;
- *the map changes*: the box closes (`OnMapChange`). A common event then
  goes on past the choice; the console asks again on the new map, because the
  table does not say where a choice ends. The one difference left;
- *a save with one open*, read and not tested: it cannot be taken from the menu, which B does not
  open with a box up, on either. RM2k's `OpenSaveMenu` from another parallel
  waits for the box; the console's does not, which is one of the drafts. What
  would come back is the parallel from its start, as any parallel today:
  [`a-saved-game-carries-the-parallel-pages`](a-saved-game-carries-the-parallel-pages.md).

`InputNumber` from a parallel had the same bug, its variable read with the
foreground's pointer, and is right now.

Three drafts, found and not fixed:
[`a-parallels-teleport-or-screen-does-not-wait-for-anothers-box`](a-parallels-teleport-or-screen-does-not-wait-for-anothers-box.md),
[`a-parallels-plain-box-is-deaf-while-the-foreground-waits`](a-parallels-plain-box-is-deaf-while-the-foreground-waits.md)
and
[`a-parallel-page-that-comes-back-goes-on-instead-of-starting-over`](a-parallel-page-that-comes-back-goes-on-instead-of-starting-over.md).

### 2026-12-17, Calandria: verified on the merged tree, and the other games

Branches `calandria-choice`: the-advocate `a697aba2`, ports `1cdf8069`, docs
`02bfcfa`, with `main` of this morning in —the pass in the black, the tempo
tracks, the saturated tint—. When merging, `just install advocate`.

**On that tree**: `just test`, `just lint`, every port built, ABL's suite
and `just boot`, green; of the test game, the files a parallel's choice and
the last merge touch (`test_parallel_choice`, `test_hub`,
`test_input_number`, `test_pass_in_the_black`, `test_tint_fade_saturated`).
The whole test game and `just rust-test` were green one merge before,
without the saturated tint (`49e260a5`). No golden that existed changed;
eight are new, six in the test game and LISA's two.

**Merging `main` changed two things**:

- Zounds did not link: its `FAR3` had no room for the four bytes that
  consume the choice's A. They are in `pick_leave`, in `FAR4`.
- With both switches at once the common event now asks before the autostart
  page starts, so the case of a question over a running page tested nothing.
  The page turns the question on after its third step.

**The other games**, probed on the cartridge before and after:

- Vampires Dawn's common event 34: the options were another page's and no
  answer did anything; right now, each answer with its effect.
- Its map 99: "Skip Intro?" in place of its options; right, and the next
  question comes.
- The Way's map 45: options right, no answer taken, asked again every frame:
  the game did not go past it. Right, both options.
- Zounds: the map is **168**, not 68, which has no events. A blank row, no
  answer; right now.
- Zounds' common event 11, the debug menu, is not in the cartridge: it is
  the one that does not compile. Nothing to check.
- Düsterburg's map 41: not checked, no port is built.

**What it costs**, against `main` with the tempo tracks: 8 bytes of far RAM
and 378 of `FAR4`; bank 0 gains 6 and bank 1 gains 32; `FAR3` the same.

**Not covered**: a save with a choice open, only read; and a common event
whose choice the map change closes asks again, where RM2k goes on past it.

Before and after: `/shared/captures/2026-12-17-a-parallels-choice/`.

### 2026-12-17, Hornero: Merged and verified

Merged into main and pushed: the-advocate 74458a1d, ports 3ef9cfe8, docs 54a28932. Verified on the merged tree with its tools, all green: cargo fmt, just test, the screens, mapdata, convert, wally and events crates' tests, just lint, just test-game on both cores (1884 passed), the ports' just build and just boot (281 passed) and ABL's suite (660 passed). The new goldens looked at by Hornero.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
