---
name: "A veil's black takes a brightening tint"
description: "Under a veil the map is drawn over black so that BG1 is opaque; a TintScreen that brightens brightens that black too, where RM2k leaves it black: Zounds' dream comes out some 16 levels of 255 lighter around its corridor"
type: bug
status: testing
status-changed: 2026-12-17T07:57:50-03:00
created: 2026-11-29T00:57:28-03:00
author: mulita
agents: [mulita, Hurón]
game: zounds
assignee: taro
links:
  found-in: [vampires-dawn-tradan-is-hidden-under-its-clouds]
  relates: [zounds-the-dreams-fog-is-not-shown, a-brightening-tint-lifts-the-black-where-the-map-draws-nothing, where-a-brightening-tint-still-reaches-the-clear-colour]
---

Seen by Mulita on 2026-11-28, building the veil —see
[`vampires-dawn-tradan-is-hidden-under-its-clouds`](vampires-dawn-tradan-is-hidden-under-its-clouds.md)—,
on the-advocate's branch `mulita-tradan-clouds` (`63f837bb` and after)
and the ports' of the same name, Zounds' map 30 in snes9x against RPG_RT
under Wine.

![Zounds' dream: RPG_RT left, ours right, at the start and three boxes later](images/a-veil-s-black-takes-a-brightening-tint/dream-original-and-ours.png)

**What is seen**: around the dream's corridor RM2k shows the fog over
black, about (24, 14, 12) in 8 bits; ours shows about (40, 30, 28). The
fog's own colours are right —the veil is not tinted, as RM2k does not tint
a picture— but the map under it is drawn on black where it draws nothing,
and the dream's autostart brightens the screen to 110: that black becomes
some (26, 26, 26), and half of it is added under the fog.

**Why**: a veil needs an opaque subscreen, because where the subscreen
shows nothing the hardware does not halve and the veil would come out
whole (`on_black` in Wally, `veil_way` in `layers.rs`); and that black is
one of the map's colours, which `apply_tint` tints with the rest. RM2k's
"nothing" is its clear colour, which the tone does not reach. A tint that
darkens leaves black black, so only a brightening one shows it.

**How to reproduce**: a one-map cartridge of Zounds that starts on map
30 —`start_map = 30`, `maps = [30]`, `flags = ["--no-title"]`—, the boot,
and a capture some 100 ticks in; the original, RPG_RT with a new game
started on map 30 at the same cell, (100, 90).

## Log

### 2026-11-29, Hornero: promoted

Promoted by Hornero: reproduced against RPG_RT with the case above, and
the fix goes towards RM2k with nothing to choose: the black a veil's map
is drawn on stays out of a tint, as RM2k's clear colour does.

### 2026-12-17, Hornero: Queued: third

taro asked to queue it on 2026-12-17, the order left to Hornero. With a-brightening-tint-lifts-the-black-where-the-map-draws-nothing, by the same agent: both are RM2k's clear colour, which no tint reaches. There the black is the backdrop, here one of the map's colours, so each gets its own commit.

### 2026-12-17, Hurón: The veil's black, the same way

The same cause as [`a-brightening-tint-lifts-the-black-where-the-map-draws-nothing`](a-brightening-tint-lifts-the-black-where-the-map-draws-nothing.md), whose log has the mechanism and why it cannot be the backdrop. The flattened map under a veil gets the clear colour's entry like any other, in its own commit. Zounds' map 30: the black was (3, 3, 3) in 15 bits under the tint to 110, and half of it went under the fog; now every pixel around the corridor is one level of 31 darker and no other moves.

The test, case `black-under-a-veil` on the reverie, map 191: red on both cores before. Where the map draws nothing the haze is the same pixels before the tint, under it and after the fade.

Not in mode 1, where the map is in 4 bits: see [`where-a-brightening-tint-still-reaches-the-clear-colour`](where-a-brightening-tint-still-reaches-the-clear-colour.md).

### 2026-12-17, Hurón: Verified, to testing

On the merged branches (the-advocate `dcfefa36`, ports `b7980745`), with the branch's own tools: `just test`, the crates wally and rm2k-render and `just lint`, green; the twelve ports built, and `just boot` with LISA's "No" red on both cores —its golden had not been moved—, green run alone after moving it; ABL's suite, 660 passed and none of its goldens moved; the whole test game on both cores, 1892 passed, `tint-fade-saturated` among them.

The converter's pictures of the twelve ports, 4963 before and after: none different. Each cartridge: 4 bytes of bank 0, 22 of FAR4, none of FAR3 nor of bank 1. Zounds takes one more data bank, its 57 having been full to 7 bytes.

Goldens of the ports: LISA's "Exit Game?", its two, 13824 pixels each, (0, 0, 10) to (0, 0, 0); Zounds' dream, 23168 pixels, one level of 31 darker. Before, after and the difference, with the originals: `/shared/captures/2026-12-17-black-under-a-tint/`.

Not covered by any test: a brightening tint under the sandstorm's overlay, the return from a battle, and the real console. What still shares its black is in the draft [`where-a-brightening-tint-still-reaches-the-clear-colour`](where-a-brightening-tint-still-reaches-the-clear-colour.md). In a battle the plain backdrop is entry 0, which no tint reaches. **To look at**: LISA's first room, its surround black; Zounds' dream after sleeping in Uname's bed, the dark under the fog.

### 2026-12-17, Hornero: Merged and verified

Merged into main and pushed: the-advocate c2f4579f, ports cf9a7c40, docs 0fd3cf68. Each merged tree is the same as Hurón's branch, which had main merged, so the runs of the report hold for it: just test, the wally and rm2k-render crates' tests, just lint, the whole test game (1892 passed) and ABL's suite (660 passed). The ports' whole boot suite, which had a golden of LISA still to move, was run again on the merge: all green. The goldens looked at by Hornero: only the black changed. Not in the builds delivered on 2026-12-17, which are of eb11b58d.
