---
name: "The debug screen's state page drops its row numbers"
description: "The state page lists its rows as 0001: Tint … 0006: Save now and its range as D[0001-0006], numbers that are no id of anything; it shows the names alone, and the range becomes a word"
type: feature
status: done
status-changed: 2026-12-14T02:04:41-03:00
created: 2026-12-13T23:27:41-03:00
assignee: taro
author: hornero
agents: [Hornero, Hurón]
links:
  relates: [the-debug-screen-lets-the-game-save-anywhere]
---

taro asked on 2026-12-13, after `Save now` added the sixth row:

> Tiene sentido mantener los números de fila en esa pantalla?

On the switch and variable pages the `0001:` is the switch's or the
variable's id, as in RPG_RT's debug screen. The state page reuses that
list, so its rows carry numbers that name nothing but their position, and
its entry on the left reads `D[0001-0006]`. Hornero proposed, and taro
agreed ("dale"):

* the state page's rows show their names alone (`Tint`, `Timer`, …,
  `Save now`), the values where they are;
* its entry on the left reads a word, such as `State`, instead of
  `D[0001-0006]`;
* the switch and variable pages keep their numbers.

Like the rest of the debug screen it yields room to the game: the
exception in the list's drawing goes where the state page's code lives,
not in bank 0 or bank 1 if it can be avoided.

## Log

### 2026-12-13, Hornero: Opened and taken by Hurón

Opened from taro's question and answer in chat; launched Hurón from the-advocate 291930a2 and ports c4eff242.

### 2026-12-13, Hurón: The state page's names at the number's column, and State on the left

From the-advocate 291930a2 and ports c4eff242, on branches `huron-state-names`.

The state page's letters are precomputed by the converter, so the change is on both sides:
`rm2k-snes/screens/src/debug_screen.rs` composes the state block with the names at
`number_col` and the label `State` (`STATE_LABEL`, emitted as `DBG_STATE_LABEL`), and
`runtime/debug_screen.s`'s `compose` writes them so. The names go at the number's column, not
at the name's, so they line up with `Map`, `Hero at (` and `Build` under them; the values and
`[ON]`/`[OFF]` stay where they were. All of it is in `FAR4`, with the rest of the screen:
nothing in bank 0 or bank 1.

### 2026-12-14, Hurón: Built, tested, to testing

Branches `huron-state-names`: the-advocate cbd0c62b (the change) and afe9de5d (the goldens),
the-advocate-docs 218536e (`internals/the-pause-menu.md`: a paragraph on why the rows carry no
number, and the two `D[0001-0005]`/`D[0001-0006]` sentences rewritten). The ports need no change.

#### ROM cost

ABL's `just space`, 291930a2 against the branch: bank 0 2,519 B and bank 1 714 B left on both;
bank $FF 20,010 B to 19,994 B, 16 B. Everything is in `FAR4`.

#### Goldens

The test game's six state-page goldens (`debug-screen-state*`), 3832 pixels each, the same on
snes9x and bsnes, only the left entry and the six rows: before, after, diff and contact sheet in
`/shared/captures/2026-12-13-debug-screen-state-names/`.

`test_the_state_s_page_reads_its_letters_with_four_seeks` now counts 4 + 5 seeks, from 4 + 3: the
block lost the digits of `0001:`…`0006:`, and two of the hero cell's digits had matched them by
chance. Two seeks more on entering the page, about six frames in Mednafen.

#### Run

With the branch's `advocate` (`.local-tools`): `just crate-test screens` and `mapdata`, `just
test`, `just lint-rust`, `just test-game` whole with FluidR3_GM (1706 passed, 53 skipped, 1
xfailed), the ports' `just boot` (264 passed, every game built) and ABL's `just tests` (659
passed, 2 skipped). The `Save now` row's action and the counts' A are not reached differently by
this change: only the drawing moved. To install when merging: `advocate`.

### 2026-12-14, Hornero: Merged and verified

Merged as the-advocate 52e16ee9; main had not moved, so the merged tree is the branch's tree byte for byte (checked), and Hurón's run on it stands: `just test`, lint-rust, crate tests, `just test-game` 1706 passed, ports `just boot` 264, ABL 659. Goldens looked at in /shared/captures/2026-12-13-debug-screen-state-names/. Delivered.
