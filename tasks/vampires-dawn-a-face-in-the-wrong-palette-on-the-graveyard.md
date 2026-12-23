---
name: "Vampires Dawn: a message's face in the wrong palette on the graveyard"
description: "On the graveyard of Asgars Schloss (map 28) Asgar's face in a message comes out in red and white, in someone else's palette; on other maps the same face is right"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-05T22:11:46-03:00
created: 2026-12-04T01:34:40-03:00
assignee: taro
author: hornero
agents: [Hornero, Chajá]
links:
  found: [a-parallel-system-change-under-a-face-may-repaint-it]
---

taro, on 2026-12-03, with `/shared/bug-reports-etc/vampires-dawn/graveyard-showmessage-palette.png`:

> paleta aparentemente incorrecta para la cara del ShowMessage.
> normalmente se ve bien. en ese mapa se ve mal en al menos dos lugares.

The capture: Asgar's face, "Oh Garnak ! I wish, you would have escaped
that damn priest.", drawn in reds and whites over the graveyard. The
other place taro saw it is to be found.

Not reproduced by Hornero: from taro's capture.

## Log

### 2026-12-04, Hornero: opened as a draft

From taro's capture.

### 2026-12-04, taro: the map is Asgars Schloss

> este es el cementerio que aparece en el castillo, en Asgars Schloss. no
> es un mapa dedicado al cementerio. es el mismo mapa donde no se
> renderizan los eventos decorativos que van sobre otras cosas con
> transparencia, y que tiene algunas sombras opacas y sobre el héroe en
> lugar de translúcidas. es un mapa relativamente grande (100×120), con
> gran cantidad de eventos decorativos, y panorama.

Map 28: 100x120, panorama `valley`, 328 events. The same map as
[`vampires-dawn-tops-of-towers-trees-and-graves-are-not-drawn`](vampires-dawn-tops-of-towers-trees-and-graves-are-not-drawn.md)'s
EV0212 and EV0217.

### 2026-12-04, Hornero: to `todo`

At taro's request.

### 2026-12-04, Hornero: taken for Chajá

At taro's request, analysis first. If the fix is clear it is done here. If
it is a real limit of the layout, taro's plan: a `research` task, closed
and linked, with its page in the book, and this bug back to `todo` with
what there is to decide. Chajá studied map 28's CGRAM today for
[`a-panorama-seen-only-through-a-band-of-the-map`](a-panorama-seen-only-through-a-band-of-the-map.md).

### 2026-12-04, Chajá: reproduced, and the cause is the System swap

Worktrees under `~/scratch/chaja/graveyard/`, on `chaja-graveyard`
(the-advocate at 211c8f42, the ports at 8ea6b97f).

The message is `EV0247`'s, the grave at (24, 57): its page changes the
System to `Stone` for the epitaph, then back by switches 101-103, and with
Asgar in the party shows his box with `Vampire Faces` 14. Reproduced on
the release build of the ports at 8ea6b97f with the global tools, from a
throwaway script (`~/scratch/chaja/graveyard/work/repro.py`: Asgar alone
in the party, a jump to (24, 58), up and A): the face in reds and whites,
as in taro's capture.

**It is not the map's CGRAM**: the face's cells say palette 0, the
window's, and its colours are the System's frame and text. Frame by frame
(`trace.py`): the box's three face steps go up with its first lines and
put the cells in palette 1 (`MSG_FACE_SHOWN` 1, the HDMA on), and two
frames later the `ChangeSystemGraphics` before the box finds its first
vblank without a line, uploads, and its `stamp_window` writes the ROM's
cells, palette 0, over the face's —and sets `MSG_FACE_SHOWN` to 0—. The
HDMA still writes the face's colours in palette 1, which nothing reads.

