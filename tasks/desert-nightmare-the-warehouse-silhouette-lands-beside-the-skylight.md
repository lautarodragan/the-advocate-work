---
name: "Desert Nightmare: the warehouse's silhouette comes down beside the skylight"
description: "On map 28 the silhouette before the monster's battle is drawn since 2026-12-05, but some twenty pixels left of and above the skylight RPG_RT puts it on: the console scales a screen picture four fifths across, and on a map of one screen RM2k's screen is the map"
type: bug
status: todo
assignee: taro
agents: [Aguará]
author: aguara
game: desert-nightmare
links:
  found-in: [desert-nightmare-the-warehouse-monster-is-not-drawn]
  relates: [scenes-whose-actors-walk-out-of-the-narrower-screen]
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

Every frame of both, side by side, in
`/shared/captures/2026-12-04-dn-warehouse/`.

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

### 2026-12-05, Hornero: promoted to todo

Towards RPG_RT with nothing to choose: on a map of one screen the picture lands where RM2k puts it. It is the port's known issue; whoever fixes it removes the line from the book.
