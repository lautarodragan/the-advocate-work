---
name: "The test game lacks the content some of the runtime's branches need"
description: "`just lint` runs Goombario over the test game's cartridges only, and the runtime assembles about 2,000 lines on what a game has —a parallel common event, a box without its window over the layer above, still events drawn into the background, a game-over picture, a ChangeSystem, a custom menu…— that ABL's cartridges assemble and the test game's do not; with ABL's `test_linter.py` gone, nothing lints them"
type: test
game: test-game
status: done
status-changed: 2026-12-06T00:17:28-03:00
created: 2026-11-25T14:04:49-03:00
assignee: taro
author: chaja
agents: [Chajá]
links:
  found-in: [tests-without-the-stages-subcommands]
  relates: [abl-s-test-cartridges-become-test-game-cases]
  part-of: [abl-s-test-cartridges-become-test-game-cases]
  found: [four-runtime-branches-only-other-ports-assemble-are-linted-by-nobody]
---

Found by Chajá on 2026-11-25, on the-advocate `e267b6b3` and the ports
`7403613`, while making Goombario a lint over the test game
([`tests-without-the-stages-subcommands`](tests-without-the-stages-subcommands.md),
its log of that day).

**What was seen**: the test game's `lint` cartridge carries every build
flag the runtime assembles code on, and with `release` and `test-vblank`
`just lint` sees both sides of each flag. But most of the runtime's `.if`s
are not on a flag: the converter defines their symbol from what the
cartridge's game has. Read from the `.dbg` of each cartridge —each symbol's
value, or whether it is defined—, these are the branches A Blurred Line's
eleven cartridges assemble and none of the test game's does; the lines are
the instructions and labels inside each, counted by a throwaway script:

| Symbol, side | Where, lines | What the game would need |
|---|---|---|
| `layer_text_on` | `message_layer.s` (1127) and 20 more short ones | a `MessageOptions` without the window's background, on a map with a layer above |
| `posed_stills` | `posed.s` (472) and 6 more | a still event drawn with a ChipSet tile whose pages change its pose, on a map of `[graphics] baked_events` —the anvil's crate stopped being one on 2026-11-22, when an event a battle animation falls on became an object— |
| `WINDOW_SYSTEMS > 1` | `window_system.s` (~80), `vblank.s`, `messages.s`, `message_arrow.s`, `interpreter_message.s`, `load_graphics.s`, `boot.s` (~25) | a `ChangeSystemGraphics` to a second System |
| `GAME_OVER_TILES > 0` | `game_over.s` (80) | a game-over picture in the database |
| `COMPAR_N > 0` | `common_events.s` (38) | a parallel common event |
| `PICTURE_SETS > 0` | `picture_common.s` (29) | pictures the converter groups into a common set |
| `CM_MENUS > 0`, `CM_INKS_N > 0` | `custom_menu.s` (24) | a `[menus]` custom menu, the engine's own |
| `TEXT_INK_ENTRY = 0` | `message_layer.s` (85), `message_pace.s` (3) | a cartridge whose boxes type no colour: the test game's do, so this side needs a cartridge whose maps and common events type none |
| `WINDOW_BACKDROP_LINES = 1` | `messages.s` (8) | a window over one colour, `[windows.background]`; the test game's System is a gradient, so the other side needs another cartridge's System |
| `SLOT_MENU_TILES <> SLOT_TILES` | `menu.s`, `text_layer.s` (11) | a menu bank so full the slot screen's text goes last: only ABL's `release`, by space |

Three are one side of a pair that cannot be in one ROM —`TEXT_INK_ENTRY`,
`WINDOW_BACKDROP_LINES`, and `WINDOW_SYSTEMS` (`message_arrow.s:199`
assembles code on both sides)—, so the test game would need a cartridge
for each other side, with other maps; the rest only need the content
somewhere in the game.

And four that **no cartridge linted before either**, ABL's or the test
game's, because only other ports have them: `paint_table` (`painted.s`,
1021 lines; Desert Nightmare and Sunset over Imdahl), `sand_table`
(`sandstorm.s`, 699; Zounds), `SHOW_WINDOW_SLOTS` (`show_window.s`, 1825;
Desert Nightmare) and `WIDE_VARIABLES > 0` (`number_input.s`, 75; Desert
Nightmare).

