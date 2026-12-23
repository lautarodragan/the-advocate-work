---
name: "Vampires Dawn: Asgar turns green beside a zombie"
description: "On Inneres Schloß (map 50) Asgar and the zombie EV0023 share sprite palette 6, so Asgar is drawn in the zombie's greens; the window lights take palettes 1-4"
type: feature
game: vampires-dawn
status: done
status-changed: 2026-12-10T22:53:31-03:00
created: 2026-12-08T19:32:23-03:00
assignee: taro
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

### 2026-12-08, Cardón: a question for taro: how far the lights go

The change makes the lights share palettes **only until no character is
lent one** (or as few as it can). On map 50 that is three palettes for
the ten lights, at 4 colours and 157 of their pixels. The captures are
in `/shared/captures/2026-12-08-asgar-green-lights/`, with the lights
also forced down to two and to one so you can compare:

| the lights' palettes | colours lost | of the lights' pixels |
|---|---|---|
| 3, what the branch does | 4 | 157 |
| 2 | 9 | 525 |
| 1 | 23 | 4,090 (the corridor's four sit over another carpet than the hall's six) |

Two things to decide:

- **(a) How far the lights go.** Only as far as needed: my pick, and what
  the branch does. Two or one always frees palettes that map 50 then
  does not use. Or always down to two, which costs little more there and
  leaves room for what the map may show later (a picture, the timer, an
  inn's window). One costs fourteen colours more on map 50.
- **(b) The maps where it helps only in part.** On Vampires Dawn's 95,
  127, 220, 221, 222 and 224 the characters alone are more than the
  palettes, so the lights are joined hard and two to four fewer
  characters are lent; on 220 and 221 (Level1 and Level2) the last join
  moves a quarter to a third of the lights' pixels. Options: keep it
  (my pick for a first version, since a character in someone else's
  colours shows more), or take the second split only when it leaves *no*
  character lent, or put a ceiling on what one join may cost, as the
  pictures' join has (`JOIN_FOR_PICTURES_PERCENT`). I did not capture
  those maps.

Recommendation: (a) as needed, (b) keep it, and look at 220/221 when
you pass through them.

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

### 2026-12-08, Cardón: the change: the still drawings yield their palettes first

the-advocate `cardon-light-palettes` (84efcb77), on a26b0ebf:
`drawable_npcs` in `rm2k-snes/wally/src/sprites/split.rs`. On a map
where the map's order lends a character someone else's palette, the
split is done again with the blended graphics of the events that are
only a drawing standing still (`decor::only_a_drawing`, the new
`Ask::yielding`) last: the characters with one palette fewer, then
those, whose palettes `join_two` makes one in pairs —the pair that loses
least— **only until they fit**. The second split is kept if it lends
fewer characters and leaves nobody without a palette. Each join is a
`palette-shared` note in the converter's log. The case is in
`rm2k-snes/wally/tests/lending.rs`, shown red before the change (the
browns lent).

#### The measure again, only the still drawings yielding

With the measuring copy of `advocate` over every port: the second split
is taken on **ten maps, all of Vampires Dawn**; no other port changes.

| map | characters lent | joins | what each join cost (colours, pixels moved of the joined ones') |
|---|---|---|---|
| 43 Gang links 2 | 2 → 0 | 2 | 2, 102/3,732; 2, 61/4,976 |
| 47 Gang oben rechts | 2 → 0 | 1 | 3, 124/3,732 |
| 50 Inneres Schloß | 2 → 0 | 2 | 1, 73/4,976; 3, 84/2,488 |
| 77 | 2 → 1 | 1 | 1, 19/2,488 |
| 95 | 14 → 10 | 6 | the last 13, 691/8,554 (8 %) |
| 127 Beraterkeller | 8 → 6 | 2 | 5, 443/6,220; 9, 719/7,464 |
| 220 Level2 | 7 → 5 | 8 | the last 13, 4,501/17,416 (26 %) |
| 221 Level1 | 10 → 6 | 7 | the last 13, 5,447/17,416 (31 %) |
| 222 Beraterkeller2 | 16 → 14 | 2 | 5, 443/6,220; 9, 719/7,464 |
| 224 Beraterkeller3 | 9 → 7 | 2 | 5, 443/6,220; 9, 719/7,464 |

On four (43, 47, 50, 77's nearly) the lights were all that stood in the
way, and it costs a few percent of the lights' pixels. On the others the
characters alone are more than the palettes, and the lights are joined
hard for two to four characters fewer lent: on 220 and 221 the last join
moves a quarter to a third of the lights' pixels. That is a matter of
looks: see the question in the comments.

#### How far down map 50's lights can go

Forced with a knob of the measuring copy (`CARDON_BLENDED_TARGET`, not
in the branch), each join after the previous one:

| the lights' palettes | the join | colours | pixels moved of the joined ones' |
|---|---|---|---|
| 5 (before) | | | |
| 4 | the four of the hall's middle | 1 | 73 of 4,976 (1.5 %) |
| **3 (what the change does)** | the two by the stairs | 3 | 84 of 2,488 (3.4 %) |
| 2 | the hall's six together | 5 | 368 of 7,464 (4.9 %) |
| 1 | with the four of the corridor, y 21 | 14 | 3,565 of 12,440 (29 %) |

The corridor's four lights are over another carpet than the hall's six:
one palette for all ten loses fourteen colours. Two costs little more
than three; one does not. On map 50 three is enough for no character to
be lent, so the change stops there, and the two palettes more that
forcing would free are used by nobody on that map.

#### A trap of the second split, guarded

The first version, with every blended graphic yielding, left Dooms 2's
map 1 with a leader candidate that is also an event, `Graignew:0`,
without a palette (the build stopped in the bank). With only the still
drawings yielding Dooms 2 does not take the second split, and
`drawable_npcs` now refuses a second split that leaves without a palette
anyone the first one gave one. Why the second split dropped it I did not
find; the guard holds whatever it is.

### 2026-12-08, Cardón: verified, and to testing

#### A correction to the count above

The table above lists the maps where the second split joins palettes.
Three more take it without any join, because the still drawings fit into
the characters' palettes once they come last: Vampires Dawn's Shannar,
15 (`blacksmith:6` no longer lent, 6 → 5), and 150 (4 → 3), and Sunset
over Imdahl's map 3 (16 → 15). So it is **thirteen maps of Vampires Dawn
and one of Sunset**; the other ports do not change.

#### Verified, with the branch's tools (`just install-local .local-tools advocate`)

- `cargo test -p wally` and `cargo clippy -p wally --all-targets`:
  green, clean. `lending.rs`'s new case was red before the change.
- `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`: 1616 passed, 52 skipped,
  1 xfailed.
- the-advocate's `just test`: 31 passed.
- ABL's `just tests`: 665 passed, 2 skipped; `abl.sfc` sha256 `a46c3a8b…`.
- Vampires Dawn built; its tests (`pytest -k vampires_dawn`): green but
  `test_vampires_dawn_bat_tileset.py`, the band's known red, which
  Calandria's fix on main (3a0a62a5, merged into the branch) addresses.
  Two goldens of Shannar changed, in their own commit
  (`vampires-dawn-shade-shannar`, 126 pixels; `…-hero-on-shannar-s-road`,
  92 among the chickens): the blacksmith in its own palette and the other
  lent sprites a step off in a few pixels.
- A new test, `tests/test_vampires_dawn_lights_yield.py`: Asgar and
  Alaine on map 50 with switches 425 and 426, both cores. It was red
  without its golden; the converter before the change draws 518 of its
  pixels differently. Golden in its own commit.
- Sunset over Imdahl rebuilt; its tests: 5 passed.

After merging main (Calandria's band fix, `runtime/picture_far.s`) the
suites were not run again on the merged tree.

Captures, before / after / forced to two / forced to one, both cores
(identical at 15 bits): `/shared/captures/2026-12-08-asgar-green-lights/`.

The book: the divergence "Translucent events end up opaque" and the
optimization's entry say it (the-advocate-docs `cardon-light-palettes`).

#### To merge

the-advocate `cardon-light-palettes`, the ports `cardon-light-palettes`,
the-advocate-docs `cardon-light-palettes`. Reinstall `advocate`.

### 2026-12-08, Hornero: maps 220 and 221 captured

Captures of maps 220 and 221, before and after, for taro: /shared/captures/2026-12-08-asgar-green-lights-220-221/.

The crowded spots of maps 220 and 221 too, in `crowded/` of that folder:
improved where the executioner, the flames, a guard, the chests and the
statues get palettes of their own; not in 221's hall at (18, 30), whose
soldiers and villagers are still lent, now another palette —the one
under the hero is drawn with blue hair where the original has orange—.

### 2026-12-08, Hornero: merged, verified and delivered

Merged and verified at the-advocate cd5eadd0, the ports e2d370b0: crate-test wally, just test (31), lint, test-game 1616 passed, the ports' build and boot 253 passed, ABL 665 passed. Delivered every game and ABL.

### 2026-12-10, Hornero: done, by taro

taro closed it on 2026-12-10.
