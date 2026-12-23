---
name: "Names still in Spanish in the code"
description: "Since 2026-10-12 everything goes in English, but the VRAM layouts are still VENTANA_FONDO, VENTANA_ENCIMA, VENTANA_AMBOS…, their regions `ventana` and `encima`, the `.nuevo` temporary files, and some comments cite tests, routines and tasks by their old Spanish names"
type: refactor
status: done
status-changed: 2026-12-10T23:02:39-03:00
created: 2026-12-06T00:34:16-03:00
assignee: taro
author: taro
agents: [Hornero, Aguará]
links:
  relates: [the-runtime-cites-events-py-a-file-of-abl-s-harness]
  found: [two-a-press-guards-lost-their-tests-with-abl-s-stones]
---

taro, on 2026-12-06, in the chat: "me pareció ver que aún queda alguna
que otra cosa en castellano en el código". Searched by Hornero that day
on the-advocate 206750ce and the ports 31bc8e74 —function words and
Spanish fragments inside identifiers, the games' data and taro's quoted
words left out—.

## What is left

**In the-advocate:**

* The VRAM layouts' names, `rm2k-snes/mapdata/src/vram.rs`:
  `VENTANA`, `VENTANA_FONDO`, `VENTANA_SPRITE`, `VENTANA_AMBOS`,
  `VENTANA_FONDO_TECHO`, `VENTANA_ENCIMA`, `VENTANA_PANORAMA`,
  `VENTANA_PANORAMA_M1`, `VENTANA_PANORAMA_FONDO`,
  `VENTANA_PANORAMA_FONDO_SPRITE`, `VENTANA_PANORAMA_FONDO_TECHO`,
  `VENTANA_PINTADA`, which reach the runtime as `LAYOUT_VENTANA_*`
  (`boot.s:885`, `far_ram.s:878`, `map_window.s:208`, `vblank.s:799`,
  `load_graphics.s:647`); its regions `"ventana"`, `"ventana_map"` and
  `"encima"` (`vram.rs:674-693`, `record.rs:2293`, `maps.rs:1853`), and
  `"fondo"` in `convert/src/maps.rs:1233`.
* The temporary files `<x>.nuevo` (`convert/src/convert.rs:2236`,
  `rm2k-snes-audio/src/tracks.rs:619`).
* Comments citing old names: `test_encima` and `snes-encima`
  (`emit/header.rs:327-328`, `far_ram.s:801`), `snes-ventana`
  (`messages.s:251`), `color_del_valor_nuevo` (`equipment_screen.s:638`),
  `test_la_a_que_cierra_el_…` (`event_pages.s:730`),
  `test_con_a_y_una_direccion_la_piedra_sale_…`
  (`interpreter_keys_and_waits.s:41`), `dibujo_del_salto`
  (`low_ram.s:630`), `ranura_ofs` (`save_game.s:292`), and the fields
  `eq_arriba` and `ti_arriba` (`equipment_screen.s:34`, `shop.s:20`).
  `VAR_RANURA_MAX in events.py` (`variables.s:47`) is
  `the-runtime-cites-events-py-a-file-of-abl-s-harness`'s.
* `rm2k-snes-audio/src/relief.rs:9`: a paragraph in Spanish.

**In the ports:** two comments citing tasks by their old Spanish file
names (`tests/test_painted.py:38`, `abl/tests/abl/test_debug_map.py:644`):
`RENAMES.md` here gives the new ones.

**Not to touch:** the games' own text (Zounds' "Piedra", "Arriba del
Cuartito", RM2k's "Objeto"…), taro's words quoted in Spanish with their
translation, and the `RENAMES.md` tables.

## How

