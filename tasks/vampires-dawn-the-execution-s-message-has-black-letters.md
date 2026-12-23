---
name: "Vampires Dawn: the execution's message has black letters"
description: "With the Mayor's box up at the execution on Shannar Hinrichtung (map 57), six tiles of its last line draw black: their tilemap entries carry palette 1 where the rest of the box carries 0. taro left a Mesen savestate on the frame"
type: bug
status: done
status-changed: 2026-12-08T19:08:24-03:00
created: 2026-12-08T01:59:40-03:00
assignee: taro
author: taro
agents: [Hornero, Calandria]
links:
  relates: [vampires-dawn-the-execution-s-crowd-vanishes-under-a-message]
---

Split by Hornero, on 2026-12-08, out of
[`vampires-dawn-the-execution-s-crowd-vanishes-under-a-message`](vampires-dawn-the-execution-s-crowd-vanishes-under-a-message.md).
Calandria could not reproduce the letters there. taro then left, in
`/shared/bug-reports-etc/vampires-dawn/2026-12-07-shannar-new-bugs/Shannar Hinrichtung Execution/`:

- `vampires-dawn_3.mss`, a Mesen savestate on the very frame;
- `vampires-dawn_001.png`, the screen;
- `tilemap_layer2.png`, Mesen's Tilemap Viewer export of the box's layer.

taro, in the chat:

> Agregué un .mss, un savestate de Mesen, [...] justo en el frame que se
> ve que faltan algunos tiles del texto; y tilemap_layer2.png, un export
> del Tilemap Viewer de Mesen, en la capa. En el Tile Viewer, el primer
> tile negro que aparece en el texto tiene dirección $6C50.w. [...] El
> inmediatamente anterior, la parte de arriba de la A, tiene dirección
> $6060.w.
>
> Los seis cuadrados negros tienen palette index 1, el resto de la
> ventana de texto parece tener palette index 0. El último de los tiles
> negros, que corresponde con !!! (tres signos de exclamación), creo que
> debería ser exactamente igual a los siguientes dos (fila 7, columnas 7,
> 8, 9 — 8 y 9 son iguales, creo que 7, el negro, también debería serlo).
>
> Mesen me permite editar el tile en vivo [...], y parece tomar los
> cambios automáticamente en la pantalla, y nada se rompe. infiero de
> ello que deberíamos poder mostrar ese tile correctamente, y que debemos
> tener un bug.

So the glyphs are in VRAM; what is wrong is six tilemap entries, by
palette, and maybe which tile they name (`$6C50` against `$6060` for the
one before).

## Log

### 2026-12-08, Calandria: what taro's state holds: a face's palette left half cleared

Started from the-advocate `916dfa94`, the ports `044760f2` and the book
`bbfb3f8`; the delivered `vampires-dawn.sfc` is byte for byte the one built
from them. The `.mss` is zlib inside, Mesen2's key-value serializer: its
VRAM, WRAM and PPU registers were read with scripts in
`~/scratch/calandria/letters/` (`mss.py`, `parse.py`, `tmap.py`).

* BG2 is the window (tilemap `$7000`, tiles from `$5000`), its two planes
  rows 0–9 and 10–19. On the plane shown, row 7 —the last of the face's
  six rows— has cells 2–7 in palette 1: the six black tiles. On the other
  plane the face's whole block, rows 12–17, cells 2–7, is still palette 1.
  Rows 2–6 of the plane shown are palette 0.
* `MSG_FACE_SHOWN`, `MSG_FACE_DRAW` and `MSG_FACE_PENDING` are all 0: the
  runtime believes the face's side was cleared.
* `$6C50` is the cell's tile, `$5000 + $1C5 * 16`: the right glyph, the
  wrong palette. Nothing of the shades is in it: no BG3 cell is near.

So a previous box had a face on the left, and the clearing step of
`msg_face_vblank` (`face_cells`, `runtime/message_face.s`) wrote the first
five of its twelve rows and lost the other seven, in order: what the
console and Mesen do with VRAM writes after the vblank has ended. The
same class as the brown L of 2026-11-17 on Zounds' ship.

### 2026-12-08, Calandria: measured: the face's cells take nine lines, budgeted as one

Hornero's correction of the same day: the text is BG2, and the shades'
lead is dropped. It agrees with the state: nothing but the face's step
wrote those cells.