`git blame`: the swap waits for a vblank without a line since the System
change came, 8231f7c7 (2026-10-12), before there were faces; the faces,
e65be23e (2026-10-15), made `stamp_window_at` forget the face's cells,
thinking of a map's load, a big picture and a System —not of a System
landing after a box's face—. Any page that changes the System right before
a box with a face does it, on any map: the graveyard is where Vampires
Dawn does it. The other place taro saw is likely another grave of the same
graveyard: every `Stone` epitaph that ends with a face does the same.

**A clear fix**: the System's upload goes before the line in its vblank,
and the line waits one; so it lands before the box's face steps.

The pages that change the System and then show a face with no box
between, in the whole game (`data/` at 8ea6b97f): on the graveyard,
besides Garnak's, the graves of Valnar's mother and father (`EV0243` at
(27, 53) and `EV0245` at (30, 53), Valnar's face) and `EV0248` at
(27, 57), "Well, I never found out" —taro's other place is one of them—;
and elsewhere map 27's `EV0008`, two boxes of map 51's `EV0001` and
`EV0005`, and map 61's `EV0001` ("That's not Aysha's grave !").

### 2026-12-04, Chajá: the fix, its test and the captures

On `chaja-graveyard` in the-advocate:

* a39b2f3d, the test game's case `face-after-a-system` —a change to dusk
  and a box with Actor1's face right after it, then the starting System
  back and another box— and `test_a_face_right_after_the_change` in
  `test_change_system.py`: **red** before the fix in snes9x and bsnes,
  `MSG_FACE_SHOWN` at 0 with the first box's face up.
* e42715ed, the fix in `flush_video` (`runtime/vblank.s`): the System's
  upload goes before the box's line in its vblank, and the line waits
  one. A box after a change types one frame later. A cartridge with one
  System assembles the same instructions as before.
* The test's two new goldens, in their own commit, looked at: the face
  in its colours over dusk's window and over the starting one, the same
  at 15 bits in both cores.

Vampires Dawn's release build with the change: Asgar's face in its own
colours on the grave, in both cores. Before and after, side by side, in
`/shared/captures/2026-12-04-vd-graveyard-face/`.

Not covered by any test, and not fixed: a `ChangeSystemGraphics` from a
parallel page **while** a box with a face is up would still write the
window's cells over the face's —the docstring of `test_change_system.py`
says so among what nobody checks—. Not seen in any game.

### 2026-12-04, Chajá: verified, merged with main, to `testing`

`chaja-graveyard` in the-advocate, with main (f3247938) merged in: the
hub's `Map0001.json` conflicted with Cardón's two cases and was written
again from the merged `hub.toml`. Nothing in the ports or the book.

Run on the merged tree, with `just install-local .local-tools advocate`:

* `just test`: 31 passed. `just lint`: green.
* The test game's whole suite: 1561 passed before the merge; on the
  merged tree bsnes segfaulted in `test_msu_effects.py` at 54 %, the
  known
  [`the-test-game-s-msu-effects-break-bsnes-late-in-the-suite`](the-test-game-s-msu-effects-break-bsnes-late-in-the-suite.md);
  the file alone, 10 passed, and every file after it, 665 passed.
* ABL's `just tests`: 664 passed, 2 skipped; `abl.sfc`
  `ca32c5e3…07fb0b`.
* The ports' `just build` and `just boot`: 232 passed.

**Which ROMs change**: those with more than one System —Vampires Dawn,
Desert Nightmare, Sunset over Imdahl and the test game's—. A cartridge
with one System assembles the same instructions: Dooms 2 built with the
same tools and the old `vblank.s` and with the new one, byte for byte
the same.

What a box after a `ChangeSystemGraphics` shows: it types one frame
later, the line waiting for the System's vblank.

When merging: reinstall `advocate` (the runtime). Nothing else.

taro: the graveyard's graves with a face —Garnak's, Valnar's parents',
`EV0248`— and map 61's "That's not Aysha's grave !" are where to look.

**2026-12-05, taro**: declared done, having played the castle on the build from the-advocate 206750ce and ports eba8e70a.
