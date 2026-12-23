---
name: "Cheaper windows"
description: "Build what 'The windows, made cheaper' measured: a background of the project's own by setting, its gradient through HDMA, the cursor in sprites, windows drawn by the runtime and the faces out of BG1, in seven small steps"
type: feature
status: todo
status-changed: 2026-10-12T01:42:04-03:00
created: 2026-10-12T01:42:04-03:00
author: taro
links:
  has-part: [draw-the-faces, windows-background-setting-and-flat-text-area]
  relates: [show-window-a-window-command-of-our-own, the-system-cursor-in-the-main-menu-and-the-slots]
---

taro, on 2026-10-12: the implementation of the research, which had no task
of its own. The research is [`research/2026-10-11-the-windows-made-cheaper.md`](https://lautarodragan.github.io/the-advocate-docs/research/2026-10-11-the-windows-made-cheaper.html) in the
book ("The windows, made cheaper", Tijereta, from
`most-efficient-windows.md`); what each step saves, and for which game,
is there.

## The steps

Its order, each one verifiable with A Blurred Line's suite and `just
arrancan` in the ports:

1. **The setting, and a flat colour in the converter only**: `[windows]
   background` in `rm2k-snes-project`, a colour or a list of stops of a
   vertical gradient; `rm2k-snes-screens` draws the windows over one CGRAM
   entry. No runtime change. ABL without the setting, and the games
   already flat, byte for byte the same; ABL with `"#000000"`, its window
   goldens moving only by the near-black strokes, in their own commit.
2. **The message window's text area from one cell**: `prime_line` fills
   the line instead of copying `window_backdrop` when the background is
   flat. No golden moves.
3. **The gradient on the message window**: one entry of palette 0 and an
   HDMA channel, its table built for the window's position. A test
   cartridge of ABL with a gradient and its golden; The Frozen World and
   The Book of Three through `arrancan`, with captures for taro.
4. **The gradient on the screens**: items and equipment, then actor choice
   and shop, then battle; one screen per step, each with its capture.
5. **The cursor in sprites**, on the screens with their sprites off; then
   the pause menu; Dooms 2's actor choice is the check. The message
   window's cursor last, with the mask's window 2.
6. **Windows drawn by the runtime** from the frame's nine cells and the
   background's one, first on a screen that doesn't exist yet: the hero
   name screen, `hero-name-screen.md`.
7. **Faces**: in the message window, in the text area's cells with their
   palette by HDMA (Desert Nightmare, Dooms 2, Vampires Dawn); in the
   menu, in sprite palettes when a game runs out of BG2 palettes.

Steps 1 and 2 are worth doing even if nothing else is. Each step can be
its own task when it is taken; the value of the setting for each game is
in the research's "The setting for each game".

## Not measured, to keep in mind

Real hardware (CGRAM writes in the hblank are where emulators are least
trusted), how long `irq_music` takes, the battle windows' gradient groups,
and what a smooth gradient looks like next to RM2k's bands: see the
research's "What was not measured".

## Log

### 2026-10-16, Cardón: checked

At the-advocate `759aa0ba`, by Cardón. What is done of the steps, each
by its own task:

* **Steps 1 and 2**: done by
  [`windows-background-setting-and-flat-text-area`](windows-background-setting-and-flat-text-area.md)
  —`[windows.background]`, a colour or a gradient drawn as its average
  until step 3 (`a7de613c`)—.
* **Step 7, the message window's half**: done by
  [`draw-the-faces`](draw-the-faces.md) (in testing; merged in
  `af7c399d`): the face in the text area's cells, its palette by HDMA
  channel 5. The menu's half is not.
* **Step 5 is not**: the System's cursor on the pause menu and the save
  slots ([`the-system-cursor-in-the-main-menu-and-the-slots`](the-system-cursor-in-the-main-menu-and-the-slots.md),
  `193fd075`) is drawn on BG1, like the other screens', not in sprites.
* Steps 3, 4 and 6 (the gradient through HDMA, on the message window and
  the screens; the windows drawn by the runtime) have no commit.

`just arrancan`, in the steps above, is `just boot` since the ports'
translation.

### 2026-10-20, Chajá: checked

The check above still holds at the-advocate `8f290c39`: steps 3, 4 and 6
have no commit, and the cursor is still drawn on BG1. Two things moved:
[`draw-the-faces`](draw-the-faces.md) is done, not in testing; and the inn's
gold window (`d76bb565`, 2026-10-19, `runtime/gold_window.s`) is a window
the runtime draws as objects and composes its number into at run time, the
nearest precedent for step 6 —see what
[`show-window-a-window-command-of-our-own`](show-window-a-window-command-of-our-own.md)
measured of it—.

### 2026-11-21, Hornero: checked

At the-advocate `b18e4d4f`, Chajá's check above still holds: no window
background is a gradient through HDMA (steps 3 and 4), the System's
cursor is still drawn on BG1 (`runtime/system_cursors.s`, step 5), and
the menu's faces are where they were (step 7's other half). What moved is
step 6's neighbour: ShowWindow
([`show-window-a-window-command-of-our-own`](show-window-a-window-command-of-our-own.md),
Mulita, `runtime/show_window.s`) is a window the runtime draws from the
System's frame at run time, for Desert Nightmare's menu; the hero name
screen it was meant to start on is still a wishlist.
