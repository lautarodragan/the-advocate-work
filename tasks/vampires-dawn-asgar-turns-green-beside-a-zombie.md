---
name: "Vampires Dawn: Asgar turns green beside a zombie"
description: "On Inneres Schloß (map 50) Asgar and the zombie EV0023 share sprite palette 6, so Asgar is drawn in the zombie's greens; the window lights take palettes 1-4"
type: feature
game: vampires-dawn
status: doing
assignee: Cardón
author: taro
agents: [Cardón]
---

taro, on 2026-12-08
(`/shared/bug-reports-etc/vampires-dawn/asgar-green-Inneres-Schloß/`, with
a Mesen savestate there):

> map name: Inneres Schloß
> map id: 50
>
> Asgar luce verde.
>
> El zombie (EV0023) y Asgar parecen compartir paleta (palette index 6,
> address $E0, según el debugger de Mesen)
>
> Las luces parecen usar las paletas 1-4. Supongo que es porque tienen
> horneadas parte del mapa, para dar el efecto de transparencia.

And, in chat:

> No es necesariamente un bug, técnicamente. Todo está funcionando como
> diseñado. Sería un nuevo feature, tal vez, o una mejora.

![All layers](images/vampires-dawn-asgar-turns-green-beside-a-zombie/all-layers.png)
![Next to the zombie](images/vampires-dawn-asgar-turns-green-beside-a-zombie/next-to-zombie.png)

Not measured yet: which characters the converter merged into each sprite
palette on map 50, and why the lights take four.

## Comments

### 2026-12-08, Hornero: a question for taro: who keeps a palette of their own

Ways, to be measured before choosing:

- **(a) The hero never shares a palette.** The one character on every
  screen keeps its colours; the others merge among themselves. Cheap,
  and a rule for every game.
- **(b) The lights share among themselves first.** Their baked
  translucency is pinks over the same carpet; if four palettes hold what
  one or two could, the characters get the rest.
- **(c) Sprite palettes as a cache at run time**, as the sprite slots
  are: each character's palette goes up when it comes on screen, and with
  all eight taken the one furthest from the hero waits or borrows the
  nearest. Asgar and the zombie only share if both are on screen and
  there is no room. A project of its own.
- **(d) The merge weighs how far the colours move**, so a green palette
  does not swallow a pale skin one when a closer pair was available.

Recommendation: measure map 50 first; then (a) and (b), cheap, and (c)
only if the measure shows maps where that is not enough.

### 2026-12-08, Hornero: taro's choice: (b)

taro, on 2026-12-08:

> Todas son buenas ideas. Por ahora, me gustaría ir or (b). Creo que las
> luces podrían compartir 2 paletas (o incluso 1, tal vez) en lugar de 4.
> El desafío sería poder analizar estáticamente y detectar estos casos,
> pero tal vez ya tenemos la maquinaria: eventos que consideramos
> decorativos y tienen transparencia, en los cuales horneamos parte del
> mapa.
>
> Mi conjetura es que los colores perdidos en la luz se van a notar menos
> que en otros lados. La alfombra o la pared pueden quedar "mal", pero de
> una u otra ya están cambiadas para estar "iluminadas", así que se
> disfraza un poco.

So: the translucent decorations with the map baked under them —the
machinery that already finds them— merge their palettes among
themselves first, down to two or one, before any character's palette is
merged. Their lost colours are the ones that show least. (a), (c) and
(d) stay as ideas.

## Log

### 2026-12-08, Hornero: to todo: (b)

taro chose (b) on 2026-12-08: the baked translucent decorations share their palettes among themselves first. To todo; no agent until asked.

### 2026-12-08, Hornero: taken for Cardón

Taken for Cardón, who found the window lights' opaque beams with the decorations' baking. From the-advocate a26b0ebf (the band of BG2 merged, its verification still running: Hornero says if it turns red), the ports 70aa5ee7, the docs 1c2ca0e.

### 2026-12-08, Cardón: the measure: why the lights take four, and where else

From the-advocate a26b0ebf, the ports 70aa5ee7, built with the tools
of that commit and then with a measuring copy of `advocate` (an
uncommitted print of each map's split, branch not to merge).

#### Map 50, why the lights take four palettes

Its ten window lights are `Torch` events, translucent, above the hero,
**animating in place** (`animation_type` 1): so they are not decorations
—`decor::select` leaves out one above the hero that animates, since the
layer above has a single drawing— and stay objects. Being translucent,
each is named `Torch~horneado:50:<x>:<y>` by the converter
(`decorate_translucent`): its poses blended over the map under its own
cell. Each cell's carpet or wall is different, so each light is a
graphic of its own of up to fifteen colours, and in the map's order
—events 1-6, 20, 21, 24, 25 are before the zombie, 23, and Asgar's and
Alaine's rows, 29 and 30— they took five palettes holding only lights.
With the leader's and the zombie's (`Monster1:5`) and `Formal:6`'s, the
eight were gone, and the two characters left were lent one:
`Chara4:6` (Alaine) and `modified2:2` (Asgar), drawn with the nearest
colours of the zombie's greens. The converter's log said so: "2
graphic(s) without a palette of their own, drawn with someone else's:
Chara4:6, modified2:2".

#### Across the ports (first measure: every blended graphic yielding)

Maps where blended graphics have palettes holding only them, and of
those where a character is lent one at the same time:

| game | maps | blended-only palettes | and a character lent |
|---|---|---|---|
| A Blurred Line | 308 | 4 | 0 |
| The Book of Three | 89 | 17 | 3 |
| Desert Nightmare | 189 | 0 | 0 |
| Dooms 2 | 93 | 8 | 1 |
| El Dorado | 13 | 4 | 4 |
| Frozen World | 155 | 1 | 1 |
| Sunset over Imdahl | 65 | 11 | 5 |
| Vampires Dawn | 438 | 67 | 17 |
| Zounds | 189 | 7 | 2 |

Most of those 17 in Vampires Dawn lend because the characters alone
are more than the palettes (tiles and characters past the eighth); in
two, 43 and 50, the lights are all that stands in the way.

That first version made **every** blended graphic yield, and Dooms 2's
map 1 showed why not: there the party is chosen among translucent
characters (`June~horneado…`, `clown~horneado…`), which are characters,
not lights; joining them cost up to 31 % of their pixels, and the split
left a leader that is also an event, `Graignew:0`, without a palette
(the build stopped: "Graignew:0 is not in the palette split"). So only
the blended graphics of events that are **only a drawing standing
still** yield: one page, no condition, no command, no way of moving,
nobody names it —`decor::select`'s test before it looks at the layer
and the animation—.
