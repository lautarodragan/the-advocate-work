---
name: "Ib: its panorama changes keep the map's picture"
description: "Ib draws rooms and paintings as panoramas and swaps them with ChangePBG —313 uses—. 160 of them, on 34 maps, keep the map's panorama on the console, because the map does not carry the new picture"
type: bug
status: testing
status-changed: 2026-12-18T01:51:52-03:00
created: 2026-12-15T13:42:20-03:00
author: cardon
agents: [Cardón]
game: ib
assignee: taro
links:
  found-in: [ib-what-it-takes-to-port]
  relates: [a-changepbg-after-a-teleport-keeps-the-picture]
---

Seen by Cardón on 2026-12-15, measuring Ib for
[`ib-what-it-takes-to-port`](ib-what-it-takes-to-port.md), with the
tools at `dc2d6352` of the-advocate and the ports' `cardon-ib`: the
build's `degradations.json` has 160 `panorama-not-changed`, "the
panorama stays the map's instead of …; its scroll does change".

**What the game does.** Ib has 80 panoramas and 313 `ChangePBG`s: many
rooms are a picture, and the game swaps it to change the room in front
of the player (`art_02` for `art_02_r`, `sin_01` to `04` one after
another).

**What the port does.** A `ChangePBG` is done when the map carries the
new picture —Wally converts the ones the map's own pages name, if the
panorama has a layer of its own; 38 + 13 + 6 + 8 + 9 such pictures in
the log, "panorama … too, by a ChangePBG"—; any other keeps the picture
there is (`CHANGE_PBG` in `rm2k-snes/events/src/compile.rs`). The 160 are
on 34 maps; the most asked-for pictures:

| picture | uses |
|---|--:|
| `art_02_r` | 18 |
| `sin_01`, `sin_02`, `sin_03`, `sin_04` | 16 each |
| `art_01_r` | 12 |
| `pa_02` | 12 |
| `momo_04_2`, `minka_07` | 8 each |

Maps 129 to 138 have 8 to 12 each, and maps 1, 5, 6, 7 and 50 six or
more. Why each map does not carry its picture —no layer, no room, a
common event, after a `Teleport`— is not measured here.

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: counted in Ib with its maps and pages, what RM2k does and the console does not, with the fix doing what RM2k does; engine-wide, whether or not Ib is ported.

### 2026-12-17, Hornero: Queued by taro; not the mechanical one it looks

Counted again on today's release build: still 160, on 34 maps, 21 pictures. 86 of them are on maps that start with no panorama at all and get one from the event; the other 74, on maps that have one. And the converter.log says why for none of them. So it starts by measuring why each map does not carry its picture, and how much room they would take, and writing it here before any code: a map with no panorama of its own that gets a layer for one is a change of how the map is laid out.

### 2026-12-17, Hornero: Research first

> Me parece bien empezar a implementar las mecánicas, y las que no lo son tanto, limitarlas a investigación. Lo dejo a tu criterio en todos los casos.

taro, 2026-12-17, in chat. So this one is measured and written, with what it would take, and not implemented in the same go.

### 2026-12-18, Cardón: one cause for the 160: they come after a Teleport

Read off today's release build, command by command, with the JSON of each page. **All 160 are the same case: `EraseScreen`, `Teleport` to another map, `ChangePBG`, `ShowScreen`**, so the picture is the panorama of the map the page jumped to, not of the one it is written on. Hornero's split, 86 on maps without a panorama and 74 on maps with one, counts the map the door is on, which plays no part. Every one of the 16 maps they arrive at has a panorama of its own: none needs a layer it does not have.

| arrives at | its panorama | asks for | uses | from maps |
|---|---|---|--:|---|
| 5 | `art_02` | `art_02_r` | 18 | 1, 6, 7 |
| 7 | `art_01` | `art_01_r` | 12 | 5, 6 |
| 48 | `pa_01` | `pa_02` | 12 | 46, 49, 50, 51 |
| 51 | `pa_03` | `pa_04` | 1 | 48 |
| 76 | `star` | `star_03` | 2 | 72, 77 |
| 78 | `momo_01` | `momo_01_2` | 4 | 80, 82, 87 |
| 81 | `momo_03` | `momo_03_2` | 3 | 82, 83 |
| 82 | `momo_02` | `momo_02_2` | 5 | 78, 81, 88 |
| 83 | `momo_04` | `momo_04_2` | 8 | 81, 84, 88, 92 |
| 84 | `momo_05` | `momo_05_0`, `momo_05_4` | 3, 4 | 83, 85, 91 |
| 86 | `momo_07` | `momo_07_2` | 4 | 85, 87, 90 |
| 87 | `momo_08` | `momo_08_2` | 5 | 78, 86, 88, 90 |
| 89 | `minka_02` | `minka_02_2` | 1 | 85 |
| 90 | `minka_03` | `minka_03_2` | 2 | 86, 87 |
| 92 | `minka_05` | `minka_07`, `minka_07_1` | 8, 4 | 83, 93, 95 |
| 134 | `sin_00` | `sin_01` to `sin_04` | 16 each | 127, 129, 130, 131, 133, 136, 137, 138 |

