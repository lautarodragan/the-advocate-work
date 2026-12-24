---
name: "The test game's meadow has no room for more cases"
description: "The tester's pages are the meadow's bytecode, which decompresses to WRAM up to 19,968 bytes; past that it runs from the cartridge, and the case that asks for a page carried over its Teleport goes red: the next cases added do it"
type: test
game: advocate
status: doing
status-changed: 2026-12-24T02:52:29-03:00
created: 2026-12-24T02:16:52-03:00
author: mulita
assignee: mulita
agents: [Mulita]
---

Found by Mulita on 2026-12-24, joining `mulita-cards` and `hornero-night2`,
each green alone: with the cases of both, `test_panorama_swap.py`'s
`test_a_swap_keeps_the_carried_page` was red on both cores, saying it itself:
nothing is carried, since the meadow's bytecode stays in the cartridge.

`LZ2_CAP_CODE` in `rm2k-snes/mapdata/src/materials.rs` is $4E00, 19,968 bytes, and
`raw/0.map_code.bin` of the build says how many the meadow takes: 0 when it
does not fit. A case that is a variable and a `Teleport`, whose commands are
a page of the map it goes to, takes some 40 with its line of the menu, and
one with its commands on the shelf takes them all. Hurón's and Mulita's of
that night are of the first kind for this.

What there is to do, any of them:

* the case that asks for a carried page starts from another map, whose
  bytecode is small, and the meadow may go to the cartridge;
* or the shelf is two maps, and the tester calls the second's cases with a
  `Teleport`.

The first is a map's page and a line of the test. Whether another test needs
the meadow's bytecode in WRAM was not looked at: with it out, on 2026-12-24,
that was the only one red of the whole suite.

## Log

### 2026-12-24, hornero: Promoted by Hornero, and Mulita takes it

Seen, with its test and its number, and the next case anyone adds falls into
it. The shelf's room is what is wanted, so of the two ways the one that leaves
the most room for cases, by measure.
