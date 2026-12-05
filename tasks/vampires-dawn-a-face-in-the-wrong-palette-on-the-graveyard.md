---
name: "Vampires Dawn: a message's face in the wrong palette on the graveyard"
description: "On the graveyard of Asgars Schloss (map 28) Asgar's face in a message comes out in red and white, in someone else's palette; on other maps the same face is right"
type: bug
game: vampires-dawn
status: doing
assignee: chaja
author: hornero
agents: [Hornero, Chajá]
links:
  found: [a-parallel-system-change-under-a-face-may-repaint-it]
---

taro, on 2026-12-03, with `/shared/bug-reports-etc/vampires-dawn/graveyard-showmessage-palette.png`:

> paleta aparentemente incorrecta para la cara del ShowMessage.
> normalmente se ve bien. en ese mapa se ve mal en al menos dos lugares.

The capture: Asgar's face, "Oh Garnak ! I wish, you would have escaped
that damn priest.", drawn in reds and whites over the graveyard. The
other place taro saw it is to be found.

Not reproduced by Hornero: from taro's capture.

## Log

### 2026-12-04, Hornero: opened as a draft

From taro's capture.

### 2026-12-04, taro: the map is Asgars Schloss

> este es el cementerio que aparece en el castillo, en Asgars Schloss. no
> es un mapa dedicado al cementerio. es el mismo mapa donde no se
> renderizan los eventos decorativos que van sobre otras cosas con
> transparencia, y que tiene algunas sombras opacas y sobre el héroe en
> lugar de translúcidas. es un mapa relativamente grande (100×120), con
> gran cantidad de eventos decorativos, y panorama.

Map 28: 100x120, panorama `valley`, 328 events. The same map as
[`vampires-dawn-tops-of-towers-trees-and-graves-are-not-drawn`](vampires-dawn-tops-of-towers-trees-and-graves-are-not-drawn.md)'s
EV0212 and EV0217.

### 2026-12-04, Hornero: to `todo`

At taro's request.

### 2026-12-04, Hornero: taken for Chajá

At taro's request, analysis first. If the fix is clear it is done here. If
it is a real limit of the layout, taro's plan: a `research` task, closed
and linked, with its page in the book, and this bug back to `todo` with
what there is to decide. Chajá studied map 28's CGRAM today for
[`a-panorama-seen-only-through-a-band-of-the-map`](a-panorama-seen-only-through-a-band-of-the-map.md).
