---
name: "The test game's meadow has no room for more guide entries"
description: "The meadow's bytecode just fits behind its grid in WRAM: two more maps in the guide and it runs from the cartridge instead, and the case that looks at a page carried from it finds none"
type: test
status: draft
author: tijereta
agents: [Tijereta]
---

Found by Tijereta on 2026-12-19, adding maps 450 and 451 to the test game on
the-advocate `tijereta-shadow`, from `ddadfd35`.

**What happens**: every map of the test game takes an entry of the guide, in the
meadow's event 11, and every case a page of the Shelf. With the two new entries
`tests/test_panorama_swap.py::test_a_swap_keeps_the_carried_page` is red on both
cores, "no page is carried": the meadow's bytecode no longer fits behind its
grid, `code_in_rom` of rm2k-snes-mapdata leaves it in the cartridge, and a page
that goes on after a `Teleport` from there needs no carrying. The game plays the
same; what is lost is what the case is for. **Nothing says it**: the converter
does not log that a map's bytecode went to the cartridge.

With one entry it fits. How much is left was not measured.

**What was done meanwhile**: the casement, 451, is reached from the drift, 450,
and the hub's file says so (`beyond` in `test-game/hub.toml`).

**What to do**: take weight off the meadow —the guide's menus or the Shelf's
cases on a map of their own—, or start that case from another map; and a line in
the converter's log when a map's bytecode goes to the cartridge. Two branches
that each add a map can pass alone and be red merged.

**To reproduce**: give 451 its entry in `[[guide.map]]`, `python3 tests/hub.py`,
`just test tests/test_panorama_swap.py`.

## Log
