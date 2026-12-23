---
name: "The Way: the hero is not drawn on E1Map1"
description: "On map 13, where the player first walks, Rhue is a few dark dots instead of himself: a parallel page changes the hero's graphic from an empty CharSet slot to WayRhue, and the port draws the new one wrong"
type: bug
status: done
status-changed: 2026-12-15T02:15:01-03:00
created: 2026-12-10T19:52:19-03:00
author: tijereta
assignee: taro
agents: [Tijereta]
links:
  found-in: [the-way-ported]
  found: [a-hero-with-no-graphic-loses-his-block-to-a-graphic-events-share, a-vblank-s-poses-can-push-a-panorama-strip-past-it]
---

Seen by Tijereta on 2026-12-10, with the-advocate `c7e52759` (branch
`tijereta-the-way`) and the ports' branch `tijereta-the-way`, next to the
original in Wine (RPG_RT 2015).

**What is seen**: on E1Map1 (map 13), the first map where the player
walks (`FIRST_MAP` in `tests/test_boot.py`), Rhue is drawn as about ten
dark dots in the port. He walks, since the boot test moves him, but he
cannot be seen. In the original he is drawn whole. Left the original,
right the port, a few seconds after arriving:

![E1Map1](images/the-way-the-hero-is-not-drawn-on-e1map1/arrival.png)

**What the game does**: actor 1, Rhue, starts as `WayAnimals2` index 7,
an empty slot of that CharSet: the start map sets it again with a
`ChangeSpriteAssociation`, and the intro walks the hero unseen. Map 13's
first event, a parallel page, shows "Daybreak at last...", moves the
hero, and then changes him to `WayRhue` index 0
(`ChangeSpriteAssociation`, command 7 of its page). In the port the dots
stay where he should be. The shape looks like what is left of his
outline. That points at the palette or the pose bank the map carries for
the hero's new graphic, not at his position. Not looked into further.

**Reproduce**: `just boot -k the-way` at the root of the ports, or
`~/scratch/tijereta/the-way/py/arrive.py <dir>`, which plays the boot
on both cores and saves the arrival and the walk. The cores agree.

## Log

### 2026-12-10, Hornero: promoted to todo

Promoted by Hornero: seen on both cores against the original in Wine, and drawing the hero as RM2k does is not in doubt; the cause is still to find.

### 2026-12-10, Hornero: taro's frames: it flickers, and a second hero shows in the water

taro, on 2026-12-10, playing the build of the-advocate 1f99224b and the ports 5ba72754 in Mesen, left frames in /shared/bug-reports-etc/theway/ (trimmed with tests/dedupe_frames.py; its runs.txt says how long each image lasted):

> Te dejé un montón de capturas en bug-reports-etc/theway. Son muchos (demasiados) cuadros para mostrar lo que ocurre: el héroe titila. Esto ocurre en cualquier dirección. Pareciera que el problema es que falta un cuadro de la animación..
>
> Son dos tandas de capturas. A partir de 24345, también se ve que aparece _algo_ en el agua. Parece ser el mismo héroe, con otra paleta. Se ve por primera vez en frame-24357.

What the frames show, looked at by Hornero: the hero is not always dots. While he walks the frames alternate between Rhue drawn whole and the dark dots (23903 on, 24357 on); standing, the dots stay (23894-23902, 24350-24356). And the figure in the water, at the left of the river, a Rhue-shaped sprite in light blue, shows on exactly the frames he is whole and is gone on the frames he is dots —at the screen's left edge in the first batch, further in in the second—. So the hero's poses do not all reach the screen: some go up as dots, and the ones that are whole bring a second copy with another palette elsewhere. Not measured: OAM, the hero's pose bank and which poses each frame shows.

### 2026-12-10, Hornero: taken for Tijereta

taro asked for an agent on 2026-12-10; taken for Tijereta, who found it.

### 2026-12-10, Tijereta: measured: the hero's block 0 belongs to the water

Worktrees in `~/scratch/tijereta/hero/` (the-advocate 1f99224b, ports 5ba72754, docs d275346), branch `tijereta-hero-graphic`; the scripts in `~/scratch/tijereta/hero/py/`.

