---
name: "Desert Nightmare: the warehouse's silhouette comes down beside the skylight"
description: "On map 28 the silhouette before the monster's battle is drawn since 2026-12-05, but some twenty pixels left of and above the skylight RPG_RT puts it on: the console scales a screen picture four fifths across, and on a map of one screen RM2k's screen is the map"
type: bug
status: done
status-changed: 2026-12-22T22:31:37-03:00
created: 2026-12-05T00:29:46-03:00
assignee: taro
agents: [Aguará]
author: aguara
game: desert-nightmare
links:
  found-in: [desert-nightmare-the-warehouse-monster-is-not-drawn]
  relates: [scenes-whose-actors-walk-out-of-the-narrower-screen, a-conversion-decision-is-named-in-the-toml-and-the-build-lists-the-pending-ones]
---

Seen by Aguará on 2026-12-05, closing
[`desert-nightmare-the-warehouse-monster-is-not-drawn`](desert-nightmare-the-warehouse-monster-is-not-drawn.md),
with the-advocate at `aguara-resources` (`2d9bb4c5`, from `f3247938`) and
the ports at `aguara-resources` (from `8ea6b97f`), in snes9x; the original
in Wine with the 2015 runtime.

**What is seen**: in the warehouse's last room, map 28, after "None of the
doors lead out...", the dark silhouette comes down beside the skylight,
over the floor to its left, where RPG_RT shows it on the skylight itself
—the light square left of the boxes—, which the monster then breaks.
Left, RPG_RT; right, the console:

![RPG_RT and the console, the same moment](images/desert-nightmare-the-warehouse-silhouette-lands-beside-the-skylight/rpg-rt-and-console.png)

The roof scene over time —row 1 RPG_RT, row 2 the console before the
silhouette was drawn, row 3 after, row 4 where 2 and 3 differ—:

![The roof scene, RPG_RT and the console](images/desert-nightmare-the-warehouse-silhouette-lands-beside-the-skylight/roof-scene-side-by-side.png)

