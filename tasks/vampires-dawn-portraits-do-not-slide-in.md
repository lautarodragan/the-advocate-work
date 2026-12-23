---
name: "Vampires Dawn: the characters' portraits never appear"
description: "The introductions show a big portrait at transparency 100 half off the screen's left edge and slide it to the middle as it appears; a big picture does not move sideways, the compiler leaves that MovePicture out whole, and the portrait stays invisible: the scene plays on black"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-08T19:08:24-03:00
created: 2026-12-04T22:29:46-03:00
assignee: taro
agents: [Cardón, Calandria]
author: cardon
links:
  found-in: [vampires-dawn-alaine-s-picture-breaks-the-screen]
  found: [vampires-dawn-the-intro-house-s-pictures-are-not-drawn]
  relates: [a-small-picture-s-move-past-255-frames-is-not-done]
---

Seen by Cardón on 2026-12-04 at the-advocate `28645254` with the fix of
[`vampires-dawn-alaine-s-picture-breaks-the-screen`](vampires-dawn-alaine-s-picture-breaks-the-screen.md),
the ports at `300d21d1`, on Asgarvorstellung, map 17: a direct start at
(10,6), A every 40 ticks.

What the original does: `ShowPicture 1 "alaine"` at (0,80) —its centre
on the screen's left edge, half of it outside— at transparency 100, and
a `MovePicture` to (160,80), transparency 0, over five seconds, waiting:
Alaine slides in from the left to the middle while she appears, over the
panorama `Space`. Then the text, and `alaine3`, `alaine2` and `Asgar` the
same way.