**How to see it**: build the test game (`SOUNDFONT=… just -f
test-game/justfile cartridges`) and ABL's cartridges, and compare the
values of those symbols in each `.sfc.dbg` (`name="layer_text_on"`…).

**What is not in doubt**: each needs content written in the test game,
and much of it is what
[`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md)
moves anyway —`ChangeSystemGraphics`, the faces—. What is to decide is
whether ABL's `tests/tooling/test_linter.py` stays until it is done:
it was removed in the same change, as taro asked, and with it the lint
of these lines.

## Comments

### 2026-11-30, hornero: a question for taro: the slot screen's branch and ABL's linter

Every row of the table is now content of the test game, linted by the root's `just lint` —the last, `WINDOW_BACKDROP_LINES = 1`, on Hurón's `plain-window` cartridge, 2026-11-30— except one: **`SLOT_MENU_TILES <> SLOT_TILES`** (`menu.s`, `text_layer.s`, 11 lines), the slot screen's text going last because the menu bank is full. Only A Blurred Line's `release` assembles it, by space: its widest leaders' names. Calandria left its golden test in ABL as ABL's own (`Order::Apart`).

Taking ABL's `test_linter.py` out (Chajá's `chaja-lint`, held since 2026-11-29) leaves those 11 lines linted by nobody. The options:

* (a) **A knob for the `lint` cartridge** that forces the slot screen's text to go last, as `lint` already carries every flag the runtime assembles code on. A few lines in the converter, and a flag only the test game's `lint` carries.
* (b) **Keep ABL's `test_linter.py`** for that one branch: Goombario keeps running in ABL's suite over `release`, about what it costs today.
* (c) **Take it out and accept** 11 lines no linter walks.

I recommend **(a)**: it is the same as every other branch of the table, a flag on the one cartridge that exists to assemble everything, and ABL's suite stops linting.

### 2026-12-01, Hornero: (a), to Chajá

taro answered in the chat, 2026-12-01:

> Oki. Vamos con (a), tu recomendación.

A knob for the `lint` cartridge that forces the slot screen's text to go
last, then `chaja-lint` (ABL's `test_linter.py` out) merged on top. To
Chajá, who holds that branch.

## Log

### 2026-11-25, Hornero: promoted to `todo`; ABL's linter test waits for it

Promoted by Hornero: measured from every cartridge's `.dbg`, and it is
the content [`abl-s-test-cartridges-become-test-game-cases`](abl-s-test-cartridges-become-test-game-cases.md)
asks the test game to have anyway. Until it is done, ABL's
`tests/tooling/test_linter.py` stays: Chajá's commit removing it (ports
`417e102`, branch `chaja-lint`) is held, so those ~2,000 lines keep being
linted. It is removed in the same change that makes the test game
assemble them.

### 2026-11-29, Hornero: split among the move's groups

Each branch goes with the move's group it belongs to: `COMPAR_N` and
`posed_stills` to Carpintero; `layer_text_on`, `WINDOW_SYSTEMS`,
`TEXT_INK_ENTRY` and `WINDOW_BACKDROP_LINES` to Hurón; `PICTURE_SETS` to
Mulita; `CM_MENUS` and `GAME_OVER_TILES` to Calandria.
`SLOT_MENU_TILES` stays ABL's `release`'s, by space. The four only other
ports have (`paint_table`, `sand_table`, `SHOW_WINDOW_SLOTS`,
`WIDE_VARIABLES`) are not part of the move. Hornero closes this when the
groups are in, with `chaja-lint`.

### 2026-11-29, Aguará: `layer_text_on` and `TEXT_INK_ENTRY = 0`, in `test-vblank`

Two rows are content now, on the test game's `test-vblank` cartridge,
which the root's `just lint` goes over: the grove, map 43, shows boxes
without their window over the layer above, and common event 2 no longer
types `\c[2]`, which had kept every cartridge from carrying it —see
[`the-test-game-s-vblank-probe-as-heavy-as-abl-s-memory`](the-test-game-s-vblank-probe-as-heavy-as-abl-s-memory.md)—.
`release` still types colours (the tester's `colours`), so it keeps the
other side of `TEXT_INK_ENTRY`. `just lint` green on the-advocate's
`aguara-vblank-twin`.
Hurón, who has these two in the move, finds them already assembled there;
the message window's own cases may want them in a cartridge of its own.

### 2026-11-29, Calandria: `CM_MENUS` and `GAME_OVER_TILES`

Both in the test game's `release`, on branch `calandria-move` of
the-advocate: `GameOver/GameOver.png`, which the database names, reached by
the tester's `game-over` (`tests/test_game_over.py`); and the camp's
journal, `menus/journal.toml` in `[menus]`, with a portrait, a table, an
ink past the text screens' four (`CM_INKS_N > 0`) and the item that opens
it (`tests/test_custom_menu.py`). The build's `converter.log` says
"custom menus: "journal" (4 pages) … 1 ink(s) past the text screens'
four". Not run here: `just lint`, which is Hornero's with `chaja-lint`.

### 2026-12-01, Chajá: `--slot-text-last`, for the `lint` cartridge

Started from the-advocate `74ed7cb0`, the ports `2eb099ad`; branches
`chaja-slot-lint` in both.

#### The knob

The decision was `slots_with_room` in `rm2k-snes/screens/src/convert.rs`:
the bank in the order it is drawn (`Order::Drawn`); if the composed names
do not fit, the slot screen's text last (`MenuFirst`); if not even then,
each screen's text apart (`Apart`, what ABL's `release` gets). Either of
the last two leaves `SLOT_MENU_TILES` short of `SLOT_TILES`. The knob is a
converter flag like `lint`'s others, `--slot-text-last`, carried to the
stage in the screens' request (`slot_text_last`, left out of the JSON when
false, as `debug` is, so no other cartridge's request changes): it skips
`Drawn` and starts at `MenuFirst`, and from there the same fall to `Apart`
if it does not fit. If the knob leaves no tile of the slot screen's past
the menu's, the stage stops and says so, so the cartridge never carries it
without the branch. Only the test game's `lint` cartridge passes it.

#### ABL's linter

`chaja-lint` (`417e1020`) did not merge cleanly onto today's main
—`test_linter.py` had changed since, for `test-special` going—, so it was
redone on the ports' `chaja-slot-lint` as one commit, its message updated.

#### What the `lint` cartridge assembles now

Its `converter.log`: "menu bank: 284 tiles of 448, the slot screen's text
last" (main's: 285, in drawn order). In its `.sfc.dbg`, `SLOT_MENU_TILES`
211 against `SLOT_TILES` 284 (main's: 285 and 285), `tl_strip_menu` is a
symbol, and the source lines inside the three `.if`s that put bytes are
11: `menu.s` 376 and 647, `text_layer.s` 2831-2838 and 2840-2841 (main's:
0), counted by a throwaway script over the `line` records. Goombario's walk
on `lint`: 55,706 instructions on main, 55,720 now.

#### Byte for byte

Built with main's tools (a detached worktree at `74ed7cb0`, its own
`install-local advocate`) and with the branch's, each against its own
ports checkout: every `.sfc` and `.msu` the same except the test game's
`lint` —its `.msu` too is the same—: the test game's ten cartridges, ABL's
`release` (the only one `just cartridges` builds there now), and the seven
other games' `release`.

#### The red

A `pha`/`pla`/`beq` put in `tl_strip_menu` in the branch's worktree,
uncommitted, and `just lint-runtime`: red on `lint` alone, "runtime/
text_layer.s:2834: pull-branch: in `tl_strip_menu`, `beq :+` …"; every
other cartridge green. Reverted, `just lint` green.

#### What was run, and what to install

On the branches, the ports with today's main merged (`e7b5aa16`), the
tools of the-advocate's `chaja-slot-lint` installed locally (`advocate`):
`just test` (31 passed), `just crate-test screens` (43) and `convert`
(93), `just lint` green, the whole test game (1524 passed, 50 skipped,
1 xfailed), ABL's `just tests` (666 passed, 2 skipped) and `just space` in
ABL. The book's "Goombario" in `tools.md` says what it lints now, and
`AGENTS.md` where the linter runs. When merging: `just install advocate`.

The four branches only other ports assemble stay unlinted: a draft,
[`four-runtime-branches-only-other-ports-assemble-are-linted-by-nobody`](four-runtime-branches-only-other-ports-assemble-are-linted-by-nobody.md).
With it, every row of this task's table is linted by the root's
`just lint`.

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Calandria, against the-advocate 206750ce and the ports 31bc8e74: what the log says holds on main, and its tests ran.