And [RPG_RT's 30 frames of the scene](images/desert-nightmare-the-warehouse-silhouette-lands-beside-the-skylight/rpg-rt/),
with their README.

**Why**: event 24 shows `LagerhausDach_Szene2` to `4` with the screen
(`ShowPicture` parameter 4 at 0), at (160, 88) to (160, 128): files of
RM2k's whole screen, 320x240, drawing a few pixels each. The console
scales a screen picture four fifths across and fourteen fifteenths down
so that it fits its narrower screen. But the room is 20x15, RM2k's one
screen, which RPG_RT never scrolls: there the screen is the map, and the
author drew these files over the room. The console, 256 wide, scrolls the
room, so the silhouette lands where its scaled coordinates fall on the
screen, not on the skylight.

`screen_on_map` in `rm2k-snes/convert/src/pictures.rs` (the-advocate)
already sends such a picture with the map in one case: shown by the same
variables as one with the map (the dog on map 11). This one is placed by
constants.

**What could fix it**: on a map RPG_RT never scrolls, a small picture of
RM2k's whole screen shown with the screen goes with the map. The question
is what else that moves: menus and frames drawn as whole-screen files on
one-screen maps (Zounds' skill screen, map 190) are made for the screen,
and scaled they stay whole on the console's. Measuring which pictures over
the eight games would change, and seeing them, is the first step; the rule
may have to tell the two kinds apart, which is a choice of looks.

## Log

### 2026-12-05, Hornero: promoted to todo

Towards RPG_RT with nothing to choose: on a map of one screen the picture lands where RM2k puts it. It is the port's known issue; whoever fixes it removes the line from the book.

### 2026-12-07, Hornero: the reference frames kept here

At taro's word, from `/shared/captures/2026-12-04-dn-warehouse/`:
[`rpg-rt/`](images/desert-nightmare-the-warehouse-silhouette-lands-beside-the-skylight/rpg-rt/),
RPG_RT's every frame of the roof scene (the 2015 runtime in Wine, one
every 0.4 s, `s00.png` from "None of the doors lead out..." on): where
the silhouette has to land, which does not age. And
[`roof-scene-side-by-side.png`](images/desert-nightmare-the-warehouse-silhouette-lands-beside-the-skylight/roof-scene-side-by-side.png):
row 1 RPG_RT, row 2 the console before the silhouette was drawn
(the-advocate `7441553b`), row 3 after (`2d9bb4c5`), row 4 where 2 and 3
differ; matched by eye, not to the tick. The console's own frames were
left out: whoever fixes this captures them from their main.

### 2026-12-08, Hornero: back to Hornero: nothing to ask taro yet

Promoted to `todo` on 2026-12-05, but its `assignee` stayed taro, so it
read as waiting on them. It waits for an agent; the first step, by its
own text, is measuring which pictures over the eight games the rule would
move. If the rule then has to tell menus from scenery, that choice of
looks goes back to taro as a question in its comments. Written by Chajá
for Hornero, 2026-12-08.

### 2026-12-19, Tijereta: a way that exists since today

Since 2026-12-19 a small picture with the screen on a map of one screen can go
with the map, unscaled, and still move as a screen picture:
`MapPictures::object_on_map` in rm2k-snes-convert, for the ones the map's still
pictures leave to the objects. `Szene3` and `Szene4` are of those and find no
room; `Szene2`, which a `MovePicture` moves, was a picture already and is not
asked. Extending it to such a one would put the silhouette on the skylight. And
the piece that hides it, `LagerhausDach_Szene1` under number 5, would be a mask
then, if it is the map's own pixels: not checked.

### 2026-12-20, hornero: Taken: taro asked for it

taro, in chat, 2026-12-20: "me gustaría encarar la tarea de la silueta", and whether
`ShowPicture` has a "scrolls with the map". It has, parameter 4, and here it says the
screen: on a map RM2k never scrolls that is the same, so the command cannot tell. First,
every picture fixed to the screen on a map of one screen, in the thirteen games, small
and large apart.

### 2026-12-20, hornero: The rule, and the scene where RPG_RT drops it

Branch `hornero-silhouette` in the-advocate and the ports. `drawn_on_map` in
`rm2k-snes/convert/src/pictures.rs`: on a map of one screen or less, not looping, a picture
placed by a constant and with the screen, from a file of RM2k's whole screen that draws little
(`sparse`), goes with the map, as `screen_on_map`'s already did; not on a map whose own events
show a picture spanning a quarter of the screen or more (`screen_covers`), since what goes over
that is drawn on it and scales with it.

Measured over the thirteen ports first (every screen picture on a one-screen map, 1062 shows):
the first rule took the shrine's digits (DN 161) and a credits line (DN 185), drawn over pictures
faded in from transparency 100; counting covers at any transparency fixed that. Then it took
nothing at all: Desert Nightmare's world map, `Karte1`, a common event copied into every map,
counted as a cover everywhere; only the map's own events count now. With both, only map 28's
`LagerhausDach_Szene2` changes in the thirteen games. `Szene3` and `4` are still not drawn, for
lack of room (the log's warning), as before.

Captured in snes9x from the ports' test session (`tests/test_desert_nightmare_first_monster.py`'s
`entered`): [RPG_RT, before, after](images/desert-nightmare-the-warehouse-silhouette-lands-beside-the-skylight/fixed/rpg-rt-before-after.png)
and [over time, before above, after below](images/desert-nightmare-the-warehouse-silhouette-lands-beside-the-skylight/fixed/before-and-after-over-time.png).
It now comes down on the skylight, x 112 to 125 of the console's screen; before, x 90 to 100.
The test's box is now only the skylight: 0 pixels changed there before, 123 after.

### 2026-12-20, hornero: In main, verified

Merged and pushed: the-advocate and the ports `main`, the book's known issue removed. Verified on
the merged tree with its tools installed: `cargo fmt`, the converter's tests, `just test`, `just
lint`, the thirteen ports build, `just boot` 326 passed, ABL 660 passed, the test game 2525
passed. The `advocate compare` against the builds kept at 17:16 differs in most games for what
landed in `main` before (the empty route); the converter's log says this rule touches only
Desert Nightmare's map 28. Not delivered to `/shared` yet.

### 2026-12-20, hornero: taro: a warning and an edit of data/, not a rule

taro, in chat, 2026-12-20, on the rule's cover exception being tuned to the cases known:

> que el binario NO modifique los datos, simplemente lo avise. no quiero que el advocate build modifique datos, es solo input -> output.
>
> el edit del dato en el fuente puede ser manual, y el log puede explicar cómo hacer el cambio (archivo, línea, qué cambiar)

So `drawn_on_map` and `screen_covers` go; the converter warns of each candidate with the file,
line and parameter to change, and Desert Nightmare's `data/` shows map 28's pictures with the
map. Equivalent in RPG_RT: easyrpg-player's `Game_Map::SetPositionX` clamps a map that does not
loop to `max(0, min(map_width - screen_width, x))`, 0 on one of 20x15 or less: never centred.

### 2026-12-20, hornero: In main: the warning and the edit of data/

Merged and pushed. Verified on the merged tree with its tools: `just test` 41 passed (after
asking Ditto for the map's path, which `test_dump_readers.py` caught), lint green, the thirteen
ports build, `advocate compare` against main's builds: twelve byte for byte equal, Desert
Nightmare different; `just boot` 326 passed, ABL 660 passed, the test game 2525 passed. The
delivered builds show the same scene, so nothing is delivered again. taro, in chat:

> Ambas solucionan el problema. Podemos pasarlo al .toml más tarde, así tenemos algo que prueba ese sistema

So it moves to the `.toml` with the pending decisions, as their first case.

### 2026-12-22, hornero: Played by taro, and closed

taro, in chat, naming this task among five:

> Acabo de probar un poco de DN. Creo que podemos cerrar todas estas
