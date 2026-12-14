---
name: "Vampires Dawn: two faces are missing from the menu"
description: "With Valnar, Asgar and Alaine in the party, the main menu draws only Asgar's face; Valnar's and Alaine's slots are empty"
type: bug
status: doing
assignee: calandria
author: hornero
agents: [Hornero, Calandria]
---

Reported by taro on 2026-12-13, playing Vampires Dawn from the build of
the-advocate dc713653 and ports 7d717e32, with a screenshot in
`/shared/captures/2026-12-13-vd-menu-faces/`:

> las caras de dos de los personajes no se renderizan. asumo que no hay
> VRAM o paletas suficientes, pero tal vez es simplemente algún bug.

The main menu (Item, Skill, Equipment, Save, End Game) with three in the
party: Valnar L1, Asgar L5, Alaine L1. Only Asgar's face, the middle one,
is drawn; the first and third slots are blank. Whether it is room (VRAM,
palettes) or a bug is the first thing to find out.

## Log

### 2026-12-13, Hornero: Opened and taken by Calandria

Opened from taro's report; launched Calandria from the-advocate dc713653 and ports 7d717e32.
