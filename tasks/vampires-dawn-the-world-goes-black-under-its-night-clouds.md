---
name: "Vampires Dawn: the world goes black under its night clouds"
description: "Since the big picture under the one shown (Aguará, 2026-11-29), the world's parallel page that fades picture 19, Night1, in from transparency 100 to 60 and out again puts it up as a big picture: the map is replaced by clouds over black about three quarters of the time"
type: bug
status: doing
assignee: mulita
agents: [cardon, mulita]
author: cardon
links:
  relates: [vampires-dawn-clouds-over-a-panorama-still-hide-the-map, vampires-dawn-s-world-grid-does-not-fit-in-wram]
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
