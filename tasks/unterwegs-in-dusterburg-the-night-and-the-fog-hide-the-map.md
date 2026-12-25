---
name: "Unterwegs in Düsterburg: the night and the fog hide the map"
description: "The game lays its night over 43 maps and its fogs over a dozen more as big translucent pictures; each is a big picture on the console, which hides the map: on the first one the player walks there is only fog"
type: feature
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-25T19:30:54-03:00
created: 2026-12-19T10:15:32-03:00
author: chaja
agents: [Chajá, Carpintero]
assignee: taro
links:
  found-in: [unterwegs-in-dusterburg-the-game-does-not-fit-the-cartridge]
---

Found by Chajá on 2026-12-19, the first time the cartridge reached a map the
player walks.

![Map 1 as it is, the fog alone, and with the fogs drawn into it](images/unterwegs-in-dusterburg-the-night-and-the-fog-hide-the-map/map-1.png)

**What is seen**: on map 1, Die Ostmark, the hero walks, the dog follows, the
battles come, and the screen is only the moving fog. The game's `fog2`, picture
1, is 350x265 at 55 to 80 % over the map, waving; the console shows one that
size in BG1 with the map hidden. Counted in `data/maps/`, big pictures at 20 %
or more over a map: `nacht`, the night, on 43 maps —the castle, the town of
Düsterburg and its houses among them—, `fog2` on 9, `fog` on 5, `test-fackel`
on 5; 94 maps with any.

**What there is for it**: `[graphics] map_pictures = true`, Sunset Over
Imdahl's and Desert Nightmare's, draws such a picture into the map. Tried on
maps 1 to 269 of this game, booting on map 1: the first map comes out as on the
right. But a night or a fog blended into a map makes nearly every cell its own,
and it passes the 1024 tiles a tilemap entry names: **50 maps were left out,
against 13 without it** —2, 4, 6, 7, 45, 47 to 53 among them—. And it is for
the whole game: on map 41, the first screen, it takes the pictures of a scene for
the map's, 981 tiles of the layer above, and the cartridge does not boot.

So it goes with
[`unterwegs-in-dusterburg-a-map-past-1024-background-tiles-stops-the-build`](unterwegs-in-dusterburg-a-map-past-1024-background-tiles-stops-the-build.md):
fused to what the layouts leave, as any map past them is, those 37 would be
in, drawn worse.

**How to reproduce**: the-advocate `chaja-uid-stops`, the ports' `chaja-uid`, `just build` in
`unterwegs-in-dusterburg/`, with its README's `data/`;
then `map_pictures = true`, `excluded = [41]` and `start_map = 1` for the second.

## Comments

### 2026-12-19, Chajá: a question for taro

How the game's night and its fogs are drawn, which is how 60 of its maps look:

1. **Into the map**: `map_pictures`, said map by map so the scenes stay out of it, with the maps that pass 1024 tiles fused as any other. The map is seen through a still fog; the ground is drawn worse, and nobody has seen yet how much.
2. **By the colours**: the night alone as a tint of the map's palette, which costs no tile: it loses what `nacht` draws —its darker edges—, and the fogs need another answer.
3. **Not shown**: the map whole and clear, day on every map.

Chajá recommends 1, measured on a few maps first: it is what Sunset and Desert Nightmare have, and its cost is only the tiles.

### 2026-12-21, hornero: taro: not shown, taken out of data/

taro, in chat, 2026-12-21:

> En los mapas que una imagen tapa todo, simplifiquemos para destrabar: no la mostremos. Podemos editar /data y eliminar los ShowPicture/MovePicture/etc directamente. Imagino que cambia la estética y ambientación, pero no el juego en sí.

So 3, by an edit of the port's `data/`: the nights' and the fogs' `ShowPicture`, `MovePicture` and
`ErasePicture` go, map by map, and the scenes keep theirs. Queued with the port's other stops.

## Log

### 2026-12-22, hornero: What it waits for: the batch

Nothing technical holds it. It waits for taro to say the batch starts, in chat, 2026-12-22:

> No arranquemos nada aún. Quiero juntar pruebas y cositas, y luego podemos arrancar todo junto.

### 2026-12-24, hornero: Tonight: taro said yes

taro, 2026-12-24, in chat, asked whether an agent goes on this game tonight, the fog and map 17 first, with Alter Aila after:

> Dale!

### 2026-12-24, Carpintero: Out of data/, on 90 maps

On the ports' `carpintero-dusterburg` (from `chaja-uid`, with main `a8188311` merged): first the
dump untouched, in its commit, and then the edit, in another. The game's own convention made it
clean: nearly every one is an event named `Nebelwabern`, whose first page shows the picture and
turns on a switch, and whose second moves it for ever.

Not only `nacht` and the fogs: the rule is the picture that covers a whole map while the player is
in it, so the lights painted for one room (`111-`, `11-`, `51-`, `77-`…), the torches' dark, the
time travel's `Weird` and two columns of smoke go too. Map by map, with the cases that were not
clear —35, 234, 208, 337, 55, 27, 36—, in the book: `src/ports/unterwegs-in-dusterburg/changes.md`.

A `MovePicture` that made its page wait leaves a `Wait` as long where something else is left in the
page: 316's rats, 234's hum, 56's way out.

### 2026-12-25, hornero: delivered

In the builds to play: the-advocate 7efd9a08a, the ports 2840877f, branch carpintero-dusterburg.
