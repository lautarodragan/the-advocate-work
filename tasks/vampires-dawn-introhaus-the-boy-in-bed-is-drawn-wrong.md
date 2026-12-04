---
name: "Vampires Dawn: Introhaus's boy in bed is drawn wrong"
description: "On map 27, Introhaus, an 8x8 tile covers the lower left quarter of the boy's face and the piece of bed that should cover his left arm is not drawn; right before Vampires Dawn painted its decorative events, wrong after"
type: bug
game: vampires-dawn
status: todo
author: taro
links:
  relates: [vampires-dawn-tops-of-towers-trees-and-graves-are-not-drawn]
---

Seen by taro on 2026-12-04, comparing builds while chasing
[`vampires-dawn-klennar-and-asgars-schloss-lag`](vampires-dawn-klennar-and-asgars-schloss-lag.md),
in Mesen2. In their words:

> En Introhaus (mapa 27), el niño en la cama se renderiza mal en el juego original, bien en baked groups, bien en before-decorations, mal en no-regen.

"The original game" there is read as the normal build,
`/shared/builds/vampires-dawn/` (the-advocate `28a430d7`, the ports
`300d21d1`). So it is wrong in the two builds with the decorative events
painted, the normal one and no-Regen, and right in the two from before
them: `vampires-dawn-before-decorations` (the-advocate `6131c125`, the
ports `7be3a03f`) and `vampires-dawn-before-baked-groups`. The change
that brought it is Cardón's decorative events above the hero (the-advocate
`0b9a27d1`, the ports `300d21d1`).

![Right](images/vampires-dawn-introhaus-the-boy-in-bed-is-drawn-wrong/right.png)
![Wrong](images/vampires-dawn-introhaus-the-boy-in-bed-is-drawn-wrong/wrong.png)

The right one with only the objects layer on, from taro: the boy, the
piece of bed over him and the visitor are all objects there.

![Right, objects only](images/vampires-dawn-introhaus-the-boy-in-bed-is-drawn-wrong/right-objects-only.png)

> El wrong tiene dos cosas que me llaman la atención:
> - un tile de 8x8 tapa el cuadrante inferior-izquierdo de la cara del niño
> - un tile de 8x8 de la cama, que debería tapar el brazo izquierdo del niño, no se renderiza
>
> en el que está bien, el pedazo de cama que tapa al niño parece estar en la capa de objetos, mientras que, en el que está mal, parece estar en bg1. cuando está renderizado en bg1, supongo que pierde la posibilidad de tener transparencia, y aparece sobre o detrás del niño completamente. apagando las capas y dejando solo bg1, la cama está entera y bien, así que no es que le falte un pedazo. debe haber ser que uno de los tiles tiene prioridad por sobre objetos y el otro no, pero, técnicamente, ambos están mal. deberían estar en bg2 (misma capa del texto, si se puede) o capa de objetos.

taro's captures are also in `/shared/bug-reports-etc/vampires-dawn/`
(`introhaus-sprite-right.png`, `introhaus-sprite-wrong.png`,
`introhaus-sprite-right-obj-only.png`).

**What it points at, not verified yet**: the piece of bed over the boy is
a decorative event above the hero, which the setting now paints into a
background layer instead of leaving it an object. A painted piece above a
character has to keep the character's pixels where the piece is
transparent. In BG1 that depends on each tile's priority bit against the
objects', and one of the two tiles came out with the wrong one. taro's
direction for the fix: such a piece goes in BG2, the text's layer if it
can share it, or stays an object.

**To reproduce**: a new game; the intro reaches map 27.

## Log

### 2026-12-04, Hornero: opened in `todo`

At taro's report. A regression against the build from before the
decorations, with taro's captures of both and the direction of the fix
in their words.
