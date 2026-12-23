---
name: "The pages: the camp's caster, pills, a scrolling save, the shop's party and the debug screen"
description: "ABL's potion-menu, potions-and-key, save-198, in-10 and the debug screen's party-11 become the camp's: who casts an item, a pill before a fight and before saving, a save point over a self-scrolling panorama, the shop's party window, and a test game cartridge with debug_screen"
type: test
game: test-game
status: done
status-changed: 2026-12-07T02:28:54-03:00
created: 2026-11-30T14:54:14-03:00
assignee: taro
agents: [calandria]
author: hornero
links:
  part-of: [abl-s-release-test-pages-leave]
---

The A cases of [`abl-s-release-test-pages-leave`](abl-s-release-test-pages-leave.md) that need the camp: `potion-menu`, `potions-and-key`, `save-198`, `in-10` and `party-11` for `test_debug_screen_golden.py`. The debug screen is a debugging flag and keeps its cartridge, now the test game's (the parent's classification of 2026-11-29). The table there says what each page does.

## Log

### 2026-11-30, Calandria: the caster and the pill

From the-advocate `299cce8a` and the ports `c6031495`, branches
`calandria-pages`.

**`potion-menu`.** The camp's Cloudy Draught rolls, and the campers'
ranges overlap —measured with `rules.skill_range`: Bartholomew 23 to 28,
Pim 21 to 25, Wren and Ossie 20 to 24—, so neither one heal nor the mean
of five tells Bartholomew from Pim (the 3σ bound of five is 2.3, the means
2.5 apart). So a new special item, the Still Draught (item 304), casts
Still Mend (skill 71: power 20, spirit rate 10, **variance 0**): the heal
names the caster, Bartholomew 25, Pim 23, Wren and Ossie 22. A stillroom
shelf with no graphic at (5, 8), left of above the fire-eater, hands two
out. Two tests in `test_medicines.py`: Wren singed gets Bartholomew's 25
exactly, not the target's and leader's 22 nor Pim's 23; with Bartholomew
down, Ossie's 22 and not Pim's 23, whom the `actor_set` leaves out.
Items past 300 do not move the Ladle off the 255th place —measured: the
junk dealer shortened by one put it at 254—, so the dealer keeps its list.

**`potions-and-key`.** No content: the camp has the pills, the wasp nest
and the save point. Three tests in `test_medicines.py`: Wren's agility in
the nest's battle is RM2k's plus one and the others' RM2k's; Wren's battle
list carries no pill, and is inside `rules.items_usable_in_battle`; the
pill's +1 and the spent pill come back through the save point and
Continue (snes9x alone, as the camp's other save test).

ABL: `test_menu_special_items.py` and the cases go; `test_materials.py`
keeps `test_every_material_raises_what_the_dump_says` (C, no page).
`test_medicines.py` whole, both cores, and `test_items_past_255.py`:
green. ABL's suite not run yet.

### 2026-11-30, Calandria: the scrolling save and the shop's party

**`save-198`.** The observatory, map 53: a slab of grass in the `Stars`
sky, scrolling on its own on both axes, a save point in its middle and a
line in the guide. `test_panorama_in_the_save.py` lets it scroll 300
ticks, saves there, checks the slot holds the position —its offset found
by walking `save_table` in the ROM, since ABL's "count back from the end"
no longer lands on it with the lines added after `PANO_AX`— and loads
with Continue: back within half of what it scrolled before saving, not
at zero. snes9x alone. ABL keeps the arrivals, the two that scroll and
the tram's `ChangePBG`; its save part, golden and page go.

**`in-10`.** Measured, not a map's room: the shop's party goes as objects
right after the shop windows' tiles, inside every layout's BG1 bank, and
the RTP's System takes 159 tiles for them (merged to 96), so the party
falls at `$4C00..$5000`, past `VENTANA_FONDO`'s bank, in every cartridge
drawn with it —`release`, `no-ink`, `lint`—; `plain-window`, drawn with
`Dusk`, has no warning. So the outfitter's, map 54 (in `release` too,
through the guide): Wren brings Bartholomew, Ossie and 500 G; the
outfitter sells the Leather Vest and three coats, items 305-307 (2, 3 and
5 defense, the Mail Shirt not for Ossie). `plain-window` starts there now
and its gate leads to the reading room, so `test_plain_window.py` walks
down through it first. `test_shop_party.py`: each ware's greys and
arrows —up, down, level, "E"— and the walk. Found on the way: the vest's
`actor_set` has thirteen entries, so Ossie, the fifteenth, can wear it,
as easyrpg's `Game_Actor::IsItemUsable` says of a short list; the ROM
does the same, and the test says so. ABL's `test_shop_drawing.py`,
`harness/shop.py`, `in-10` and its four goldens go.