The lines that decide it: `changes_of` in Wally's `layers.rs`, which skips a `ChangePBG` once its page `jumped`, so the map jumped to never learns of the picture; and `CHANGE_PBG` in `events/src/compile.rs`, `filter(|m| !m.jumped …)`, which keeps the picture after a jump. The log says nothing because only the pictures Wally was told of are listed as dropped. So it is mechanical: give each map the pictures the pages that jump to it name.

### 2026-12-18, Cardón: in: the 160 are none

The converter now gathers, over the cartridge's maps, the `ChangePBG`s of the pages that jump to each one, and hands them over with the map's request; Wally carries them after the ones its own pages name, and the compiler numbers them in the destination's list. the-advocate's branch `cardon-ib-pictures`. Built: **no `panorama-not-changed` left in Ib**, and the 21 pictures go in 16 maps, every one on the layer its map already had: no map changes its layout, its own panorama keeps the tiles and the colours it had. ROM: 52 free banks before, 48 after. So the layer for a map that starts without one, which the second entry feared, is not needed: no map of Ib asks for it.

### 2026-12-18, Cardón: every picture walked into, beside the original

A door for each of the 21 pictures, walked through in snes9x with its page's condition put in RAM: every room arrives with the picture its door asks for, and never with the other one on the way in, since the swap is behind the black of the door. Beside the original on five rooms —the hall flooded, the passage, the "don't kill me" scrawled on map 51, the drawing of map 90, and the five steps of the lights going out on map 134—: `/shared/captures/2026-12-18-ib-panoramas-and-menu/panoramas.png`. What differs is what a panorama always loses: some colours, and map 134's 15 of its 83 to 93, since it goes flattened and they go in one palette.

**The four black frames** of `pano_image` the second entry asks about are not there: each door erases the screen first, so the picture goes up whole behind it.

Held by `tests/test_ib_rooms.py` in the ports —the hall, and two steps of map 134, on both cores— and by the test game's `test_panorama_landed.py`, red with the tools of before.

**Not checked**: the conditions the doors ask for were put by hand and not reached by playing, and Ib was not played through.

### 2026-12-18, Cardón: what was run, and what to install

Branches `cardon-ib-pictures`: the-advocate 2a095214, the ports df0d3ea7, the docs fe0ab4a1, on each one's `main` of the day.

`just test`, 38; `just lint`; the tests of the six crates touched or reached —events, convert, mapdata, bytecode, Wally, the rules—, 751; the test game with FluidR3, 2,019 passed, 7 skipped, 1 xfailed and 2 red, both the new `test_with_the_screen_on_and_back`, whose last check did not wait the tick the swap now takes: fixed in the test alone and its file run again, 8 passed; the ports' `just build` and `just boot`, 290; ABL's `just tests`, 660 passed, 2 skipped. No golden that was there moved. `advocate compare` with `main`'s build: ten games equal, A Blurred Line among them; Ib and The Frozen World differ, as they should. Ib's free banks, 52 to 47: four the panoramas, one Mary's three pictures; The Frozen World's, 49 both.

**To install when merging**: `advocate`.

### 2026-12-18, Cardón: with main merged

`main` merged into the three branches, with The Longing Ribbon in it: the-advocate b805bb3e, the ports df44178a, the docs c506576a. The one conflict was the test game's `Map0001.json`, written again by `tests/hub.py`. Run on the merged tree: `just test`, 38; `just lint`; the six crates; the test game, 2,023 passed, 7 skipped, 1 xfailed, none red; the ports' `just build`; and of the boot tests, the ones of Ib, The Frozen World, The Longing Ribbon, the title and the painted maps, 73 passed. Not run again on it: the rest of `just boot` and ABL's suite.

### 2026-12-18, Cardón: main merged once more

`main` moved again while that ran, with Calandria's battle silence: merged, the-advocate 38d5d119, the docs 1b985c11. The merge was clean but the meadow's pages were not what `hub.toml` says, so `tests/hub.py` wrote them again. On that tree only the test game's `release` was built, with the tools of the merge before, and five of its test files run: 235 passed.

### 2026-12-18, Hornero: Merged and verified

Merged into main and pushed: the-advocate 14eb605b, ports 61d4d20e, docs 06664a2. Cardón's and Aguará's branches changed the same lines and were joined by Hornero, with a test of the two together. Run whole on the joined tree: just lint, every game's build with its tracks, the ports' just boot (298 passed), ABL's suite (660 passed) and just test-game. Delivered on 2026-12-18.
