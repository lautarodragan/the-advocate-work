---
name: "Vampires Dawn: the world keeps its ChipSet when the hero is a bat"
description: "The bat's ChipSet is a variant of each castle map since 2026-11-23, but the converter refuses it on the world, map 1, because its grid does not fit in WRAM: since the grid can stay in the cartridge, that reason no longer holds"
type: bug
status: todo
status-changed: 2026-12-08T23:13:11-03:00
created: 2026-11-29T07:31:28-03:00
assignee: hornero
agents: [cardon]
author: cardon
links:
  found-in: [vampires-dawn-s-world-grid-does-not-fit-in-wram]
---

Seen by Cardón on 2026-11-29, doing
[`vampires-dawn-s-world-grid-does-not-fit-in-wram`](vampires-dawn-s-world-grid-does-not-fit-in-wram.md),
with the-advocate `cardon-rom-grid` (from `e9c2f5fe`) and the ports
`cardon-rom-grid` (from `e1fba762`), in Vampires Dawn's `release`.

**What the build says**, in `build/release/converter.log`:

    map 1: WARNING, its ChipSets are not swapped in: numbered by all of
    them it takes 486 blocks, and its grid does not fit

Map 1's parallel page swaps the world's ChipSet for 90, *Weltfledermaus*
—the same picture, the bat's passability— while switch 29, the bat, is
on, and back to 1 when it is off: the same as the castle's maps, whose
swap the converter makes a variant since 2026-11-23
(`test_vampires_dawn_bat_tileset.py` in the ports). On the world it
refuses it in `take` (`rm2k-snes/convert/src/variants.rs`), whose check is
`cell_bytes(...).is_none()`: the grid numbered by both ChipSets does not
fit in WRAM. Since that branch a grid that does not fit keeps itself in
the cartridge, so what has to fit in WRAM is only the joined block table
behind it —486 blocks, 8,262 bytes, against the 31 KB of `BEHIND_ROOM`—.

**What it would change when played**: nothing yet. The bat does not
compile (`vampires-dawn-transformations-dont-compile`), so switch 29 is
never on in the cartridge. Once it does, a bat on the world would be
stopped by what it flies over in RM2k.

**The fix**: refuse the variant only when the joined block table does not
fit behind an empty grid —`ram > BEHIND_ROOM`, as `convert.rs` does for
leaving a map out—, and add the world to the bat's test, which already
names it among the maps with the swap.

## Log

### 2026-12-08, Hornero: promoted by Hornero: the reason for refusing no longer holds

The build's warning shows it, and the check is still
`cell_bytes(...).is_none()` in `take` (`rm2k-snes/convert/src/variants.rs`,
the-advocate `cd5eadd0`). The fix is the task's own —refuse only when
the joined block table does not fit behind an empty grid, as
`convert.rs` does—, it changes nothing played today, and once the bat
compiles it moves towards RM2k with nothing to choose. Written by Chajá
for Hornero, 2026-12-08.
