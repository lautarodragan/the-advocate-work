---
name: "Zounds: the notebook is a window of our own"
description: "Zounds' notebook (common events 29, 30, 41), made of pictures that fit beside no map, becomes a full-screen window with its options, drawn with a System graphic made by hand from its own background"
type: feature
status: done
status-changed: 2026-12-15T02:45:05-03:00
created: 2026-12-14T12:07:09-03:00
author: hornero
agents: [Hornero, Aguará]
assignee: taro
links:
  relates: [zounds-pick-axe-and-notebook-fit-beside-no-map, a-window-system-for-rm, custom-menu-of-our-own-not-made-of-pictures, show-window-a-window-command-of-our-own]
  found: [zounds-has-no-far-ram-for-show-window, zounds-notas-darkens-the-message-frame, zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor]
  blocked-by: [zounds-has-no-far-ram-for-show-window, the-test-game-s-big-pictures-break-with-three-more-variables]
---

Asked by taro on 2026-12-14:

> Qué tan complicado sería implementar el sistema custom de ventanas en
> Zounds para el cuaderno de notas? Lo imagino simplemente como una ventana
> con opciones, pantalla completa, pero, idealmente, usando la imagen que
> se muestra en pantalla como fondo. Lo que haría es agarrar un pedazo de
> esa imagen y repetirlo. Seguramente así armé la original en primer
> lugar, o tal vez lo armé con Photoshop y algún patrón, pero deberíamos
> lograr lo mismo de una u otra — es bastante repetitivo el patrón de esa
> imagen.
>
> Los bordes de la imagen los podemos quitar.
>
> Básicamente serían dos pasos:
> - armar un gráfico de System, 100% a mano, a partir de esa imagen
> - usar el sistema de ventanas custom con ese gráfico de system, mostrando
>   las opciones
>
> Podés hacer ambas?

The notebook today: common event 29 with 30 and 41, `Zounds_Notas_Fondo`
as a big picture and five lines of notes as 190x20 pictures, 704 tiles;
it fits beside no map, so "Cuaderno de Notas" (item 35) shows nothing
([`zounds-pick-axe-and-notebook-fit-beside-no-map`](zounds-pick-axe-and-notebook-fit-beside-no-map.md)).
Since 2026-12-14 big pictures of up to 768 tiles keep small pictures over
them, so measure first whether it draws now as it is; the window is what
taro asks for either way.

Two steps:

1. **A System graphic for the notebook, by hand**: a patch of
   `Zounds_Notas_Fondo`'s repeating pattern, cut and tiled with a script
   (no image generation), its frame without the image's borders, in RM2k's
   System layout, in Zounds' `data/System/` with its why in `data/README.md`.
2. **The notebook as a window**: a full-screen window with the notes as its
   options, drawn with that System, built on what exists —ABL's console menu
   described as data
   ([`custom-menu-of-our-own-not-made-of-pictures`](custom-menu-of-our-own-not-made-of-pictures.md)),
   the RPG Maker 2000 PLUS `ShowWindow`
   ([`show-window-a-window-command-of-our-own`](show-window-a-window-command-of-our-own.md))—,
   the common events edited in `data/`. It is a piece of
   [`a-window-system-for-rm`](a-window-system-for-rm.md): what is new in the
   engine is for any game, not Zounds'.

## Log

### 2026-12-14, Hornero: Opened and taken by Aguará

Opened from taro's request; launched Aguará from the-advocate 03be4d07, ports 53a045ae.

### 2026-12-14, Aguará: what the events do, and whether it draws today

Worktrees from the-advocate 03be4d07 and the ports 53a045ae, branches
`aguara-notebook`.

**Whether it draws today**: taro, playing the build delivered from
those commits, through Hornero:

> la imagen de fondo ahora se dibuja bien, pero las notas no.

So `Zounds_Notas_Fondo` (picture 2) draws and the five 190x20 note
pictures do not. The window replaces all of them.

**What the events do**, read from `data/db/commonevents.json`:

* **29**, "Cuaderno de Notas", automatic on switch 78 (item 35 turns it
  on): selector position (var 39) to 0, main menu off, 78 off, 101 on;
  if there are notes (var 30 at least 1), common 31 splits the count
  into tens (var 31) and units (var 32). Pictures 1 (the title bar), 2
  (the background) and 3 ("Tienes NN Notas en el Cuaderno", or
  `Zounds_Notas_NoTiene`), faded in; 30 shows the count's two digits
  (pictures 20 and 21); 41 shows the notes.
