---
name: "A saturated tint in battle works out each colour with the multiplier"
description: "The battle's scene still saturates its colours one by one, some six lines each, where the map does it in tables since 2026-12-17: a step of a troop page's TintScreen with a saturation would take two or three frames"
type: bug
status: draft
status-changed: 2026-12-17T02:46:16-03:00
created: 2026-12-17T02:46:16-03:00
author: huron
agents: [Hurón]
links:
  found-in: [lisa-the-first-the-fade-into-map-3-runs-at-two-thirds-of-the-speed]
---

Found by Hurón on 2026-12-17, reading, at the-advocate `406db83c`: **not
measured in a battle**.

`tone_color` (`runtime/battle_tone.s`) calls `saturate_color` for every
colour of the scene when the tint's saturation is not 100: three 24-bit
products and a product and a division per channel. On the map the same
routine takes some six lines of the screen a colour. The scene has the 96
colours of a background from the `.msu` and 16 per battler palette, so a
step would be 700 lines or more, against the 262 of a frame. The map no
longer does this: `runtime/tint_saturated.s` gives the same colours to the
bit in about a line each.

**Who asks for it**: of the ports, only The Book of Three, whose troop
pages tint to (70, 70, 70, 70) in a tenth of a second —three steps—. A
fade so short would lose a handful of frames.

**What it would take**: measuring one of those battles first. Then
`ba_tone_build` with the map's tables; `SAT_NEAR` is at the end of
`pal_buf`, where the battle keeps its palette from `SCENE_CGRAM` on, so
it needs a place of its own there.

## Log
