---
name: "A crowd too big for the sprite cache takes turns"
description: "When more characters are on screen than the sprite cache has slots, the furthest from the hero wait for good; instead the ones beyond a distance take turns, one slot handed over per vblank, so each blinks out of phase with the others"
type: feature
status: todo
status-changed: 2026-12-08T22:41:23-03:00
created: 2026-12-08T22:41:23-03:00
assignee: hornero
author: taro
links:
  relates: [vampires-dawn-the-execution-s-crowd-still-waits-far-from-the-hero]
---

taro, on 2026-12-08, about the characters missing at Vampires Dawn's
execution and in crowds in general (the sprite cache's rule, Calandria's:
with the cache full the furthest from the hero waits, `runtime/cache_slots.s`
in the-advocate):

> ¿qué tan costoso sería hacer que titilen intermitentemente? Es decir,
> que no desaparezcan consistentemente los que están más lejos del héroe
> permanentemente y que queden visibles permanentemente los que están
> cerca hasta que cambie la distancia, sino que [...] si tenemos una lista
> de 16 NPCs y podemos mostrar 8, que la lista rote constantemente

And after Hornero's answer —the limit is VRAM, so every turn is a pose
uploaded in the vblank, and the cache hands over one slot a pass on
purpose—:

> me parece bien tu punto como optimización de tener un grupo reservado y
> podemos definir cierta distancia al héroe a partir de la cual, o sea,
> que sea tomar como la distancia al héroe como un factor, como una
> variable de priorización. [...] podríamos subir igual 1 por bblank.
> Entonces, seguir haciendo como hacemos, que sea máximo 1 por bblank. Y
> el titileo va cambiando de personaje en personaje. [...] el titileo está
> desfasado. [...] Supongo que lo que puede pasar ahí es que quede 4
> fotogramas sí, 4 fotogramas no.

## What

- **The nearest stay.** The characters within a distance of the hero
  keep their slots, as today.
- **The rest take turns**: with the cache full, each vblank hands one
  slot over, from the one that has shown longest to the one that has
  waited longest. Each blinks, out of phase with the others. With 16
  characters and 8 slots for them, about 8 frames shown and 8 hidden; a
  faster blink needs more poses per vblank.
- **Distance is a weight**, not only a cut: a nearer one could stay
  longer per turn.

To measure first: how many poses a vblank can take beside what it
already uploads (the map's strips, walking poses, palettes), on the
execution (Vampires Dawn, Shannar) and ABL's farm (map 127). That number
sets how fast the blink can be; how it looks is taro's.

## Log