A rename, mechanical: the ROMs byte for byte the same on every cartridge
(the symbols' names change in the `.dbg`, not the bytes), and its old
names added to the-advocate's rename tables. A cited name that no longer
exists is replaced by the current one, found with `git log -S`.
`vram.rs` and `veil.s` are being touched by
`a-veil-over-mode-1-the-layer-above-in-bg2`: this waits for its merge.

## Log

### 2026-12-06, Hornero: opened, queued behind the veil's merge

- 2026-12-06, Hornero: the veil is merged (the-advocate `4f121c77`, ports `9c7c1bca`); taken for Aguará.

### 2026-12-06, Aguará: started; the sweep beyond the list

Worktrees: the-advocate `4f121c77` and the ports `9c7c1bca`, branch
`aguara-spanish-names` in both. The baseline for the byte-for-byte proof
is built first with the tools of `4f121c77` installed locally: the test
game's cartridges (with `release`'s MSU-1 tracks), every ABL cartridge and
every other port's.

What the sweep found beyond the list (identifiers with Spanish words and
Spanish fragments in the tools and the runtime, the games' text and taro's
quotes left out):

* Adeleine's images in `build/<cartridge>/adeleine/` are named
  `<map>-fondo.png`, `<map>-encima.png`, `<map>-agua-N.png` and
  `<map>-animado-N.png` (`convert/src/maps.rs`, its `family`), and
  `record.rs`'s `FAMILIES` carries `agua` and `animado` only for a
  comment of the `.inc`; the "need the MSU-1" screen is written as
  `sin-msu.png` (`convert.rs`); and `vram.rs` names a piece `"mapa"`.
* The SPC700 driver's labels, `espera`, `no_puntero`, `bloque`, `terna`
  (`rm2k-snes-audio/src/spc700.rs`), with a comment saying they are in
  Spanish on purpose: it is from 2026-09-29, before the move to English.
  And a `.dbg` fixture in `cartridge/src/dbg.rs` names a symbol `espera`.
* More comment fields of the borrowed scratch space: `eq_eligiendo`,
  `eq_elegido`, `eq_suma` (`equipment_screen.s`), `ti_modo`,
  `ti_resaludo`, `ti_elegido` (`shop.s`).
* More comments citing old names: `snes-anclada`, `snes-cerrar`,
  `snes-caminando` (`messages.s`, `boot.s`, `chipset_animation.s`),
  `gotas_en_oam` in `snes_expect.py` (`rain.s`), `vel_por_ev`
  (`event_pages.s`), `BANCO_DE_DATOS` (`main.s`), `ESPERA_CORTA`
  (`music.s`).
* `relief.rs:9` is taro's words quoted with their translation: left as
  it is. `PASO_POR_VELOCIDAD` and `RUTA_DIAGONALES` (`bank1.s`) are, like
  `VAR_RANURA_MAX`, citations of `events.py`: the other task's.

### 2026-12-06, Aguará: the renames, byte for byte

#### What changed

* the-advocate `364732bd`, the mechanical commit: the layouts take the
  veil's shape, the old name word for word —`WINDOW`, `WINDOW_BG`,
  `WINDOW_SPRITE`, `WINDOW_BOTH`, `WINDOW_BG_CEILING`, `WINDOW_ABOVE`,
  `WINDOW_PANORAMA`, `WINDOW_PANORAMA_M1`, `WINDOW_PANORAMA_BG`,
  `WINDOW_PANORAMA_BG_SPRITE`, `WINDOW_PANORAMA_BG_CEILING`,
  `WINDOW_PAINTED`—, `FONDO` as `BG` and `TECHO` as `CEILING` as their
  Rust constants already said; the pieces `above`, `window`,
  `window_map`, `map`; Adeleine's images `background`, `above`, `water`,
  `animated`; `msu-missing.png`; `.new`; the driver's labels `wait`,
  `no_pointer`, `block`, `triple`; the comment fields `eq_choosing`,
  `eq_chosen`, `eq_top`, `eq_sum`, `ti_mode`, `ti_regreeted`,
  `ti_chosen`, `ti_top`, and `route_ev`'s `+10 step`. In
  `.git-blame-ignore-revs` (`421c76a9`).
* the-advocate `1f465d4b`, the judgement commit: the comments that cited
  old names point at what exists today, or say it is gone (its message
  lists each).
