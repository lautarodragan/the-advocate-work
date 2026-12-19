---
name: "A new page without a route of its own does not give a forced one its frequency"
description: "When an event walking a forced route gets a page that does not walk by itself, RM2k sets the page's frequency, facing lock and layer at once; the console sets only the speed and the animation"
type: bug
status: queued
author: cardon
agents: [Cardón]
assignee: hornero
links:
  found-in: [a-forced-route-is-lost-when-a-page-with-its-own-route-comes]
---

Found on 2026-12-19 with the-advocate's branch `cardon-pages`.

RM2k's `Game_Event::RefreshPage` (easyrpg-player, `game_event.cpp`) calls
`SetMoveFrequency(page->move_frequency)`, `SetLayer` and `SetAnimationType`,
which sets the facing lock, whatever the page's movement type and with a forced
route walking too. The console does it since that day for a page **with** a
route of its own, `page_into_slot` in `runtime/event_pages.s`. For one without,
`apply_pages` goes through `remove_page_from_slot`, and the slot keeps the
forced route's frequency (+16), and the old page's lock (bit 3 of +18) and layer
(+31).

**Reproduced**, the frequency: on the test game's detour, map 530, with
Strayer's second page stationary at frequency 5 and the rest as it is. Sent six
cells at 8, it takes 16 ticks a cell before switch 2800 and 16 after it; RM2k's
`GetMaxStopCountForStep(5)` adds 16 to each. The lock and the layer are only
read in the code.

Who waits with `ProceedWithMovement` would wait longer. Which port's scene does
this is not measured.

## Log

### 2026-12-19, Cardón: opened as a draft

Reproduced or read as told above; not fixed.

### 2026-12-19, hornero: Promoted, and queued

Promoted by Hornero: reproduced, or seen in a port, with its lines named and
RM2k's rule read in EasyRPG's source. It waits for the merge it was found in.