* **41**: a note per switch, each at its own fixed row (24 px apart from
  y=70): Rocas (81), Plantas (77), Elevación (83), Hoyo (84), Grieta
  (85, or 88), and the selector, picture 15, on the first one there is.
* **40**, "Notes On Screen", automatic on switch 101, the loop: a key into
  var 4. Cancel (6): erase 15 and 31-39 (common 39), common 28, the
  pictures out, 78 and 101 off, the menu back. Down (1) / Up (4): var 39
  plus or minus 1, bounded by 1 and the count (var 30), and common 42
  moves the selector to row var 39. Decision (5): for var 39 = 1 to 5,
  one or two messages about that row's note, over `Zounds_Dialogue_4`
  (picture 10) with the message window transparent at the bottom.

The rows are by note and the selector is bound by the count: the game
assumes the notes are found in that order.

### 2026-12-14, Aguará: the System, the engine's lists and pattern, and the events waiting on far RAM

**The System**: `System/Zounds_Notas.png` in the ports, at aeb40964 on
`aguara-notebook`, with its why in Zounds' `data/README.md`. The layout
was checked against EasyRPG's `window.cpp` and `font.cpp`, not memory.

* The background repeats every 70 pixels. I took a 32x32 patch from
  inside the image's border, at the place where its seam showed least,
  and cut it to five colours.
* The frame is black and grey. The cursor and the arrows are black.
* Text colour 0 is black and colour 1 is brown ink. The rest is
  `Zounds_System`'s.

**The engine**: the-advocate e5f6f599 on `aguara-notebook`. Both
additions are generic, written in the book's `decisions/show-window.md`
and `internals/vram.md`, and are a first version I chose.

* **Lists.** `@window … [plain] [cursor <variable>]` puts the System's
  cursor under line n while the variable holds n. The game keeps its own
  KeyInputProc loop, as a menu of pictures already does.
* **The pattern.** A System that tiles a background that is not one
  colour fills the windows with its 32x32 pattern. That takes 16 tiles at
  the top of the windows' text tiles, so 224 tiles are left for text. The
  pattern is anchored to the screen's corner.
* **The cursor's latency.** Measured, it is fifteen frames from the
  variable to the screen, for four lines, on both cores.
* **The cursor's width.** It reaches only one cell past each end of the
  line's text, not the window's width, so it costs no tiles past the
  text.

**The test game**: the study, map 100, on its own cartridge `study`. It
has `System/Paper.png`, with sixteen cells that all differ, and
`tests/test_show_window_list.py`, with its goldens in their own commit,
9ebbcfe6.

**Before/after** in `/shared/captures/2026-12-14-zounds-notebook/`. It
shows `Zounds_Notas_Fondo` beside the notebook's lines drawn on the
console with `Zounds_Notas`. That render is the test game's study, built
once with Zounds' System and lines and then restored; Zounds itself does
not link, see below.

**Zounds' events**: common events 29, 40 and 41 as windows, on the ports
branch `aguara-notebook-events` (813499d9), with their why in
`data/README.md`. **They are not mergeable.** They are Zounds' first
`ShowWindow`, which needs about 2 KB of far RAM, and FARRAM overflows by
179 bytes. The question for taro is in
[`zounds-has-no-far-ram-for-show-window`](zounds-has-no-far-ram-for-show-window.md).

**Why the notes did not draw**: the converter says "common events 29,
30, 41 … their small pictures aren't shown: 592 tiles, and the objects
name 512". That is the known draft
[`zounds-pick-axe-and-notebook-fit-beside-no-map`](zounds-pick-axe-and-notebook-fit-beside-no-map.md),
not a new cause.

### 2026-12-14, Aguará: the test game's big pictures, red with three more variables

The study adds three variables, 2121 to 2123, to the game. Even though
`release` does not carry the study, they turn 29 of `release`'s
big-picture tests red. It reproduces with main's tools, so it is not this
branch's code, and it has not been fixed. It is in the draft
[`the-test-game-s-big-pictures-break-with-three-more-variables`](the-test-game-s-big-pictures-break-with-three-more-variables.md).

Also on `aguara-notebook`:

