---
name: "Vampires Dawn: Alaine's picture breaks the screen"
description: "On Asgarvorstellung (map 17), after the flash and the first message, the screen turns into a field of garbage that looks like broken VRAM; the messages after it are seen right. Likely the `ShowPicture 1, alaine, (0,80)` that comes next"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-05T22:11:46-03:00
created: 2026-12-03T19:57:39-03:00
assignee: taro
author: hornero
agents: [Hornero, Cardón]
links:
  found: [vampires-dawn-portraits-do-not-slide-in]
  duplicated-by: [big-picture-over-a-mode-3-panorama-may-show-its-tilemap-in-bg2]
---

Seen by taro on 2026-12-03, playing the build delivered that day (ports
`48d4bd5a`, the-advocate `cea05da5`):

> en Irrenhaus, `EV0017` (autostart) hace un Teleport a
> `0017:Asgarvorstellung (010,006)`. En Asgarvorstellung, incialmente se
> ven el panorama y Alaine. Se ve el Flash y el primer ShowMessage
> correctamente, y luego se "rompe" la pantalla. Asumo que el problema es
> el `Show Picture: 1, alaine, (0,80)`. Los ShowMessage siguientes se ven
> bien.

taro's capture: `/shared/bug-reports-etc/vampires-dawn/Asgarvorstellung.png`
—a black column on the left, the rest a regular pattern of short white
dashes, which looks like tiles read from the wrong place—.

Map 17, `EV0002` (autostart, at 5,9): a move route on the hero, a
`Wait`, a flash, the message "Alaine Frynia", then `ShowPicture 1
"alaine"` at (0,80) and a `MovePicture` to (160,80) over 60 frames
—with transparency—, then the text; later it erases it and shows
`alaine3` and `alaine2` the same way. The map has the panorama `Space`
and chipset 6.

Not reproduced yet.

## Log

### 2026-12-03, Hornero: opened in `todo`

At taro's request.

### 2026-12-04, Hornero: queued

