---
name: "Vampires Dawn: Klennar's title and the box swap palettes"
description: "With the title and Valnar's box up together, one or the other is drawn in the other's palette 0: on the box's first frame, every other frame through the lightning, and on the box's name once the title goes"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-10T22:53:31-03:00
created: 2026-12-09T21:08:53-03:00
assignee: taro
author: hornero
agents: [Hornero, Calandria]
links:
  found-in: [vampires-dawn-klennar-s-title-shows-for-38-frames]
---

taro, on 2026-12-09, playing the build of the-advocate 83a9a55b and the
ports b6b5ee71 —the one that brought the fix of
[`vampires-dawn-klennar-s-title-shows-for-38-frames`](vampires-dawn-klennar-s-title-shows-for-38-frames.md),
where channel 5 swaps palette 0 between the band and the window in the 15
lines above the lower of the two—, in Mesen, with the frames in
`/shared/bug-reports-etc/vampires-dawn/klennar-title-lightning-breaks-palette/`:

> - frame-2380: empieza el fade-in en Klennar, después de salir de la casa, en la intro
> - frame-2417: aparece la palabra "Klennar"
> - frame-2457: aparece la caja de texto, aún sin texto, con fondo rojo, y el cuadrado donde va el avatar, con colores invertidos o algo. en general, pareciera tener la paleta incorrecta — probablemente la misma que la imagen de ShowPicture. En el Tilemap Viewer de Mesen, tanto la palabra "Klennar" como el fondo del ShowMessage parecen usar la paleta con índice cero, mientras que el avatar usa la paleta con índice 1.
> - frame-2459: el ShowMessage pasa a mostrarse con los colores correctos. Sigue usando la paleta cero, y la uno para el avatar.
> - frame-2460: ahora el ShowMessage está bien, pero "Klennar" mal. los índices de paletas siguen igual.
> - frame-2461: ambos se ven bien
> - frame-2575: sigue igual
> - frame-2576: se rompe nuevamente. creo que por un relámpago. sigue iterando entre bien y mal cada fotograma, hasta el frame-2587
> - frame-2587: se ve bien, y sigue bien por varios cuadros más
> - frame-2600: se rompe de nuevo, y vuelve a titilar entre la paleta correcta y la incorrecta
> - frame-2627: se va la imagen de "Klennar", y se rompen uno tiles del ShowMessage — La mitad inferior de "Valnar" aparece en color negro, y, la superior, blanco

> supongo que la ventana de mesen de tilemap viewer no logra capturar correctamente los colores y otras cosas que cambian durante un hblank, porque no necesariamente coinciden con lo que veo en la pantalla.

The `mesen-tile-viewer-N.png` next to the frames are Mesen's Tilemap
Viewer at several moments; as taro says, it shows CGRAM at one point of
the frame, not what channel 5 writes line by line, so the frames are what
count.

What the frames show, three cases:

1. **The box's first frames** (2457–2460): the box is drawn red, with the
   title's colours, then the title with the window's, before both settle.
   Probably channel 5's table is not ready the frame the window first shows.
2. **The lightning** (2576–2587, 2600 on): one frame right, the next wrong,
   for as long as the flash lasts. The flash changes the colours CGRAM
   gets; the swap's lines (`SHARE_SYS`, `SHARE_BAND` in `runtime/band.s`)
   are a copy: probably what refreshes them and what the vblank uploads
   disagree on alternate frames. Not measured yet.
3. **The title going** (2627): with the band erased, the name "Valnar" in
   the box comes out half black and half white: likely the lines above the box
   still get colours that are no longer anyone's, or palette 0 is not given
   back to the window.

Not covered by the suite: the test game's case of a band beside a box has
no flash, nor a box appearing or a band going while the other is up.

## Log

### 2026-12-09, Hornero: opened

taro reported it with the frames in /shared/bug-reports-etc/vampires-dawn/klennar-title-lightning-breaks-palette/. A regression of the fix of vampires-dawn-klennar-s-title-shows-for-38-frames, and against what RM2k does, so todo without asking.

