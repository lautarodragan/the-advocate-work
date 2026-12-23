---
name: "Vampires Dawn: the world goes black under its night clouds"
description: "Since the big picture under the one shown (Aguará, 2026-11-29), the world's parallel page that fades picture 19, Night1, in from transparency 100 to 60 and out again puts it up as a big picture: the map is replaced by clouds over black about three quarters of the time"
type: bug
status: done
status-changed: 2026-12-07T01:56:08-03:00
created: 2026-11-29T13:01:41-03:00
assignee: taro
agents: [cardon, mulita]
author: cardon
links:
  relates: [vampires-dawn-clouds-over-a-panorama-still-hide-the-map, vampires-dawn-s-world-grid-does-not-fit-in-wram]
  found: [vampires-dawn-the-hero-walks-over-the-world-s-night-clouds]
---

Seen by Cardón on 2026-11-29, with the-advocate's local `main` at
`eedf5cea` (Aguará's big pictures and Cardón's world merged), in Vampires
Dawn's `release` in snes9x: the ports' `test_vampires_dawn_world.py` went
red on its second golden, the capture clouds over black.

**What is seen**: on the world, map 1, standing still from (95, 102), the
map shows for the first 575 ticks; then the screen is black with faint
clouds for ~850 ticks, the map for ~300, black again, and so on —the
world is black about three quarters of the time—. Measured by the mean
brightness every 25 ticks: 86 with the map, 0 to 2 under the clouds;
`BIG_FLAGS` bit 0 up and `BIG_NUM` 19 while black. With the tools before
Aguará's merge (the-advocate `cardon-rom-grid` at `0a99aa02`) the same
walk never showed the clouds.

**Why**: event 70, at (127, 246), a parallel page with no condition,
every 50 frames draws a random 0 to 10 into variable 60 and, for 0 to 3,
shows `Night1` as picture 19 at **transparency 100**, moves it to 60 in 20
frames, slides it for 300, back to 100 in 20 and erases it: in RM2k,
faint clouds drifting over the world now and then. `Night1` is a big
picture (640x480), which the console draws instead of the map, so it is
black at 100 and clouds over black at 60. Since Aguará's change the show
at 100 puts it up, where before it left nothing up and the moves did
nothing visible. It is not a veil (`veil_for_map` in the converter's
`pictures.rs`): a veil is shown translucent by a constant, and this one
fades.

**What there is to decide** —what is seen changes—:

* (a) **A veil that fades**: let `veil_for_map` take a picture shown at
  100 and moved between 100 and a translucency of 25 to 75, drawn hidden
  at 100 and at half otherwise —in BG2 over the map, as Tradan's—. Closest
  to RM2k: the clouds come and go over the world. Map 1 has no panorama of
  its own, so BG2 is free.
* (b) **Leave it out on the world**: the page's picture commands dropped
  on map 1 (a patch), as it played until today.
* (c) A big picture at transparency 100 counts as not up —the map shows—,
  and at 60 it still hides it: the world black ~40 % of the time instead
  of ~75 %.

**Recommendation**: (a).

**Note for the world's test**: `test_vampires_dawn_world.py` captures its
second golden around tick 600 of the up walk, inside the first cloud
pass, so it stays red until this is decided; its first golden, and every
assertion about the grid's banks and the walk's stops, pass.

## Comments

### 2026-11-29, Hornero: a question for taro

**What to decide**: how the world's night clouds (picture 19, `Night1`,
faded in from 100 to 60 and out by event 70) are drawn, now that a big
picture shown at 100 goes on top and replaces the map: the world is black
with clouds about three quarters of the time.

**Options** (the body has the detail): (a) a fading veil —`veil_for_map`
taking a picture that goes from 100 to a translucency, on BG2, which map 1
has free—; (b) a patch taking that page's pictures out on map 1, so no
night clouds; (c) a big picture at 100 does not count as on top: black
some 40 % of the time instead of 75 %.

**Recommendation**: (a), Cardón's too: the veil already does this for
Tradan, and the clouds stay. Until it lands, the world's test captures its
"up" golden inside a cloud pass and is red.

### 2026-11-29, Hornero: (a), to Mulita

taro, in the chat:

> Dale! Marcalo y pushealo así, y arrancá con (a)

The world's test is a strict xfail meanwhile (ports, linked to this task).
(a) goes to Mulita, who built the veil for Tradan.

### 2026-11-29, Mulita: a question for taro

**What to decide**: whether the night clouds' fade stays a step, now that
they are a veil (built, in `testing`).

The console blends a layer at half or not at all, so the clouds appear at
half ten frames into RM2k's two-second fade (60 of its 120 frames) and go
the same way. Side by side with RPG_RT:
`/shared/captures/2026-11-29-world-night-clouds/contact-sheet.png`.

**Options**:

* (1) **Keep the step**, as it is built. Where the clouds are seen —about
  twelve seconds a pass— the mix is half and half, close to RM2k's 40 %.
* (2) **A smooth fade by adding**: no halving, and the veil's palette
  darkened frame by frame from black to 40 % of the clouds. The fade is
  smooth, but the map under a cloud stays whole and the cloud is added on
  top: over the sand and the water the clouds come out bright, far from
  RM2k's. Costs runtime work —the veil's palettes rewritten every frame of
  a fade— and a second way to draw a veil.
* (3) **Both**: add during the fade, and half once it ends. The jump from
  the one to the other is then seen at the end of each fade.

**Recommendation**: (1). The fade is a sixth of a pass, and (2) is worse
the rest of the time.

