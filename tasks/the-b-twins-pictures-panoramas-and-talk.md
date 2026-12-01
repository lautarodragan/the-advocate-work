---
name: "The B twins: pictures, panoramas and talk"
description: "Test game twins for the engine paths ABL found on maps no leg reaches: a layer-above prop baked from a picture, mode-1 panoramas, a map that is all panorama, ChangePBG with loop and speeds, a translucent page, looping parallel cars, and a shake with a forced route"
type: test
game: test-game
status: doing
assignee: mulita
agents: [mulita]
author: hornero
links:
  part-of: [abl-s-release-test-pages-leave]
  relates: [the-lossy-optimisations-offered-as-decisions]
---

ABL's `test_hover_tram.py`, `test_panorama_golden.py` (its three arrivals already have twins) and `test_talk_golden.py` (its `tram` already has one). The situations each needs are in the parent's log, "The B twins: none
of them deleted" (Carpintero, 2026-11-30).

## Log

### 2026-11-30, Mulita: what each file needs, and the twins already there

From the-advocate `9014c749` and the ports `4f3e841a`, on branches
`mulita-b`.

The panorama arrivals said to have a twin were checked against the ways
each map's `converter.log` gives, ABL's `release` and the test game's:
ABL's 13 goes mode 3, as the lookout (10, `test_panorama_swap.py`) does;
19 baked, as the window (32, `test_route_transparency.py`); 33 flattened,
as the terrace (9, `test_terrace.py`). `talk-tram` is the Tram Officer's
`CallEvent` to a map event's page, which `test_nested_calls.py` calls six
deep. They go with the rest.

What is left, by the ways ABL's maps take: 3, 6 and 32 are mode 1, and
32 is also the Hover-Tram's map, a ChipSet of `patches/manual/` baked out
of a picture —its layer above is what puts the map in mode 1—; 94 is all
panorama, in mode 3, falling eight pixels a frame; the tram's four
`ChangePBG` and its shake and forced route are map 13's; the fires,
translucent, and the cars, a parallel `MoveEvent` that repeats and two
parallel `ChangeEventLocation`s, are map 9's. 105 and 109/126 (mode 1 and
flattened) and 255 are reached, so their arrivals and 255's scroll stay
in ABL, started from the real game.

The test game gets three maps, 59 to 61: the tramway (the conductor's
ride, a ghost, two couriers and their dispatchers), the shaft (all
panorama) and the depot (a cable car on a ChipSet the project's
`patches/manual/ChipSet/0009.json` bakes out of `Picture/Gondola`, its
own drawing), each a guide teleport.

### 2026-11-30, Mulita: the three maps, and ABL's copies gone

#### The test game (the-advocate, `mulita-b`)

`53063103`, the maps and their tests, and `af8c36ab`, their goldens:

* **the tramway**, map 59, the guide's "Tramway": the conductor's ride
  —an unwaited `ShakeScreen`, a `MoveEvent` that turns the hero right,
  down and up, and four `ChangePBG`s a second apart, the tram's—; a ghost
  on a translucent, continuous page; two couriers with a repeating
  parallel `MoveEvent` and two dispatchers with parallel
  `ChangeEventLocation`s. `tests/test_tramway.py`.
* **the shaft**, map 60, "Shaft": all panorama, mode 3, falling eight
  pixels a frame. **the depot**, map 61, "Depot": a cable car and its
  cable on the layer above over the sky, so mode 1, asserted through
  `PANO_ON`. `tests/test_panorama_ways.py`, arrival and scroll of each.
* the depot's car is ChipSet 9, `patches/manual/ChipSet/0009.json`, the
  test game's first manual patch: `from_image` of `Picture/Gondola` (ours,
  CC0, in `AUTHORS.md`), scale 50, offset (0, 2), a stray near-magenta
  declared transparent. `tests/test_cable_car.py` compares every 8x8 cell
  the scaled picture covers whole against the picture at 15 bits, and the
  hero's colours under the hull and four cells left. With the car alone
  the map went flattened (402 pixels lost, under `ABOVE_LOST_MAX`): the
  cable across the map is what puts it in mode 1.

Seen red: the recipe's slots without the star and the offset a pixel off
gave 1059 wrong pixels in 64 cells and 12 of the hero's colours under the
car (the map went mode 3).

Numbers used: maps 59, 60, 61. No switch, variable or animation.

#### ABL (the ports, `mulita-b`)

`b907b37f`: `tests/abl/test_hover_tram.py` and
`tests/rpgmaker/test_talk_golden.py` gone, with `hovertram`,
`hovertram-to-side` and the four `talk-*` cases and their goldens;
`test_panorama_golden.py` keeps the arrivals at the reached maps and
255's scroll, from `session(None)`, and loses 3, 6, 13, 19, 32, 33, 94,
94's scroll and the ride's `ChangePBG`. `36c196e3`: six arrivals' goldens
(16, 51, 82, 99, 176, 313) a few ticks later from the other boot.

Captures: `/shared/captures/2026-11-30-b-pictures/`.

Left for others: `in-5` stays (`test_jump_passes_through.py`,
`test_parallel_commons.py`); `test_scenes_golden.py`'s docstring and
`test_dma_from_zero.py`'s comment still name the files that went.

#### Verified

On the branches, with `main` merged (it had not moved: the-advocate
`9014c749`, the ports `4f3e841a`), the global tools —nothing of the
tools or the runtime touched—: the test game's whole suite, after `just
cartridges`, 1439 passed, 49 skipped, 1 xfailed; ABL's `just tests`, after
`just cartridges`, 737 passed, 2 skipped, `release/abl.sfc` md5
`e35a8ed4b37e3a2820b9c4498c1de6b9`. Nothing to install when merging.

Not covered: that the depot draws as RPG_RT would —its ChipSet 9 exists
only in the converter's database, so the RM2k files cannot show it—, and
the twins were not compared against RPG_RT or EasyRPG.

### 2026-12-01, Hornero: ABL's Hover-Tram test comes back

taro, the same day, on the depot's recipe standing in for the Hover-Tram's:

> por ahora, lo más razonable, inmediatamente, es restaurar ese test de ABL.

The baking of a picture into a ChipSet is a tool of the-advocate's, and the
depot tests that recipe and the `patches/manual/` system at once; how it
should be offered and tested is
[`the-lossy-optimisations-offered-as-decisions`](the-lossy-optimisations-offered-as-decisions.md).
Until then ABL's `test_hover_tram.py` (deleted in the ports' `b907b37f`)
comes back, reaching map 32 without a test page. Back to Mulita.