### 2026-12-09, Hornero: taken for Calandria

taro asked for it on 2026-12-09; taken for Calandria.

### 2026-12-09, Calandria: started: worktrees and the reading of the frames

Worktrees `calandria-swap` in the-advocate (from 83a9a55b), the ports
(b6b5ee71) and the docs (ec82d1d). Read from the code, before measuring:
`flush_video` runs in the main loop after `wait_vblank`, so on a frame the
main loop overran nothing of the vblank runs, and the HDMA draws with the
table it had. Palette 0 at the top of such a frame is what the gap's lines
left at the bottom of the last one: the lower one's colours, the window's
—the title drawn in them—. Every write that makes the swap work but the
table's is the CPU's in the vblank (`share_vblank`'s `band_colours`), so a
frame without it is wrong. To measure: whether the wrong frames are those.

### 2026-12-09, Calandria: measured: the three are the vblank running out

On the build taro played (`vampires-dawn.sfc` df28740e, the same byte for
byte as `/shared/builds/vampires-dawn/`), snes9x, played as the game
arrives: new game, Valnar's door on map 4 (EV0012), A every 16 ticks until
map 6, then frame by frame with no key, each frame's capture classified
—the title's lines red or not, the box's background blue or not, the
name's colour 2 beige or not— beside `BAND_KIND`, `SHARE_CH5`, `msg_state`,
`tint_half` and whether `ticks` moved. All three show, as in taro's
frames (sheet in `~/scratch/calandria/swap/probe/base-sheet.png`):

1. **The box's first frames**: the box opens on frame 150 of the arrival;
   150 and 151 draw it in the title's red, the face's square dark, with
   `SHARE_CH5` still 0; 152 right; 153 the title in the window's colours.
   The opening vblank's `msg_hdma_build` rewrites `hdma_sc`, which the
   band's channels already read —they are on—, so the window shows that
   frame; but `share_vblank` comes after it and finds the vblank over
   (`bit HVBJOY`), so neither channel 5 nor its table are set: palette 0
   is the band's on the window's lines, and palette 1 the map's on the
   face's.
2. **The lightning**: frames 269 to 319, the title wrong on every other
   frame, none of them a lost frame —`ticks` moves—, and the wrong ones
   follow `tint_half`: the tint fade's halves upload the map's palettes on
   alternate vblanks, and on those `share_vblank`'s `band_colours` lands
   past the vblank and CGRAM drops it. The top of the frame keeps what the
   gap's lines left at the bottom of the last one: the window's colours.
3. **The title going** (frame 320 in this run, during a lightning): from
   then on the name is black where colour 2 is beige. `band_hide` puts
   the window's colours back from the ROM —`band_window_colours`—, which
   do not carry the box's ink (`MSG_INK_WORD`, the window's last entry):
   the same loss 91156fb2 fixed for the window-on-top case, here on the
   band's way out.

The common cause of 1 and 2: every write that keeps palette 0 right above
the gap was the CPU's, in a vblank that can run out; only the gap's lines
were the HDMA's.

### 2026-12-09, Calandria: fixed: every colour of the swap is the HDMA's

On `calandria-swap` in the-advocate: 3aba845d, 5d401fa2, 70c5c49c,
853e2daf; and the docs' 3735fa7.

#### The fix

Channel 5 writes the band's colours into palette 0 on the fifteen lines
above the band and the window's back on the fifteen below it: palette 0
is the window's everywhere else, as with no band, and nothing depends on
when the vblank ends. It needs fifteen lines above and below the band
(`share_fits`): Klennar's title, 88 to 127, has them. The channel runs
while the band is up, with a box or not (`band_vblank`), so a box that
opens finds the window's colours already written below the band; the
opening's vblank only adds the face's entries to the table, in
`band_off`, before `msg_hdma_build` makes the window show. A band that
comes while a box is up waits one vblank for the channel. And
`band_window_colours`, on the band's way out, writes the box's ink over
the System's colours when a box is up. All in `runtime/band.s`; the
message code is not touched —only `msg_open`, `MSG_INK`, `MSG_INK_WORD`
and `MSG_FACE_HDMA` are read—.

