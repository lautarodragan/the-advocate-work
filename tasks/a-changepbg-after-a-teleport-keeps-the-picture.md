---
name: "A ChangePBG after a Teleport keeps the picture"
description: "The Frozen World's encounters jump to its battle map and then name the backdrop; the console keeps the battle map's picture on those, because a page that jumped no longer knows which map's records to number"
type: feature
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-10-19T04:28:37-03:00
author: aguara
agents: [Aguará, Cardón]
assignee: taro
links:
  found-in: [what-is-missing-from-the-panoramas]
  relates: [a-map-event-named-after-a-jump-is-looked-up-on-the-map-the-page-left, ib-its-panorama-changes-keep-the-map-s-picture]
---

Seen by Aguará on 2026-10-19, carrying the pictures a map's `ChangePBG`s
name —[`what-is-missing-from-the-panoramas`](what-is-missing-from-the-panoramas.md)—,
with the-advocate's branch `aguara-panorama-change` (from `54ec3daf`).

In The Frozen World every encounter on the field is a touch page that
does `MemorizeLocation`, `Teleport` to map 1 (the battle screen) and then
`ChangePBG` to the place's backdrop —`CavePanTest`, `HillBackDropTest`,
`THighBackDrop`…—: in RM2k the page goes on in map 1, so the backdrop is
map 1's. The console carries the pictures a map's own pages name **before**
any jump to another map (`named_panoramas` in Wally), and the compiler
keeps the picture on a `ChangePBG` after a jump (`MapEvents::jumped`),
because it no longer knows which map's records to number. On that build:
125 of the 126 `panorama-not-changed` left in The Frozen World's
`build/release/degradations.json` are these, on 69 field maps; map 1's
own `BackdropSetter` sets the backdrop by switch anyway, and it carries
its 17 pictures —but not `CavePanTest`, which only the field maps name—.

What it would take: the converter crediting each `Teleport`'s target with
the pictures named after it (it knows every map; Wally sees one), and the
compiler numbering after a jump to a constant map against that map's list.

To see it: build The Frozen World and read the losses of kind
`panorama-not-changed` in its `degradations.json`; the converter log says
nothing of them, because the field maps carry none.

## Defined

On 2026-10-20, by Tijereta.

Checked against the-advocate `8f290c39` and The Frozen World's release
build of the ports `68bf55b`: still so —`CHANGE_PBG` in
`rm2k-snes/events/src/compile.rs` keeps the picture when
`MapEvents::jumped`, and `degradations.json` still has the
`panorama-not-changed` losses of the field maps (`CavePanTest` on map 12
among them)—. Since a3cea329, "Route graphics numbered where they run",
command 34 after a jump is numbered against the map it jumped to, through
`ctx.jump` and `crate::landings`: the same path serves the panoramas.
**Done**: a `ChangePBG` after a `Teleport` to a constant map is numbered
against that map's panoramas, and that map carries the pictures the pages
that jump to it name; The Frozen World's encounters show their backdrop
on map 1, its `degradations.json` loses those losses, and a compiler test
holds it. **First step**: how `landings` carries the route graphics to
the target's table, and Wally's `named_panoramas`, which today sees one
map.

## Log

### 2026-12-18, Cardón: taken with Ib's, which are the same

Ib's 160 [`panorama-not-changed`](ib-its-panorama-changes-keep-the-map-s-picture.md) are this task's case: `EraseScreen`, `Teleport`, `ChangePBG`, `ShowScreen`. So both go in one change, the-advocate's branch `cardon-ib-pictures`. Over the data of every port, a `ChangePBG` after a jump is in two games: Ib's 160 and The Frozen World's 126, all in pages —no common event's, no parallel page's—, all after a `Teleport` to a constant map, and every one where the page is there for certain.

### 2026-12-18, Cardón: done, and what it changed in The Frozen World's fights

**The same path as the route graphics**, as defined: `landed.rs` in rm2k-snes-convert gathers, over the cartridge's maps, what each is asked for by the pages that jump to it —name, loops, and the pictures the page took down since the jump—; Wally takes it with the map's request (`PanoramaBudget::landed`), and the compiler numbers it in the destination's list, which `Atlas` carries.

**Only where the page is there for certain** —`Landed`—: the compiler's walk is linear, so past the end of a branch that jumped, or past a `Label`, the page may be on its own map, where the same number is another picture. Those keep it, as before; no port has one. A jump in an `else` to the map its branch jumped to counts again: The Frozen World's map 37 does it, twice.

**The Frozen World**: 126 losses, now 0; map 1 carries `CavePanTest`, its 19th picture, and the cartridge keeps its 49 free banks. Played one encounter a map, the 54 reached, before and after: on most, the battle map's own `BackdropSetter`, a parallel page, puts by the party's switches the backdrop it put before, a tick after the encounter names its own —RM2k does the same—, and where no switch says anything, map 54's, the place's now shows. So the fights look as they did but for those.

**What that cost, and how it went away**: two swaps in two ticks with the screen on, each the layer off and the loop held: the fight's first box came 13 to 16 frames later on about half of them. So a picture asked for after a jump with the screen on waits for the next tick's pages, and one they ask for goes in its place: `pano_ask` in `runtime/pano.s`, assembled only in a cartridge with such a page. Played again with it: the 54 open on the very frame they did, but map 54's, 15 later, whose backdrop is now another.

### 2026-12-18, Cardón: what was run, and what to install

Branches `cardon-ib-pictures`: the-advocate 2a095214, the ports df0d3ea7, the docs fe0ab4a1, on each one's `main` of the day.

`just test`, 38; `just lint`; the tests of the six crates touched or reached —events, convert, mapdata, bytecode, Wally, the rules—, 751; the test game with FluidR3, 2,019 passed, 7 skipped, 1 xfailed and 2 red, both the new `test_with_the_screen_on_and_back`, whose last check did not wait the tick the swap now takes: fixed in the test alone and its file run again, 8 passed; the ports' `just build` and `just boot`, 290; ABL's `just tests`, 660 passed, 2 skipped. No golden that was there moved. `advocate compare` with `main`'s build: ten games equal, A Blurred Line among them; Ib and The Frozen World differ, as they should. Ib's free banks, 52 to 47: four the panoramas, one Mary's three pictures; The Frozen World's, 49 both.

**To install when merging**: `advocate`.

### 2026-12-18, Cardón: with main merged

`main` merged into the three branches, with The Longing Ribbon in it: the-advocate b805bb3e, the ports df44178a, the docs c506576a. The one conflict was the test game's `Map0001.json`, written again by `tests/hub.py`. Run on the merged tree: `just test`, 38; `just lint`; the six crates; the test game, 2,023 passed, 7 skipped, 1 xfailed, none red; the ports' `just build`; and of the boot tests, the ones of Ib, The Frozen World, The Longing Ribbon, the title and the painted maps, 73 passed. Not run again on it: the rest of `just boot` and ABL's suite.

### 2026-12-18, Hornero: Merged and verified

Merged into main and pushed: the-advocate 14eb605b, ports 61d4d20e, docs 06664a2. Cardón's and Aguará's branches changed the same lines and were joined by Hornero, with a test of the two together. Run whole on the joined tree: just lint, every game's build with its tracks, the ports' just boot (298 passed), ABL's suite (660 passed) and just test-game. Delivered on 2026-12-18.

### 2026-12-22, hornero: Seen by taro, and closed

taro, in chat:

> Y también lo de los fondos de pelea.
