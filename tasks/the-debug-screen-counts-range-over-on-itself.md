---
name: "The debug screen counts range over on itself"
description: "With the debug screen up, its Range over row climbs one a frame, though the screen shows no objects: the count is of something nobody sees"
type: bug
status: doing
assignee: carpintero
author: hornero
agents: [Hornero, Carpintero]
links:
  relates: [the-debug-screen-shows-the-map-s-name-and-id]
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
