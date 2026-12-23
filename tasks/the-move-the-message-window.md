---
name: "The move: the message window"
description: "ABL's message window tests —window, layer above, arrow and bar, faces, ChangeSystemGraphics, the box across a bank, the rest of the group— move to the test game, with test-faces and test-change-system gone and the content branches of the window"
type: test
game: test-game
status: done
status-changed: 2026-12-07T02:28:54-03:00
created: 2026-11-29T21:13:55-03:00
assignee: taro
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

### 2026-11-30, Hurón: the merged tree's reds

From the merged `main` (the-advocate `5817c4d2`, the ports `2ae3443c`),
on the-advocate `huron-reds`.

#### The long book stopped crossing

`test_long_book.py` was red in both cores before playing: no page of the
book crossed a bank. Not because the book was short —it ran from byte 4696
of the block to 91094, over the boundary at 65536— but because a page
began exactly there: every box starts at a multiple of `MESSAGES_STEP`, 8,
and so does a bank, and every page of the book takes 72 bytes with its
padding (65 to 70 of text). With the merge's text before the library the
book started at 4696, 65536 − 4696 = 60840 = 845 × 72, and page 845 began
at the boundary. Wherever the text before it leaves the book, that happens
one time in nine.

Longer alone does not fix it; what does is that one bank further on the
boundary falls 16 bytes later inside the 72-byte grid (65536 mod 72), so
of two boundaries in a row at most one lies between two pages. The book
now spans two banks and some, 1840 pages (132,477 bytes, from 1200 and
86,398): the worst case, a book starting just past a boundary, needs
1823. The test reads the page past the one that crosses as the one after
it, not the first past the first bank, and its message says what has to
hold. In this cartridge the page that crosses is 1755, at the second
boundary, 131072.

#### The System's save test, after the title

