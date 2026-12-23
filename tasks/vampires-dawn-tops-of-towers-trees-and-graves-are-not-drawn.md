---
name: "Vampires Dawn: the tops of towers, trees and graves are not drawn"
description: "On several maps the upper part of towers, trees and graves —likely decorative events— is not drawn at all, neither as an object nor in the background"
type: bug
game: vampires-dawn
status: done
status-changed: 2026-12-04T10:22:08-03:00
created: 2026-12-04T01:34:40-03:00
author: hornero
agents: [Hornero, Cardón]
links:
  found: [vampires-dawn-decorations-that-do-not-fit-stay-objects]
  relates: [vampires-dawn-introhaus-the-boy-in-bed-is-drawn-wrong]
---

taro, on 2026-12-03, in `/shared/bug-reports-etc/vampires-dawn/wrong-layer-or-priority/`:

> otros parecen no renderizarse en absoluto, y sospecho que es por un
> límite del mapa, tal vez relacionado con el que lleva panorama.
> sospecho que son todos eventos decorativos que ni se muestran como
> objetos ni se hornean en capas.

The captures: `towers-missing-tops-1`, and the same with layers turned
off in the emulator (`-bg1-off`, `-bg2-off`, `-bg1-off-bg3-off`),
`flying-bat-missing-tower-tops`, `trees-missing-tops`,
`graveyard-missing-graves-tops`, `vampires-dawn_019`,
`vampires-dawn_036`.

What to look for first: the converter's log for those maps —an event
left out past a limit says so there— and whether the map has a
panorama. Possibly the same lead as
[`vampires-dawn-lights-and-shadows-over-the-hero`](vampires-dawn-lights-and-shadows-over-the-hero.md):
`decorative_events` is off for this game.

Not reproduced by Hornero: from taro's captures.

## Comments

### 2026-12-04, Hornero: decorative_events does not reach them

taro built with `[graphics] decorative_events = true` (ports `69fc00aa`
plus that line, not committed) and nothing changed on map 28. The
converter's log of that build says why:

* `map 28: WARNING, 299 events and the console's RAM holds 120: 179 are
  left out: 179 lose only their looks` —the missing tops are among
  them—, and `120 drawn events and the console's table holds 104`: 16
  more not drawn.
* 175 of map 28's 328 events are one page, a CharSet, translucent, on
  the layer **above** the hero; EV0212 and EV0217 are two pages and a
  ChipSet tile, above the hero. The book's "Baked decorative events"
  takes only one page with a CharSet, on the lower layer or the hero's:
  none of these qualify, so the setting leaves them as objects and the
  RAM leaves most of them out.

So the way is to bake what is above the hero too —into a layer above
it— and tile-graphic events, or whatever the measurement says; not the
setting alone.

## Log

### 2026-12-04, Hornero: opened as a draft

From taro's captures; maps and events not identified yet.

### 2026-12-04, taro: they are events

> con el chipset correcto, ahora puedo confirmar que las copas de los
> árboles que no aparecen son eventos (EV0217 y EV0212, por ejemplo).
> sospecho que eso aplica a todos los casos que vi de cosas que irían
> sobre el héroe y no se ven en absoluto.

EV0212 and EV0217 are on map 28, Asgars Schloss —100x120, panorama
`valley`, 328 events—, at (47,91) and (46,91): two pages each, a ChipSet
tile as graphic, on the layer above the hero, no commands.

### 2026-12-04, Hornero: to `todo`

At taro's request. First, taro tries `decorative_events = true` in the
game's `advocate.toml` by hand.

### 2026-12-04, Cardón: what map 28's missing tops are, and the plan

Tools `edef46f3`, ports `69fc00aa`, branches `cardon-bake-above-the-hero`.

Map 28's 328 events, by what they are: 158 + 17 are one page of
`chara_01`, translucent, above the hero, no commands —a black 16x32 bar
(character 4, facing left, middle column) or a black wedge (characters 0
and 2): **the castle's and the trees' shadows**—; 13 are one page of a
ChipSet tile above the hero (the tops of towers and trees: tiles 79, 120,
121, 48, 49, 82, 83); 16 are two pages, a tile above the hero and the
same tile **below** him under switch 29, `Fledermausverwandlung` —the bat
flies over the tree tops—; five more are nothing, and a tile above under
switch 39, `leitergehen`, the ladder.

Why the setting changed nothing: the RAM's trim runs in the converter
**before** Wally, and the 179 it leaves out are gone from the map Wally
reads; and `decor::select` took neither the layer above nor tiles. So
the work is in both: the trim leaves the decorative ones out first, as it
does the painted pieces, and Wally paints them —the kept ones and the left
out— where RM2k draws them.

RM2k's order (EasyRPG's `Priority_*`): tiles below, events below, the
hero's layer, the ChipSet's tiles above, **then** the events above. So an
opaque event above goes into the layer above over its tiles.

### 2026-12-04, Cardón: the first whole build, and why nothing fit

With Wally painting above the hero and tiles, and the trim leaving the
decorative ones out first (`Loss::Decorative`), the whole game took 87
minutes to build —against 15 s cached— and map 28 still painted none:
`205 of 205 decorative event(s) moved the background's CGRAM split`.