Items 305-307, past 300, do not move the Ladle either. Switch 1851 used
(Wren's at the outfitter). Green: `test_hub.py`, `test_items_past_255.py`,
`test_shop.py`, `test_plain_window.py`, `test_shop_party.py`, both cores.

### 2026-11-30, Calandria: the debug screen

**`party-11` for `test_debug_screen_golden.py`.** A test game cartridge
`debug`, `--no-title --debug-screen`, maps 54 and 53; the build leaves
`test.msu` beside it. Content, so that nothing is written in RAM but one
line: at the outfitter's a weathercock with no graphic leaves a dusk tint
(100, 100, 100, 40), a 90-second timer shown and the weakest rain, and
adds to variable 2346 (named "Gusts"); Wren's second page is on switch
1851 (named "Wren came along"); a gate at (14, 10) leads to the
observatory, which gets a wider slab and ten stargazers in a row, more
slivers on a line than the PPU fetches. `test_debug_screen.py` is ABL's
ten tests on that: switch, variable, step frames (ABL's bounds hold),
seeks on the audit core, scrolling, every range's quads and the `.msu`'s
bytes, the menu without the `.msu`, the state's switches played to, the
PPU's counts against the OAM, and the counts' page. That last one still
writes the counts, with the reason on the line: a count played to moves
with any timing change. `ppu_objects.py` is copied from ABL's harness,
which the ports' root scripts import.

Measured on the way: snes9x counts six frames of range over at boot,
before the first map, with the OAM all zeros (bsnes, none), so the
counts test measures from where it starts and the state's golden shows
"Range over 6". The Hero's "Death 0/1" in the menu is the known draft
`the-test-game-s-first-actors-have-no-stats`.

ABL: the golden test and its eleven goldens go; the walk over ABL's own
names stays, as `test_debug_screen_ranges.py` (a check of ABL's names,
the densest of any port, as the root walks the others'), on the
`party-11` page, which stays for `test_walk_golden.py`. ABL keeps its
`[debug] debug_screen = true`; there was no separate debug cartridge.

Goldens, new and the ABL ones they replace, in
`/shared/captures/2026-11-30-pages-camp/`, with a README.

### 2026-11-30, Calandria: verified, to testing

Branches `calandria-pages`, main merged into both: the-advocate
`cff3eb9e` (one conflict, the hub, the map tree and `skills.json` with
Chajá's inn: both kept, and `python3 tests/hub.py` again), the ports
`c7496c1c`.

* The whole test game, `pytest tests -n 8` after `just -f
  test-game/justfile cartridges`: **1395 passed, 49 skipped, 1 xfailed**.
* ABL's `just tests`, after `just cartridges` (see
  `the-xdist-check-hides-why-pytest-failed`): **812 passed, 2 skipped**;
  `release/abl.sfc` md5 `b7eaea016a3fa6d8f2aa6fce82982a13`.
  `test_debug_screen_ranges.py` alone: passed.
* Nothing of the-advocate outside `test-game/` touched, no Rust, no
  runtime: no `just test`, `just lint` or `just space` run, and nothing to
  install when merging.

Numbers used: items 304-307, skill 71, switch 1851, variable 2346, maps 53
and 54. Not used: common events 28-29.

Not run: the ports' root `test_debug_screen_room.py`, whose docstrings
alone changed.

### 2026-12-07, Hornero: its captures moved

At taro's word, every capture folder of the move of ABL's tests into the
test game is now under `/shared/captures/test-migration/`, with the same
folder names.

### 2026-12-07, Hornero: done

Closed by taro, who looked at the move's goldens and captures: what
matters is that the tests were moved. The capture folders went with it.
