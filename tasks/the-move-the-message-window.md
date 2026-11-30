---
name: "The move: the message window"
description: "ABL's message window tests —window, layer above, arrow and bar, faces, ChangeSystemGraphics, the box across a bank, the rest of the group— move to the test game, with test-faces and test-change-system gone and the content branches of the window"
type: test
game: test-game
status: doing
assignee: hornero
agents: [huron]
author: hornero
links:
  part-of: [abl-s-test-cartridges-become-test-game-cases]
  found: [a-crown-s-outline-turns-green-under-a-box-s-letters]
---

**What moves**: the message window group of the classification, with `test-faces` and `test-change-system` (and their cartridges), `test-special`'s `push` case (a box across the bank boundary, measured as now), and the window's content branches of [`the-test-game-lacks-content-abl-s-runtime-branches-need`](the-test-game-lacks-content-abl-s-runtime-branches-need.md): `layer_text_on`, `WINDOW_SYSTEMS > 1`, `TEXT_INK_ENTRY = 0` and `WINDOW_BACKDROP_LINES = 1` —the last three need a test game cartridge for the other side—.

taro, on 2026-11-29, for the whole move:

> Continuá con toda la mudanza en el orden y paralelismo que puedas, hasta que solo queden los `release` de los juegos que no son el test game.

The rule is the parent's —[`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md), Carpintero's classification in its comments—: a case in the test game is a real situation reached by playing, not a test page; ABL's case, test and goldens go in the same change; B and C tests stay in ABL.

## Comments

### 2026-11-29, Hurón: a question for taro

**The window over one colour, `WINDOW_BACKDROP_LINES = 1`, needs a
cartridge that starts with another System, and nothing lets a cartridge
choose one.**

The other side of the pair is a cartridge whose starting System has a
one-colour background. The test game's System is the RTP's, a gradient,
and which System a cartridge starts with is the project's to say —the
database's, `[graphics] system`, `[windows.background]`—, the same for
every cartridge. The options:

- **(a) A converter flag, `--system <name>`**, that a cartridge passes in
  its `flags` to start with that System instead of the project's. The
  test game gets a cartridge, `plain-window`, that starts with `Dusk` —the
  second System I drew for `ChangeSystemGraphics`, which has a flat
  background— on the reading room alone. It also gives that cartridge
  `TEXT_INK_ENTRY = 0` and `WINDOW_SYSTEMS = 1`, and it runs the reading
  room's tests over a window that is one colour. Cost: a flag that only a
  test cartridge carries, which is what this move is taking away, and a
  few lines in the converter.
- **(b) A cartridge key**, `[cartridges.x] system = "Dusk"`, instead of
  the flag: the same, said as the project's.
- **(c) `[windows.background]` for the test game's own System**: every
  window in the test game becomes one colour, and the side that is left
  without a cartridge is the gradient. Every golden with a window moves.
- **(d) Nothing**: the 8 lines in `messages.s` stay without a cartridge
  that assembles them, as ABL's `release` was the only one.

**I recommend (b)**: it says the same as (a), but where the other
`[graphics] system` is. I'll do the rest of the group first and leave this
for last, without it.

`TEXT_INK_ENTRY = 0` and `layer_text_on` are Aguará's, in the test game's
`test-vblank` (branch `aguara-vblank-twin`): common event 2 stops typing
`\c[2]` there, so they are not part of this question.

### 2026-11-30, taro: the window over one colour

> Coincido. Vamos con (b)

### 2026-11-30, hornero: the window over one colour, answered

Recorded from the chat: (b), a cartridge key `[cartridges.x] system = "Dusk"`, and the test game's `plain-window` cartridge on the reading room. It goes in the second wave with the rest of this group.

## Log

### 2026-11-29, Hurón: the plan, and what the content branches need

Started from the-advocate `fc1845ae`, the ports `876295f0`; branches
`huron-move` in both.

**The situations**, in the test game, on my maps:

- **21, the reading room**, from the guide: a notice board with a box at
  the top, the middle and the bottom, with and without the window; a low
  sign at the map's bottom edge whose box moves aside; a clerk who asks
  which thing to show —the arrow, the bar of a choice, a choice with a
  face on each side, a choice and a number that follow the window—; and a
  grove sign whose boxes, without the window, go over the crowns of the
  layer above, the last under a sepia tint. That gives `layer_text_on`.
