---
name: "The lossy optimisations, offered as decisions"
description: "Analyse a friendlier system for the converter's lossy optimisations: the build lists the decisions a port has to take —an impossible ShowPicture that qualifies for baking into a ChipSet, with its cost— each with a default suggestion, instead of hand-written recipes and forked maps in patches/manual/"
type: research
status: todo
status-changed: 2026-12-01T13:44:37-03:00
created: 2026-12-01T13:44:37-03:00
assignee: hornero
agents: []
author: taro
links:
  relates: [artistic-decision-patches, one-optimisation-for-all-the-converter-s-decisions, the-b-twins-pictures-panoramas-and-talk, four-runtime-branches-only-other-ports-assemble-are-linted-by-nobody, a-veil-over-a-scrolling-panorama-in-mode-1]
---

taro, on 2026-12-01, about the Hover-Tram on the terrace (ABL's map 32),
baked into a ChipSet by a hand-written recipe
(`patches/manual/ChipSet/0055.json`) and a forked map
(`patches/manual/maps/Map0032.json`):

> exportar los parches no tiene sentido, porque los parches solo existen
> para lidiar con las limitaciones de la snes.
>
> una consecuencia de eso es que, en el caso de un juego hecho directamente
> en advocate, tampoco tiene sentido usar un parche.

> pero que existen dos formas de ofrecer una ux amigable para esta
> herramienta:
> - que el build detecte automáticamente este caso, y ofrezca esta solución
> - que sea parte de the advocate, y ofrecerlo, pero que se tenga que
>   ejecutar una parte del build separada de otras
>
> esto vuelve a mi tarea de las decisiones versionadas.
>
> basicamente, las decisiones lossless no requieren input, pero los lossy,
> sí.
>
> en un mundo ideal, advocate generaría una lista de decisiones que hay que
> tomar, junto con sugerencias default.
>
> "este ShowPicture es imposible, pero califica para
> Optimizations.ShowPicture.BakeIntoChipset". costo: x.
>
> en cualquier caso, esa es una funcionalidad ofrecida por the advocate,
> así que no puede estar probada en ports.
>
> creo que estamos probando dos cosas distintas a la vez en ese test: esa
> receta, que hoy solo usa ese caso, y el sistema de parches.
>
> lo ideal seria replicar completamente eso en el juego de pruebas: una
> ShowPicture con las mismas condiciones, que sea imposible mostrar, pero
> que califique para esta optimización.
>
> todo esto es conceptual — no quiero introducir todos estos cambios por un
> test.

What to analyse, as a proposal for taro before any code:

* which of the converter's decisions are lossless (taken with no input)
  and which lossy (the port has to choose), starting from the book's
  "Optimizations" section;
* how the build would detect the cases and list them, each with what is
  lost, what it costs and a default —with `ShowPicture` baked into a
  ChipSet as the first worked example: what makes a picture qualify (it
  never moves, it does not fit as objects or as a picture), what the
  recipe and the forked map do today by hand—;
* where the decisions taken live (versioned, as
  [`artistic-decision-patches`](artistic-decision-patches.md) asks), and
  what happens to `patches/manual/` and to the hand-written recipes;
* how each optimisation is tested as the-advocate's, in the test game,
  with a situation that needs it —for the baking, a `ShowPicture` that
  cannot be shown and qualifies— instead of a port's content; and what
  that means for the test game's depot (map 61), which uses a
  `patches/manual/` recipe today.

## Log

### 2026-12-01, Hornero: opened

From taro's words above. In the meantime ABL's `test_hover_tram.py` comes
back, in
[`the-b-twins-pictures-panoramas-and-talk`](the-b-twins-pictures-panoramas-and-talk.md).