* `test_hub`'s guide test now expects only the maps under `below`.
* `cargo fmt`; `just lint` is green, Goombario included.
* main (944a23f3, Cardón's Open menu) is merged into all three branches.

### 2026-12-14, Aguará: verified on the merged tree; to testing

Merged main into every branch: the-advocate 8f60d94b, ports f91add46, and the book's main. On the merged tree, with its tools: the test game is 28 failed and 1,699 passed, the 28 being the big pictures of the draft; `test_show_window_list` is green on both cores. `just test`, `just lint` with Goombario, the crate tests, the ports' `just build` and `just boot` (at 944a23f3) and ABL's `just tests` are green. To testing: taro looks at the System in `/shared/captures/2026-12-14-zounds-notebook/`, and answers `zounds-has-no-far-ram-for-show-window` before Zounds' events, on `aguara-notebook-events`, can go in.

### 2026-12-14, Hornero: Queued behind two blockers

Not merged: its test-game case turns 28 big-picture tests red (a latent bug three more variables uncover, the-test-game-s-big-pictures-break-with-three-more-variables), and Zounds' common events as windows do not link for want of far RAM (zounds-has-no-far-ram-for-show-window, taro's question). Branches kept: aguara-notebook in the-advocate, ports and docs, aguara-notebook-events in ports. Queued until both are settled.

### 2026-12-14, Hornero: Taken again: Aguará

Both blockers are settled. Calandria's window-ids fix is on main, and taro chose 1 for far RAM. Resumed with Aguará on her kept branches.

### 2026-12-14, Aguará: Zounds links; its notebook on the console

With `SW_MAP` over the text layer's tilemap ([`zounds-has-no-far-ram-for-show-window`](zounds-has-no-far-ram-for-show-window.md)), Zounds links with its common events as windows: far RAM left in its `release`, 1,485 bytes (1,903 on main, which has no window).

**One bug found and fixed on the way**: a window's line measured `\V[n]` and `\N[n]` as nothing, since `line_pixels` went through `escape_tail`, which drops them. Zounds' count line, "Tienes \V[31]\V[32] Notas en el Cuaderno", came out cut two letters short. Now each one counts as a digit, as the doc comment already said: the-advocate 743b2992, with a test shown red first.

**The test**, `tests/test_zounds_notebook.py` in the ports (e81948af, goldens in 97906234): the debug room, two notes found (switches 81 and 77, variable 30 at 2), switch 78 on as the item does. The notebook with the cursor on the first note and, after a press down, on the second, against goldens in snes9x and held against bsnes; B closes it.

**Branches**: the ports' `aguara-notebook` now points where `aguara-notebook-events` does (97906234), one branch with all of it. The book's "Known issues" of Zounds no longer lists the notebook (50785e5). The capture in `/shared/captures/2026-12-14-zounds-notebook/` is Zounds itself now, not the study.

What is not checked: a note's description (the game's own message window, the notebook's windows off and back after), and the notebook with no notes.

### 2026-12-14, Aguará: verified on the merged tree; to testing

Main merged into every branch: the-advocate `aguara-notebook` at ad2cd3c4, the ports' `aguara-notebook` at 8aaadae6 (the same commit as `aguara-notebook-events`), the book's `aguara-notebook` at 10b19a7. My earlier merges of main were reworded to carry my trailer, same trees.

**What ran, on the merged tree, with its tools** (`just install-local .local-tools advocate`):

* `just test`: green.
* `just rust-test`, the whole workspace, with the Microsoft GS SoundFont: green.
* `just lint` (fmt, clippy, Goombario over every test-game cartridge): green after ad2cd3c4, which only changes a `clone` clippy refused. The study ROM built before and after it is byte for byte equal (`advocate compare`).
* `just test-game`, both cores: 1,729 passed, 55 skipped, 1 xfailed.
* The ports' `just build`: all nine games built, Zounds included. `just boot`: Zounds' message frames, four goldens, red and renewed in their own commit (8aaadae6; see [`zounds-notas-darkens-the-message-frame`](zounds-notas-darkens-the-message-frame.md)), then `--lf` green; `test_zounds_notebook` green.
* ABL's `just tests`: 659 passed, 2 skipped.

**What the suite does not cover**: the battle, the equipment, skills and custom menus' screens and the save screen opening over windows (they come back through `load_window`, as the items screen does, but no test opens them over a window); `sw_tick` clearing `tl_on` is not exercised by any test (no screen closes with text left to typeset in them); a note's description in Zounds' notebook and the notebook with no notes.

To install when merging: `advocate` (runtime and the event compiler).

### 2026-12-14, Hornero: Merged

Fast-forwarded main to Aguará's branches: the-advocate ad2cd3c4, ports 8aaadae6, docs 10b19a7. Main had not moved, so her full runs on that tree stand. Installed advocate and pushed. I looked at the four Zounds goldens she renewed: only the frame's inner line is darker. That is the draft zounds-notas-darkens-the-message-frame.
