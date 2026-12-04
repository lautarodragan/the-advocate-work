---
name: "Vampires Dawn: a barrel, the table and the skeleton of Gang links 2 come out flesh-coloured"
description: "On Gang links 2 (map 43) the top of one of the barrels is drawn almost in a single pink and cannot be told for what it is; the paper on the table —EV0008 and EV0009— and the skeleton come out pinkish too"
type: bug
game: vampires-dawn
status: todo
author: hornero
agents: [Hornero]
---

taro, on 2026-12-03, with `Gang links 2 - EV0008 EV0009 - rpg_rt.png`
(RPG_RT under Wine) and `… - advocate.png` (the port) in
`/shared/bug-reports-etc/vampires-dawn/`:

> esos dos eventos son decorativos, y se ven mal en nuestro engine.

EV0008 and EV0009 of map 43 are one page each, no commands, with a tile
of the ChipSet as graphic —`character_index` 97 and 96, no CharSet—, at
(18,9) and (17,9): the paper on the table. In the port it is pinkish;
the skeleton standing behind the table, another event, comes out in
flesh tones instead of white. It looks like both are drawn with a
palette that is not theirs. The torches on the walls are a separate
thing: [`vampires-dawn-lights-and-shadows-over-the-hero`](vampires-dawn-lights-and-shadows-over-the-hero.md).

Not reproduced by Hornero: from taro's captures.

## Comments

### 2026-12-04, Hornero: the palettes run out

The converter's log for map 43 (ports `69fc00aa`): `8 graphic(s)
without a palette of their own, drawn with someone else's:
@tile:sd3_castle_inside:108, 114, 120, 132, 96, 97, Formal:6,
Monster1:4`, and `the raindrops have no palette with room and are lent
2`. 96 and 97 are the paper (EV0009, EV0008); 114 and 120 are the
barrels, top and bottom (EV0012 to EV0019, at x 4 and 18); 108 and 132
are EV0027 and EV0034 at (11,9) and (11,7); Monster1:4 is the skeleton.
So the sprite palettes run out on this map, and these take the nearest
one's. `decorative_events` does not take them: tile-graphic events are
not baked.

## Log

### 2026-12-04, Hornero: opened as a draft

From taro's captures; the cause is not known yet.

### 2026-12-04, taro: what looks broken is a barrel

> lo que se ve mal no es el papel sino la parte superior de uno de los
> barriles. es cierto que el papel y el esqueleto salen con color rosado,
> pero el barril es mucho peor, porque tiene casi completamente 1 solo
> color (ese mismo rosado), así que ni se entiende qué se supone que
> tiene que ser. luce roto a simple vista. el esqueleto y el papel se
> entienden, al menos. si son parte del mismo problema (colores/paletas
> disponibles), entonces está bien que vayan juntos, pero lo más
> prioritario a resolver es el barril.

### 2026-12-04, Hornero: to `todo`

At taro's request. The barrel first; the paper and the skeleton with it
if the cause is the same palette.
