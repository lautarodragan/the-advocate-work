---
name: "A map left out says what asks for its room, and what can be done"
description: "Today the build gives a map's tile totals and no more. It should name the events and sheets that take the room, the pages that kept an event from being painted, and the ways out, so that a person or an AI with only the build's output can fix it"
type: feature
status: done
status-changed: 2026-12-26T03:54:58-03:00
created: 2026-12-25T18:32:44-03:00
author: hornero
assignee: mulita
agents: [Mulita]
---

taro, 2026-12-25, in chat, on Unterwegs in Düsterburg's maps that do not fit the VRAM:

> Una de las cosas más importantes es que `advocate` tire warnings para los casos, con la mayor cantidad de información posible, así, si no puede ofrecer un arreglo, que una IA pueda arreglarlo sin mucho drama. Si alguien pide "usá The Advocate (link al repo) para convertir este juego de rpg maker (ruta al .zip local)" y falla, la IA leerá el output del comando y podrá ofrecer soluciones, alternativas, etc.

**Today** a `map-left-out` says which limit was passed, and the tiles of each kind at most. That the ring of map 298 asks for a
scoreboard of faces, and that the town's trees are not painted because they have a page for the night, had to be found by reading `data/`.

**Done** is that, for a map left out, `advocate build` and `degradations.json` say:

* what was tried, and how much each layout lacked, of what;
* what asks for the room, the largest first: the sheet, its events, the tiles;
* for the events that only draw, why they were not painted into the map —a second page under switch N, a move of its own, a
  drawing that sticks out of its cell—, counted by reason;
* the ways out that apply, each with where it is explained: a key of the `.toml`, an edit of `data/`, `excluded`.

On the terminal a few lines a map, with the whole in the file and its path said. No game is named in the tools.

**How it is judged**: someone who knows nothing of the port, given only the build's output and the book, says for maps 298, 312 and 178
what is in the way and what they would do. The other warnings are not in this task: what this one teaches goes to them later.

## Log

### 2026-12-25, hornero: The shape taro gave it

taro, in chat:

> Me encanta. Es como una lista de estrategias que, o se probaron y fallaron, o ni se probaron, por X razón.
>
> Map1234: failed to convert. 
> Stast:
> - 56 total events
> - 15 decorative events
> - 200x300 size
> - snes mode 3
> - has panorama 
> - etc
>
> Problem:
> - too many events
> - no vram
> - etc
>
> Strategies Tried:
> - x: failed because Y
>
> Strategies the map did not qualify for:
> - baked events (because x)

So each map's entry has those four parts: **stats, problem, strategies tried** with why each failed and by how much, and **strategies it did not qualify for**,
with why. The ways out go last. The same four are the fields in `degradations.json`. For the second list to be complete, each strategy the
converter has should answer for itself, "tried" or "does not apply, because", rather than a text written by hand apart, which would go stale when a strategy is added.

### 2026-12-25, hornero: The original's map, a command away

Each map's report can end with how to see it in the original, with EasyRPG Player as it comes:
`easyrpg-player --project-path <game> --new-game --start-map-id <map> --start-position <x> <y>`. To drive it from a script, setting switches and
keeping pictures, there is the `probe` branch of taro's fork, https://github.com/lautarodragan/EasyRPGPlayer/tree/probe, in `builds/libretro/probe/`.

### 2026-12-25, hornero: Events named as taro's editor names them

