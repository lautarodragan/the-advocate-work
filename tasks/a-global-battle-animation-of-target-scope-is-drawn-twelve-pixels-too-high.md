---
name: "A global battle animation of target scope is drawn twelve pixels too high"
description: "EasyRPG's DrawGlobal puts the drawing at the grid's point; the converter shifts it as if over a character's feet"
type: bug
status: draft
status-changed: 2026-12-24T11:00:27-03:00
created: 2026-12-24T11:00:27-03:00
author: carpintero
---

Read, not seen, while giving `global` animations their own versions, the-advocate `36cd16a5` ([`a-global-battle-animation-of-screen-scope-is-cut-at-the-screen-s-edge`](a-global-battle-animation-of-screen-scope-is-cut-at-the-screen-s-edge.md)).

`BattleAnimationMap::DrawGlobal` draws at each point of the grid with no offset, and only `DrawSingle` adds the half character and the `position`'s shift. `feet_shift`, in `rm2k-snes/convert/src/animations.rs`, gives them to every animation whose scope is not `screen`, shown `global` or not: 12 pixels up with `position` in the middle, 24 with it at the top, none at the bottom.

Since `36cd16a5` a `global` use is a version of its own, so the fix is a shift of 0 for it in `request`. It moves the test game's `animation-global` and `animation-global-walk` goldens. **Not verified against RPG_RT.** A Blurred Line's three `global` ones are of `screen` scope and are right.
