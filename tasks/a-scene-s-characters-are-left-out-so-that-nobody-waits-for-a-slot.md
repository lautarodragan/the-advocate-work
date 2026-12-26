---
name: "A scene's characters are left out so that nobody waits for a slot"
description: "On Unterwegs in Düsterburg's map 164 the three heroes of a scene, events a route dresses, are not drawn since the still events go in the ground: drawing them would make a far event wait for a slot"
type: bug
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-26T07:27:21-03:00
created: 2026-12-26T04:31:50-03:00
author: hornero
assignee: taro
---

Found by Hornero on 2026-12-26 reading the losses of the build with `one-common-event-nobody-calls-turns-baked-events-off`, before delivering it.

Events 78, 79 and 80 of map 164 are Dankwart, Libra and Tarius: they draw nothing on their page, and event 74's scene gives them their graphics from a route. `convert_dressed` draws such events only if they cost the map
nothing else. Until that change somebody waited for a slot of the cache on that map with them and without them, so they cost nothing; now, without them, nobody does, and they were left out for it.

**What is right**: the furthest from the hero waiting a moment for a slot is less than three characters missing from their scene. `loses_more` does not weigh the wait when what is asked is the rows a route dresses; it still does with pictures and turns.

## Log

### 2026-12-26, hornero: Fixed

On `main`, the-advocate `9a000a379`; the test game, the ports' boot, A Blurred Line's suite, `lint` and the crates all green. On map 164 the three are drawn again. No other port has a character left out for a wait.

### 2026-12-26, hornero: delivered

In the builds to play: the-advocate 9a000a379, the ports 04765986.
