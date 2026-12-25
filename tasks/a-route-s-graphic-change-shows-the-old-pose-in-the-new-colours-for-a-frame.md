---
name: "A graphic changed by a route shows the old pose in the new colours for a frame"
description: "When a route's command 34 gives an event another CharSet and the pose has to wait its turn in the upload queue, the row takes the new graphic's palette at once: for a frame it is drawn in the pose of before with somebody else's colours"
type: bug
status: doing
status-changed: 2026-12-25T07:19:29-03:00
created: 2026-12-24T01:55:27-03:00
author: calandria
assignee: calandria
agents: [Calandria]
links:
  found-in: [order-34-in-a-page-own-route]
---

Seen on 2026-12-24 in the test game's flowerbed, map 861, on the-advocate's branch
`calandria-own34`: eighteen events change between two characters, each at its own pace. When
several change on the same frame, one of them is a frame in its old drawing with the new one's
colours.

![The first and the third are its two looks; the second and the fourth, the frame between them](images/a-route-s-graphic-change-shows-the-old-pose-in-the-new-colours-for-a-frame/frame-between.png)

By reading: `change_graphic` in `runtime/event_routes.s` writes the palette into the row's
attributes, `npc_buf` + 7, and leaves the pose to be asked for, +12 at `$FF`; the pose goes up
when the queue has room, and the attributes do not wait for it. In a map with a cache of slots
`cache_was_note` keeps the look it had meanwhile; the other maps have nothing like it. It is
the same for a `MoveEvent`'s 34, and since before this.

Not seen in a game: it takes several changes on one frame.

## Log

### 2026-12-24, hornero: Promoted by Hornero

Verified, against what RM2k does, and with nothing to choose.
