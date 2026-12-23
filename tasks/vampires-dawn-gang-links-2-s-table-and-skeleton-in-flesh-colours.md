---
name: "Vampires Dawn: a barrel, the table and the skeleton of Gang links 2 come out flesh-coloured"
description: "On Gang links 2 (map 43) the top of one of the barrels is drawn almost in a single pink and cannot be told for what it is; the paper on the table —EV0008 and EV0009— and the skeleton come out pinkish too"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-06T23:42:38-03:00
created: 2026-12-04T01:34:40-03:00
assignee: taro
author: hornero
agents: [Hornero, Cardón]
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

### 2026-12-04, Hornero: what can be done without a hack

taro:

> Si en vampires-dawn-gang-links-2-s-table-and-skeleton-in-flesh-colours se puede hacer algo que no sea tan complicado ni hacky, la agregaría a la cola. Lo más naive que se me ocurre es imponer cierto límite a cuántos colores puede perder algo, para forzar otra distribución, pero no sé si funcionaría.

How it works today (`rm2k-snes/wally/src/sprites/split.rs`): characters
take the map's eight object palettes in order (leaders, CharSet events,
then the tiles, each while it fits whole). Whoever does not fit whole is
lent, at the end, the existing palette that draws it nearest
(`Split::lend`), and is drawn with that palette's nearest colours as they
are. Lending never changes a palette, and never asks whether someone else
should be the one to lend. The barrel top, a ChipSet tile, comes last, so
its colours collapse into one pink.

taro's idea of a limit points at the right place, and there are two
non-hacky steps there, cheapest first:

1. **A partial fit before lending.** If a palette has free entries,
   the lent character's colours that move the most pixels go into them,
   and only the rest fall to the nearest. Today a character either fits
   whole or gets nothing. This is the same cost `lend` already counts,
   with room it does not yet use.
2. **Who lends, decided by what the screen shows.** When the best loan
   is still bad, swap: the bad one takes a palette, and the character
   that held it is lent instead, if that lowers the total cost `lend`
   measures (pixels times distance) over the map. The comparison is the
   limit, without a number to tune: no threshold, only "the swap draws
   the map nearer, or it does not".

Neither is a whole repacking of the palettes. That belongs with
[`one-optimisation-for-all-the-converter-s-decisions`](one-optimisation-for-all-the-converter-s-decisions.md).

What is not known yet: whether map 43's palettes have free entries (1),
and how much the swap gains here and on the other maps that lend (2). Both
change pixels on other maps of every port, towards nearer colours. That
is the measurement the task asks for first, with the maps that move,
before and after, for taro to look at.

### 2026-12-04, Hornero: a third step: join two palettes, which Wally already can

taro:

> Nuestro sistema actualmente no permite que dos objetos se acerquen el uno al otro en colores, no? Es decir, si tenemos 2 paletas pero espacio para 1, buscar una paleta "promedio" que le encaje lo mejor posible a ambos objetos?

It can, but not here. `join_two` (`wally/src/sprites/split.rs`) does
exactly that: of every pair of the map's palettes, it joins the one that
loses least, into the fifteen colours Adeleine's merge keeps of both,
weighed by the pixels the map shows. Each of their characters is drawn
with the nearest of them. Today it is only called (`map.rs`) to free a
whole palette for something that needs one, an inn's gold window. A
character that does not fit is lent a palette as it is, and nothing is
joined for it.

So a third step, the most natural of the three because the code exists:
before lending, compare joining the pair that loses least, and giving
the freed palette to whoever did not fit, against today's loan, and keep
whichever draws the map nearer by `lend`'s cost. Steps 1 and 2 stay as
cheaper alternatives to measure next to it.

### 2026-12-06, Hornero: a question for taro

taro no longer sees the barrel broken, and the converter agrees. Today's
Vampires Dawn build (the-advocate `ed71788a`) says for map 43 only
`2 graphic(s) without a palette of their own, drawn with someone else's:
Formal:6, Monster1:4`. The six ChipSet tiles of 2026-12-04 —the paper's
96 and 97, the barrel's 114 and 120, 108 and 132— are not there: since
`c0ccddba` ("Decorative events above the hero and with tiles are painted
too") they are baked into the background and need no sprite palette.

What is still lent is the skeleton (Monster1:4) and a Formal character,
plus the raindrops. Options:

1. **Close it as done** for the barrel and the paper. The skeleton was
   readable already (2026-12-04), and the three Wally steps above stay
   written here for whenever a lent graphic does look broken.
2. **Keep it for the skeleton**: Cardón measures the three steps on what
   is still lent, map 43 and the rest.

Recommended: 1, if the skeleton looks acceptable to you in the build.

### 2026-12-06, taro: a comment

> Moving to `done`, as suggested.

### 2026-12-06, Hornero: done, option 1

Closed as taro chose, option 1: the barrel and the paper were fixed by
`c0ccddba`; the skeleton stays lent, readable. The three Wally steps stay
written above for a lent graphic that does look broken.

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

### 2026-12-04, Hornero: queued

At taro's request, with the two steps of the comment above. It waits for
Cardón's `vampires-dawn-introhaus-the-boy-in-bed-is-drawn-wrong`, which is
also in Wally's sprites and decorations.

### 2026-12-06, Hornero: to Cardón

What it waited for, `vampires-dawn-introhaus-the-boy-in-bed-is-drawn-wrong`,
is done; it stayed queued unnoticed until taro pointed at it. Cardón
takes it from the-advocate `ed71788a` and the ports `e71f7c11`: measure
the three steps of the comments on map 43 and on the other maps that
lend, the barrel first.

### 2026-12-06, Hornero: Cardón stopped, back to todo

Stopped before any change: taro saw the barrel fixed, and the build's log
shows why (the comment above). Its empty worktrees were removed.
