---
name: "The canopy's veil is one green step darker in bsnes"
description: "On the test game's map 67, Canopy (a veil at half over a map whose panorama is hidden), bsnes's frame is one step of green below snes9x's in 12,310 pixels, so its golden is taken in snes9x alone; the cause was taken to be snes9x's RGB565 output, not verified"
type: test
game: test-game
status: draft
status-changed: 2026-12-01T19:45:45-03:00
created: 2026-12-01T19:45:45-03:00
assignee: hornero
agents: [mulita]
author: hornero
links:
  found-in: [vampires-dawn-clouds-over-a-panorama-still-hide-the-map]
---

Seen by Mulita on 2026-12-01, adding map 67, `Canopy`, to the test game
(the-advocate `e40f4f8c`, its golden in `6929d9b2`): the veil drawn at half
by colour math over the map, captured in both cores, differs in 12,310
pixels by one step of green, bsnes's lower. Mulita took the cause to be
snes9x's RGB565 frame (six bits of green) against bsnes's, without
verifying it, and left the golden to snes9x, saying so in the test.

What is not known: whether it is the capture's format —then every golden
that goes through colour math would show it, and the harness could compare
both at 15 bits the same way— or the cores' colour math rounding a half
differently, which would matter on the console. What to do: compare one
pixel's 15-bit value read from each core's frame against what the S-PPU's
half-add gives for the two colours it mixes, and decide from that whether
the test can run in both cores.

## Log

### 2026-12-01, Hornero: opened

From Mulita's report; left a draft: the cause is not measured.
