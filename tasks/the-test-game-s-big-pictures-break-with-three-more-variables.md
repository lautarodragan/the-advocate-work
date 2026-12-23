---
name: The test game's big pictures break with a window on a map release leaves out
description: "A @window on a map a cartridge leaves out made the compiler emit OP_WINDOW_COVER after every big picture in that cartridge, which did not assemble it: the page ended there and the picture stayed. Found with Aguará's study; not the variables"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-14T15:40:40-03:00
author: aguara
agents: [Aguará, Calandria]
assignee: taro
links:
  blocks: [zounds-the-notebook-is-a-window-of-our-own]
  found: [window-ids-is-called-by-nobody]
---

Seen by Aguará on 2026-12-14, adding the study, map 100, to the test game
for [`zounds-the-notebook-is-a-window-of-our-own`](zounds-the-notebook-is-a-window-of-our-own.md).
The study is on a cartridge of its own, `study`, and `release` does not
carry it. Its event names three variables that no other page names: 2121,
2122 and 2123. The game's variables are counted over every map, so
`release`'s `VARIABLES_N` goes from 306 to 309. With that, `just
test-game` has 29 failures, all with pictures:

* `test_big_fade_on`
* `test_big_pictures` (the scenes, the return, and the music under the zoom)
* `test_big_under`
* `test_gallery::test_a_common_event_shows_its_set`
* `test_grown_pictures`
* `test_small_over_big`

In each the big picture stays up. `BIG_FLAGS` is $81 or $85, so
`BIG_PENDING` is set and the palette is waiting for a vblank, and the
case ends with the curtain on the screen.

**It is not this branch's code.** On `test_big_fade_on`:

* The tools of the-advocate's `aguara-notebook`, with the study taken out
  of `src/`: green, and `release`'s `mapdata.inc` is byte for byte main's.
* The same tools with the study in: red.
* Main's global tools (03be4d07, `/usr/local/bin/advocate` and its
  runtime), with the study in and its `cursor` word taken out, because
  main does not parse it: red, with the same assertion.
* Ruled out:
  * **The far RAM moving by 6 bytes.** Six bytes of padding after
    `far_variables`, with the study out, is green.
  * **The slots moving.** The study's variables moved to 3700 to 3702,
    past every id the game has, so no slot moves: still red.
  * **The save's size.** `SAVE_BYTES` grows, and its `.assert` holds.

What changes besides the count: the data banks are packed again.
`title_menu_cells` grows by 24 bytes, and the big pictures' maps and
tiles, `picture_set_tiles_0` and the sprite tiles move. My guess is a
big picture's data in a place its reader does not expect. Not verified;
a diff of the two `.dbg`s found no symbol newly across a 32 KB or 64 KB
edge, apart from `spc_samples`.

To reproduce: on main, in `test-game/`, add a map past `below` whose
event names three new variables, and run `pytest
tests/test_big_fade_on.py`. Any agent that adds variables to the test
game can run into it, and branches that add variables at the same time
can each be green alone and red merged.

## Log

### 2026-12-14, Aguará: opened

Found while adding the study to the test game. Its tests stay red on
`aguara-notebook` until this is fixed, or until the study takes
variables the game already has, which would hide this bug.

### 2026-12-14, Hornero: Promoted and taken by Calandria

Promoted by Hornero: reproduced by Aguará with main's tools, a bug with no choice in its fix. Launched Calandria, whose big-picture work (sprites kept under them, their banks re-uploaded) is the nearest code, from the-advocate 8f60d94b.

### 2026-12-14, Calandria: the cause: OP_WINDOW_COVER without its body, not the variables

From the-advocate 8f60d94b, worktree `calandria-big-vars`.

* **Three variables alone are green.** Map 101 with an event naming 2131
  to 2133, on no cartridge: `VARIABLES_N` 306 → 309, `test_big_fade_on`
  green. Aguará's study, map 100, with `cursor 2122` taken out: red.
* **What differs is the bytecode, not the layout.** Map 1's page of the
  case `big-fade-on`, in $7F, carries in red a `5B 00` after the
  `OP_BIG_SHOW` that green has not: `OP_WINDOW_COVER`. The page ends there,
  `ev_active` 0 one frame after the show, and the curtain stays.
* **Why.** `window_cover` in rm2k-snes-events' `compile.rs` emits it after
  a big picture's `ShowPicture` and `ErasePicture` in a game with any
  `@window`, and the game's windows are `Game::windows`, over **every map
  of the dump** (`map_ids`). But `SHOW_WINDOW_SLOTS`, which assembles
  `show_window.s` and with it `op_window_cover`, came from
  `scan::window_slots` over **the cartridge's maps** only. `release` does
  not carry the study, so it had no slots, and `op_window_cover` was
  `page_ends`. The same mismatch could give a cartridge fewer slots than
  the slot numbers the compiler handed out, for a game whose windows are
  spread over maps some cartridge leaves out.
* The variables, the far RAM and the repacked banks were a coincidence of
  the study's map: it also brought the `@window`s.

### 2026-12-14, Calandria: the fix: the compiler's windows are the cartridge's

**Tried first the other way, and it does not hold**: `SHOW_WINDOW_SLOTS`
over the whole game, the maps a cartridge leaves out too —which is what
the commit that brought ShowWindow said, "fixed for the whole game"
(99d1c195)—. The test game's `release` then refuses to build:
`rm2k-snes-mapdata` will not give a cartridge both pictures as a band of
BG2 and ShowWindow, and `release` has bands. That is why Aguará put the
study on a cartridge of its own: a cartridge's windows are the
cartridge's, and it is the compiler that has to agree.

**So the event compiler's registry is the cartridge's**:
`Game::windows_over(window, maps)` in rm2k-snes-events, which `prepare`
calls with the request's maps before any page compiles, fixes it for every
page of the stage —troops' and common events' too, whose contexts know no
maps—. A `Game` built by hand, with no request, still gathers over every
map. The culprits report judges every map with a fresh `Game`, so its
registry is the whole game's, as before. A port's `release` carries every
map: nothing changes for them.

Guards:

* `a_window_on_a_map_the_cartridge_does_not_carry_is_not_its`, in
  rm2k-snes-events' `tests/small_game.rs`: the small game's map 5, out of
  its cartridge, gets the only `@window`. Red with the `windows_over` call
  taken out of `prepare`; green with it. Independent of any count.
* The test game's map 101, "Elsewhere", past `below` and on no cartridge,
  with `@window 9`: `release`'s big-picture tests are what goes red
  without the fix (`test_big_fade_on` and `test_big_under`, four reds,
  with the tools of 8f60d94b).

### 2026-12-14, Calandria: verified, and to testing

Branches `calandria-big-vars`: the-advocate f33a1862 → 7b55dea9 (main
bc6599ec merged in), the-advocate-docs 2149078 (the book's `show-window`
decision: "the whole game" is the cartridge's maps and the common events).
Nothing in the ports. **To install when merging: `advocate`**.

What ran, with the tools of the merged branch (`install-local advocate`):

* `just crate-test events`: green, the new test included.
* The test game, `SOUNDFONT=FluidR3_GM.sf2 just test`: 1724 passed and one
  red, `test_the_guide_goes_to_every_map`, which counted map 101: it now
  counts the maps under `below`, as Aguará's branch does (the same
  change, so it merges clean with hers). That test alone, green after.
* `release` with map 101 is byte for byte main's without it
  (`advocate compare`, before the merge with main).
* `just test` at the root: 31 passed.
* Ports, `just boot` (which builds every game): 265 passed.
* ABL, `just tests`: 659 passed, 2 skipped; `abl.sfc` sha256 17c905eb….

Not covered: no ROM runs a window together with a big picture on a
cartridge that carries windows (`OP_WINDOW_COVER` executed): no
cartridge of the test game carries a window until Aguará's study lands,
and the ports' boot tests do not reach Desert Nightmare's notes. The
compiler's bytes for it are checked by
`a_big_picture_covers_the_windows_under_its_number`, unchanged.

Draft opened: [`window-ids-is-called-by-nobody`](window-ids-is-called-by-nobody.md).
For Aguará's study: with this, `release` carries none of the study's
windows and its big pictures run; the study's cartridge numbers its own.
Map 101's `.tiles` says it carries "the game's only `@window`", which
stops being true when the study lands.

### 2026-12-14, Hornero: Merged and verified

Merged with main, then `just install advocate` and the full chain on the merged tree: fmt, `just test`, the convert/wally/events crate tests, lint, `just test-game` on both cores, the ports' build and boot, and ABL's suite. All green (CHAIN-OK). Pushed.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
