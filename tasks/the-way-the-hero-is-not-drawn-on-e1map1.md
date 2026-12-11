---
name: "The Way: the hero is not drawn on E1Map1"
description: "On map 13, where the player first walks, Rhue is a few dark dots instead of himself: a parallel page changes the hero's graphic from an empty CharSet slot to WayRhue, and the port draws the new one wrong"
type: bug
status: doing
author: tijereta
assignee: tijereta
agents: [Tijereta]
links:
  found-in: [the-way-ported]
---

Seen by Tijereta on 2026-12-10, with the-advocate `c7e52759` (branch
`tijereta-the-way`) and the ports' branch `tijereta-the-way`, next to the
original in Wine (RPG_RT 2015).

**What is seen**: on E1Map1 (map 13), the first map where the player
walks (`FIRST_MAP` in `tests/test_boot.py`), Rhue is drawn as about ten
dark dots in the port. He walks, since the boot test moves him, but he
cannot be seen. In the original he is drawn whole. Left the original,
right the port, a few seconds after arriving:

![E1Map1](images/the-way-the-hero-is-not-drawn-on-e1map1/arrival.png)

**What the game does**: actor 1, Rhue, starts as `WayAnimals2` index 7,
an empty slot of that CharSet: the start map sets it again with a
`ChangeSpriteAssociation`, and the intro walks the hero unseen. Map 13's
first event, a parallel page, shows "Daybreak at last...", moves the
hero, and then changes him to `WayRhue` index 0
(`ChangeSpriteAssociation`, command 7 of its page). In the port the dots
stay where he should be. The shape looks like what is left of his
outline. That points at the palette or the pose bank the map carries for
the hero's new graphic, not at his position. Not looked into further.

**Reproduce**: `just boot -k the-way` at the root of the ports, or
`~/scratch/tijereta/the-way/py/arrive.py <dir>`, which plays the boot
on both cores and saves the arrival and the walk. The cores agree.

## Log

### 2026-12-10, Hornero: promoted to todo

Promoted by Hornero: seen on both cores against the original in Wine, and drawing the hero as RM2k does is not in doubt; the cause is still to find.

### 2026-12-10, Hornero: taro's frames: it flickers, and a second hero shows in the water

taro, on 2026-12-10, playing the build of the-advocate 1f99224b and the ports 5ba72754 in Mesen, left frames in /shared/bug-reports-etc/theway/ (trimmed with tests/dedupe_frames.py; its runs.txt says how long each image lasted):

> Te dejé un montón de capturas en bug-reports-etc/theway. Son muchos (demasiados) cuadros para mostrar lo que ocurre: el héroe titila. Esto ocurre en cualquier dirección. Pareciera que el problema es que falta un cuadro de la animación..
>
> Son dos tandas de capturas. A partir de 24345, también se ve que aparece _algo_ en el agua. Parece ser el mismo héroe, con otra paleta. Se ve por primera vez en frame-24357.

What the frames show, looked at by Hornero: the hero is not always dots. While he walks the frames alternate between Rhue drawn whole and the dark dots (23903 on, 24357 on); standing, the dots stay (23894-23902, 24350-24356). And the figure in the water, at the left of the river, a Rhue-shaped sprite in light blue, shows on exactly the frames he is whole and is gone on the frames he is dots —at the screen's left edge in the first batch, further in in the second—. So the hero's poses do not all reach the screen: some go up as dots, and the ones that are whole bring a second copy with another palette elsewhere. Not measured: OAM, the hero's pose bank and which poses each frame shows.

### 2026-12-10, Hornero: taken for Tijereta

taro asked for an agent on 2026-12-10; taken for Tijereta, who found it.