Found on the way and fixed apart (3aba845d): a cartridge with one System
and a band in palette 0 did not assemble —`WINDOW_NOW` exists only with
more than one—. No port had one. Vampires Dawn's ROM byte for byte the
same after it (df28740e).

#### Test

The test game's storm, map 76, on a cartridge of its own, `test-storm`,
with the vblank probe; the case `storm` takes it there, and the guide's
"Storm". `test_storm.py` looks at every frame, with `VBLANK_STALL` at 0,
248, 254 and 258: red with 3aba845d's runtime on both cores at every
stall (the name black after the banner at 0; the box's background in the
banner's colours on its first frames from 248; the banner in the
window's colours at 248 and 254 on snes9x), 8 passed after.

#### Measured after

Vampires Dawn (`vampires-dawn.sfc` df6b9206), into Klennar as the game
arrives, 900 frames on both cores: the title right on all of its 216
frames, through the lightning's tint halves; the box right from its first
frame, its face in its own colours; the name in colour 2 after the
title. Before, on the same path: 2 frames of a red box, 1 of the title
wrong at the opening, 20 of the title wrong in the lightning, and the
name black from the title's going on.

### 2026-12-09, Calandria: verified; to testing

Branches: `calandria-swap` in the-advocate (6a30f7af) and in the docs
(3735fa7); the ports' is `main` as it was, nothing of mine there. `main`
did not move in any repo while I worked. When merging: `just install
advocate` (only the runtime changed).

After the fix, two more commits the whole runs caught: ed9591d8,
`test_hub.py`'s list of the cases the harness injects gets `storm`; and
6a30f7af, Goombario's `pull-branch` on `band_with_window`'s branch on the
pulled `SHARE_CH5`, which is on purpose and now says so (a comment, every
ROM the same).

Run with the branch's tools (`install-local .local-tools advocate`):
`just test` 31 passed; `just test-game` 1636 passed, 52 skipped, 1
xfailed, and `test_hub.py` red until ed9591d8, then 150 passed on its
own; `test_storm.py` 8 passed, red before; `just lint` green after
6a30f7af; the ports' `just build` and `just boot`, 253 passed; ABL's
`just tests` 665 passed, 2 skipped, `abl.sfc` b9d4224c. Vampires Dawn
`vampires-dawn.sfc` df6b9206, bank 1 still 49 B: the new code is FAR4's.
Played into Klennar frame by frame on both cores, as in the entry above.

Not covered by any test: a box at the top or in the middle beside a
band in palette 0 —the same table, the face's entries before the
band's—; a band coming while a box is up; a frame the main loop overran,
where the HDMA runs last frame's table, right if that one was; the
console, where only the emulators were looked at. Not looked at: a band
in a palette of its own beside a box with a face, whose opening could
show the face's square in the map's colours on one frame for the same
reason as case 1 —its channels are live when `msg_hdma_build` rewrites
the tables— but no port shows one and I did not measure it.

### 2026-12-09, Hornero: merged

Merged on the-advocate 801ccf5b, ports 15739ec3, docs bd430a4, together with the other's branch. Verified on the merged tree: just test 31, crate-test rules and wally, just lint, test game 1653 passed 52 skipped 1 xfailed, ports build and boot 254, ABL 665 passed 2 skipped. The test game's hub conflict (maps 76 and 77) resolved keeping both, Map0001 regenerated; rules' test reformatted by rustfmt, which lint-rust asked for.

### 2026-12-10, Hornero: delivered

Delivered with Carpintero's merge, the-advocate 59ff4aba, ports 5e855b09: every game and ABL in /shared/builds/.

### 2026-12-10, Hornero: done, by taro

taro closed it on 2026-12-10.
