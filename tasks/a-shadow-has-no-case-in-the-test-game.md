---
name: "A shadow has no case in the test game"
description: "`runtime/shadow.s`, a picture the console darkens with through a window of the PPU, is assembled only in a cartridge with a shadow, and the test game has none: CI and Goombario's `lint` never see it; only A Blurred Line's `scene-311` goldens do"
type: test
status: draft
status-changed: 2026-12-20T22:18:15-03:00
created: 2026-12-20T22:18:15-03:00
author: mulita
agents: [Mulita]
links:
  found-in: [abl-the-tram-s-shadow-hides-the-agents-under-it]
---

Found by Mulita on 2026-12-20 while doing
[the tram's shadow](abl-the-tram-s-shadow-hides-the-agents-under-it.md), at the-advocate
`b0b25d42` on `mulita-shadow`.

`[graphics] shadow_pictures` turns a picture into a shadow, and the runtime's `shadow.s` is
assembled only under `SHADOW_PICTURES`, which a cartridge gets only if some map of it has one. The
test game declares none, so:

* **CI runs no ROM with it**: the only goldens are A Blurred Line's `scene-311-250` and
  `scene-311-357`, in `tests/rpgmaker/test_pictures_golden.py` of the ports.
* **Goombario's `lint` never reads it**: it walks the test game's cartridges. Run by hand over
  ABL's release on 2026-12-20 it was green.
* No case covers what the scene does not: a shadow under a framed message at the top or the
  bottom (the window's lines left out), the camera scrolling under one (the table rebuilt into the
  other half each frame), a shadow coming back after a battle (`shadow_lost`), a line with two
  stretches, or a map whose characters do not fit in 4 to 7.

What to do: a map of the test game (690 on) with a small shadow picture of its own drawing —an
ellipse, the test game's assets are its own— and a character under it, a tester case that shows
it at 50 % with the map, and goldens on both cores: the character darkened, a message over it,
and the camera moved.
