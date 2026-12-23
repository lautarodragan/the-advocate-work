---
name: "The debug screen counts range over on itself"
description: "With the debug screen up, its Range over row climbs one a frame, though the screen shows no objects: the count is of something nobody sees"
type: bug
status: done
status-changed: 2026-12-10T23:06:34-03:00
created: 2026-12-10T19:48:36-03:00
assignee: taro
author: hornero
agents: [Hornero, Carpintero]
links:
  relates: [the-debug-screen-shows-the-map-s-name-and-id]
  found: [a-battle-over-a-crowded-map-counts-range-over]
---

taro, on 2026-12-10, playing Vampires Dawn:

> parece que el mismo mapa de debug está pasándose, al menos en Vampires Dawn. El Range Over sube, por una cantidad inconsistente, cada vez que apreto arriba/abajo en el menú. Pasa incluso si estoy en el último elemento de la lista, y nada cambia en pantalla.
>
> Lo que sube parece estar relacionado con cuánto tiempo espero antes de mover el cursor, aunque tal vez eso simplemente sea que mover el cursor actualiza la pantalla, y el contador está subiendo constantemente.
>
> En la pantalla de debug no parece haber nada en la capa de objetos. Solo usa bg1 y bg2, por lo que veo en Mesen.
>
> Si dejo la tecla "abajo" apretada, sin levantarla, y avanzo cuadro-por-cuadro, el contador sube consistentemente de a 4, cada 4 cuadros, así que supongo que sumamos un `Range over` por cuadro.
>
> No es necesariamente algo que está mal, pero podés chequearlo?

What the code says: `dbg_over_count` (runtime/debug_switches.s, since
18e05e7c) is called from the NMI on every frame `STAT77` has bit 6 or 7,
and nothing stops it while the debug screen is up. The screen hides the
objects with `TM` and `TS` (BG1 and BG2 only, `dbg_upload` in
runtime/debug_screen.s), but the PPU evaluates OAM whatever `TM` says, so
whatever OAM and `OBSEL` hold then —the pause menu's, or the map's— can
go over 32 on a line where nothing is drawn. Not measured yet: what OAM
holds, which line goes over, and whether it also counts on the pause
menu and the custom menus.

What to do: measure it, then make the counts mean "the frames a line of
the map lost objects" —not count while a screen that shows no objects is
up, or leave OAM so that no line goes over—, whichever is right once
measured; a case in the test game's debug screen test that the counts stay
still while it is up.

## Log

### 2026-12-10, Hornero: opened, taken for Carpintero

Opened from taro's report; taken for Carpintero, who added the map row to the debug screen.

### 2026-12-10, Carpintero: taken; taro's second report through Hornero

Worktrees in `~/scratch/carpintero/rangeover/{the-advocate,ports,docs}`, on `carpintero-rangeover`, from the-advocate 2f91ccdb, ports b92837e9, docs b2fbbb9.

taro, through Hornero, the same day: the Vampires Dawn map they were on climbs `Range over` constantly too, **without** the debug screen. So the measurement asks two things: on the map, which line goes over and with what —visible characters, or objects parked or hidden that still sit on a line that is evaluated, e.g. a 32-tall object whose Y wraps into lines 0-15—; and on the debug screen, whether the OAM is the same. Over from hidden objects is a runtime bug, since they can cost visible objects their slots on that line; real crowding is a right count, and then only the debug screen's part, if any, is fixed.

What the code says before measuring: the debug screen uploads no OAM and sets no `OBSEL`; the pause menu leaves `OBSEL` 8x8/16x16 and its experience objects, hidden at Y 224, which an 8-tall object keeps off every evaluated line. The test game's `test_the_state_s_page_shows_the_counts_and_a_zeroes_one` holds a count at 123 through a walk on the screen, so there it does not climb.

### 2026-12-10, Carpintero: taro's maps, through Hornero

taro, through Hornero, which maps of Vampires Dawn:

> map 4 (Valnars Haus) is where they measured 4 range over every 4 frames with the debug screen up; map 6 (Klennar) is where it climbs constantly with the debug menu closed too; then they went back to map 4 and confirmed it isn't specific to either map.

(Hornero's relay of taro's words.) So it happens on at least two ordinary maps with nothing visibly crowded: measured there first.

### 2026-12-10, Carpintero: measured: it is Mesen2's line 224, and every OAM hides at Y 224

taro, through Hornero, after the maps: on map 4 they turned switch 4 (Donnerlicht) off —the lightning's light events, Licht1, four on one line— and took the sword and the armour, and it was still 4 range over every 4 frames; events not drawn and many others switched off changed nothing. So the count does not follow the visible events.