On taro's state in Mesen2 (`just mesen2`'s core; `m2rows.py` in
`~/scratch/calandria/letters/`), with `MSG_FACE_SHOWN` poked back to 1 so
the next box clears the left side again: `upload_line` read line 235, the
line's 1920 bytes took until 248, and `face_cells` ran from 248 to 257, its
twelve rows about 0.7 lines each. `LINE_LATEST` (246, `runtime/messages.s`,
from 2026-10-20) gives the face's step "up to one more" line: it was
written when the step was a handful of words. Since 2026-11-17 the step is
twelve DMAs with their set-up, some nine lines, so a line that starts on
244 to 246 leaves the side's last rows past line 261. In the scene that
happens only when the frame is heavy; the bsnes audit over 2,500 ticks of
the scene from map 56 (`audit_scene.py`) lost nothing, which is why it did
not reproduce before.

The fix: `face_cells` cheaper (the DMA's source advances on its own; one
VRAM address a row, from the direct page), and `upload_line` holding a
line whose vblank will write a side's cells to a limit of its own,
measured. The test goes in the test game's probe cartridge.

### 2026-12-08, Calandria: fixed in the runtime, with a test game case red before it

Branch `calandria-letters` in the-advocate:

* `f8611cfc`, the test: the probe cartridge's new case `face-sides` (a
  face on the left, on the right, none) and
  `test-game/tests/test_face_sides.py`, which holds the vblank with
  `VBLANK_STALL` at 0 and 236 to 244 and asks the window's writes to end
  three lines before 261. Red on `916dfa94`: on snes9x and bsnes the face's
  steps ended on the screen's lines 0 to 6 with the stall at 238 to 244.
  No golden: what it asks is the probe's line, and snes9x's picture does
  not show a lost write.
* the fix, `runtime/message_face.s` and `runtime/messages.s`:
  `face_cells` sets its DMA up once (four lines in snes9x, five in bsnes,
  from nine); `upload_line` starts a line whose vblank writes a side only
  up to `LINE_LATEST_FACE`, 239; and the channel's colours, ten lines of
  CPU that were the last step's, are composed on the main loop between two
  of the box's vblanks (`msg_face_fill`, from `msg_pace_tick`), when no
  window is up. Green on both cores, every stall; the test game's box,
  face, message and vblank tests (169) green.

The book: `internals/vram.md` and `internals/cgram.md` say where the side
and the colours go up now, on `calandria-letters` in the-advocate-docs.

The probe cartridge's pictures on bsnes's accurate PPU, before and after,
show no difference: in the test game the rows lost were the plane the
bottom window does not show. The audit counted 4 frames refused before.

### 2026-12-08, Calandria: captures, and the summon's band: the same bug

`/shared/captures/2026-12-08-vd-black-letters/`: taro's screen and the
window's tilemap read from their state, and the summon's "Skeleton
summoned" box before and after on snes9x and bsnes —the band of
`vampires-dawn-a-black-band-in-a-message-after-an-erased-face`, which
Hornero gave me with this one: the same cause, gone with the fix—. A VD
test for it, red before and green after on a throwaway merge with
`aguara-summons`, goes in the ports once main has the summons.

### 2026-12-08, Calandria: merged with main, the chain green; to testing

Merged with main (the-advocate `ba1578f6`, ports `40807a68`, book
`ff7c406`, Aguará's summons). Branches, all `calandria-letters`:
the-advocate `0ad9f544`, ports `b26a8454`, the-advocate-docs `e0b4062`.
To install when merging: `advocate` (runtime only, no Rust changed).

Run on the merged tree with the branch's `.local-tools` (rebuilt after
the merge): `just test` green; `SOUNDFONT=…/FluidR3_GM.sf2 just lint`
green; `just test-game`: 1609 passed, and one red, `test_hub.py`'s list of
`cases/`, which did not know `face-sides`; fixed in `0ad9f544` and the
file run again, green. In the ports, `just build` and `just boot` (250
passed), the summon tests (3 passed) and ABL's `just tests` (665 passed, 2
skipped); `abl.sfc` sha256 `b3171d1c…`.

Not covered: the console's own timing and the FX Pak's hooks, only the
emulators'; the after picture of the execution itself, since taro's state
only replays on its own ROM. A box whose face changes side and whose line
reads 240 to 246 now waits a vblank, and at the ceiling (two) goes up in
forced blank: none of the scenes measured here reached that, but a heavier
map could.

### 2026-12-08, Hornero: merged, verified and delivered

Merged in the-advocate d5f62523, the ports 669d0495 and the book 0caebf5. Verified on the merged tree, with advocate reinstalled: just test, just lint with FluidR3, the ports' just build and just boot, and ABL's just tests, all green. just test-game: 1609 passed, one red, the known pitch-versions flake on bsnes. Delivered to /shared/builds/ for every game and ABL.

### 2026-12-08, Hornero: done, taro's

taro, on 2026-12-08, after playing the build in Mesen:

> podemos cerrar todas estas :D acabo de probar el juego en Mesen. está andando mucho mejor