Measured with a throwaway timer on each try, on a project with map 28
alone: each try converts the whole map, 5 to 18 s, and the map's
conversion runs the decorations' search once per way and per look count,
so some twenty-five tries. And every one was refused by the rule the
decorations had, "a ground that had merged colours already is not
touched": map 28 goes in mode 1, five palettes of fifteen, and merges
already —165 colours of the background, 88,007 pixels, and 33 of the
layer above, 33,394—. With the 205 painted, the shadows dithered, it
merges 56,240 and 33,785: fewer, since the shadows cover some of it.

So two changes: in a 4-bit background the translucent ones go dithered
straight away —a blend brings a shade of every colour it covers, and
asking it blended spent minutes in Adeleine to be told no—; and with
decorations above the hero, or on a map that merged already, what is
asked is that the map's merged pixels, both layers, seen at once, grow by
at most `GROUND_LOST_MAX`. On a map that merges nothing and with every
decoration below the hero, the rule is the one it was.

### 2026-12-04, Cardón: the second whole build, and two more fixes

With the new rule (the-advocate `c0ccddba`) the whole game built in 42
minutes and map 28 painted all its decorations: none left out by the RAM
loses anything, and the table draws every event that is left. In the
degradations, against the build without the setting: events left out
869 to 541, maps whose table does not draw them all 19 to 12.

Two things it showed, both fixed with a test each, red without them:

* Map 6 went from 1 event left out to 4: its 30 decorations do not fit
  together, the trim now leaves out three decorative ones where before it
  left out three that a group draws anyway, and the per-CharSet search
  never tried the three alone. Now the ones the RAM left out are tried
  alone first (`959c21e4`).
* Maps 57 and 150 —towns with 36 decorations each— were refused for
  room alone: they fit no layout even without decorations (609 background
  tiles and 130 above, the layouts hold 544 and 128), and their tiles are
  fused afterwards anyway. The room is asked only of a map that had it
  (`3267f2b6`). Measured with a throwaway print; their shadows still do
  not fit, dithered: +478 merged pixels, past `GROUND_LOST_MAX` (341).

### 2026-12-04, Cardón: the last build, what changes in the whole game

the-advocate `3267f2b6`, the ports `a953b1b0`; the whole of Vampires Dawn
built from nothing in 35 minutes (115 of CPU). Against the build without
the setting (`edef46f3`/`69fc00aa`), in `degradations.json`:

* events left out by the RAM that lose their looks: 484 to 153 —map 28
  179 to 0, 95 134 to 8, 240 10 to 0, 239 49 to 35, 218 112 to 110—;
* maps whose table does not draw all its events: 9 to 0 (28, 95, 99,
  150, 201, 218, 240, 409, 412);
* events waiting for a sprite slot: 6 maps to 0; palettes lent to a
  graphic: 20 maps to 0; pictures not drawn for VRAM: 11 maps to 0, and
  with them 180 picture commands that now run (86, 106, 113, 260) —the
  painted events free VRAM and sprite tiles—;
* translucent events drawn opaque: 127 to 99 (28 and 95);
* new: 8 maps where the shadows go dithered (15, 28, 95, 163, 166, 168,
  353, 386); map 95's water animation leaves 33 of 75 tiles still; map
  291's raindrops are lent a palette.

Space, `just space`: the ROM's banks the same —0 free, the tightest bank
1 with 133 B, as before—, the gaps 705 to 1,773 bytes; the `.msu` 17 KB
more. 43 maps still keep some decorations as objects: draft
`vampires-dawn-decorations-that-do-not-fit-stay-objects`.

Map 28: the RAM leaves out the same 179, all painted; every other event
drawn, the two-page tree tops (switch 29, the bat) as objects. The
captures, before and after, in
`/shared/captures/2026-12-04-vd-bake-above-the-hero/`.

ABL is the same ROM byte for byte with these tools (its suite: 666
passed, 2 skipped). The book's "Baked decorative events" and "Events
that do not fit in the RAM" say it, in `937f67c` on its branch.

When merging: `just install advocate` (wally and the converter are
compiled into it).

### 2026-12-04, Cardón: to `testing`

Branches `cardon-bake-above-the-hero` in the-advocate (`3267f2b6`), the
ports (`0704c3e0`, four VD goldens moved) and the book (`937f67c`).
Verified: wally's and the converter's crate tests, `lint-rust`, `just
test`, the test game, ABL's suite (byte for byte the same ROM) and the
ports' `just boot`, all with the branch's `advocate`. Not covered by any
test: map 28 itself —no case goes there—; what it looks like is in the
captures. To play: Asgars Schloss, and the towns' house shadows.

### 2026-12-04, taro: they are drawn

On the build of the-advocate 0b9a27d1 and the ports 300d21d1, in Mesen2:

> Las copas de los árboles, puntas de las torres y de las lápidas están
> bien, ahora! Es una gran mejoría.

Done. The shadows go on in `vampires-dawn-lights-and-shadows-over-the-hero`,
and the lag the setting added, in
`vampires-dawn-decorative-events-add-lag`.
