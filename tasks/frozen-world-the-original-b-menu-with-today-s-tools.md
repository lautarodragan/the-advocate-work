---
name: "The Frozen World: the original B menu with today's tools"
description: "Since 2026-10-19 the B menu is a ShowChoice because the original's pictures did not fit on 22 maps; with today's tools, does the original menu fit, how many colours does it lose, and could its pictures go centred and unscaled instead of the port's redrawn ones"
type: research
status: done
status-changed: 2026-12-22T22:40:38-03:00
created: 2026-12-20T20:54:07-03:00
assignee: taro
author: hornero
agents: [Calandria, Mulita]
game: frozen-world
links:
  relates: [frozen-world-the-b-menu-is-blind-on-the-maps-without-room]
  found: [a-common-event-s-copy-takes-the-id-a-call-to-a-missing-event-names]
---

taro, in chat, 2026-12-20:

> En el caso de The Frozen World tenemos `console_pictures`. Si hoy usamos el menú original del juego y no el ShowChoice que implementamos como quick-fix, sigue fallando / perdiendo demasiados colores? Y noté que el comentario dice que van escaladas las imágenes — por qué? Estas podrían ir centradas, sin escalar.

What there is: common event 15 is a `ShowChoice` in the port's `data/` (its `data/README.md`,
"Common event 15"); `[graphics] console_pictures` names the port's own three redrawn pictures,
`MenuEquipPlates`, `MenuItemManage` and `MenuPartyStats`, shown at their size and not scaled,
and not shown at all since the menu became a choice. The comment says the original's pictures,
scaled to four fifths, lost their text's strokes.

## Comments

### 2026-12-20, calandria: a question for taro

The original menu with the port's 88x56 pictures, shown at their size (what `console_pictures` already asks for), looks exactly like them —4 colours of 4— and is drawn on 113 of the 133 maps with the B button; on 20 it opens blind, and map 88 hides two of its characters for it. The original's own pictures, unscaled, fit the screen but are blind on 31 maps and still lose the lit row in 15 colours. What to do:

1. **Keep the choice**: the ShowChoice stays on every map, as today; the redraws stay unused.
2. **Pictures, after the converter**: back to the original event with the redraws once the converter can fit them on the 20 —room for one picture of the number, uploaded when shown, instead of the three (option 5 of "More pictures at once"); the maps whose 8 sprite palettes are full (8 of the 20) would also need the menu's 4 colours lent into one of theirs—. A task to measure and build that first; the choice stays until then.
3. **Pictures now**: back to the original event with the redraws, blind on 20 maps.

Recommendation: **2**, measured first —whether upload-on-show plus a lent palette reaches all 20 is not known yet—; with 1 meanwhile, since 3 leaves the menu, which the game needs, blind where taro plays.

### 2026-12-20, hornero: taro: a centred window instead; it exists

taro, in chat, 2026-12-20, after the captures:

> Estoy viendo captures/2026-12-20-frozen-world-original-menu/ y ya veo que no va a ser posible. Me pregunto una cosa (imagino que tendría el mismo problema): mostrar el input de Choice que mostramos hoy, pero centrado en la pantalla, y con espacio a los costados en lugar de ocupar todo el ancho, sería posible? Es básicamente lo mismo. La diferencia por no ocupar todo el ancho es que no tenemos un hblank para hacer cosas... pero si podemos mostrar el ShowChoice centrado y con fondo transparente, no estamos muy lejos.

Hornero: it is already in the tools, the book's decision "ShowWindow: a window in a picture's
place": a `Comment` `@window <id> <x> <y> <w> <h> cursor <variable>` right before each
`ShowPicture` of the menu makes the console draw a window of the System instead, at any place on
the 8-pixel grid, with the cursor under the row the variable says (since 2026-12-14). It takes
the message window's own bank, not the sprites, so it fits on every map, and the game keeps its
own `KeyInputProc` loop: the original common event 15 with three comments added, which RPG_RT
skips. Centred, three lines: about 112x64 at (72, 80). What it cannot do: be on screen with a
message box, and a transparent background (`plain` drops the frame, not the background). Not
started: taro paused new work on 2026-12-20 until the weekly usage resets.

### 2026-12-21, hornero: taro: let us try the centred window

taro, 2026-12-21: "dale, probémoslo". To Mulita.