Measured with a scratch script (`~/scratch/carpintero/rangeover/measure/vd.py`): Vampires Dawn `release` built with this branch's tools at 2f91ccdb, played to map 4 and to map 6 from their start cells, 120 frames on the map, 120 on the pause menu, 120 with the debug screen up; each frame the `oam` shadow counted with `ppu_objects` against `dbg_range_over`.

| core | map 4 / map 6 | pause menu | debug screen | the OAM's most objects on a line |
|---|---|---|---|---|
| snes9x | 0 | 0 | 0 | 6 |
| bsnes | 0 / 0 | 0 / 0 | 0 / 0 | 6 |
| mesen-s (Mesen2's core) | 120 of 120 | 120 of 120 | 120 of 120 | 6 |

So it is not the map, the menu nor the screen: it is the emulator taro plays on. Mesen2 evaluates the objects on lines 0 to **224** —`RenderScanline` runs while `_scanline < _vblankStartScanline`, 225 without overscan, in `Core/SNES/SnesPpu.cpp`—, and bsnes and ares stop at 223 (`t.y >= vdisp() - 1` in `sfc/ppu/object.cpp`). Line 224's objects would be drawn on line 225, which is not shown. And **every OAM of the runtime hides what it does not use at Y 224** (`$E0`): the map's `oam_hide` (all 128 rows, then the ones the frame uses written over), the pause menu's `menu_oam_hide`, the custom menus' `cm_oam`, the skills screen, the shop's party (`ti_party_oam`, from the converter). So on Mesen2 some hundred objects are in range on line 224 every frame, on every map and every screen. The debug screen uploads no OAM: it keeps the pause menu's, hidden at 224 too. Whether the console evaluates line 224 is not measured: the FX Pak is not reachable.

What it costs: nothing visible —line 224 draws nothing, so no visible object loses its slot to them—, but the count means nothing on Mesen2, and on line 224 a real object that reaches the bottom shares it with a hundred hidden ones. The fix is to hide where no emulator evaluates: a hidden 8x8 object at Y 240 covers 240-247, off every evaluated line and without wrapping, and where the small size is 32 tall —the custom menus and the skills screen— no Y does both (224 is evaluated and 225-255 wrap into the top), so there the hidden objects go off the left edge, X -128 with the ninth bit set.

### 2026-12-10, Carpintero: fixed: hidden objects off every evaluated line

A correction to the entry above: the skills screen sets no `OBSEL` —it keeps the pause menu's, 8x8—; it goes off the left edge like the custom menus anyway, since it has no visible object and that holds for any size.

#### The test, red first

`test_the_counts_stay_still_where_nothing_crowds`, in the test game's `tests/test_debug_screen.py`, on both cores: on the outfitter's map, its pause menu and the debug screen, no line of the `oam` shadow goes over by Mesen2's rules —`ppu_objects` learned `FLAGGED_LINES`, 0 to 224; `per_line` takes `lines=`—, and the counts do not move over 120 frames of the screen. Red at 2f91ccdb on both cores: `(224, 125 objects, 35 slivers)` on the map. Green after the fix. It asks the shadow and not the counts alone because on bsnes and snes9x the counts never moved: the emulators CI runs do not evaluate line 224.

#### The fix (the-advocate, `carpintero-rangeover`)

* Where the small size is 8x8 the hidden objects go to Y 240 (240-247: no evaluated line, no wrap): the map's `oam_hide` —all small now, object 0 too, a leftover from when the hero was written there by hand— and `flush_high`'s pads, small; the pause menu's `MENU_EXP_HIDDEN`; the shop's party, `TI_PARTY_HIDDEN` and the converter's `ti_party_oam` (`emit.rs`).
* Where it is 32 tall —the custom menus' `cm_oam`, OBSEL `$A0`— no Y does both, so off the left edge, X -128 with the ninth bit; and the skills screen the same.
* Cost: nothing per frame and nothing in bank 0. `oam_hide` (bank 1, `FAR`) is the same stores with another constant and lost its last two instructions —Vampires Dawn's tightest bank, bank 1, went from 45 to 50 bytes left—; `cm_oam` grows by one loop of three stores, once per opening, `FAR2`; the skills screen by an `lda`.
* `ppu_objects.py` in the ports' ABL harness mirrors the test game's.
* The book: "The PPU's counts" in `internals/the-pause-menu.md`.

#### Verified on Mesen2's core

`mesen-s_libretro.so`, which is installed here and not in CI:

* Vampires Dawn `release` at this branch, maps 4 and 6, 120 frames each of map, pause menu and debug screen: 0 and 0 everywhere, where it was 120 of 120 (and time over 120 of 120 on map 6) before.
* The test game's `debug` cartridge: map, pause menu, 240 frames of the debug screen, counts at 0. Its `lint` cartridge —the whole game with the debug screen—: the camp, the pause menu, the journal (a custom menu, whose portrait shows) and the skills screen, counts at 0. Not run before the fix on the test game: what it would have shown is the map's 224 line, which the red test above shows.

Scratch scripts in `~/scratch/carpintero/rangeover/measure/` and `mesen/`.

#### Not covered

* Whether the console evaluates line 224: the FX Pak is not reachable. The fix holds either way.
* A battle keeps the map's OAM and shows no objects: on a crowded map its frames would count. From the code, not run: the draft [`a-battle-over-a-crowded-map-counts-range-over`](a-battle-over-a-crowded-map-counts-range-over.md).
* The shop's party and the title on Mesen2: not opened there; both are 8x8 at Y 240 by the same rule as the pause menu.

### 2026-12-10, Carpintero: bsnes's accurate PPU counted too; Y 248, and a test that asked for the bug

The first whole test game run went red on `test_the_state_s_page_reads_the_map_with_three_seeks` (the audited bsnes, accurate PPU): 3 seeks where it asks for 3 + 1. Green on main (da493806), red on this branch, every time. Measured on the audited core, seeks frame by frame after `left` into the state's page:

| | counts before the page | seeks |
|---|---|---|
| main | 77 on the map, 199 on the screen, climbing one a frame | 3 on frame 0, 1 on frame 8 |
| this branch, counts at 0 | 0, still | 3 on frame 0 |
| this branch, counts written 7 | 7, still | 3 on frame 0, 1 on frame 8 |

So **bsnes's accurate PPU counted the hidden objects too** —its `main.cpp` evaluates every line up to 240 and `fetch` raises the flags whatever the line—, and the test's fourth seek, which its comment said was the counts' `0`, was a digit of the climbing count: a birth defect in its golden number. The `0` is in the cache already. The test asks for 3 now, and says why.

And since that PPU goes on evaluating the vblank's lines up to 240 —after the NMI's read, cleared at line 0, so the NMI never sees them, but a later read would—, the hidden 8x8 objects go to **Y 248** (248-255), not 240: the same cost. The comments, `ppu_objects`' docstring and the book say "Mesen2 and bsnes's accurate PPU" now; the cores CI runs —the libretro bsnes, its fast PPU, and snes9x— do not evaluate line 224.

### 2026-12-10, Carpintero: verified; to testing

Branches, all `carpintero-rangeover`, with main merged: the-advocate d071b94c (main da493806), ports 7eb66f01 (main 9058fa0d), docs a3782e5 (main cfb8caa).

What was run on the merged tree, with this branch's `advocate` (`just install-local .local-tools advocate`):

* `just test` (31 passed), `just crate-test mapdata`, `just lint`: green.
* The test game, `just test` in `test-game/` with `SOUNDFONT` FluidR3_GM, both cores and the audited one: 1661 passed, 52 skipped, 1 xfailed.
* ABL's `just tests`: 665 passed, 2 skipped. `abl.sfc` sha256 `7f50e708…16b34b5`. No golden changed: nothing hidden is drawn.
* The ports' `just boot`, every game built: 258 passed.
* On the Mesen-S core, at Y 248: Vampires Dawn maps 4 and 6 —map, pause menu, debug screen—, and the test game's map, pause menu, debug screen, journal and skills screen: the counts at 0.

When merging: `just install advocate` (the runtime, and `emit.rs` for the shop's party table).

### 2026-12-10, Hornero: merged and delivered

Merged on the-advocate 1f99224b, ports 5ba72754, docs d275346. Verified on the merged tree: crate-test mapdata, just test 31, just lint, test game 1661 passed 52 skipped 1 xfailed, ports build and boot 258, ABL 665 passed 2 skipped. Every game and ABL delivered. taro saw it climb in Mednafen's faust core too, on the build before this: faust evaluates line 224 as well (ppu_common.inc fetches sprites on every line out of the vblank, which starts at 225), so the fix covers it; not run in Mednafen here.

### 2026-12-10, Hornero: done, by taro

taro confirmed it in Mesen on the delivered build and closed it on 2026-12-10.
