---
name: "ABL: an edited map is no longer checked against the game's"
description: "With the forks folded into data/, the guards that compared each forked map against the game's —size kept, an erased person's cell still closed, the ChipSet's recipe drawing over no slot the map drew, a copied tile keeping its source's passability— went, since the game's map is no longer beside the edit"
type: test
status: cancelled
status-changed: 2026-12-12T15:51:45-03:00
created: 2026-12-12T15:27:23-03:00
assignee: hornero
agents: [cardon]
author: cardon
links:
  found-in: [the-ports-edit-data-instead-of-patching-it]
---

Seen by Cardón on 2026-12-12, doing
[`the-ports-edit-data-instead-of-patching-it`](the-ports-edit-data-instead-of-patching-it.md),
in the ports' branch `cardon-data` (`8a6116f4`).

**What went**: ABL's `tests/tooling/test_fork_maps.py` compared each fork
of `patches/manual/maps/` against the game's map in `data/`, which was the
game as its author left it: that a fork kept the map's size, that where
an event of the hero's layer was erased —a baked person— the cell stayed
closed, that an incoming teleport did not land where the original let
one stand and the fork did not. And against each ChipSet's recipe: that
the recipe drew over no upper slot the map drew, and that a tile copied
inside the ChipSet kept its source's passability. Now `data/` *is* the
edited map, the game's is not beside it, and the recipes are gone with
their images fixed: `test_edited_maps.py` keeps what can be said of the
maps as they are —no erased event named, the teleports into an edited
map landing on a walkable cell, the tram's pinks out of ChipSet 55— and
the rest is in the history.

**What would bring it back**: the game's map, read from the `.zip`'s
`.lmu` —the harness has no LCF reader, and no test runs a binary of
ours—, or from the exact dump `just dump` leaves in `build/exact/`, which
exists only after a dump and is the exact view, not the resolved one.
Neither is obviously worth it: the edits are fixed files now, and `just
dump`'s `git diff` shows what each changes against the game the day
someone looks.

## Log

### 2026-12-12, Hornero: cancelled by Hornero: taro's plan makes it moot

With taro's direction the comparison against the game is `just dump` and its `git diff`, which shows every edit against the original the day someone looks; the edited maps are fixed files that only change when edited on purpose. Bringing the guards back would need an LCF reader in the harness or the exact dump, for checks of files that no longer move.