## Log

### 2026-12-20, calandria: Start: the original menu put back in a scratch branch

Ports worktree ~/scratch/calandria/fw/ports, branch calandria-fw-menu at 0219b7e7; the-advocate cb9c33a0 with the global tools. `just dump` into ~/scratch/calandria/fw/orig-data: the port's only edits are common event 15 and the three menu pictures. The original's pictures are 109x64, opaque (shown without transparency), 256 palette entries; common event 15 shows them centred at (160,120) of RM2k's screen. Three variants to build: A, the original event and pictures, scaled as today; B, the same with the original's pictures in `console_pictures` (unscaled); C, the original event with the port's redrawn pictures.

### 2026-12-20, calandria: What was measured

Three builds of Frozen World's `release` with the game's own common event 15 (ShowPicture + KeyInputProc), the-advocate `cb9c33a0` (global tools), ports `0219b7e7` in a scratch branch, nothing committed; and one of the port as it is, to compare `degradations.json`. Captured in snes9x with a throwaway script (`~/scratch/calandria/fw/scripts/capture.py`, on top of `test_frozen_world.with_the_menu_on`): B, then down twice, on maps 11, 12, 24, 38 and 76.

**Which pictures are which**: the 88x56 `MenuEquipPlates`, `MenuItemManage` and `MenuPartyStats` in the port's `data/Picture/` are **the port's redraws** (4 colours, `frozen-world-a-legible-menu-from-our-own-pictures`), committed over the game's: what `just dump` brings back from the zip are the original's, **109x64**, opaque, 256 palette entries, 106 distinct colours at 15 bits. Common event 15 shows them centred at (160, 120) without transparency, so RPG_RT draws the file 1:1.