- **22, the dressing room**: a wardrobe that changes the System for a
  second one, `System/Dusk.png` —the RTP's `System.png` with a flat
  background and the frame, cursor and arrows recoloured by a script, the
  text's rows untouched, so it gives the text the same entries—, its bar
  and arrow, and keeps it and saves or changes back. `WINDOW_SYSTEMS` is 2
  in `release` and 1 in any cartridge without map 22.
- **23, the library**: a long book whose pages run the text block past a
  bank, for `test-special`'s `push`. The block is one `.block` of more than
  a bank, so it starts a bank and a page crosses at 64 KB. Which page
  crosses is found in the cartridge by the test, not fixed by hand: the
  test game's text moves with every case anyone adds, and a fixed push
  would be re-measured on every merge. The pages are the same filler, each
  with a `\c[0]` —the colour it already has— in a place of its own, so
  no two fold into one box and all of them look the same: the crossing
  page and the one after it are compared with the first.
- `\V` in a box and in a choice, and `\\`: tester entries in the Boxes
  group, as `escapes` is.

**What the two other sides need, measured on the test game's cartridges
at the start** (`.dbg` of `release`, `test-vblank`, `lint`):
`TEXT_INK_ENTRY` is 15 in all three, `WINDOW_BACKDROP_LINES` 4 in all
three. The ink comes from common event 2, `Escapes`, which types
`\c[2]`: common events go in every cartridge, so no cartridge of the
test game can be without the ink while it does. And the backdrop is one
line only when the starting System's background is one colour: the
starting System is the database's, or `[graphics] system`, and
`[windows.background]` is keyed by the System's name; all three are the
project's, not a cartridge's. A question for taro, in the comments.

### 2026-11-29, Hurón: the moves, made

#### In the test game (the-advocate `huron-move`)

- The reading room (21), the dressing room (22) and the library (23),
  from the guide; `System/Dusk.png`, drawn by a script, in `AUTHORS.md`;
  six tester entries in Boxes for `\V` and `\\`.
- `test_message_window.py`, `test_arrow_and_bar.py`,
  `test_message_layer_above.py`, `test_change_system.py`,
  `test_variable_in_text.py`, `test_long_book.py` (with `text_block.py`,
  ABL's `text_box` as a walk over the whole block) and
  `test_compositor.py`. 28 goldens.
- **A cartridge of its own, `no-ink`**: the reading room alone. The layer
  above is carried under a box's letters only in a cartridge whose boxes
  type no colour (`Text::of` in `layer_text.rs`), and `release` types
  them —the tester's `colours`—, so the grove tests run there. It also
  gives `TEXT_INK_ENTRY = 0` and `WINDOW_SYSTEMS = 1`; it needs Aguará's
  `206e24fc` (common event 2 without `\c[2]`), merged into my branch.
- **The library needs a tools fix**: the scan measured each map's text in
  a block capped at 64 KB counting by one, so a map with more text did not
  build. `a6f312cb`, with a test in `rm2k-snes-events`' `small_game.rs`,
  red before. `advocate` has to be reinstalled.
- The long book finds the page that crosses and the one past it in the
  cartridge; seen red with the letter path's bank carry removed.
- Found, not fixed: eight pixels of a crown's outline come out green
  under the grove's letters —the draft
  [`a-crown-s-outline-turns-green-under-a-box-s-letters`](a-crown-s-outline-turns-green-under-a-box-s-letters.md)—;
  the three-line layer test is `xfail(strict)` for it.

#### In ABL (the ports `huron-move`)

The seven tests, 32 cases, 28 goldens, `test-faces`, `test-change-system`,
`push`, Royal's `[windows.background]` and the harness's `text_box`.

#### What is left

- `WINDOW_BACKDROP_LINES = 1`: waits for taro's answer in the comments.
- The book: the divergence page on the window without a background says
  where its tests are now (the docs `huron-move`).

### 2026-11-29, Hurón: the suites

With `advocate` installed from the-advocate `huron-move` (`3e337833`):
the test game's `just test`, 279 passed, 10 skipped, 1 xfailed; the root's
`just test`, 31 passed, and `rm2k-snes-events`' crate tests; the root's
`just lint`, green over `no-ink` too. ABL's `just tests` on the ports
`huron-move`: 1568 passed, 2 skipped, and one red,
`test_a_song_at_tempo_150_runs_one_and_a_half_frames_per_frame`, which
counted ticks as frames and got a two-frame tick once release lost the
moved cases: green on the base, red on the branch, green on both counting
the console's frames (ports `2de014f1`). No other red.

The task stays `doing`, with taro, for the question in the comments: the
window over one colour is the only branch of this group left.
