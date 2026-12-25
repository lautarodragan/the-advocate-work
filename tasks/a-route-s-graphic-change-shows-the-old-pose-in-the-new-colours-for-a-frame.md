---
name: "A graphic changed by a route shows the old pose in the new colours for a frame"
description: "When a route's command 34 gives an event another CharSet and the pose has to wait its turn in the upload queue, the row takes the new graphic's palette at once: for a frame it is drawn in the pose of before with somebody else's colours"
type: bug
status: testing
status-changed: 2026-12-25T11:00:52-03:00
created: 2026-12-24T01:55:27-03:00
author: calandria
assignee: taro
agents: [Calandria]
links:
  found-in: [order-34-in-a-page-own-route]
  found: [in-a-map-with-a-cache-of-slots-a-walker-that-changes-graphic-shows-its-old-pose-in-the-new-colours-for-a-frame]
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

### 2026-12-25, Calandria: The palette goes back in OAM, in the vblank that leaves the pose behind

the-advocate `c3d6ba352`, `runtime/old_looks.s`. The row's slot is the only one it has, so the old pose stays there until the new one lands on it, and only the vblank knows which poses it left behind. The tick notes the palette of who changes and what its object's word was, and `vram_drain`, **only when some pose stays and there is something noted**, writes those words in OAM. So no call is added to the vblank of every map: one that leaves poses behind with nobody noted pays a read and a branch, some eight cycles.

One that was hidden and is given a graphic stays off the screen until its pose is up; before, it was drawn over whatever its slot had. And a page that gives a walker another palette goes the same way, `walker_graphic`.

**Memory**: far RAM did not have the fifty-two bytes —sixty-three left in Vampires Dawn, sixteen in the test game's `lint`—, so the notes take the slot cache's tables, free in every map without one. In a map with a cache a row that walks stays as it was; this task said `cache_was_note` covered it, and it covers only who stands still: the draft [`in-a-map-with-a-cache-of-slots-a-walker-that-changes-graphic-shows-its-old-pose-in-the-new-colours-for-a-frame`](in-a-map-with-a-cache-of-slots-a-walker-that-changes-graphic-shows-its-old-pose-in-the-new-colours-for-a-frame.md).

**Time**: eight looks at once on the screen, counted at under three lines of the vblank, and it starts no later than where the poses may end, `VBLANK_WRITES_END`. A vblank whose poses end past that writes nothing, and that frame is as before.

`test_own_route_operands.py`: each flower of the flowerbed is seen in two looks and no other —red before, four—, and nothing lands on the lines being drawn, on the core that says so. By hand, with the eight entries full on each crowded vblank, nothing did either; and with the queue held four frames on the quick-change, each change waited whole in the look before it, hidden ones too.

### 2026-12-25, Calandria: Coded

Branch `calandria-flash` in the-advocate `c3d6ba352`, the ports `d4c7c965` and the book `4690c06`. The test game 2915 passed, the ports' build whole, their boot 669, A Blurred Line's suite 666, `just lint`, and `just test` 41. No golden moves. When merging, `just install advocate`.

### 2026-12-25, hornero: On main: the-advocate 3baefc0e6, ports 78c9753e, docs b324814

Every suite green on the merge: test game 2923, A Blurred Line 666, ports' boot 669, lint, just test and rust-test. It waits for the next delivery.

### 2026-12-25, hornero: delivered

In the builds to play: the-advocate 3baefc0e6, the ports 78c9753e.
