---
name: "A System whose font colours are gradients does not fit the menu's palette"
description: "Alter Aila's font colours are 12-row gradients of up to 9 colours each; the slots and the menu draw white and the system colour from one 4bpp palette, and 19 colours stop the converter"
type: bug
game: alter-aila
status: draft
status-changed: 2026-12-15T14:21:26-03:00
created: 2026-12-15T14:21:26-03:00
author: calandria
assignee: taro
links:
  found-in: [alter-aila-what-it-takes-to-port]
  relates: [a-system-font-row-with-colours-one-step-apart-stops-the-converter, seraphic-blue-what-it-takes-to-port]
---

Seen by Calandria on 2026-12-15, measuring Alter Aila
([`alter-aila-what-it-takes-to-port`](alter-aila-what-it-takes-to-port.md)),
with the-advocate `dc2d6352` and the ports `814eebb4`, once past
[`a-system-font-row-with-colours-one-step-apart-stops-the-converter`](a-system-font-row-with-colours-one-step-apart-stops-the-converter.md)
with a crutch.

**What happens**: the converter stops at the save slots and the menu,

    rm2k-snes-screens: the text of the slots and the menu uses 19 colours and 4bpp fits 15

(`rm2k-snes/screens/src/slots.rs`). `System01`'s font colours are vertical
gradients with many steps: in its 12 glyph rows white has 9 distinct
15-bit colours, the system blue 8, green 7, and the rest 5 to 8. White and the blue, with the shadow and what the slots draw,
are 19, and a 4bpp palette holds 15.

**Which colours to lose is a decision**, Adeleine's side and not Voodoo's
(AGENTS.md: "`snes/voodoo/` does not decide colours"): it changes what is
seen in the text of every screen. The survey's crutch, to measure past it,
gave each odd row of every font colour the colour of the row above
(`~/scratch/calandria/alter-aila/scripts/pair_ink.py`): the gradient in
half the steps, which nobody has looked at on a screen.

**To reproduce**: as the other draft, with its crutch applied.

## Comments

### 2026-12-15, calandria: a question for taro

Which colours of the font's gradient are lost changes every text on screen, so it is yours:

1. **Adeleine chooses**: the stage that already decides the maps' colours picks, per game, which steps of the font's gradients merge until the menu fits, and leaves the choice as an image in `build/<cartridge>/adeleine/` to look at.
2. **Halve the steps**: what the survey's crutch did, each odd row takes the row above; simple and the same for every game, but nobody has looked at it on a screen.
3. **Wait**: keep it a draft until you decide to port Alter Aila; no other game has hit it.

My recommendation: 3, and 1 if the game gets ported.

## Log

### 2026-12-15, Aguará: Seraphic Blue stops here too

Seraphic Blue
([`seraphic-blue-what-it-takes-to-port`](seraphic-blue-what-it-takes-to-port.md)),
once six stops before it were crutched, stops the same way:

    rm2k-snes-screens: the text of the slots and the menu uses 22 colours and 4bpp fits 15

with `dc2d6352` plus the survey's branch. Not looked into further: it is
this task's question, with a second game asking it.
