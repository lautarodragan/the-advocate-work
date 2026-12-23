---
name: "Vampires Dawn: Introhaus's boy in bed is drawn wrong"
description: "On map 27, Introhaus, an 8x8 tile covers the lower left quarter of the boy's face and the piece of bed that should cover his left arm is not drawn; right before Vampires Dawn painted its decorative events, wrong after"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-05T22:11:46-03:00
created: 2026-12-04T20:23:39-03:00
assignee: taro
agents: [Cardón]
author: taro
links:
  relates: [vampires-dawn-tops-of-towers-trees-and-graves-are-not-drawn, what-a-map-does-when-its-planes-do-not-fit, decorations-above-the-hero-as-masks-behind-bg1]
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

## Comments

### 2026-12-04, Hornero: taro's reading, and what the dump says

taro:

> creo que, independientemente de la prioridad, siempre se vería mal. la única solución, creo, es dejar que ese pedazo de cama esté en la capa de objetos. es el EV0011 en ese mapa (Introhaus). deberíamos poder detectar que no tenemos que hornearlo. tal vez el problema es que el evento EV0011 del mapa Raum (14) tiene ese teleport, `Teleport: 0027:Introhaus (4,9)`, que te deja directamente en la cama. imagino que no se puede caminar por la cama, y nuestro análisis estático determina que nunca se podría caminar por ahí, ignorando que un teleport te deja ahí. usa el tileset Hausinnen4... hmmm... la cama justo tiene passability en ese tile, y no tiene passability en los otros 3 tiles. agregué introhaus-chipset-bed-passability.png, una captura del rpg maker 2000. pero esto es un contra-ejemplo para mi hipótesis...

![Hausinnen4's bed in RPG Maker 2000's passability](images/vampires-dawn-introhaus-the-boy-in-bed-is-drawn-wrong/chipset-bed-passability.png)

From the dump: map 27's `EV0011` stands at (4, 9), the exact cell Raum's
teleport leaves the hero on. It has a single page on layer 2, above the
hero, with no commands, so the setting takes it as a decoration and
paints it. The bed's tile there is passable, as taro's capture shows, so
the static analysis did not need the teleport to know the hero can stand
there. That hypothesis does not explain it, as taro says.

What taro asks for: such a piece stays an object. The rule to find is
which decorations cannot be painted. A tree top over a cell the hero walks
under paints fine, so "the hero can stand under it" alone is not the
rule. Whoever takes this compares the two: what the painted layer above
holds on (4, 9) and why one 8x8 tile comes out opaque over the face and
another is missing.

### 2026-12-04, Hornero: the castle's tree tops are in their own layer; Introhaus's may not be

taro:

> Pero las copas de los árboles se hornean en bg2, no? al menos en el jardín del castillo, la única parte del arbol que parece estar horneada en bg1 es la base, 2×1 tiles (w×h).

![Castle garden, all layers](images/vampires-dawn-introhaus-the-boy-in-bed-is-drawn-wrong/castle-garden-tree-tops-all-layers.png)
![Castle garden, BG1 only](images/vampires-dawn-introhaus-the-boy-in-bed-is-drawn-wrong/castle-garden-tree-tops-bg1-only.png)

Right: on Asgars Schloss the tree tops are painted into the layer above
(`decor.rs`: "above the hero, opaque: into the layer above"), and there
the layer above is a background of its own. A piece in it keeps its
transparent pixels over the hero.

The hypothesis that follows, not yet checked: on Introhaus the layer above
is not a background of its own. The converter says map 27's panorama
"goes flattened", and in such a layout the tiles above the hero may share
BG1 with the ground and be told apart only by each tile's priority bit.
Then a painted piece is a whole 8x8 tile either above or below every
object. The tile with the bed's edge over the face comes out over the boy,
and the one that should cover his arm comes out under him, which is
taro's two artefacts. If so, the rule is: a decoration above the hero is
painted only on a map whose layer above is a background of its own, and
otherwise it stays an object, as taro asks.

## Log

### 2026-12-04, Hornero: opened in `todo`

At taro's report. A regression against the build from before the
decorations, with taro's captures of both and the direction of the fix
in their words.

### 2026-12-04, Hornero: taken for Cardón

At taro's request: he made the decorative events.

### 2026-12-05, Hornero: the bed goes through the masks

taro found every "after" of `cardon-introhaus` worse except the bed; the
research [`what-a-map-does-when-its-planes-do-not-fit`](what-a-map-does-when-its-planes-do-not-fit.md)
found the object mask, which taro chose. The bed is fixed by
[`decorations-above-the-hero-as-masks-behind-bg1`](decorations-above-the-hero-as-masks-behind-bg1.md);
`cardon-introhaus` is not merged. This one stays with Cardón until then.

### 2026-12-05, Cardón: fixed by the masks, to testing

The bed's pieces above the boy are masks behind BG1 now
([`decorations-above-the-hero-as-masks-behind-bg1`](decorations-above-the-hero-as-masks-behind-bg1.md),
branch `cardon-masks`): the face and the arm are drawn as RM2k does. The
ports' `test_vampires_dawn_introhaus_bed.py` and its golden guard it, red
on the base ROM. Captures in `/shared/captures/2026-12-05-decoration-masks/`.

**2026-12-05, taro**: declared done, having played the castle on the build from the-advocate 206750ce and ports eba8e70a.
