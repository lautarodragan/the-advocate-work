---
name: "The test game's meadow has no room for more cases"
description: "The tester's pages are the meadow's bytecode, which decompresses to WRAM up to 19,968 bytes; past that it runs from the cartridge, and the case that asks for a page carried over its Teleport goes red: the next cases added do it"
type: test
game: advocate
status: done
status-changed: 2026-12-24T10:36:51-03:00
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

### 2026-12-24, Mulita: the meadow may go to the cartridge, and what needs a carried page starts elsewhere

Both ways measured on `hornero-night3` of the-advocate (8ac99936), by the
meadow's bytecode in `release`, against the 19,968 bytes that fit in WRAM:

| meadow | bytes |
|---|---|
| that night, before | 20,153: already 185 over |
| without the shelf's commands, its pages empty | 9,120 |
| without the guide | 16,640 |
| without guide, tester or shelf | 147 |
| 60 more cases that repeat the commands of others | 920 more: 15 each, the menu's line and the call |

* **The shelf in two maps** frees at most the shelf's commands, some 10,800
  bytes, and only by moving every case off; its cost is a case that no longer
  starts on the meadow, or a second load before it, and each new case choosing
  a shelf. The menus stay, and the limit comes back later.
* **The meadow in the cartridge** has no limit a case will meet: it is cut in
  banks between pages, so only one page, the tester's menus, has to fit in
  one, and all the menus together are under 9,120 bytes today. It costs the
  bytecode uncompressed. Writing a case does not change.

The second is what is done, with nothing touched in the engine. What needed
the meadow in WRAM was more than the red one:

* `test_panorama_swap.py`, the red one;
* `test_plain_door.py`'s jump at the end of an option, and `test_save.py`'s
  `saved-after-a-teleport`: both stay green with the meadow in the cartridge,
  the first without asking anything, the second without a carried page.

The three start from the islet, map 190. Its page has to be in a call, as the
tester's was: one that is in none carries only its tail —seen, the swap's test
was red with it—. `tests/carried.py`'s `from_wram` is asked first by every test
of a carried page, the parlour's and the shuttle's too, and fails with the map
and the bytes over; the build says the same line of any map that stays in the
cartridge. `test-game/README.md` says it for who adds a case.

### 2026-12-24, Mulita: verified, coded

On `mulita-meadow` of the-advocate, with `hornero-night3` at d71834a4 merged:
the whole test game, 2778 passed, on a `release` whose meadow is 20,125 bytes
and so runs from the cartridge, which is the state the next cases leave it in.
No golden changed. The root's `tests/` and rm2k-snes-mapdata's are green too.

What no test covers any more: the tester's other cases that go on after their
`Teleport` run from the cartridge now, not carried. Carrying is asked by the
swap's, the save's, the parlour's and the shuttle's tests.

To install when merging: `advocate`.

### 2026-12-24, hornero: Merged and done

On main with the-advocate `78fb867a`, the whole of the suites green on it. Nothing of it is played, so it closes here.