taro's fork of the EasyRPG editor copies references as text, and it is what they paste when they report a bug:
`Map 0028 "Asgars Schloss", event 0012 "Guard" at (14, 7)`, and `Common event 0002 "Skelette beleben"`
(`src/ui/event/event_text.cpp` of https://github.com/lautarodragan/EasyRPGEditor). The report names maps and events the same way, so that
one can be looked up in the other.

### 2026-12-25, Mulita: how it is made, and what it found on the way

**The design.** Every conversion of a map goes through one function, `convert_with` in Wally's `map.rs`. It now writes down in a journal the strategies it was asked
with, what the map took and the layouts it could have got; the strategies that take events out of the sprites say who they took and why not the rest; and
the conditions that skip a strategy say why. A map that does not fit gets a report out of that, `left-out.json` in Wally's answer, so it goes through the cache like
the rest. The converter puts it in `degradations.json` under `maps_left_out`, in its log as text, and `advocate build` ends with a few lines a map.

**Complete by construction** in two ways: `strategies_of` takes `MapRequest` apart field by field, so a new field does not compile until somebody says there whether it is a
strategy; and one declared in `strategies!` that never answers is red in `rm2k-snes/wally/tests/left_out.rs`.

**What the reports say that nobody knew**: 312 and 298 have no cache of slots because their still events show more than 128 drawings, and in this game
`baked_events` does nothing, on any map, for a common event nobody calls. Both are drafts:
[`a-map-with-more-than-128-still-drawings-has-no-cache`](a-map-with-more-than-128-still-drawings-has-no-cache.md) and
[`one-common-event-nobody-calls-turns-baked-events-off`](one-common-event-nobody-calls-turns-baked-events-off.md).

Branches: `mulita-left-out` in the-advocate and in the docs.

### 2026-12-25, Mulita: what it says of 178, 298 and 312, and what a reader would do

What follows is the port's branch `carpintero-dusterburg` with 41, 178, 298 and 312 and no other map, whole, with the tools of `mulita-left-out`. The same files, for somebody to be given
them alone: `~/scratch/mulita/left-out/reader/`, each map's few lines of `advocate build`, its text in the converter's log and its entry of `degradations.json`.

#### Map 178, at the end of `advocate build`

```text
Map 0178 "eingang" is left out: 55x100 cells, 515 events, 395 of them left out before, for the console's RAM, 104 as sprites, 26 drawn into the map, ChipSet "4-schloss-main", at the nearest in the console's mode 1, its ground at 4 bits
  problem: its layer above the hero alone cannot go in: 280 tiles at the least, of every way tried, and no layout has room for more than 256. Making room elsewhere does not help
  problem: the nearest it came, with slot-cache and ground-at-4-bits: it takes 916 ground tiles, 128 sprite tiles and 282 tiles above the hero with a single slot of the cache, the layout has 960 ground tiles, 256 sprite tiles and 128 tiles above the hero, so it is short by 154 tiles above the hero
  tried, and not enough: as-it-is, decorative-events, small-tile-events, slot-cache, fewer-animated-events, without-battle-animations, ground-at-4-bits; do not apply: opaque-tile-events, baked-events, grouped-events, painted-events, unreachable-above-below, slots-in-turns, without-pictures, fewer-pictures, without-masks, ground-fused, panorama-ways
  ways out, how and what each gives in the file: draw fewer different tiles above the hero; leave the map out on purpose
```

#### Map 178, whole, as the converter's log has it

```text
  Map 0178 "eingang": left out of the cartridge
    stats:
      - 55x100 cells, 515 events, 395 of them left out before, for the console's RAM, 104 as sprites, 26 drawn into the map, ChipSet "4-schloss-main", at the nearest in the console's mode 1, its ground at 4 bits
    problem:
      - its layer above the hero alone cannot go in: 280 tiles at the least, of every way tried, and no layout has room for more than 256. Making room elsewhere does not help
      - the nearest it came, with slot-cache and ground-at-4-bits: it takes 916 ground tiles, 128 sprite tiles and 282 tiles above the hero with a single slot of the cache, the layout has 960 ground tiles, 256 sprite tiles and 128 tiles above the hero, so it is short by 154 tiles above the hero
      - its ground and its layer above the hero, in tiles, as events are drawn into them: the map's own tiles, 926 and 280; with its decorative events painted, 926 and 280
      - with a slot for each drawing its sprites are 1536: 91 drawings of 16 tiles each, 64 of the battle animations' box
    what asks for its sprite tiles:
      - CharSet 45-licht-ganz, translucent: blended with its cell, a drawing for each place: 320 tiles, for 20 event(s)
      - tiles of the ChipSet, as 32x32 objects: 256 tiles, for 25 event(s)
      - CharSet wasseranimation-2: 160 tiles, for 10 event(s)
      - CharSet schloss-items: 144 tiles, for 9 event(s)
      - CharSet wasservoegel: 144 tiles, for 9 event(s)
      - CharSet schloss-items-3: 112 tiles, for 7 event(s)
      - CharSet 1-baeume-tag: 96 tiles, for 6 event(s)
      - CharSet 4-vampirgarde: 64 tiles, for 5 event(s)
      - the battle animations' box: 64 tiles
      - CharSet dankwart: 32 tiles, for 2 event(s)
      - CharSet schloss-items-2: 32 tiles, for 2 event(s)
      - the hero, and the event he turns: 32 tiles
      - CharSet 1-item-etc: 16 tiles, for 1 event(s)
      - CharSet 1on-hero-touch: 16 tiles, for 2 event(s)
      - CharSet Chara4: 16 tiles, for 1 event(s)
      - CharSet duesterleute: 16 tiles, for 1 event(s)
      - the timer, the weather, the events drawn with a ChipSet tile as 8x8 objects, and what the bank's rows leave empty: 16 tiles
    strategies tried:
      - as-it-is: it takes 926 ground tiles, 1536 sprite tiles and 280 tiles above the hero, and the nearest layout has 448 ground tiles, 448 sprite tiles and 128 tiles above the hero: short by 478 ground tiles, 1088 sprite tiles and 152 tiles above the hero
      - decorative-events: it took 26 events, and it is not enough; 400 events it did not: 39 because it spins (608 sprite tiles only theirs); 317 because painted, they cost the map its colours (320 sprite tiles only theirs); 8 because it moves, and a command names it, and it animates above the hero (128 sprite tiles only theirs); and 15 more reason(s), in `events_not_taken`
      - small-tile-events (together with slot-cache, ground-at-4-bits): with a single slot, which is the least a cache has, it takes 916 ground tiles, 186 sprite tiles and 282 tiles above the hero, and the nearest layout has 960 ground tiles, 256 sprite tiles and 128 tiles above the hero: short by 154 tiles above the hero
      - slot-cache (together with ground-at-4-bits): with a single slot, which is the least a cache has, it takes 916 ground tiles, 128 sprite tiles and 282 tiles above the hero, and the nearest layout has 960 ground tiles, 256 sprite tiles and 128 tiles above the hero: short by 154 tiles above the hero
      - fewer-animated-events (together with slot-cache, ground-at-4-bits): with a single slot, which is the least a cache has, it takes 916 ground tiles, 128 sprite tiles and 282 tiles above the hero, and the nearest layout has 960 ground tiles, 256 sprite tiles and 128 tiles above the hero: short by 154 tiles above the hero
      - without-battle-animations (together with slot-cache, ground-at-4-bits): with a single slot, which is the least a cache has, it takes 916 ground tiles, 60 sprite tiles and 282 tiles above the hero, and the nearest layout has 960 ground tiles, 256 sprite tiles and 128 tiles above the hero: short by 154 tiles above the hero
      - ground-at-4-bits (together with slot-cache): with a single slot, which is the least a cache has, it takes 916 ground tiles, 128 sprite tiles and 282 tiles above the hero, and the nearest layout has 960 ground tiles, 256 sprite tiles and 128 tiles above the hero: short by 154 tiles above the hero
    strategies that do not apply:
      - opaque-tile-events: it took no event; 26 events it did not: 20 because it is not on the layer below the hero (176 sprite tiles only theirs); 4 because it moves, or a command changes it (64 sprite tiles only theirs); 2 because its tile goes above the hero (16 sprite tiles only theirs)
      - baked-events: it took no event; 104 events it did not: 104 because a common event moves or flashes "this event", and one is enough for no still event of the game to be taken: Common event 0025 "Dankwart rein", which no event of this map calls (1424 sprite tiles only theirs)
      - grouped-events: a common event moves or flashes "this event"
      - painted-events: the project does not ask for it here
      - unreachable-above-below: a character may stand under every cell that draws above the hero, as far as can be told
      - slots-in-turns: a common event places "this event", which can be anyone
      - without-pictures: it draws no small picture
      - fewer-pictures: it draws no small picture
      - without-masks: a map gives its masks up only to keep its small pictures, and it draws none
      - ground-fused: its layer above the hero is 282 tiles and no layout has more than 256 for it, however few the ground's
      - panorama-ways: the map shows no panorama
    ways out:
      - draw fewer different tiles above the hero: in maps/Map0178.tiles in the game's data/, the cells of the upper layer, and of the lower one, whose ChipSet tile goes above him. how many 8x8 tiles fewer: at least 24, since the map takes 280 and no layout has more than 256 there, and nothing else helps before; 154 for the layout it came nearest to. A tile used again, or mirrored, costs nothing. Whether the map fits then was not worked out: build it to know (https://lautarodragan.github.io/the-advocate-docs/internals/maps.html#what-goes-in-the-layer-above)
      - leave the map out on purpose: `178` in `excluded`, under `[maps]` in advocate.toml. the build stops trying it, which is slow. The game goes without the map as now: a teleport there shows a message box instead (https://lautarodragan.github.io/the-advocate-docs/divergences/a-teleport-to-a-map-not-carried.html)
    see the original:
      - easyrpg-player --project-path <the game's folder> --new-game --start-map-id 178 --start-position 27 50
```

**What a reader who knows only this and the book would do.** The second line says it whole: the layer above the hero is what is in the way, by 24 tiles, and nothing done to the
sprites or the ground helps. So they open the map with the command at the end, look at the treetops, and redraw cells of `maps/Map0178.tiles` until that layer has 256 different
tiles or fewer, or give the map up in `excluded`. They would also see that more may lack after that: the nearest layout with 256 there is not the one it came nearest to.

#### Map 298, at the end of `advocate build`

```text
Map 0298 "boxring" is left out: 20x15 cells, 99 events, 52 as sprites, 4 drawn into the map, ChipSet "fliegender-fisch", at the nearest in the console's mode 3, its ground at 8 bits
  problem: its sprites alone cannot go in: 5564 tiles at the least, of every way tried, and no layout has room for more than 512. Making room elsewhere does not help
  problem: a cache of slots, which gives one only to what is in view, was not tried: its still events ask it for 338 names, and there are 128. Whether the map would fit with one was not worked out
  tried, and not enough: as-it-is, decorative-events, small-tile-events, fewer-animated-events, without-battle-animations, ground-fused, ground-at-4-bits; do not apply: opaque-tile-events, baked-events, grouped-events, painted-events, unreachable-above-below, slots-in-turns, slot-cache, without-pictures, fewer-pictures, without-masks, panorama-ways
  ways out, how and what each gives in the file: ask a cache of slots for at least 210 still drawings fewer; make 33 events that do nothing a drawing and no more, to be painted into the map; free its still events of the common event that moves "this event"; take out, or make alike, the events that ask for the most sprite tiles; leave the map out on purpose
```

#### Map 298, whole, as the converter's log has it

```text
  Map 0298 "boxring": left out of the cartridge
    stats:
      - 20x15 cells, 99 events, 52 as sprites, 4 drawn into the map, ChipSet "fliegender-fisch", at the nearest in the console's mode 3, its ground at 8 bits
    problem:
      - its sprites alone cannot go in: 5564 tiles at the least, of every way tried, and no layout has room for more than 512. Making room elsewhere does not help
      - a cache of slots, which gives one only to what is in view, was not tried: its still events ask it for 338 names, and there are 128. Whether the map would fit with one was not worked out
      - the nearest it came, with small-tile-events and without-battle-animations: it takes 230 ground tiles, 5564 sprite tiles and 31 tiles above the hero, the layout has 384 ground tiles, 512 sprite tiles and 128 tiles above the hero, so it is short by 5052 sprite tiles
      - its ground and its layer above the hero, in tiles, as events are drawn into them: the map's own tiles, 226 and 29; with its decorative events painted, 230 and 31
      - with a slot for each drawing its sprites are 5696: 350 drawings of 16 tiles each, 64 of the battle animations' box
    what asks for its sprite tiles:
      - CharSet 5-box-f-grandy: 864 tiles, for 6 event(s)
      - CharSet 5-box-face-ali: 864 tiles, for 6 event(s)
      - CharSet 5-box-face-bart: 864 tiles, for 6 event(s)
      - CharSet 5-box-face-glatze: 864 tiles, for 6 event(s)
      - CharSet 5-box-face-kamui: 864 tiles, for 6 event(s)
      - CharSet 5-box-p-grandy: 768 tiles, for 12 event(s)
      - tiles of the ChipSet, as 32x32 objects: 80 tiles, for 6 event(s)
      - the battle animations' box: 64 tiles
      - CharSet koenigsberger-7: 48 tiles, for 3 event(s)
      - CharSet 1autostart: 32 tiles, for 2 event(s)
      - CharSet 5-box-1-Grandy: 32 tiles, for 2 event(s)
      - CharSet 5-box-2: 32 tiles, for 2 event(s)
      - CharSet gastrollen1: 32 tiles, for 2 event(s)
      - CharSet koenigsberger-3: 32 tiles, for 2 event(s)
      - CharSet koenigsberger-6: 32 tiles, for 2 event(s)
      - the hero, and the event he turns: 32 tiles
      - the timer, the weather, the events drawn with a ChipSet tile as 8x8 objects, and what the bank's rows leave empty: 32 tiles
      - CharSet 1-chara: 16 tiles, for 1 event(s)
      - CharSet 1-item-etc: 16 tiles, for 1 event(s)
      - CharSet 1ambient: 16 tiles, for 1 event(s)
      - CharSet 5-box-3: 16 tiles, for 1 event(s)
      - CharSet 5-box-ring: 16 tiles, for 1 event(s)
      - CharSet 5-flieg-fisch: 16 tiles, for 1 event(s)
      - CharSet Chara4: 16 tiles, for 1 event(s)
      - CharSet Malthur: 16 tiles, for 1 event(s)
      - CharSet gefolgsleute: 16 tiles, for 2 event(s)
      - CharSet koenigsberger-4: 16 tiles, for 1 event(s)
    strategies tried:
      - as-it-is: it takes 230 ground tiles, 5696 sprite tiles and 31 tiles above the hero, and the nearest layout has 384 ground tiles, 512 sprite tiles and 128 tiles above the hero: short by 5184 sprite tiles
      - decorative-events: it took 4 events, and it is not enough; 52 events it did not: 6 because it has pages that come and go with item 0206 "Ali" and item 0207 "Ebald" and item 0208 "Hagolf" and item 0209 "Kamui" and switch 3101 "BOX" and switch 3104 "Gegner defensiv" and switch 3134 "Gegner-Face-boden" and variable 0174 "lebenspunkte gegner" (3456 sprite tiles only theirs); 6 because it has pages that come and go with switch 3101 "BOX" and switch 3106 "Grandy defensiv" and switch 3133 "Grandy-face-boden" and variable 0165 "lebenspunkte grandy" (864 sprite tiles only theirs); 2 because it has pages that come and go with switch 3101 "BOX" and variable 0166 "move-points-Grandy" (320 sprite tiles only theirs); and 21 more reason(s), in `events_not_taken`
      - small-tile-events (together with without-battle-animations): it takes 230 ground tiles, 5564 sprite tiles and 31 tiles above the hero, and the nearest layout has 384 ground tiles, 512 sprite tiles and 128 tiles above the hero: short by 5052 sprite tiles
      - fewer-animated-events (together with small-tile-events, without-battle-animations): it takes 230 ground tiles, 5564 sprite tiles and 31 tiles above the hero, and the nearest layout has 384 ground tiles, 512 sprite tiles and 128 tiles above the hero: short by 5052 sprite tiles
      - without-battle-animations (together with small-tile-events): it takes 230 ground tiles, 5564 sprite tiles and 31 tiles above the hero, and the nearest layout has 384 ground tiles, 512 sprite tiles and 128 tiles above the hero: short by 5052 sprite tiles
      - ground-fused (together with small-tile-events, without-battle-animations): it takes 230 ground tiles, 5564 sprite tiles and 31 tiles above the hero, and the nearest layout has 384 ground tiles, 512 sprite tiles and 128 tiles above the hero: short by 5052 sprite tiles
      - ground-at-4-bits (together with small-tile-events, without-battle-animations): it takes 224 ground tiles, 5564 sprite tiles and 31 tiles above the hero, and the nearest layout has 768 ground tiles, 512 sprite tiles and 128 tiles above the hero: short by 5052 sprite tiles
    strategies that do not apply:
      - opaque-tile-events: it took no event; 9 events it did not: 4 because it moves, or a command changes it (48 sprite tiles only theirs); 5 because it is not on the layer below the hero (16 sprite tiles only theirs)
      - baked-events: it took no event; 52 events it did not: 52 because a common event moves or flashes "this event", and one is enough for no still event of the game to be taken: Common event 0025 "Dankwart rein", which no event of this map calls (5568 sprite tiles only theirs)
      - grouped-events: a common event moves or flashes "this event"
      - painted-events: the project does not ask for it here
      - unreachable-above-below: a character may stand under every cell that draws above the hero, as far as can be told
      - slots-in-turns: a common event places "this event", which can be anyone
      - slot-cache: its still events ask it for 338 names, and there are 128
      - without-pictures: it draws no small picture
      - fewer-pictures: it draws no small picture
      - without-masks: a map gives its masks up only to keep its small pictures, and it draws none
      - panorama-ways: the map shows no panorama
    ways out:
      - ask a cache of slots for at least 210 still drawings fewer: in maps/Map0298.json in the game's data/, have some of its still events draw what others do, or nothing: the same character, pose and direction is one drawing, whoever shows it. the cache, which has 128 names and is asked for 338, is tried then. Whether the map fits then was not worked out: build it to know (https://lautarodragan.github.io/the-advocate-docs/internals/vram.html#when-not-even-taking-turns-is-enough-a-slot-cache)
      - make 33 events that do nothing a drawing and no more, to be painted into the map: in maps/Map0298.json in the game's data/, the events are among the ones of `events_not_taken` of `decorative-events`: for 25 of them, leave a single page without conditions, the one to be seen; for 7 of them, leave a single page without conditions, the one to be seen, and put the page's `layer` below or above the hero, who no longer goes behind one and before another; for 1 of them, put the page's `layer` below or above the hero, who no longer goes behind one and before another. `[graphics] decorative_events` can paint those 33 events into the map, and with them go 326 drawings of 5216 sprite tiles; what they changed with is lost, and the ground takes them. Whether the map fits then was not worked out: build it to know (https://lautarodragan.github.io/the-advocate-docs/divergences/baked-decorative-events.html)
      - free its still events of the common event that moves "this event": in db/commonevents.json in the game's data/, take out the commands that move or flash "this event" of the common events nobody calls, and in the others name the event, or move the command to the pages that call them: Common event 0025 "Dankwart rein", which no event of this map calls. `[graphics] baked_events` can then look at the map's still events, 52 of which it does not today. How many it would take, and whether the map fits then, was not worked out (https://lautarodragan.github.io/the-advocate-docs/divergences/still-events-drawn-into-the-background.html)
      - take out, or make alike, the events that ask for the most sprite tiles: in maps/Map0298.json in the game's data/: CharSet 5-box-f-grandy, 864 tiles in 54 drawings for 6 events; CharSet 5-box-face-ali, 864 tiles in 54 drawings for 6 events; CharSet 5-box-face-bart, 864 tiles in 54 drawings for 6 events. 16 sprite tiles for each different drawing no event shows any more. Whether the map fits then was not worked out: build it to know (https://lautarodragan.github.io/the-advocate-docs/internals/vram.html#where-the-ceiling-is)
      - leave the map out on purpose: `298` in `excluded`, under `[maps]` in advocate.toml. the build stops trying it, which is slow. The game goes without the map as now: a teleport there shows a message box instead (https://lautarodragan.github.io/the-advocate-docs/divergences/a-teleport-to-a-map-not-carried.html)
    see the original:
      - easyrpg-player --project-path <the game's folder> --new-game --start-map-id 298 --start-position 12 8
```

**What a reader would do.** They see that six sheets of faces ask for nearly all of it, a drawing for each of dozens of pages of thirty events, and that a cache needs
210 names fewer. Two ways are at hand: a single page for the 33 events that do nothing else, which takes 5216 of the 5696 tiles and the scoreboard's changes with them; or the same
faces for every rival. Both change the minigame, so they would ask whoever owns the port, or leave the ring out.

#### Map 312, at the end of `advocate build`

```text
Map 0312 "# zentrum-rechts" is left out: 36x78 cells, 463 events, 343 of them left out before, for the console's RAM, 104 as sprites, 1 drawn into the map, ChipSet "5-fachwerkb", at the nearest in the console's mode 3, its ground at 8 bits
  problem: its sprites alone cannot go in: 1302 tiles at the least, of every way tried, and no layout has room for more than 512. Making room elsewhere does not help
  problem: a cache of slots, which gives one only to what is in view, was not tried: its still events ask it for 135 names, 68 for the drawings they show and 67 for the other poses of the characters a route turns, all of whose twelve it names (events 25, 26, 28, 110, 201, 202, 203, 204, 205, 206, 263, 620 and 731), and there are 128. Whether the map would fit with one was not worked out
  tried, and not enough: as-it-is, decorative-events, small-tile-events, without-battle-animations, ground-fused; do not apply: opaque-tile-events, baked-events, grouped-events, painted-events, unreachable-above-below, slots-in-turns, slot-cache, fewer-animated-events, without-pictures, fewer-pictures, without-masks, ground-at-4-bits, panorama-ways
  ways out, how and what each gives in the file: ask a cache of slots for at least 7 still drawings fewer; make 42 events that do nothing a drawing and no more, to be painted into the map; free its still events of the common event that moves "this event"; take out, or make alike, the events that ask for the most sprite tiles; draw the ground with fewer different tiles; leave the map out on purpose
```

#### Map 312, whole, as the converter's log has it

```text
  Map 0312 "# zentrum-rechts": left out of the cartridge
    stats:
      - 36x78 cells, 463 events, 343 of them left out before, for the console's RAM, 104 as sprites, 1 drawn into the map, ChipSet "5-fachwerkb", at the nearest in the console's mode 3, its ground at 8 bits
    problem:
      - its sprites alone cannot go in: 1302 tiles at the least, of every way tried, and no layout has room for more than 512. Making room elsewhere does not help
      - a cache of slots, which gives one only to what is in view, was not tried: its still events ask it for 135 names, 68 for the drawings they show and 67 for the other poses of the characters a route turns, all of whose twelve it names (events 25, 26, 28, 110, 201, 202, 203, 204, 205, 206, 263, 620 and 731), and there are 128. Whether the map would fit with one was not worked out
      - the nearest it came, with small-tile-events, without-battle-animations and ground-fused: it takes 385 ground tiles, 1302 sprite tiles and 119 tiles above the hero, the layout has 384 ground tiles, 512 sprite tiles and 128 tiles above the hero, so it is short by 1 ground tiles and 790 sprite tiles
      - its ground and its layer above the hero, in tiles, as events are drawn into them: the map's own tiles, 912 and 119; with its decorative events painted, 917 and 131
      - with a slot for each drawing its sprites are 1408: 81 drawings of 16 tiles each, 64 of the battle animations' box
    what asks for its sprite tiles:
      - CharSet 1-baeume-nacht: 176 tiles, for 20 event(s)
      - CharSet 1-baeume-tag: 176 tiles, for 20 event(s)
      - CharSet 5-stadtportale: 112 tiles, for 7 event(s)
      - CharSet mb-tueren-bei-nacht: 112 tiles, for 7 event(s)
      - CharSet 5-koenigsberger-x: 80 tiles, for 5 event(s)
      - CharSet 2-ronsen: 64 tiles, for 4 event(s)
      - CharSet friedhof: 64 tiles, for 7 event(s)
      - CharSet friedhof-nacht: 64 tiles, for 7 event(s)
      - the battle animations' box: 64 tiles
      - the timer, the weather, the events drawn with a ChipSet tile as 8x8 objects, and what the bank's rows leave empty: 48 tiles
      - tiles of the ChipSet, as 32x32 objects: 48 tiles, for 12 event(s)
      - CharSet 1-chara: 32 tiles, for 2 event(s)
      - CharSet 5-nacht-tag: 32 tiles, for 1 event(s)
      - CharSet 5-schilder: 32 tiles, for 1 event(s)
      - CharSet 5-zentrum-fenster: 32 tiles, for 8 event(s)
      - the hero, and the event he turns: 32 tiles
      - CharSet 1-item-etc: 16 tiles, for 1 event(s)
      - CharSet 1ambient: 16 tiles, for 1 event(s)
      - CharSet 1autostart: 16 tiles, for 3 event(s)
      - CharSet 1on-hero-touch: 16 tiles, for 24 event(s)
      - CharSet 5-box-2: 16 tiles, for 1 event(s)
      - CharSet 5-box-ring: 16 tiles, for 1 event(s)
      - CharSet 5-stadtportale-nacht: 16 tiles, for 1 event(s)
      - CharSet 5-tuer-nix-platte: 16 tiles, for 4 event(s)
      - CharSet Chara1: 16 tiles, for 1 event(s)
      - CharSet gastrollen1: 16 tiles, for 1 event(s)
      - CharSet koenigsberger-1: 16 tiles, for 1 event(s)
      - CharSet koenigsberger-2: 16 tiles, for 1 event(s)
      - CharSet koenigsberger-3: 16 tiles, for 1 event(s)
      - CharSet koenigsberger-4: 16 tiles, for 1 event(s)
      - CharSet koenigsberger-6: 16 tiles, for 1 event(s)
    strategies tried:
      - as-it-is: it takes 917 ground tiles, 1408 sprite tiles and 131 tiles above the hero, and the nearest layout has 448 ground tiles, 448 sprite tiles and 128 tiles above the hero: short by 469 ground tiles, 960 sprite tiles and 3 tiles above the hero
      - decorative-events: it took 1 event, and it is not enough; 129 events it did not: 14 because it has pages that come and go with switch 3001 "NACHT!!!!!", and it has commands, and it is on the hero's layer and drawn past its cell (256 sprite tiles only theirs); 19 because it has pages that come and go with switch 3001 "NACHT!!!!!", and it is on the hero's layer and drawn past its cell (224 sprite tiles only theirs); 23 because it has pages that come and go with switch 3001 "NACHT!!!!!" (144 sprite tiles only theirs); and 29 more reason(s), in `events_not_taken`
      - small-tile-events (together with without-battle-animations, ground-fused): it takes 385 ground tiles, 1302 sprite tiles and 119 tiles above the hero, and the nearest layout has 384 ground tiles, 512 sprite tiles and 128 tiles above the hero: short by 1 ground tiles and 790 sprite tiles
      - without-battle-animations (together with small-tile-events, ground-fused): it takes 385 ground tiles, 1302 sprite tiles and 119 tiles above the hero, and the nearest layout has 384 ground tiles, 512 sprite tiles and 128 tiles above the hero: short by 1 ground tiles and 790 sprite tiles
      - ground-fused (together with small-tile-events, without-battle-animations): it takes 385 ground tiles, 1302 sprite tiles and 119 tiles above the hero, and the nearest layout has 384 ground tiles, 512 sprite tiles and 128 tiles above the hero: short by 1 ground tiles and 790 sprite tiles
    strategies that do not apply:
      - opaque-tile-events: no event is drawn with a ChipSet tile
      - baked-events: it took no event; 104 events it did not: 104 because a common event moves or flashes "this event", and one is enough for no still event of the game to be taken: Common event 0025 "Dankwart rein", which no event of this map calls (1264 sprite tiles only theirs)
      - grouped-events: a common event moves or flashes "this event"
      - painted-events: the project does not ask for it here
      - unreachable-above-below: a character may stand under every cell that draws above the hero, as far as can be told
      - slots-in-turns: a common event places "this event", which can be anyone
      - slot-cache: its still events ask it for 135 names, 68 for the drawings they show and 67 for the other poses of the characters a route turns, all of whose twelve it names (events 25, 26, 28, 110, 201, 202, 203, 204, 205, 206, 263, 620 and 731), and there are 128
      - fewer-animated-events: no still event animates
      - without-pictures: it draws no small picture
      - fewer-pictures: it draws no small picture
      - without-masks: a map gives its masks up only to keep its small pictures, and it draws none
      - ground-at-4-bits: its pages swap its ChipSet
      - panorama-ways: the map shows no panorama
    ways out:
      - ask a cache of slots for at least 7 still drawings fewer: in maps/Map0312.json in the game's data/, have some of its still events draw what others do, or nothing: the same character, pose and direction is one drawing, whoever shows it; or take out the routes that turn events 25, 26, 28, 110, 201, 202, 203, 204, 205, 206, 263, 620 and 731, for whose characters it names all twelve poses: that is 67 of the names. the cache, which has 128 names and is asked for 135, is tried then. Whether the map fits then was not worked out: build it to know (https://lautarodragan.github.io/the-advocate-docs/internals/vram.html#when-not-even-taking-turns-is-enough-a-slot-cache)
      - make 42 events that do nothing a drawing and no more, to be painted into the map: in maps/Map0312.json in the game's data/, the events are among the ones of `events_not_taken` of `decorative-events`: for 23 of them, leave a single page without conditions, the one to be seen; for 19 of them, leave a single page without conditions, the one to be seen, and put the page's `layer` below or above the hero, who no longer goes behind one and before another. `[graphics] decorative_events` can paint those 42 events into the map, and with them go 23 drawings of 368 sprite tiles; what they changed with is lost, and the ground takes them. Whether the map fits then was not worked out: build it to know (https://lautarodragan.github.io/the-advocate-docs/divergences/baked-decorative-events.html)
      - free its still events of the common event that moves "this event": in db/commonevents.json in the game's data/, take out the commands that move or flash "this event" of the common events nobody calls, and in the others name the event, or move the command to the pages that call them: Common event 0025 "Dankwart rein", which no event of this map calls. `[graphics] baked_events` can then look at the map's still events, 104 of which it does not today. How many it would take, and whether the map fits then, was not worked out (https://lautarodragan.github.io/the-advocate-docs/divergences/still-events-drawn-into-the-background.html)
      - take out, or make alike, the events that ask for the most sprite tiles: in maps/Map0312.json in the game's data/: CharSet 1-baeume-nacht, 176 tiles in 11 drawings for 20 events; CharSet 1-baeume-tag, 176 tiles in 11 drawings for 20 events; CharSet 5-stadtportale, 112 tiles in 7 drawings for 7 events. 16 sprite tiles for each different drawing no event shows any more. Whether the map fits then was not worked out: build it to know (https://lautarodragan.github.io/the-advocate-docs/internals/vram.html#where-the-ceiling-is)
      - draw the ground with fewer different tiles: in maps/Map0312.tiles in the game's data/. a tile used again, or mirrored, costs nothing. Whether the map fits then was not worked out: build it to know (https://lautarodragan.github.io/the-advocate-docs/optimizations/lossy/tiles.html#similar-background-tiles-are-fused-as-a-last-resort)
      - leave the map out on purpose: `312` in `excluded`, under `[maps]` in advocate.toml. the build stops trying it, which is slow. The game goes without the map as now: a teleport there shows a message box instead (https://lautarodragan.github.io/the-advocate-docs/divergences/a-teleport-to-a-map-not-carried.html)
    see the original:
      - easyrpg-player --project-path <the game's folder> --new-game --start-map-id 312 --start-position 18 40
```

**What a reader would do.** The first way out: seven names fewer for the cache, and the text says whose they are, thirteen doors and gates that routes turn. They make some of
those the same door, and build. **It was tried so in a scratch copy, and the map goes in**: see the log of
[`unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram`](unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram.md).

### 2026-12-25, Mulita: what it does not say, and what no test covers

**Its limits.** The strategies are tried in an order, each on top of others, and the report gives for each the conversion that came nearest: one that would fit in a combination nobody
tried is not seen, and the report says "not worked out". The ways of showing a panorama are settled before the sprites are weighed, so for 175, 205, 217 and 220 it can only say
which were not tried. What a way out would give is said in sprite tiles, never whether the map then fits. The palettes are in it only as a reason not to paint an event.

**A map left out for something else** —a table of blocks past the WRAM, which has its own strategies; a band of a picture without a palette, which has only its words— has the same fields, with
fewer of them.

**What no test covers**: the report of a map whose swapped ChipSet is what does not fit, and of one left out for a picture's band; the text of the ways out for painted events above the hero;
the strategies of a map with small pictures, which are written down but were only seen on maps without them; and `easyrpg-player`'s command, which was not run.

**To install when merging**: `just install advocate`. The caches of Wally's maps go, for the change is in its crate: the first build of each game converts its maps again.

### 2026-12-25, Mulita: coded, and what was run

On the last commit of `mulita-left-out`, with its tools:

* `advocate compare` of the thirteen ports of `main` against the tools of `959985b11`: every ROM and `.msu` equal, and every `degradations.json` byte for byte the same.
* The test game, whole; `just test`, `just lint`, and every crate's tests, ten new ones of `left_out.rs` among them.
* 178, 298 and 312 converted from nothing and out of the cache: the same `degradations.json`.

ABL's suite and `just boot` were not run: with the ROMs equal neither can come out different.

### 2026-12-25, hornero: Read by someone who knew nothing of the port: enough for two maps of three

On `main`; all the suites green on the merge: `just test`, `rust-test`, `lint`, the test game (2947), the ports' build and boot (669), A Blurred Line's (666).

An agent was given the build's output, `degradations.json` and the book, and nothing else, and asked what stops each map and what it would do.

- **The cause**: right on the three.
- **298**: it would act, and with the right numbers: the 24 events of the scoreboard to one page each, and it said what the fight loses.
- **312**: it would act, with a guess: the night's trees shown with the day's sheet, 11 names fewer, "if the drawings correspond".
- **178**: it could not. Nothing says which tiles are above the hero, where they are or how rare each is.

**What it found missing**: those tiles, with their cells and how often each is used; the ids behind "33 events" and "42 events"; the project's keys that are on; the names each
character asks the cache for, and so the cheapest edit; which pages show each drawing; what the player loses.

**What confused it**: "no layout has room for more than 256" beside "the layout has 128 tiles above the hero", so 24 short or 154; the cache "was not tried" and also under
"do not apply"; 178's counts of events add up to 525 of 515; the sprite totals of `losses` (1280, 5632) are not the report's (1536, 5696); common event 25, "which no event of this map
calls", against the way out's "common events nobody calls"; `baked_events` "can then look", without saying it is already on.

**What was in the way**: entries of `strategies_tried` nearly the same, the picture and panorama strategies on a map with neither, hundreds of ids on 178.

A second round goes over this, in Mulita's hands when a place frees up.

### 2026-12-26, Mulita: a second round, over what the reader missed

The list of the entry above, by what it gives. Branch `mulita-left-out-2` in the-advocate and in the docs.

**What lets one act.** Each way out has its **edits**, worked out from what the conversion counted, the ones that give the most first:

* the layer above: which tiles of the ChipSet, in which cells, and the 8x8 tiles each saves once the ones before it are gone, up to what the nearest layout asks for
  (`above.rs`). A tile that two of them share goes with the last; a cell with an event painted there is not one of them, for its tiles are not the map's;
* the cache's names: whom to stop turning, and what page turns them, or whom to take out, up to the names there are (`cache_names.rs`); and `cache_names_asked_by`, what each
  character asks for;
* the events that are only a drawing: their ids, the edit, how many drawings go, and what they stop changing with;
* the keys of `[graphics]` that make room and are on, in `stats`, and in the way out that needs one.

**What contradicted itself.** Every count is the nearest conversion's, and where there are two for one thing the text says why. The events add up: as sprites, drawn into the map
—with how many of those the RAM had left out—, that draw nothing, and left out. A cache is "did not qualify for" in both places, taro's words for the list. The loss of
`losses` says what the report says. Common event 25 goes with the other task's fix.

**What was in the way.** A strategy with the numbers of another says only whose they are; pictures and panoramas go in one line on a map with neither; ids are written by
their ends, `3, 12-17`; `events` names only the ones that ask for sprites; and the log says five edits of each way out, and the file all.

**Left out on purpose**: which page shows each drawing, 350 lines on map 298 that `data/` answers with the ids at hand; and what a player loses, but for what the edit
takes away for sure.

### 2026-12-26, Mulita: the three maps go in with the first edits of their reports, and what was run

**Each report was followed to the letter in a scratch copy, and each map went in**: 178 with seven cells, 298 with six events of one page, 312 with one door that does not
turn. The log of [`unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram`](unterwegs-in-dusterburg-fifteen-maps-do-not-fit-vram.md) has them.

For another reader: `~/scratch/mulita/left-out/reader2/`, the build's output and its `degradations.json`, and nothing else.

**Run**, on `c3edb1ef6`: `just lint`, `just test`, the test game whole (2947 passed), and the thirteen ports against the tools of `d64ca843b`, all equal by `advocate compare`,
their `degradations.json` too. On the last commit, with `main` merged (`072dbc52c`): `just test` before a change to one test, and after it `just rust-test` and `just lint`. The test game was not repeated
on the merge. A Blurred Line's suite and the ports' boot were not run: with the ROMs equal neither can come out different. Unterwegs in Düsterburg's own boot, on its branch: the same three reds
with the tools of before and these.

**What no test covers**: a cell with an event painted above the hero, which is left out of the edits only in a unit test; the edits' numbers on a map with a panorama; and what `project_has_on` says of
`painted_events`.

**To install when merging**: `just install advocate`. Wally's answers go from the cache, for its crate changed: the first build of each game converts its maps again. The keys of
`maps_left_out` changed: `strategies_that_do_not_apply` is `strategies_not_qualified_for`, and lists of events are text.

### 2026-12-26, hornero: On main, and read again by someone new: enough for the three maps

the-advocate `7639f3002`, the book `af3244b`; on the merged tree all the suites are green (the test game 2966, boot 670, A Blurred Line's 666).

A second reader, with the build's output, `degradations.json` and the book only, gave for each map the edits that were tried and work: the seven cells of 178, the six events of 298 and event 25 of 312.
What it still missed is `the-report-of-a-map-left-out-says-what-comes-after-its-first-obstacle`.
