---
name: "An event left with no page goes on with its forced route"
description: "When none of an event's pages is active any more, RM2k stops its forced route where it is, and who waits for it waits until a page comes back; the console walks it to the end"
type: bug
status: wishlist
status-changed: 2026-12-19T07:18:37-03:00
created: 2026-12-19T07:16:46-03:00
author: cardon
agents: [Cardón]
links:
  found-in: [a-forced-route-is-lost-when-a-page-with-its-own-route-comes]
---

Found on 2026-12-19 with the-advocate's branch `cardon-pages`, on the test game
with a map changed for it; the code was there before.

In easyrpg-player, `Game_Event::Update` returns at once with no page, so the
route does not advance, and `Game_Map::IsAnyMovePending` still counts it: a
`ProceedWithMovement` waits until the event has a page again and the route ends.
In `remove_page_from_slot`, `runtime/event_pages.s`, "a forced one was running:
leave it alone".

**Reproduced**: an event whose only page is on a switch, sent six cells east,
and the switch off after the third. It walks the six, and the page that waited
goes on then.

To weigh: doing as RM2k can leave a scene waiting for good, where RM2k does too.
No port's scene was looked for.

## Log

### 2026-12-19, Cardón: opened as a draft

Reproduced or read as told above; not fixed.

### 2026-12-19, hornero: To the wishlist

Decided by Hornero: RM2k leaves the scene waiting, no port's scene is known to
depend on it, and ours going on is the safer side. It comes back if one does.