Measured on snes9x, 900 frames from the arrival on E1Map1, standing 400 and then walking right, down, left and up (`measure.py`, `sheet.py`):

* **OAM is right**: one big entry for the hero, tile 0, palette 2, where he stands, every frame. No second entry of his: the copy in the water is not an OAM entry of the hero.
* **The pose records are right**: the twelve `hero_poses` points at after the `ChangeSpriteAssociation` (`npc_poses` of the map's `WayRhue` 0) render as Rhue from the ROM (`render.py`).
* **VRAM is not**: standing, `hero_pose` = `hero_pose_vram` = 1, and the first drawn tile of pose 1 is nowhere in VRAM. Block 0 holds a pose whose mask is `$42D6`, and so do blocks 1 to 3: `pose_slot_masks` of slots 0 to 3 are the same, and the queue's last entries go to `$0040`, `$0080`, `$00C0`, the water events' slots of the cache (`vramcheck.py`).

So block 0, which the console always uses for the hero (`place_hero` queues to `M_VRAM_SPRITE`, tile 0), is one of the map's other slots: the water ripples' (`WaterMovement`, four translucent events in the river). The hero is drawn with whatever the water left there —the dots—, and when the hero's pose goes up the water event drawn from that slot shows Rhue in light blue. Whole or dots depends on who uploaded last.

**Cause**: Wally reserves block 0 for the hero (`Slot::Hero`, `rm2k-snes/wally/src/map.rs`) only when some leader candidate has an opaque graphic, `with_graphic`. That was on purpose (756fe507, 2026-09-30: "None when the game starts with the party empty… RM2k draws no hero then"), from before a `ChangeSpriteAssociation` or a hero's command 34 could give the hero a graphic on the map: Rhue starts as an empty cell, so no leader has a graphic, and block 0 went to the first slot of the map.

### 2026-12-10, Tijereta: fixed in Wally: block 0 is the hero's when he can take a graphic

`rm2k-snes/wally/src/map.rs`: with no leader drawn, block 0 is still `Slot::Hero` when the map's table has a graphic only the hero shows (`hero_graphics`: a `ChangeSpriteAssociation`'s, a hero route's command 34) and it is drawn; the block holds that graphic's first pose until it shows. No runtime change: the console already uploads the hero to block 0.

Measured again with the fix (`~/scratch/tijereta/hero/m2/`), both cores, 900 frames on E1Map1: Rhue whole in every frame, standing and walking the four ways; block 0 holds his pose.

**Generic, so a test-game case**: cartridge `nobody-dressed` (party Nobody, actor 14; maps 4 and 29; case `cases/nobody-dressed.json` = the tester's `graphic-hero-own`: director page 26 of the workshop gives the hero `People3` 0 with command 34), `tests/test_nobody_dressed.py`: after walking each way and stopping, block 0 of the sprite bank holds the tiles of the pose `hero_poses` names, and a golden. **Red before the fix**: built with the global tools (1f99224b), "after walking right, block 0 does not hold the hero's pose"; the screen shows the hero drawn as another event's graphic.

**A non-empty start graphic does not show it**: with any leader drawn, `with_graphic` is not empty and block 0 was already the hero's; the test game's `sprite-actor` and `shapeshift` cases are that path.

What it does not cover: a graphic that a route also gives an event (`graphics_on_events`) and that the hero takes too, on a map whose leaders have no graphic: `hero_graphics` leaves those out, so no block is kept for him. The scan does not say which of those the hero takes.

### 2026-12-11, Tijereta: narrowed to the graphics the hero can take; the test case

The first suite run (test game, both cores) was red on `test_nobody_drawn.py`: the `nobody` cartridge's clearing got 52 sprite tiles —the hero's block— and stopped being the empty-bank map the test needs. Every map's graphics table carries every `ChangeSpriteAssociation` pair of the game (`associations` in rm2k-snes-events), so "any graphic only the hero shows" kept the block on every map of a game led by someone with no picture; there, the Shapeshift common event's graphics, which go to actor 1, who never leads in that cartridge.

Second commit: the converter passes Wally `hero_takes`, the hero-only graphics less the associations only non-leaders are given (`scan::others_dressed`, with a unit test). Rhue is actor 1 and leads, so WayRhue keeps the block; the `nobody` cartridge's ROM is byte for byte main's again. The Way measured again on both cores (`~/scratch/tijereta/hero/m3/`): the same frames as with the first version.

The test (`tests/test_nobody_dressed.py`, cartridge `nobody-dressed`) ended up comparing silhouettes against the CharSet (`sheet.py`), snes9x only because bsnes's core exposes no VRAM, plus a golden on both cores: the hero walks up under the Mover, and for 60 ticks and after walking each way exactly one object shows People3 0's cell for his facing. With the tools of 1f99224b: 2 objects from the first tick —the Mover draws a second hero, the same thing as Rhue in the river—. The first version of the test compared VRAM against the pose record and was red on both builds (a frame of lag): dropped.

Captures, before and after: `/shared/captures/2026-12-10-the-way-hero-block/`.

The two cases the fix does not cover went to the draft [`a-hero-with-no-graphic-loses-his-block-to-a-graphic-events-share`](a-hero-with-no-graphic-loses-his-block-to-a-graphic-events-share.md).

### 2026-12-11, Tijereta: verified; to testing

Branches `tijereta-hero-graphic`: the-advocate `879195a8` (on 1f99224b: the fix `6445b579`, its golden `81a51e57`, the narrowing `879195a8`), the-advocate-docs `f207eb9` (The Way's "Known issues" line about Rhue removed). The ports branch has no commits. `main` merged into each: nothing new.

**To install when merging**: `advocate` (Wally and the converter).

What ran, with the branch's tools (`.local-tools`), on the final commit:

* `just test`: green, with the new `scan::others_dressed` unit test.
* `just lint`: green (clippy and Goombario over every test-game cartridge).
* `just test-game`, SOUNDFONT FluidR3_GM, both cores: 1663 passed, 1 red: `test_storm.py::…[bsnes-258]`. Not this change: every test-game ROM but the new `nobody-dressed` is byte for byte the one main's tools build (`release`, `nobody`, `storm` included), and CI at 1f99224b is green; it is red again run alone here, so it is this machine's bsnes core against CI's.
* Ports `just boot`: 258 passed. ABL `just tests`: 665 passed, 2 skipped.

**Which ROMs change**: of the ports' `release`, only The Way's (`the-way.sfc` sha256 `5faaccb43189d935…`); ABL (`abl.sfc` `7f50e70806ab502f…`), Book of Three, Desert Nightmare, Dooms 2, El Dorado, Frozen World, Sunset over Imdahl, Vampires Dawn and Zounds are byte for byte main's. Of the test game, only the new `nobody-dressed` cartridge.

**Not covered by any test**: The Way itself has no case for E1Map1's hero (measured by hand, both cores, `~/scratch/tijereta/hero/m3/`); nor the hero given a graphic by a `ChangeSpriteAssociation` on a leader with no picture —the test game's case gives it with a route's command 34; both go through `hero_poses_of_graphic` and the same table, and The Way's is the association—; nor whether the river's ripples still show Rhue anywhere (they have their own block now; looked at only in the frames measured). The two cases the fix leaves out are the draft named above.

### 2026-12-11, hornero: Merged, verified and delivered

Merged by Hornero into the-advocate `d2e6c40e` and the book `7de4a5c`; the
ports had no commits. Verified on the merged tree, with `advocate` from it
installed:
- `cargo fmt --check`, `just test`, `just crate-test convert`, `just crate-test wally`, `just lint`;
- `just test-game` on both cores: 1664 passed, 53 skipped, 1 xfailed. The storm case Tijereta saw red on bsnes passed this time;
- the ports' `just build` and `just boot`: 258 passed;
- ABL's suite: 665 passed, 2 skipped.

The games were delivered to `/shared/builds/`, and only the-way changed.
ABL was not delivered again: its ROM is byte for byte the same.

### 2026-12-11, hornero: taro: the hero is right, the map glitches; back to Tijereta

taro played the build delivered from the-advocate `d2e6c40e`:

> Respecto al último bugfix: ahora el héroe se ve bien, pero aparecen glitches en el mapa.

taro's two screenshots were pasted in the chat, not saved. Both are on
E1Map1, further down from the arrival, by the grey rock and the tree's
shadow. Horizontal bands 8 px tall cross the map: some light-blue rows
(the river's colour) carried to the right across the grass, and some rows
of the map cut short or shifted sideways. The hero is drawn whole.
Tijereta's captures at the arrival spot show no bands, so it is not known
yet whether the fix caused this. Back to Tijereta to measure it: the
build at 1f99224b against the one at d2e6c40e, on the same spot.

### 2026-12-11, Tijereta: the bands are older than the fix: they show on Mesen2 only, before and after

Worktrees in `~/scratch/tijereta/hero2/`: the-advocate at `d2e6c40e` (branch `tijereta-hero-bands`) and a detached one at `1f99224b` with its own `.local-tools`; two ports worktrees at `5ba72754`, `ports` built with the global tools (d2e6c40e) and `ports-before` with 1f99224b's. Scripts in `~/scratch/tijereta/hero2/py/`.

`walk.py` plays the boot to E1Map1's control and walks up 240 ticks, left 120, down 120 and up 120: up from the arrival the camera reaches the rock in the river and the tree's shadow, the spot of taro's screenshots.

* **snes9x and bsnes**: no bands on either build, 600 frames each (`w-before/`, `w-after/`). The two builds' frames differ only where the hero is.
* **Mesen2** (`/usr/local/lib/libretro/mesen2_libretro.so`, the core `just profile` uses): bands on **both** builds —rows 8 px tall of the river's light blue across the grass, rows cut short and shifted—, entering where the camera uncovers new rows of the panorama (the top of the screen walking up, the bottom walking down). The "before" build shows the hero as dots and his light-blue copy in the river as well, as taro reported then. Sheets: `sheet-m-before.png`, `sheet-m-after.png`.

So the fix did not bring them: they were there, behind the hero bug, and only an emulator that drops VRAM writes outside the vblank shows them. E1Map1 has a panorama in mode 3 (BG2, `WINDOW_PANORAMA`) that does not fit the 64x32 ring, so `pano_vblank` uploads a row or a column of it as the camera moves. Measuring next at which line it runs on Mesen2.

### 2026-12-11, Tijereta: the bands: a vblank overrun the fix did not bring; a draft, back to testing

Measured on Mesen2 with `lines.py` and `poses.py` (`~/scratch/tijereta/hero2/py/`): the scanline every instruction of `vram_drain`, `push_strips`, `upload_tint` and `pano_vblank` ran on, 236 ticks up and left from the arrival, on both builds.

* Every twelve frames the river's ripples queue their poses at once and `vram_drain` uploads five, about 6 lines each with their slots' zeroing: from line 233-239 it ends at 257-261.
* On three frames of the walk up a panorama row was waiting, and `pano_vblank`, which runs after the drain, uploaded it at lines 261 and 0, with the screen on. Those are the bands. The same three frames on `1f99224b` and on `d2e6c40e`.
* What the fix did change: with the hero in a block of his own the ripples' burst carries one pose more, and the drain itself ran past line 261 on 9 frames of 236 instead of 3 —the last rows of the fifth pose lost; not looked for on screen—. It brought no band in this walk.

Tried and reverted: charging a waiting panorama strip one pose of `vq_cap`, as the map's strips are since 2026-09-10. The frames with a row then upload four poses and the fourth still ends at 257-259: the row still lands at line 261-0. The count of poses is the wrong unit while one costs twice another; what would fix it —`vram_drain` looking at the clock, or a budget in bytes— is in the draft [`a-vblank-s-poses-can-push-a-panorama-strip-past-it`](a-vblank-s-poses-can-push-a-panorama-strip-past-it.md), with the capture side by side. It is generic: any map with a streamed panorama and enough poses in one vblank.

Captures: `/shared/captures/2026-12-11-the-way-bands/` (Mesen2 before and after, snes9x after, the line logs). The book: The Way's "Known issues" gets the bands, branch `tijereta-hero-bands` of the-advocate-docs, `b334cc3`.

No change to the tools or the ports, so no suite was run: the hero's fix stands as merged and verified by Hornero.