What also comes with (a), already in the book's divergence, for taro to
see while playing: the hero and the characters in sprite palettes 0 to 3
are drawn over the clouds, where RM2k draws the picture over them; and
the world is flattened under its veil, so its ground is fused tighter
—214 tiles into 396, where it was 68 into 526— and 2083 pixels of what it
draws above the hero go by whole cells.

## Log

### 2026-11-29, Mulita: (a), the plan

From the-advocate `1b81a4c7`, the ports `01968068`, the book `486d2e5`;
branches `mulita-night-clouds` in the three.

What event 70 does, read from the dump: four branches, each a show of
`Night1` (640x480) as picture 19 at transparency **100**, with its colour
key, toned (160, 160, 200), a move to **60** in 20 frames, a slide of 100
or 300 frames at 60, a move back to 100 in 20, and the erase. `Night1` is
about 90 % colour key: sparse clouds over nothing. Two of the branches
slide it down to a centre of 280, which leaves RM2k's top 40 lines
uncovered.

So the veil has two things it did not have: **a fade** and **holes**.

* **The fade**: the console draws the veil hidden or at half, so a show at
  100 is a veil up and not seen, and a move between 100 and 25-75 changes
  how it is drawn halfway through. `OP_VEIL` keeps its operands; bit 7 of
  its kind says "hidden at the end".
* **The holes**: with BG2 alone on the main screen a hole shows the
  backdrop, black. A holed veil goes with BG1, BG2 and the objects on the
  main screen and its cells at BG2's priority 1 —in front of BG1's
  priority 0, behind its priority 1 and the objects at 2 and 3—, the map
  on the subscreen, and the math on BG2 alone: a hole shows the map as it
  is. While it is not seen BG2 is off the main screen, and on the message
  window's lines channel 4 keeps putting it back. Tradan and Zounds' dream
  are opaque and keep their way exactly.

### 2026-11-29, Mulita: built, the holes the other way round

The plan's way for the holes —BG2's cells at priority 1 beside BG1 on the
main screen— left BG2 in front of the map while the veil was not seen,
and the translucent pictures' subscreen with it. Simpler and closer: a
holed veil goes **the other way round** from Tradan's, the map and the
characters on the main screen and BG2 alone on the subscreen, with the
math on BG1 and the objects. Where the veil has a hole the subscreen has
nothing and the hardware adds the black fixed colour without halving: the
map comes out whole. No priority bits; while it is not seen it is drawn
as a veil down, as Tradan's. The cost is the sprite palettes: the colour
math reaches only 4 to 7, so the hero is drawn over the clouds.

#### What there is

* **the-advocate**, `mulita-night-clouds`, `a3ce19f3`: `veil_for_map`
  takes shows and moves at 100 and holes of a colour key in a picture a
  screen at least (`fades`, `holed`); `OP_VEIL`'s kind carries
  `VEIL_UNSEEN` (bit 7), the compiler sets it over 75; Wally reads a holed
  veil keyed and keeps its holes; bit 4 of the panorama record; `veil.s`
  flips seen halfway through a move and draws a holed veil the other way
  round. No opcode, no RAM chosen by hand.
* **the ports**, `mulita-night-clouds`: `a1512684` the world test without
  its xfail, `ff42ba36` its two goldens.
* **the book**, `mulita-night-clouds`, `14b4b73`: the divergence and the
  port's known issue.

#### What was run

* The crates' tests of events, wally, convert and mapdata, with new cases
  (a fading veil compiled; a fading holed veil taken, without its key or
  smaller than the screen not).
* Every port's cartridges with these tools. The veils before and after,
  from each `release`'s `degradations.json`: the same 34 maps of Vampires
  Dawn and Zounds' 30, and map 1 new; no other game has one.
* The world test (its "up" golden falls inside a cloud pass: 7193 pixels;
  "down" moves 139, the rain), Tradan's and Zounds' tests unchanged.
* A probe of the world tick by tick: shown unseen at tick 572, seen at
  631 —60 of the move's 120 frames left—, unseen at 1351, erased at 1412,
  and again from 1713.
* RPG_RT under Wine on the scratch copy, its start moved to map 1 at
  (95, 102): captures every half second for a minute.
* Captures and goldens side by side, with a README:
  `/shared/captures/2026-11-29-world-night-clouds/`.

A question for taro is in the comments: whether the fade stays a step.

### 2026-11-29, Mulita: the suites, to testing

* The ports' `just boot` with these tools: 212 passed.
* ABL's `just tests` with these tools: 1624 passed, 2 skipped; its
  `abl.sfc` is byte for byte the main checkout's (sha256 `47a5a113…`): a
  cartridge without a veil assembles none of `veil.s`.
* The-advocate's `just test`: 31 passed.
* `just space` on every port: only Vampires Dawn moves, and it was already
  full —0 free data banks on main—: its gaps go from 3783 to 653 bytes,
  the world's veil tiles; FAR4 loses 103 bytes and far RAM 5. Bank 1 is
  at 147 bytes in both.

To install when merging: `just install advocate` (Wally is compiled into
it). The ports' world goldens move in their own commit, `ff42ba36`.
Not covered by any test, read from the code and not run: a message window
opening while the holed veil is seen —channel 4's table with the holed
screens— and a big picture shown over it.

### 2026-12-07, Hornero: done

taro reached the world in Mesen2 (a switch set from the debugger): the
clouds no longer hide anything. What they saw instead —the clouds under
the hero, where RM2k draws the picture over it— is this change's known
cost, and goes on as its own draft,
[`vampires-dawn-the-hero-walks-over-the-world-s-night-clouds`](vampires-dawn-the-hero-walks-over-the-world-s-night-clouds.md).