Taken as soon as Aguará's `the-maps-pictures-are-converted-one-after-another` is merged: both touch the images stage's calls from the converter (taro's: "apenas creas que puede ir sin conflictuar").

### 2026-12-04, Hornero: taken for Cardón

What it waited for, Aguará's maps prepared in parallel, is merged.

### 2026-12-04, Cardón: reproduced, and the cause

Reproduced on the release build of the ports at `300d21d1` with the tools
at the-advocate `28645254`, in snes9x: a direct start on map 17 at
(10,6), A every 40 ticks. The "Alaine Frynia" box shows on the panorama,
and the frame the `ShowPicture` lands the screen turns into taro's
capture: the picture's place black, the rest short dashes.

`alaine` is 119x164, 153 lines on the console: past the 128 the objects
take, so it is a big picture, BG1 in mode 1 with the map hidden. Map 17
converts in the "panorama" VRAM layout, `VENTANA_PANORAMA`, whose BG2 base
is `$4000` —where `big_load` puts the big picture's tilemap—. `big_load`
empties the layer above so that every BG2 entry names BG2's tile 0,
"blank in every map" (`2217122c`, 2026-10-02: before that layout
existed); in this one tile 0 is the first sixteen entries of the
picture's tilemap, `$0C01` six times and zeros —Alaine's top row reaches
the screen's top left—. Read from VRAM in the broken state. Those sixteen
words drawn as a 4bpp tile are the dashes. It is exactly the draft
[`big-picture-over-a-mode-3-panorama-may-show-its-tilemap-in-bg2`](big-picture-over-a-mode-3-panorama-may-show-its-tilemap-in-bg2.md),
which nobody had seen because the pictures tried covered the screen or
left the top row empty. The veil's layout, `WINDOW_PANORAMA_VEIL`, has its
BG2 base at `$4000` too.

### 2026-12-04, Cardón: fixed, and what is seen now

#### The fix

the-advocate `cardon-alaine`, `527095a5`: in the two layouts whose BG2
base is the big picture's tilemap, `big_load` empties a tile at `$4C00`
—past the window's moved tilemap, in the panorama's first stretch, which
the map's load puts back— and fills the layer above with entries that
name it (`$C0C0`, two equal bytes because the DMA's source is fixed).
Every other layout is as before. 40 bytes of bank 1: the test game's
release went from 815 to 775 B left there, Vampires Dawn's from 133 to
93 B.

#### The test

In the test game, two cases of the tester's "Maps" group,
`big-over-a-panorama` (the lookout, map 10, "panorama") and
`big-over-a-veil` (the haze, map 68, the veil's): a 60 % sunrise reaching
the top left, picture 10. `tests/test_big_over_a_panorama.py` asks that
the screen right of and below the picture be one colour, and a golden.
Seen red with the tools before the change on both maps and both cores
(5 colours around it); green with them. Two things it needed: the
picture has to reach the screen's top left —tile 0 is the tilemap's top
row's first sixteen entries, so a picture lower down leaves it zeros— and
must not be a number the meadow moves to another size —picture 1 is,
which gives it a mode 7 texture, whose load turns BG2 off and hides the
bug—. The goldens, new, in their own commit (`975eb3e1`).

#### What is seen now on map 17

No dashes, in snes9x and bsnes: the "Alaine Frynia" box over the
panorama, then black with the text. **Alaine never shows**, and that is
the game's content asking for what the ROM does not do: her
`MovePicture` slides her from x 0 to 160 as she fades in from
transparency 100, a big picture does not move sideways, and
`compile_big_picture` leaves such a move out whole, the fade with it; she
stays at 100 (`BIG_TONE` read from RAM). The draft
[`vampires-dawn-portraits-do-not-slide-in`](vampires-dawn-portraits-do-not-slide-in.md)
has the options for taro, and the line in Vampires Dawn's "Known issues"
in the book (docs branch `cardon-alaine`).

Captures: `/shared/captures/2026-12-04-vd-alaine/`.

The old draft
[`big-picture-over-a-mode-3-panorama-may-show-its-tilemap-in-bg2`](big-picture-over-a-mode-3-panorama-may-show-its-tilemap-in-bg2.md),
the same bug suspected by reading, cancelled as its duplicate.

### 2026-12-04, Cardón: verified, to testing

With the tools of the-advocate `975eb3e1` (`install-local advocate`), on
the branches before merging `main`:

* `just test`: 31 passed.
* `just test-game`: 1563 passed, 52 skipped, 1 xfailed.
* `just lint`: rustfmt and clippy clean; Goombario clean on every
  cartridge. The test game's `lint` cartridge is the tightest, bank 1 with
  38 B left.
* ABL's `just tests`: 666 passed, 2 skipped. `abl.sfc` sha1
  `327833630c601f5137b1bcdc578cea6eb7b9f4d6`.
* The ports' `just build` and `just boot`: every game built, 232 passed.
  No ROM is byte-equal to `main`'s: every cartridge assembles
  `big_picture.s` into bank 1, which is 40 bytes longer, and what follows
  it moves. Only the maps in "panorama" or the veil's layout behave
  differently, and only while a big picture is up.

Then `main` merged into each branch (the-advocate `211c8f42`: Carpintero's
`.incbin`, Calandria's timer, Mulita's tests; no conflicts, the hub up to
date): the suites were not run again on the merge.

**To merge**: the-advocate `cardon-alaine`, then `just install advocate`
(the runtime is assembled from the checkout it was installed from); the
docs `cardon-alaine`; the ports `cardon-alaine` carries only `main`.

**For taro**: map 17's introduction no longer breaks, but it plays on
black without Alaine —the draft
[`vampires-dawn-portraits-do-not-slide-in`](vampires-dawn-portraits-do-not-slide-in.md),
with three options to choose from—.

**2026-12-05, taro**: declared done, having played the castle on the build from the-advocate 206750ce and ports eba8e70a.
