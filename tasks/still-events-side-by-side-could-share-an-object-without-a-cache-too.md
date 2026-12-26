---
name: "Still events side by side could share an object without a cache too"
description: "Joining them is done only in a map with a cache of slots; Vampires Dawn's maps 130 and 216 and Zounds' 178 have no cache and more events than rows, and a crowded line would ask for half the slivers"
type: improvement
status: draft
status-changed: 2026-12-26T14:25:53-03:00
created: 2026-12-26T14:25:53-03:00
author: calandria
---

Found by Calandria on 2026-12-26 while doing [`a-door-far-from-the-hero-waits-for-a-slot-behind-a-tree-s-pieces`](a-door-far-from-the-hero-waits-for-a-slot-behind-a-tree-s-pieces.md), which joins them only where the map has a cache of slots and somebody waits for one or has no row.

Two more things it would give:

* **Rows**: three maps without a cache draw more events than the table's 104, by the builds' logs at the-advocate `5f5ec9c22`: Vampires Dawn's 130 (115, eleven not drawn) and 216 (109, five), and Zounds' 178 (114, ten).
* **Lines**: two pieces of sixteen pixels are eight slivers of the 34 a line draws, and one object is four. The tasks `*-characters-cut-on-crowded-lines` list the maps that go past.

**Not looked at**: how many events of those maps stand side by side and are still for good. Without a cache each still pose has a block of the bank, which is built from the sheets (`build_characters` in Wally), so the joined ones would need their tiles put there.

## Log

### 2026-12-26, hornero: Kept as a draft

Stays a draft until somebody counts how many still events of those three maps stand side by side: without that it is not known whether it gives any of them a row.
