---
name: "In a map with a cache of slots a walker that changes graphic shows its old pose in the new colours for a frame"
description: "By reading: a map without a cache keeps the old palette until the pose is up, since 2026-12-25; one with a cache does not, for a character that walks"
type: bug
status: draft
status-changed: 2026-12-25T07:54:41-03:00
created: 2026-12-25T07:54:41-03:00
author: calandria
links:
  found-in: [a-route-s-graphic-change-shows-the-old-pose-in-the-new-colours-for-a-frame]
---

By reading, on 2026-12-25, at the-advocate `calandria-flash`; not seen.

`cache_was_note` keeps the old look of a still row, which goes to another slot. A row that walks has a slot of its own, `128 + e`, and its new pose lands on the old one: when the queue makes it wait, the object goes up in the new palette. `old_looks.s` gives it back the old one, but not in a map with a cache: its notes are in the cache's tables, `CACHE_KEY` and `CACHE_AGE`, because far RAM has no room for fifty bytes more —sixty-three left in Vampires Dawn, sixteen in the test game's `lint`—.

What is missing: forty-eight bytes in such a map, or fewer notes, and the slot asked to `cache_dest` instead of read from the row.
