---
name: "A FlashSprite on a battle animation's target goes on under it"
description: "In EasyRPG an animation sets its target's flash on every update, as it does the screen's, so an event's own flash ends; the console keeps both"
type: bug
status: draft
status-changed: 2026-12-24T11:00:27-03:00
created: 2026-12-24T11:00:27-03:00
author: carpintero
---

Read, not seen, while fixing the same for the screen in [`the-screen-stays-red-under-a-big-battle-animation-where-rm2k-flashes-it-briefly`](the-screen-stays-red-under-a-big-battle-animation-where-rm2k-flashes-it-briefly.md), the-advocate `07307e3d`.

EasyRPG's `BattleAnimation::Update` calls `UpdateTargetFlash` after `UpdateScreenFlash`, and that sets the target's flash to what the timeline has at that moment, or to none: a `FlashSprite` on the event an animation is shown on would end when the animation starts. The console's `flash_ev` slots (`runtime/character_flash.s`) take the two flashes as two.

**Not verified against RPG_RT**, as the screen's was, and no scene of a port that does both was looked for.
