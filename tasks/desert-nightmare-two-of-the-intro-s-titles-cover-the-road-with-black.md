---
name: "Desert Nightmare: two of the intro's titles cover the road with black"
description: "On map 9, \"Nova Productions\" and \"a game by\" show over a black screen, where the other three titles show over the road: they pass the sixteen objects a picture that draws little may take, so they go as big pictures, which hide the map"
type: bug
game: desert-nightmare
status: doing
assignee: calandria
author: taro
agents: [Hornero, Calandria]
links:
  found: [copies-of-a-picture-past-a-line-s-slivers-lose-the-one-in-front]
  relates: [a-picture-s-fade-jumps-between-opaque-and-half, desert-nightmare-the-intro-and-the-file-screen]
---

taro, 2026-12-18, with every frame of the scene and notes on them
(`/shared/bug-reports-etc/dn/`, `frames.txt`):

> algunas de las imágenes se renderizan con su fondo negro, tapando completamente la pantalla. esto sí parece un bug.

It has been so since the scene could first be played.

![Four moments of the intro: "Nova Production" over black, "presents" over the road, "a game by" over black, and "Desert Nightmare" with its copies half drawn](images/desert-nightmare-two-of-the-intro-s-titles-cover-the-road-with-black/the-four-titles.png)

**The scene**: map 9 "Strasse", event 2, autostart. Five titles, `Intro_Text1`
to `Intro_Text5`, each a 320x240 file with a transparent colour, shown at
(160, 120) and faded in over the road as Sandra walks it. Each leaves with
three copies of itself —`Text5`, six— at 75, 50 and 25 % that slide 50 pixels
down —three of `Text5`'s, up— while all fade out.

**Why two are black**: their files are the whole screen, so a title is a small
picture, drawn with objects over the map, only if it is cut into 16 objects or
fewer (`SPARSE_OBJECTS`, in `pictures.rs` of rm2k-snes-convert). If not, it is
a big one, which hides the map. Estimated with that rule, not read from the
converter: `Text2`, `Text4` and `Text5` pass; `Text1` would take some 31 and
`Text3` some 26, because many of their blocks are thin and go as 8x8 cells.
The build's log agrees: 2, 4 and 5 go as objects on map 9, and 1 and 3 are not
named there. `Text3` is not a larger title than `Text5`: it falls on the grid
worse.

## What to do

1. **The two titles over the road**, like the other three, by a rule for every
   game and not for this one. The limit is there for a reason: the game over's
   text, on forty maps, would take the sprites' tiles for what RM2k shows over
   black anyway. The cost to weigh is what the map can hold —objects, slivers
   on a line, tiles—, with the copies, and what is lost if it does not fit.
2. **The copies of "Desert Nightmare" are drawn in part**: the last frames
   show letters cut and only the copies that go up. Probably the 32 objects and
   34 slivers of a line, with seven pictures of 17 slivers; not measured.
   Whether cutting them otherwise, or leaving one copy out whole, looks closer
   to RM2k.
3. Which other pictures of the thirteen ports change sides with the new rule.

taro compared the doubled titles with EasyRPG: that they double is right.

## Log
