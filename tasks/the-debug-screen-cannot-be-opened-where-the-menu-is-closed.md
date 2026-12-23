---
name: "The debug screen cannot be opened where the menu is closed"
description: "The debug screen is the pause menu's last row, so a game that disables the menu, or replaces it with its own, leaves no way to open it"
type: feature
status: done
status-changed: 2026-12-15T02:15:01-03:00
created: 2026-12-11T09:45:03-03:00
author: hornero
assignee: taro
agents: [Carpintero]
links:
  relates: [the-way-its-main-menu-is-not-drawn-on-52-maps]
  found: [the-storm-s-banner-is-wrong-on-one-frame-in-bsnes-now-and-then]
---

Raised by taro on 2026-12-11, playing The Way:

> No puedo abrir el menú. Creo que el juego tiene su propio menu que impide usar el "normal", y no lo renderizamos así que no tengo ningún menú.
>
> Eso también nos deja una duda interesante para ver cómo podemos abrir el debug menu en juegos que no permiten acceder al menú normal... tal vez con START?

**What happens**: RPG_RT opens its debug screen with F9. The console has
no F9, so in a cartridge with `[debug] debug_screen` it is the last row
of the pause menu (`runtime/debug_screen.s` in the-advocate,
`menu_rows_build` in `custom_menu.s`). A game that runs
`ChangeMainMenuAccess` off, or opens its own menu instead (The Way, from
map 29 on), leaves no way in. Each button already does something: START
is the menu (RPG_RT's cancel/menu key), and in a debug cartridge SELECT
toggles phasing through walls (the book's
`divergences/phasing-is-a-toggle-on-select.md`).

## Comments

### 2026-12-11, Hornero: a question for taro

How should the debug screen open, in the cartridges that have it?

1. **SELECT + START together**: they open the debug screen directly,
   wherever you are on a map, menu or no menu. SELECT alone keeps
   phasing, and START alone keeps the menu. Nothing changes in a
   cartridge without the debug screen.
2. **Holding SELECT** (about a second): it opens the debug screen; a tap
   still toggles phasing. One button, but a wait.
3. **The pause menu's row, plus opening the pause menu even where the
   game closed it**, only in debug cartridges. That breaks games like
   The Way that read the key for their own menu.

I recommend **1**: it is one press, it cannot be hit by accident while
playing, and it is the same in every game.

### 2026-12-11, taro: a comment

> Let’s use START exclusively in debug builds to open de debug menu. The normal menu can still be accessed by pressing B. This solves it for both games with and without custom menues.

### 2026-12-11, hornero: START opens the debug screen

Done that way: in a cartridge with `[debug] debug_screen`, START opens the
debug screen directly, and the pause menu stays on B. A cartridge without
it keeps START as it is. It goes to `todo`.

## Log

### 2026-12-11, hornero: Opened by Hornero from taro's question

The question is in the comments.

### 2026-12-11, hornero: taro chose; status set by Hornero

taro's answer is in the comments; status follows it.

### 2026-12-11, hornero: Taken for Carpintero

taro asked for it to start as soon as possible. Started from the-advocate d2e6c40e, ports 5ba72754, book f14c488. Its test-game map, if it needs one, is Map0082.

### 2026-12-11, Carpintero: START opens it from the map

Worktrees in `~/scratch/carpintero/debugstart/`, branches
`carpintero-debug-start` in the-advocate, the ports and the book.

#### What was read

* The pause menu is already on B (`request_menu` in `runtime/menu.s`):
  START did nothing on the map. RM2k's `KeyInputProc` reaches B, A and
  the arrows only (`key_value`), so **no game reads START** and none
  loses it.
* easyrpg's F9 is `Scene_Map::UpdateSceneCalling`: any frame of the map,
  over a page or a move route, whatever the menu's permission.

#### What was done

`dbg_keys`, in `runtime/debug_screen.s`: START's edge notes a request
(bit 7 of `dbg_off`, which the boot already zeroes), served on the first
frame the hero is between two steps. A move route or a page running do
not hold it back —Sunset over Imdahl's hero walks a route that never
ends—; a box up or being composed, a big picture, or no matching `.msu`
drop it. Closing is the pause menu's, with `big_back_far`. It is
`phasing_keys`' tail where phasing is on, so bank 0 pays nothing in the
ports; the test game's `debug` cartridge calls it alone.

The test game's `test_start_opens_it_where_the_menu_is_closed`, on both
cores: B opens the pause menu at the outfitter's; at the camp, map 33
—added to the `debug` cartridge—, the night watch closes the menu, B
does nothing, START opens the screen (the existing
`debug-screen-opened` golden) and B brings the camp back as it was. Red
on d2e6c40e's runtime ("START did not open the debug screen"), green
after. The other twelve ROMs of the test game, `release` with them, are
byte for byte d2e6c40e's.

### 2026-12-11, Carpintero: The pause menu's row goes

**Decided: the Debug row leaves the pause menu.** taro asked for START
"exclusively"; a row that only works where the game lets the menu open
is a second way in that the first already covers; and the row cost the
menu two seeks of the `.msu` each time it was drawn (`dbg_available`).
Without it, a debugging cartridge's pause menu is a clean delivery's:
the screens stage no longer draws the "Debug" label, and the emission no
longer gives it a row (`rm2k-snes-screens`, `rm2k-snes-mapdata`, so
`advocate` has to be reinstalled when merging).

START's screen also hides the map's objects before opening, as the pause
menu does: otherwise the PPU went on evaluating the map's OAM behind it,
and on a crowded map the counts on the state's page climbed while it
was up.

The test game's debug tests open it with START now; the two goldens that
showed the menu's row are gone, and every other golden is unchanged.
`just crate-test screens` and `mapdata` green; the test game's
`test_debug_screen.py`, 17 green; its eleven ROMs without
`--debug-screen`, `release` among them, byte for byte d2e6c40e's.

Ports: `tests/test_debug_screen_room.py` presses START instead of asking
for the menu in RAM and ending the hero's route; ABL's
`test_debug_screen_ranges.py` and `test_zounds_common_pictures.py` press
START. The book: the divergence `the-debug-screen-opens-on-start`, and
the pause menu's, the `.msu`'s, VRAM's and mode 3's pages.

### 2026-12-11, Carpintero: Verified, and handed to taro

#### Branches

`carpintero-debug-start` in the-advocate (from d2e6c40e, which is still
main), the ports (main 94095998 merged) and the book (main 737ac62
merged). **`advocate` has to be reinstalled when merging**: the screens
stage and the emission changed.

#### What was run, with the branch's tools

* `cargo fmt --all --check`; `just test`, 31 passed; `just crate-test
  screens` and `mapdata`, green; `SOUNDFONT=…/FluidR3_GM.sf2 just lint`,
  Goombario green on every cartridge.
* `just test-game`, both cores: 1665 passed, 53 skipped, 1 xfailed, 1
  red: `test_storm.py::…[bsnes-258]`, red again alone. Not this change:
  the storm cartridge is byte for byte d2e6c40e's, and Tijereta saw the
  same red in `the-way-the-hero-is-not-drawn-on-e1map1` (this machine's
  bsnes core).
* After it, `test_start_halfway_through_a_step_waits_for_the_cell`: red
  on d2e6c40e's main loop, green after; `test_debug_screen.py` whole, 19
  green.
* The ports' `just build` and `just boot`: 262 passed. ABL's `just
  tests`: 665 passed, 2 skipped (not the debug screen's: its ranges walk
  passes alone).

#### Which ROMs changed

The test game: only `debug` and `lint`, the two with `--debug-screen`;
`release` and the other ten are byte for byte d2e6c40e's. **Every
port's `release` changes**, ABL's included: all ten have `[debug]
debug_screen = true`, so they are debug builds —START, and the pause
menu without its row—.

#### What no test covers

* START **over a page running**: allowed on purpose, and the map comes
  back as from a custom menu a page opened, but no case opens it with a
  foreground page halfway (the ports' room test opens it on each game's
  first map, Sunset over Imdahl's endless move route included).
* START **dropped by a box up or being composed, or by a big picture**:
  the guards are the pause menu's, but no case presses START there.
* A one-frame B right after the screen opens can be missed while it
  composes its first page; the tests let it settle, as they always did.

### 2026-12-11, Carpintero: The golden, for taro to look at

The new golden and the camp before START, beside the screen they open, in
`/shared/captures/2026-12-11-debug-screen-on-start/`.

### 2026-12-11, Hornero: merged to main

Carpintero's branches merged into the-advocate, the ports and the book. Verified on the merged tree, with its `advocate` installed: `cargo fmt --check`, `just test`, `just crate-test` of screens and mapdata, `just lint`, the test game on both cores (1667 passed, 1 failed: `test_storm.py[bsnes-258]`, flaky and older than this merge —its cartridge is byte for byte the same at `d2e6c40e`—, now [`the-storm-s-banner-is-wrong-on-one-frame-in-bsnes-now-and-then`](the-storm-s-banner-is-wrong-on-one-frame-in-bsnes-now-and-then.md)), the ports' `just build` and `just boot` (262 passed), ABL's `just tests` (665 passed). Delivered: every game from the ports' root, and ABL.
