---
name: "A picture too wide for the objects shows as a band of BG2"
description: "A picture over a map that fills the objects' line —a place's title, Vampires Dawn's ASGAR'S CASTLE— is drawn as a band of BG2 switched by HDMA, as the message window is, and the converter decides per picture which way each one goes"
type: feature
status: doing
author: hornero
assignee: Calandria
agents: [Calandria]
links:
  blocks: [vampires-dawn-asgar-s-castle-title-picture-is-cut]
---

taro, on 2026-12-08, about the castle's title
([`vampires-dawn-asgar-s-castle-title-picture-is-cut`](vampires-dawn-asgar-s-castle-title-picture-is-cut.md)):

> sumar otra capa de bg es una opción, pero sería solo mientras dura la
> imagen, que se ve una sola vez
>
> agregar backgrounds cuesta colores, y no tiene sentido perder colores
> _para siempre_ por una imagen que se muestra una vez, y algunos mapas no
> tienen capas disponibles
>
> mostrar el nombre de la ciudad o pueblo la primera vez que se ingresa es
> un patrón común en RPGs. creo que es un patrón que amerita una solución
> a medida.

And, choosing (d) and (g) of that task's comments:

> ohhh sí! me agrada (d)! me parece bien tu sugerencia: d+g. [...] tal
> vez mediría qué imágenes caerían en este grupo, y también listaría
> todas las imágenes de Vampires Dawn que de usan para esta
> funcionalidad, por si alguna queda afuera.

## What

- **(d) The band.** On the picture's lines HDMA points BG2 at a tilemap of
  its own, pinned to the screen; on the others BG2 is still the layer
  above, with the camera. As the message window already does
  (`build_hdma` in `runtime/messages.s`). Its palette goes up while it
  shows and comes back after: no colour is lost for good. The map keeps
  scrolling and the hero keeps moving. With the camera at rest —on the
  16-pixel grid— the band carries a copy of the layer above's cells and
  only the cells with ink are replaced; while the camera moves the band
  loses the layer above on its lines, as a message without a background
  does. A message at the same time shares the tables; if they overlap,
  the message wins.
- **(g) The converter routes.** It knows each picture's slivers per line
  when it builds: past a threshold, the band; covering the screen, the big
  picture in mode 1; otherwise objects, as today. And the build says
  which went where.

The fade is taro's to choose (additive glow from black, a 50% step,
mosaic, a cut): the first version picks one and says which.

## Log

### 2026-12-08, Hornero: taken for Calandria

Taken for Calandria from the-advocate 8f8f64d1, the ports 70aa5ee7, the docs 1bf7f35. First the measure taro asked for —which pictures of every port fall in the band, and every Vampires Dawn picture this is for— then the feature.
