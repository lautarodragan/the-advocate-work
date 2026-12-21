---
name: "A diagonal of wrong tiles crosses the first background layer"
description: "In The Frozen World's intro (map 10) and Vampires Dawn's map 66 a staircase of 8x8 cells, one column further each row, shows the wrong tile in BG1: black in Frozen World, a dull purple in Vampires Dawn. Mesen's tilemap viewer shows it in the tilemap itself"
type: bug
status: doing
assignee: carpintero
author: taro
agents: [Carpintero]
---

taro, 2026-12-20, with Mesen captures:

> Un bug viejo, que me llamó la atención recientemente. En The Frozen World, durante la intro, hay una línea recta de tiles negros. En su momento lo ignoré (siempre estuvo así), pero recientemente vi lo mismo en Vampires Dawn y me llamó la atención. En el screenshot de TFW están ocultas todas las capas menos BG1. Los de VD tienen ambas versiones: uno con todas las capas (que, igualmente, solo tienen algo BG2 y la capa de objetos), y otra en la cual el ShowText no está y la capa de objetos está oculta. En la de VD la línea no es de tiles negros. Adjunto también otras dos de VD, un screenshot y el Tilemap según Mesen, en el mismo frame.

* [The Frozen World, map 10 "Town Stopped", hero at (31, 39), BG1 alone](images/a-diagonal-of-wrong-tiles-crosses-the-first-background-layer/frozen-world-map-10-bg1-only.png)
* [Vampires Dawn, map 66 "Verwandlung 3", hero at (9, 8), every layer](images/a-diagonal-of-wrong-tiles-crosses-the-first-background-layer/vampires-dawn-map-66-all-layers.png)
  and [without the message nor the objects](images/a-diagonal-of-wrong-tiles-crosses-the-first-background-layer/vampires-dawn-map-66-bg-only.png)
* [Another frame](images/a-diagonal-of-wrong-tiles-crosses-the-first-background-layer/vampires-dawn-map-66-other-frame.png)
  and [Mesen's tilemap at that frame](images/a-diagonal-of-wrong-tiles-crosses-the-first-background-layer/vampires-dawn-map-66-tilemap-mesen.png):
  the staircase is in the tilemap, and breaks where the 32-column halves meet.
