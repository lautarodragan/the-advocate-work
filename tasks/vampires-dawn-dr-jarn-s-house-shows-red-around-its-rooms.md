---
name: "Vampires Dawn: Dr. Jarn's house shows red around its rooms"
description: "Inside Dr. Jarn's house (map 7), where the painkiller is given at the start, what lies between the rooms is drawn solid red, and a few columns cut the roofs black"
type: bug
game: vampires-dawn
status: draft
assignee: hornero
agents: []
author: taro
---

taro, on 2026-12-01, with `vampires-dawn_000.png` and `_001.png` in
`/shared/bug-reports-etc/vampires-dawn/` (the same place, with and without
Dr. Jarn's box "Hm, this should help!"):

> 000 y 001 son _dentro_ de su casa. No sé cómo luce su casa por dentro
> normalmente. Nunca se vio bien en el port. Es la casa a donde vas a que
> te den un painkiller para el dolor de cabeza, al principio del juego.

What is seen: the cells between the rooms, which should be the house's
void, are solid red with tile-shaped edges; in `_001`, at the top left, a
few black columns cut the roofs.

The map is 7, `Dr. Jarns Haus` (ChipSet 14, 20x15, no panorama). The
converter's log on the ports' build of 2026-12-01 (`converter.log`) says,
for it: 117 colours for 96 CGRAM entries (21 merged); the pictures
"Valnar1…5" as 40 objects in 192 tiles, "1 palette(s) from the top"; 15
characters in 10 slots, 4 palettes; a route's graphic change ignored
because the ROM's table of 8 is full. None of that names the red: not
measured yet.

## Log

### 2026-12-01, Hornero: opened

From taro's screenshots and words.