`test_the_system_travels_in_the_save[snes9x]` hung after the reset ("no
tick in 3000 frames, on map 1"): the merge gave the release its title
(Calandria's move), so a reset stops at the title and no longer loads the
save on its own. The test is this group's; it loads with `play.load`, the
title's Continue, as the other save tests do: red before, green after,
`test_change_system.py` 4 passed and 1 skipped (`8fce3988`). Calandria has
the other save reds, so Hornero picks one fix if both come.

The book: `3a2ca359`. `test_long_book.py`, both cores, 2 passed in 314 s
(the golden, the first page, unchanged).
The book costs `release` and `lint` one data bank each (95 to 94, 98 to
97 free); the text block ends at byte 138,157 of `$C40000`.

The whole test game on `huron-reds`, global tools (no Rust touched): 26
failed, 744 passed, 35 skipped, 1 xfailed. None of the reds is this
group's: `test_battle_screens` (10), `test_save_slots` (4),
`test_encounters`, `test_gallery`, `test_items_past_255`,
`test_msu_twins`, `test_routes`' `through-chest` (2 each),
`test_bandstand` and `test_title`'s slot screen (1 each).
`test_msu_twins` and `test_items_past_255` are red the same with the
1200-page book, measured.

### 2026-11-30, Hurón: the second round

From the-advocate `a79d5543`, the ports `3eaf2a86`, the docs `c22f01a`,
on branches `huron-move2`. Hornero's assignment: taro's (b), the book's
divergence page, and five cases of
[`the-move-events-and-commands`](the-move-events-and-commands.md)'s list
—`counter`, `test_talk_golden.py`'s A and B, `test_choose.py`,
`test_substitution.py` and `test_shared_call.py`—, written in that task's
log too.

#### The window over one colour

A cartridge key, `system`, which the cartridge library passes to the
converter as `--system NAME`, over `[graphics] system` and the database's
(a test in `rm2k-snes/cartridge/tests/cartridges.rs`). The test game's
`plain-window` is the reading room alone with `system = "Dusk"`: its
`.inc` says `WINDOW_BACKDROP_LINES = 1`, `no-ink`'s 4. Its test,
`test_plain_window.py`, asks each of the notice board's three boxes for
one background colour under its four lines —red on `no-ink`, four
colours— and takes three goldens. `9d8f0201`. The book's decision on the
windows' background says where it is (docs `0cb5e57`).
[`the-test-game-lacks-content-abl-s-runtime-branches-need`](the-test-game-lacks-content-abl-s-runtime-branches-need.md)'s
row for it is Hornero's to close.

#### The book's divergence page

The divergence page on the window without a background now keeps what was measured on ABL's
memory as history and lists where its tests are: `test_message_layer_above.py`,
`test_message_window.py` and `test_arrow_and_bar.py`, in the test game
(docs `ad0ace0`).

#### The parlour and its back room, maps 46 and 47

- `test_choose.py` (9 tests): a staff door —Yes/No, cancel 2—, a barber
  —cancel 4, past the options— and a dreamer —the editor's cancel branch,
  in a choice of four and one of two—. ABL's file goes, with
  `choose-cancel-branch`.
- `test_talk.py` (9 tests, 5 goldens): a chatter nine times in a row, a
  doorman whose page needs 2041 —the guide's "Parlour" turns it off,
  "Parlour, let in" on—, and four twins of one graphic: the first turned
  to from each side, the third after a route faced it right, the fourth
  with its facing locked (command 26), routes a parallel stagehand gives
  them on load. ABL's `test_talk_golden.py` keeps its scenes (tram, fire,
  cars9) and what the parlour does not have: the walkers —mechanic, bum,
  bum-returns— and Arden in her cache map. 8 cases and 23 goldens gone.
- `test_shared_call.py` (2 cases): a caller and a porter call common event
  10, a tape deck's choice, and a parallel clock jumps to the other map
  while it is open; the page goes on after the return, from home and
  carried. The jump is a real parallel's now, not RAM written by the test,
  and the test also asks where the frame was before the jump. ABL's file
  goes, with its two cases.
- `test_counter.py` (5 goldens): a scoreboard on a signpost, common event
  11 —written as RM2k needs it, a branch per digit— declared in
  `[events] counters` over variable 2102, and ten digit pictures,
  `Picture/0.png` to `9.png`, drawn by a script (CC0): `digit_image` wants
  a picture named as a digit, which Digit1-3 are not. ABL's
  `test_commands_golden.py` goes whole, with `counter` and five goldens;
  its `[events] counters` stays, for its map 95.
- `test_substitution.py` (4 tests): the back room's lever swaps a plank
  floor (lower 36) for a stone the room lacks (72) and back, and the
  crowns (upper 2) for the big tree's top (4), against a pull that swaps
  each for itself. ABL's file goes, with its four cases.

Numbers: maps 46-47; common events 10 and 11; variables 2100-2103;
switches 2040-2046 —the switch table holds 2048, so the first round's
2100-2199 can only be variables—.

None of these tests was shown red: they guard bugs fixed long ago, whose
reds are in ABL's history. The shared call's checks on the frame before
the jump are new and pass.

Commits: the-advocate `9d8f0201`, `c31547ab`, `7cdb0116` and `e988c308`; the ports `a9fdbe7b`, `222a9500`, `a3c0d27d`; the docs `ad0ace0`,
`0cb5e57`.

#### What is left of Tijereta's five

- `test_talk_golden.py`'s walkers and Arden: a walker that turns in its
  own slot, and a map with a cache of slots. The parlour has room for
  neither in its sprite palettes (seven characters' are taken).

#### Verified

With `advocate` installed locally from the-advocate `huron-move2`: the
test game's `just test`, 828 passed, 35 skipped, 1 xfailed; the root's
`just test`, 31 passed, and `just crate-test cartridge`; ABL's `just tests`
on the ports `huron-move2`, 1170 passed, 2 skipped and one red,
`test_index.py`, which read the README's new path to the test game's
`test_substitution.py` as a missing test of ABL's: fixed (`12175502`) and
green. The runtime is not touched. Captures, new beside the ABL goldens
they replace, in `/shared/captures/2026-11-30-move2-message-window/`.

To install when merging: `advocate` (the converter's `--system` and the
cartridge library's `system` key).

### 2026-11-30, Hurón: the walkers, and what stays in ABL

Hornero gave maps 48 and 49 for what was left of `test_talk_golden.py`.

- **The square**, map 48: the sweeper and the pacer stand on their pages,
  and a parallel stagehand walks each a step and back when the square
  loads —as ABL's scenes walk its mechanic and its bum—, so their rows
  walk. A custom move type does not do it: an event whose own route runs
  does not turn (`turn_fire`).
- **The fair**, map 49: a 44-wide field of thirty-six people from People1-3,
  thirty-five pacing; Wally gives it a cache of 30 slots, 18 on screen at
  most. Its first stands and is walked a step on arriving: Arden's case.
- `test_walkers.py`: `TURN_EV`, `TURN_DIR`, the silhouette against the
  CharSet's cell —`sheet.py`, ABL's helper, on snes9x only: bsnes does not
  expose the VRAM— and, in the square, the pose it goes back to. Five
  goldens. Not shown red: the cache's bug was fixed on 2026-11-17.

The-advocate `3eab9034`, the ports `1fffb304`.

**What stays in ABL as its own scenes, class C**, in `test_talk_golden.py`:
`tram-trip` (the Hover-Tram's ride, which locks map 13), `fire` (the
barrels' translucent fires baked into the graphic), `tram` (the Tram
Officer of map 9, the `CallEvent` into the Hover-Tram) and `cars9` (map 9's
parallel cars). Nothing else of the file is left.

#### Verified, to testing

With `advocate` installed locally from the-advocate `huron-move2`
(`3eab9034`): the test game's `just test`, 838 passed, 35 skipped, 1
xfailed; ABL's whole `just tests` on the ports `huron-move2` (`1fffb304`,
after `12175502`), 1167 passed, 2 skipped. The walkers' goldens, beside
ABL's they replace, were added to
`/shared/captures/2026-11-30-move2-message-window/`.

To install when merging: `advocate`. The group is done.

### 2026-12-07, Hornero: its captures moved

At taro's word, every capture folder of the move of ABL's tests into the
test game is now under `/shared/captures/test-migration/`, with the same
folder names.

### 2026-12-07, Hornero: done

Closed by taro, who looked at the move's goldens and captures: what
matters is that the tests were moved. The capture folders went with it.