| variant | pictures | on screen | blind maps (of 133 with the B event) | colours in the box |
|---|---|---|---|---|
| A | original 109x64, scaled (today's rule for screen pictures) | 88x59 at (84, 82) | 20 | 15 of 106 |
| B | original 109x64 in `console_pictures`, unscaled | 109x64 at (73, 80) | 31 | 15 of 106 |
| C | port's 88x56 redraws in `console_pictures`, unscaled | 88x56 at (84, 84) | 20 | 4 of 4 |

* **Where it fits**: A and C are blind on the same 20 maps —38, 65, 69, 72, 73, 76, 84, 122-125, 127, 130-133, 135, 138, 140, 155—, against October's 22 (map 12, the test's cave, now fits; October's list was not written down, so the other one is not known). B adds 11 more (12, 34, 37, 50, 51, 77, 79, 88, 98, 129, 139): 16 slivers a line instead of 12, more tiles. The converter's reason is only "no room for them besides its own"; the blind conversion of 8 of the 20 already uses the 8 sprite palettes (38, 65, 69, 73, 84, 132, 135, 155), the rest are tiles in their VRAM layout. Each map that fits takes the three pictures whole, 18 objects in 320 tiles and one palette, though only one is up at a time.
* **What a map loses for them, besides the 20**: only map 88, which hides events 8 and 9 (the Dark Wizard and Borto, which a route dresses) to make room —`dressed-not-drawn`—. Nothing else in `degradations.json` changes, but for the bug below.
* **Colours and look** (`contact-sheet-menu-3x.png` here and in the captures folder): A loses the strokes at four fifths and the lit row's text vanishes in its white-to-blue bar. B, unscaled, keeps the letters whole and fits the screen with room to spare (the drawn box is the whole 109x64: it is opaque), but 15 colours still flatten the bar's gradient into two blocks and the lit row stays unreadable. C is exact: 4 colours of 4, the console's font, the same place.
* **Why the original's are scaled**: they are pictures of RM2k's 320x240 screen, and `show_picture.rs` brings every one to the console's 256x224 —both corners through the same arithmetic— unless the project names it in `console_pictures`. The comment over `console_pictures` says that of the original's, not of the redraws, which are already shown unscaled.
* **Found and not fixed**: the copy of common event 15 takes the id after a map's highest, and on map 76 that is the 15 its event 14 calls (RM2k skips that call): [`a-common-event-s-copy-takes-the-id-a-call-to-a-missing-event-names`](a-common-event-s-copy-takes-the-id-a-call-to-a-missing-event-names.md).

Captures: `/shared/captures/2026-12-20-frozen-world-original-menu/`. Not done: RPG_RT under Wine (the picture is opaque and unzoomed, so the file is what it draws); playing each option of the original menu; the maps where a scene starts on arrival.

### 2026-12-21, mulita: Start: the original event back, a window in front of each picture

From the-advocate `9c556f25` (global tools) and the ports `34c612ca`, branch `mulita-fw-window` in the ports and the book.

* **The original keeps no row variable.** Variable 80 is the key pressed, set to 0 before each `KeyInputProc`; the row is *where in the event* it is: labels 10, 11 and 12, each with its picture and its key wait. So the event gets one `ControlVars` after each of the three labels, setting variable 212 to 1, 2 or 3. 212 has no name in the database and no command of the game names it as a variable (checked over all of `data/`; the only 212s are a switch).
* **Nine `ShowPicture`s, not three**: a key press shows the next row's picture and then jumps to its label, which shows it again. Each needs its `@window` comment, or the console would load that picture into the sprites. The nine comments are the same window, and `sw_show` does nothing when a window already up is asked for as it is, so the window stays up and only the cursor moves.
* **The edit is only additions**: 9 comments and 3 `ControlVars` over the game's own event.

### 2026-12-21, mulita: The window in place of the pictures: what was played

Common event 15 is the game's own again, with `@window 1 72 80 112 64 cursor 212` in front of each of its nine `ShowPicture`s and variable 212 set at its three labels. The game's three pictures are back in `data/Picture/`, and `console_pictures` is gone from the port's `advocate.toml`.

![RPG_RT, the choice, the window](images/frozen-world-the-original-b-menu-with-today-s-tools/window-beside-the-choice-and-rpg-rt.png)

* **RPG_RT under Wine**, a scratch copy starting on the beach with the menu on, the original event against the edited one: opening, down three times, up, right, cancel, opening again and down, ten captures, identical pixel by pixel. "Item Management" picked goes to the same screen in both, its message caught at another letter.
* **On the console** (snes9x; `release` built with the global tools at `9c556f25`), on maps 11, 12, 38, 65, 76, 88 and 122: it opens, each row lights, a move goes from one whole screen to the next with none in between, B closes it, "Party Stats" shows its message with the window gone, it opens again after it, "Equip Plates" leads to map 2 (2, 1) and "Item Management" to map 14 (2, 5) with variable 35 at 99. Opened while walking, on 65 and 76, it comes up whole. **155 was not tried**: its scene takes the hero to 88 on arrival, before a menu can be opened.
* **Losses** (`degradations.json` against the port's at `34c612ca`): none new. Five `call-skipped` go, all of map 76's event 14, and that is not a gain: it is [the draft on a copy taking a missing event's id](a-common-event-s-copy-takes-the-id-a-call-to-a-missing-event-names.md), which **does show here**: the call to the missing event 15 finds the copy of the menu. Not fixed here; Calandria's branch has it.
* **Room**: the same 49 free banks and 19 halves; the runtime's window code comes in, so the free gap goes from 35,744 to 30,750 bytes, bank 1 from 1,724 to 1,646, far RAM from 1,448 to 1,213.
* **What it cannot do**: be on screen with a message (the original's never is), a transparent background, the lit bar —the row is marked with the System's cursor, this game's arrow— and the picture's gradient.
* **Tests**: `test_frozen_world.py`, its two menu tests rewritten —map 38 instead of 12, a whole window on every tick of a move, picking, opening after a message— and three goldens in place of the choice's three. `just build` in `frozen-world/`, and `pytest -k frozen` in the ports' `tests/`, over that game's build alone: 18 passed. The two menu tests also pass on bsnes against the same goldens, run by hand. Not run: `just boot` whole, ABL's suite, the test game. `main` was merged after; it brought nothing of this game.

Captures: `/shared/captures/2026-12-21-frozen-world-menu-window/`. To install when merging: nothing.

### 2026-12-21, hornero: In main

Merged and pushed: the ports `771273e9` with the tools of the-advocate `33532998`. `just boot` 326
passed; `advocate compare` against the builds of `9c556f25`: only El Dorado, Frozen World and The
Way differ, and Ib for the common events' copies. Not delivered yet.

### 2026-12-22, hornero: Played by taro, and closed

taro, in chat, of this task:

> está perfecta