What the console does: the portrait, 119x164, is past the 128 lines the
objects take, so it is a big picture —BG1 in mode 1, the map hidden—.
A big picture does not move sideways ("It does not move sideways", in
the book's divergence "What large pictures do not model"), and
`compile_big_picture` in rm2k-snes-events takes a `MovePicture` only if
it keeps the x the picture was shown at (`b.center.0 == p[2]`): this one
does not, so it is left out whole, the fade with it. The picture stays
up at transparency 100 —`BIG_TONE` read from RAM: 100, 100, 100, 100—,
which over the black backdrop is black. The whole introduction plays on
a black screen with its text, no portrait and no panorama.

![The introduction on black](images/vampires-dawn-portraits-do-not-slide-in/black.png)

The same in the dump, by reading it (a `ShowPicture` then a
`MovePicture` of the same number to another x): the introductions on
maps 2 (`aysha`, `aysha2`), 17, 27 (`vampir1`, `vampire2`, `Vampire3`,
`bluttrane`), 69 (`Asgar`, `alaine2`) and 70 (`Kerl`, `Necromancer`,
`Skeletons`, `tod`, `vampirin3`, `wanderer`). Which of those are big
pictures, and which start invisible, was not checked one by one.

What could be done, for taro to choose:

* **Keep the move's fade and drop only its sideways part**: the compiler
  takes the move by its number alone, and the portrait fades in where it
  was shown, half off the left edge, over black. Small, in the compiler.
* **Show it where it ends**: the compiler gives the `ShowPicture` the x
  of the move that follows it, so the portrait fades in in the middle,
  over black, without the slide. The layer is drawn there.
* **Move the layer sideways**: BG1's horizontal scroll, as `big_move`
  already does with the vertical one. The layer would have to be drawn
  where it ends —or wide enough for both places— and scrolled from where
  it starts. Room in VRAM and in the cartridge is the question.

## Log

### 2026-12-07, Hornero: queued by taro, taken for Calandria

taro asked to queue it; no other work touches big pictures
(`runtime/big_picture.s`, `compile_big_picture`), so it is taken at once.
The way chosen, towards RM2k with nothing to choose: **the layer moves
sideways** (the third option), measuring room in VRAM and the cartridge;
if it does not fit, the second (shown where it ends) for these, with the
limit measured. Captures before and after for taro, on maps 2, 17, 27,
69 and 70. The capture folder of 2026-12-04 was deleted at taro's word.

### 2026-12-07, Calandria: started, and which cases are big pictures

From the-advocate `ed71788a` and the ports `e71f7c11`, branches
`calandria-portraits` in both.

Read from the dump and from the release build's `events-request.json`
—a `ShowPicture`, then a `MovePicture` of the same number to another x—:

* **Big pictures, all at transparency 100 when shown**: map 2 (`aysha`,
  `aysha2`, shown at x 0, to 160 and then out to 320), map 17 (`alaine`,
  `alaine3`, `alaine2`, `Asgar`, the same), map 69 (`alaine2` from (100,70)
  and `Asgar` from (270,170), each to the middle and out to the other
  side, moving down or up too) and map 70 (`Kerl`, `Necromancer`,
  `Skeletons`, `tod`, `vampirin3`, `wanderer`, from the sides to the
  middle and out, at transparency 50 in the middle). All under number 1.
* **Map 27 is not one**: `Vampire3`, `vampir1`, `vampire2` and `bluttrane`
  are small pictures, and the map leaves them out for want of sprite
  palettes ("need 5 more", the converter's log). Not this task.
* The rest of the pattern in Vampires Dawn is small pictures (`Valnar1`
  to `Valnar5`, which already slide as objects where a map carries them)
  and the veils `cloudsky` and `Night1`, which are not big pictures.

The way: the layer scrolls sideways, BG1HOFS, from a target the console
computes from RM2k's centre x and the picture that is up —as the vertical
scroll does—, since one number shows many pictures on map 70; a picture
cut by the screen's sides where it is shown is drawn instead where a move
of its number leaves it whole.

### 2026-12-07, Calandria: two more walls, and how the slide is built

#### A move past 255 frames was left out too

The portraits' moves last 50 tenths, 300 frames, and `compile_big_picture`
also left out any move past `PICTURE_FRAMES_MAX`, 255, the ramp's byte:
the portraits would not have faded even moving them by number alone. So
`OP_BIG_MOVE`'s and `OP_BIG_ZOOM`'s `frames` is a word now, and past 255
the big picture's ramp steps every second frame (`BIG_SLOW`), up to 510;
a longer one is done in 510 and arrives early, the page still waiting its
time. The small pictures keep their byte.

#### Bank 1 has no room for it

The first version, all in bank 1 with the rest of `big_picture.s`, cost
about 260 bytes there: the test game's `lint` and `msu` cartridges did not
link (`FAR` overflows `BANK01`), and Vampires Dawn had 150 B left. So the
slide's code lives in `FAR4` (bank $FF, 24 KB free on Vampires Dawn) and
is entered with `jsl` from bank 1, with its own product and quotient
instead of `pic_part` and `pic_scale_x`; and `OP_BIG_MOVE`'s operands put
the x right after the frames, so one call reads both. Measured below.

#### How it is built

* The scan writes down `[number, x]` of each `MovePicture` placed by a
  constant (`Pictures::slides`, `ScanMap::slides`).
* The converter (`slid_center` in `pictures.rs`) draws a big picture that
  the screen's sides cut where it is shown at the nearest x a move of its
  number leaves it whole; one whole where it is shown stays there.
* The emission writes `big_slide`, four bytes per big picture beside
  `big_table` (whose 32-byte entries are full): the left edge where it was
  drawn and half its width, or `BIG_STILL` for a layer that cannot slide
  —taller than the screen (32x64, which wraps at 256), cut by the sides
  (its second screen mirrors the edges for the wave), with a texture, or
  over a map's panorama—.
* `OP_BIG_SHOW` carries the centre's x, `OP_BIG_MOVE` and `OP_BIG_ZOOM`
  too, and the console turns it into BG1HOFS with the picture that is up,
  as it does with the y: no wider VRAM, the layer is already two screens
  side by side. The wave's table adds it to every line.
* The compiler takes a big picture's move to any x (`big_moved`), but for
  one with a texture, which mode 7 places.
* **A regression the test game caught**: a move of a number the map shows
  small too went to the big picture alone, and the meadow's digit 1 —small,
  with a big picture under 1 on the same map— stopped sliding
  (`test_pictures.py`). Such a move now goes to both, one wait after them;
  until today the same happened only when the move kept the big one's x.

### 2026-12-07, Calandria: the room it takes, and the portraits slide in

**Room**, measured with `advocate build`'s last lines and `space.json`:

* **No VRAM**: the layer was already 64x32.
* **Bank 1**: 27 bytes —the calls into FAR4 and the operands' new
  offsets—. Vampires Dawn 150 -> 123 left; the test game's tightest,
  `lint`, 95 -> 68.
* **FAR4** (bank $FF): 353 bytes; Vampires Dawn has 23,917 left.
* **RAM**: 7 bytes, in the low RAM's `BSS` (some 36 to 44 bytes left on
  each cartridge before this). First in far RAM, where Desert Nightmare
  did not link: its switches leave it 4 bytes (`SWITCHES` overflowed
  `FARRAM` by 3).
* Bytecode: a word per show and per move of a big picture, and the frames
  a word: Vampires Dawn's `map_code` grows 0.3 KB in LZ2.

Nothing had to fall back to the second option: every case fits.

**The cases** (converter's log, Vampires Dawn release):

* Slide: map 2 `aysha`, `aysha2`; map 17 `alaine`, `alaine3`, `alaine2`,
  `Asgar` —all drawn at x 160 and slid in from x 0, then out to 320—;
  map 69 `Asgar`, drawn at 220 and slid in from 270. `alaine2` on 69 is
  whole where shown (100) and slides from there.
* Map 70's six are whole where shown and their moves keep the x: they
  fade in place, and do now, with their 300-frame moves no longer left
  out.
* `aysha3` on map 2 moves only up and down.

Captures, before and after, GIFs and strips:
`/shared/captures/2026-12-07-vd-portraits/`, with the test game's four
goldens side by side.

**Still not like the original**: the portraits come up over black, not
over the map's panorama —a big picture hides the map in the port, as
before—.

### 2026-12-07, Calandria: verified, the other games, and to testing

**Branches**: the-advocate `calandria-portraits` (`343e3535` the code,
`2730eda0` the test game's case, `531d38ae` its goldens, `4d65b435` the
variables to `BSS`), the-advocate-docs `calandria-portraits` (`2749430`:
the divergence, the VRAM page, and this known issue out of Vampires
Dawn's page). The ports: no change.

**Run**, with the branch's tools (`install-local`):
`just crate-test events`, `convert`, `mapdata`; `just test`;
`SOUNDFONT=…FluidR3_GM.sf2 just lint`; `just test-game` (1583 passed, the
new `big-picture-slide` case among them, in snes9x and bsnes); the ports'
`just build` —every game— and `just boot`; ABL's `just build` and
`just tests`. The four goldens are new; no other golden moved.

**What no test covers**: the slow ramp past 255 frames is in the test
game's case, but not a slide of more than a screen, a big picture under
another one slid and then popped back, nor a slide with waves on.
Vampires Dawn's scenes were looked at in the captures, not by a test.

**The other games** (converter's logs):

* **Desert Nightmare**, maps 171 and 172: the parallel page that loops
  the sand (`DustyCreekSand`, `Sandsturm`) under numbers 1 and 2, at 160
  and -160, each moved 320 to the right in two steps. Number 2 is drawn
  at 160 now and slides in from the left edge, then jumps back when the
  loop shows it again; before, its moves were left out and it stayed at
  -160, off the screen. RM2k shows the two side by side as one endless
  strip; the port shows one at a time. Not seen in play: the page did not
  run in the stretch I captured. It falls under Tijereta's
  [`pictures-that-go-over-the-map-outside-sunset`](pictures-that-go-over-the-map-outside-sunset.md).
* **El Dorado**, map 13: `Wellen_1` (352x64) moves sideways, but the map
  does not do its `ShowPicture` at all (`ACCEPTED_UNDONE`): unchanged.
* **Zounds**, map 34: `Nave_Shadow` has a texture: unchanged.
* **ABL** and the rest: only small pictures where this pattern shows; the
  bytecode grows by the x words, nothing seen changes (ABL's suite green).

**Found and not fixed**:
[`vampires-dawn-the-intro-house-s-pictures-are-not-drawn`](vampires-dawn-the-intro-house-s-pictures-are-not-drawn.md),
a draft: map 27's thirteen small pictures are left out for palettes.

For taro: the captures in `/shared/captures/2026-12-07-vd-portraits/`;
playing, the introductions of maps 2 and 17.

### 2026-12-07, Hornero: merged and verified

Merged: the-advocate `c4f19082`, the book `8d7dd2f`. Verified on the same
merged tree as the dithered fog: the crates adeleine, wally, events,
convert and mapdata, `just test`, lint, the test game 1583 passed (the
four new goldens of `big-picture-slide` among them), the ports' build and
boot 241, ABL's suite 664. For taro: the build from main, delivered.

### 2026-12-08, Hornero: done, taro's

taro, on 2026-12-08, after playing the build in Mesen:

> podemos cerrar todas estas :D acabo de probar el juego en Mesen. está andando mucho mejor
