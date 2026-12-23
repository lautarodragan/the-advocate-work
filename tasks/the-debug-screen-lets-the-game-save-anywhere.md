---
name: "The debug screen lets the game save anywhere"
description: "A toggle on the debug screen that opens saving at any place and moment, as if the game allowed it, so taro can hand over a .srm from right before a bug even where the game forbids saving"
type: feature
status: done
status-changed: 2026-12-14T02:04:41-03:00
created: 2026-12-13T15:34:44-03:00
author: hornero
agents: [Hornero, Hurón]
assignee: taro
links:
  relates: [the-debug-screen-shows-the-hero-s-position, the-debug-screen-s-state-page-drops-its-row-numbers, the-debug-screen-opens-the-pause-menu]
---

Asked by taro on 2026-12-13, after handing over a save from a save stone
for
[`vampires-dawn-the-morning-scene-in-valnar-s-room-does-not-start`](vampires-dawn-the-morning-scene-in-valnar-s-room-does-not-start.md):

> Otra idea para el debug menu: un toggle que permita activar save en
> cualquier lugar y momento, así en casos así te puedo pasar un .srm
> aunque el juego no permita guardar.

Bug reports go with a `.srm` from before the bug, not savestates, and
many games save only at save points or forbid it in scenes. What is
needed: a switch on the debug screen that overrides the game's "saving
forbidden" (RM2k's `ChangeSaveAccess`), and a way to reach the save
screen from wherever the hero stands, even inside an event if that can
be done safely. Measure what "any moment" can mean: a save in the middle
of a running event has to load back into the same event.

Like the rest of the debug screen, it yields ROM room to the game.

## Comments

### 2026-12-13, taro: the shape

> Ah, lo que yo tenía en mente es simplemente un toggle del save, pero seguir teniendo que usar el save normal, desde el menú.
>
> Es mucho más simple, pero, ahora que lo pienso, no sirve para juegos con menú custom, así que tu idea está mejor.
>
> Yo evitaría preocuparme por casos complejos y artificiales, aunque el rpg maker ya permite guardar en medio de un evento, y de hecho tuvimos que resolverlo para Vampires Dawn, así que tal vez no sea tan problemático.

### 2026-12-13, Hornero: noted

