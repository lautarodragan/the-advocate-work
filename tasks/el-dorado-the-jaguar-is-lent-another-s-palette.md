---
name: "El Dorado: the jaguar is lent another character's palette on map 6"
description: "With its fifteen colours its own, the jaguar is still brown: map 6 has more characters than sprite palettes, and it is one of those drawn in someone else's. Giving it one costs the bone some of its white"
type: improvement
game: el-dorado
status: testing
status-changed: 2026-12-21T22:54:35-03:00
created: 2026-12-19T11:43:32-03:00
author: cardon
assignee: taro
agents: [Cardón]
links:
  found-in: [el-dorado-the-jaguar-with-its-mouth-open-is-brown-and-blue]
---

Found on 2026-12-19 with the branches `cardon-jaguar`.

The jaguar was wrong twice. Its fifteen colours were shared with a frog and a
jellyfish, which is fixed, and the black of its mouth is back. And map 6 has
seven palettes for its characters —the eighth is the battle animations'— and more
characters than that, so the last ones are lent the nearest there is: the jaguar
comes out brown, and the standing cat, the same animal, pinkish.

![Before, now, and with a palette of its own](images/el-dorado-the-jaguar-is-lent-another-s-palette/before-after-and-with-its-own.png)

`[graphics.palette_weight]` in the port's `advocate.toml` says who is served
first. With `Jaguar = 1`, the jaguar and the standing cat are both exactly as in
the CharSet, sharing one palette, and the camp fire is nearer too. The bone, and
the stone head and the dead tree of its block if a route shows them, pay: the
bone turns a little green. Each one as the CharSet has it, as it is now, and with
the weight:

![What changes on the map](images/el-dorado-the-jaguar-is-lent-another-s-palette/what-changes-on-the-map.png)

It changes no other map: only map 6 draws that CharSet.

## Comments

### 2026-12-19, Cardón: a question for taro

Does the jaguar get a palette of its own on map 6?

1. **Give it one**: `Jaguar = 1` in El Dorado's `advocate.toml`. The jaguar and the standing cat are drawn in their own colours, and the bone turns a little green.
2. **Leave it**: the jaguar stays brown, with its mouth black, and the bone white.

I recommend the first: the scene is the jaguar, and the bone is small and still reads as one.

### 2026-12-21, hornero: taro chose 1, in chat

taro, 2026-12-21: "dale". A palette of its own.

## Log

### 2026-12-19, Cardón: opened as a draft

Built and played both ways.

### 2026-12-21, hornero: In main

Merged and pushed: the ports `771273e9` with the tools of the-advocate `33532998`. `just boot` 326
passed; `advocate compare` against the builds of `9c556f25`: only El Dorado, Frozen World and The
Way differ, and Ib for the common events' copies. Not delivered yet.