* the ports `f95a3a26` (two task citations and a layout in comments) and
  `72cdcf2d` (`RENAMES.md`, a section "2026-12-06: the last names in
  Spanish in the-advocate"; the-advocate has no table of its own: the
  ports' "Names the tools read and write (in the-advocate)" is where they
  have gone).
* the book, branch `aguara-spanish-names`: `68f542b` (`VENTANA_PINTADA` in
  `internals/vram.md`) and `b69e8cf` (`internals/the-msu-file.md` quoted
  the converter's log in Spanish; the end screen's divergence cited
  `ventana.py`). The research pages keep the old names: snapshots.

#### How it was measured

`~/scratch/aguara/spanish/build-all.sh` builds, with the worktree's
`.local-tools`, the test game's cartridges (`just build` in `test-game/`,
FluidR3, `release` with its four tracks), ABL's (`just build` in `abl/`,
`release` with its 106 tracks) and the other eight ports' (`just build` at
the root, without tracks); `manifest.sh` takes the sha256 of every `.sfc`,
`.msu` and `.pcm` and copies every `.inc`. Run with the tools of
`4f121c77`, then the build folders moved aside, the tools of `364732bd`
installed and everything built again from empty folders (every track
written again: "4 made", "106 made"):

* 148 files, `.sfc`, `.msu` and `.pcm`, byte for byte equal (`diff` of
  the two `sha256.txt`).
* The `.inc` differ only in `; VRAM of agua` / `animado`, now `water` /
  `animated`.
* Adeleine's images, every port, the same bytes under the new names; the
  "needs the MSU-1" screen too.
* Built again with the final tools (`1f465d4b`, the comments) by the
  suites below: the same 148 files byte for byte equal to the baseline;
  the `.inc` now differ also in the header's comment on `HERO_PRIORITY`.

### 2026-12-06, Aguará: the suites, and what is left

On the branch, with `just install-local .local-tools advocate` of
`1f465d4b` (logs in `~/scratch/aguara/spanish/suite-logs/`):

* `just crate-test` of `mapdata`, `convert`, `rm2k-snes-audio`,
  `cartridge`, `events`: green. `project` red on the first run: the
  mechanical commit had turned the test's missing key `rom.nombre` into
  `rom.name`, which the fixture has; `e420e089` asks for `rom.subtitle`
  instead, and it is green.
* `just test`: 31 passed.
* `SOUNDFONT=…/FluidR3_GM.sf2 just lint` (fmt, clippy, Goombario over
  every cartridge): green.
* `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`: 1575 passed, 52 skipped,
  1 xfailed.
* The ports, `just build` and `just boot`: 234 passed.
* ABL, `just tests` from `abl/`: 664 passed, 2 skipped.

When merging: `just install advocate`. The book's branch has two commits
and touches no link.

**Left as it is, on purpose**: `relief.rs` (taro's words with their
translation); the games' text and asset names (`Zounds_Notas_Fondo`, the
battle commands' "Técnica" and "Objeto" in a test); the cache key test's
`b"capas"`, whose hash is pinned; the historical notes that say a Spanish
name "lived here" (`ev_actual`, `ruta_salto_dx`, `pintar`); the research
pages of the book, snapshots. `PASO_POR_VELOCIDAD`, `RUTA_DIAGONALES` and
`VAR_RANURA_MAX` are
[`the-runtime-cites-events-py-a-file-of-abl-s-harness`](the-runtime-cites-events-py-a-file-of-abl-s-harness.md)'s.

**Found and not fixed**: two guards of the runtime lost their tests when
ABL's stones' map left on 2026-11-30, which the comments now say:
[`two-a-press-guards-lost-their-tests-with-abl-s-stones`](two-a-press-guards-lost-their-tests-with-abl-s-stones.md),
a draft.
- 2026-12-06, Hornero: merged into the four repos; each merged tree is
  identical to Aguará's verified branch (main had not moved). With
  `advocate` installed globally from the merge: `just crate-test
  project`, `just test` and the ports' `just build`, green. To testing.