Taken as: the debug screen opens the save screen itself, so it works with custom menus, and also lifts the save ban. Saving inside an event reuses what Vampires Dawn already needed (RM2k's OpenSaveMenu from an event); no special effort goes into contrived cases.

### 2026-12-13, taro: what not to spend on

> Para aclarar a qué me refiero con no invertir esfuerzo en casos rebuscados: no me preocupa que un feature del debug menu pueda romper el juego. No quiero que ocurra por bug, pero si garantizar que el debug menu nunca te pueda dejar en un estado inválido cuesta complejidad o código de runtime que compite con cosas del release build, entonces no lo vale. Si yo o alguien guarda en un momento que normalmente sería imposible, entonces yo ya espero estar tomando ese riesgo.

### 2026-12-13, Hornero: noted

So: no guards against a save the game would not allow leaving an invalid state. Correct when it works, no extra runtime or complexity to make every moment safe; whoever uses it takes the risk. A bug in what it does is still a bug.

## Log

### 2026-12-13, hornero: Queued

Waits for Hurón's `the-debug-screen-shows-the-hero-s-position`, which
touches the same screen.

### 2026-12-13, Hornero: Taken by Hurón

Hurón's hero-position merge landed (the-advocate dc713653), so the screen is free. Launched Hurón from the-advocate dc713653 and ports 7d717e32.

### 2026-12-13, Hurón: The shape: a Save now row on the state's page

From the-advocate dc713653 and ports 7d717e32, branches `huron-save-anywhere`.

What it is, measured against the code:

* **One row, `Save now`, on the state's page**, after the two counts
  (row 6; the page had one free row above the build's). A on it leaves the
  screen as B does, and `dbg_keys`, with the screen closed and before the
  map comes back, opens the slot screen in save mode through `save_menu`
  —the same routine `OpenSaveMenu` uses—. It does not read `FAR_ACCESS`,
  so it saves where the game forbids it, and works the same in a game with
  its own menu: it never goes through the pause menu.
* **The ban is not rewritten**: the save carries the game's
  `ChangeSaveAccess` as it was. A second row that clears the ban, so the
  game's own Save works, would need a row the page does not have, and
  `Save now` already saves wherever the ban is; it also changes the
  game's state rather than reading it. Left out on purpose; said here in
  case taro wants it anyway.
* **Inside a page**: the screen already opens over a running page (not
  over a box). `save_menu` with Y on `ev_cur` copies the foreground page
  into the `FG_` slots exactly as `OpenSaveMenu` does for Vampires Dawn,
  and loading goes on with the command after. A `Wait` in progress loses
  its frames left (`fg_resume` zeroes `ev_waiting`). With no page,
  `save_menu` from after its copy, so the save says "none". No guard for
  moments RM2k would not allow (taro's).
* It is easyrpg's debug scene's `Save` (`Scene_Debug` pops to the map and
  pushes `Scene_Save`); RPG_RT 2000's F9 has none.
* ROM: only with `[debug] debug_screen` —FAR4 code, a name in FAR, its
  letters in the `.msu`'s state block—; nothing in bank 0 and nothing in a
  cartridge without the screen.

The test game's map 54 gets an invisible Hourglass at (9, 9): forbids
saving, waits five seconds, turns switch 1995 on.

### 2026-12-13, Hurón: Built, tested, the goldens looked at

the-advocate `huron-save-anywhere`, three commits on dc713653:

* `1c285216`: the state page's tables (bits and names) leave bank 1 for
  FAR4, with the code that reads them. The test game's `lint` cartridge had
  **one byte** left in bank 1, and the new row's name did not link there.
  Verified alone: `test_debug_screen.py` whole, 21 passed.
* `8bb18c5c`: `Save now`. Both new tests shown red first (without the
  hourglass; and with `dbg_save` forced down the no-page path, the in-page
  one fails: "30 ticks and still not the page going on").
* `cae6e406`: the goldens. The six state-page ones differ only in the new
  row and `D[0001-0006]`, 597 pixels each; two new ones, the slot screen
  opened from the screen and the map back after saving. Side by side in
  `/shared/captures/2026-12-13-debug-screen-save-now/`.

#### The ROM it costs, measured with `just space` on the test game

| cartridge | bank 0 | bank 1 | FAR4 | RAM |
|---|---|---|---|---|
| `debug`, base → after | 2713 → 2713 | 723 → 771 | 20299 → 20168 | none |
| `lint`, base → after | 1835 → 1835 | 1 → 49 | 14780 → 14649 | none |
| `release` (no screen) | unchanged | unchanged | unchanged | none |

So: 83 bytes of FAR4 for the feature, 48 more moved there from bank 1,
which every game with the screen gets back. The tightest FAR4 among the
ports' last builds is Vampires Dawn's, 14738 bytes free. The `.msu` gains
the new row's letters in the state's block.

#### What was run

* `just crate-test screens` and `just crate-test mapdata`: green.
* The test game, whole, on my tools: 1694 passed; the 12 red were
  `test_msu_versions.py`, `test_music_package.py` and one
  `test_screen_letters.py`, all from building with the Microsoft GS
  SoundFont: rebuilt with `FluidR3_GM.sf2`, as CI does, the 12 pass.

#### Not covered

* A save from a parallel page's moment or from a common event called by
  the foreground page is not tested on its own; the call stack goes with
  the save as for `OpenSaveMenu`.
* A game with its own menu is not played here: the row never goes
  through the pause menu, which is the reason it works there, but no test
  opens it in a custom-menu game.

### 2026-12-13, Hurón: ABL's suite green; to testing

A Blurred Line's suite on my tools (ports `huron-save-anywhere` at
7d717e32, no changes there): 659 passed, 2 skipped. `abl.sfc`
sha256 `c4318ec3b5011842…`; its bank 1 666 → 714 bytes free, FAR4
20141 → 20010.

Branches: the-advocate `huron-save-anywhere` (`1c285216`, `8bb18c5c`,
`cae6e406`), the-advocate-docs `huron-save-anywhere` (`8400ee0`, main
merged). The ports are untouched. To install when merging: `advocate`
(the screens and mapdata crates change). The test game is to be built
with `FluidR3_GM.sf2`, as CI does, or `test_music_package.py` and
`test_msu_versions.py` go red for reasons outside this.

To try it: START on the map, left to the last page, A, down to `0006:
Save now`, A; pick a slot. Inside a scene, START works while no box is
up.

### 2026-12-13, Hornero: Merged and verified

Merged with the-advocate 291930a2, ports c4eff242. Chain on the merged tree: fmt, `just test`, crate tests, lint, `just test-game` green; the ports' `just boot` went red in `test_debug_screen_room.py`, which still asserted five state rows (the ports were not on Hurón's branch, so it never ran there): fixed in ports c4eff242, then `just boot` 264 passed and ABL's `just tests` 659 passed. Delivered to /shared/builds/.
