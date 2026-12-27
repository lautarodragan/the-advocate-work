---
name: "Unterwegs in Düsterburg: the credits lose their events as the camera moves"
description: "Maps 17 and 37 are built out of events, a whole house among them, up to some fifty on a screen for 22 and 7 slots: pieces of trees and of the house are missing at any moment, and come and go as the camera pans"
type: bug
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-26T21:24:45-03:00
created: 2026-12-26T16:26:05-03:00
author: taro
assignee: taro
agents: [Carpintero]
---

Reported by taro on 2026-12-26, with about a thousand frames of the credits in `/shared/bug-reports-etc/uid/intro/`:

> El problema en general, creo, es que tiene muchas cosas armadas con eventos, y nunca hay suficiente espacio en la capa de objetos. En todo momento, algo desaparece. Mientras se mueve la cámara, en algunos casos, aparecen y desaparecen cosas (partes de árboles, por ejemplo).

> En algunas de las capturas apagué alguna capa. Si ves que desaparece mucho de golpe... no es un bug, es simplemente eso. Por ejemplo, en frame-12473, creo que BG1 está apagada. Y en frame-12607 imagino que apagué tanto BG1 como BG2.

> La intro es muy compleja: panorama, lluvia, cámara moviéndose, muchos objetos, muchas capas de cosas. En `Map 0017 "Wolfswald-Vorspann"`, por ejemplo, hay una casa hecha enteramente de eventos! Ni si quiera son gráficos del ChipSet. Se usa como extensión del ChipSet, de cierta manera. (Ver `Map 0017 "Wolfswald-Vorspann", event 0178 "EV0178" at (8, 8)` y familia). EN frame-13741 se ve parte de la casa, a la izquierda de la pantalla. El siguiente archivo, frame-13810, muestra la casa sin BG1 ni BG2. unterwegs-in-dusterburg_000.png es una captura de la casa con la lluvia apagada via debug menu, y todos los backgrounds apagados. Se ve que está hecha completamente en la capa de objetos.

![Map 17: part of the house on the left, and what is behind it](images/unterwegs-in-dusterburg-the-credits-lose-their-events-as-the-camera-moves/frame-13741.png)
![The same without the backgrounds](images/unterwegs-in-dusterburg-the-credits-lose-their-events-as-the-camera-moves/frame-13810.png)
![Map 37: the top of a tree cut on a line](images/unterwegs-in-dusterburg-the-credits-lose-their-events-as-the-camera-moves/frame-14700.png)

## What is known

Measured by Hornero on 2026-12-26, the-advocate `46df7dd73`, ports `6cdaca1c`. The credits are maps 17, `Wolfswald-Vorspann`, and 37, `Eisödenvorspann`: each starts with a long `PanScreen`, over a panorama in mode 1.

| | 17 | 37 |
|---|---:|---:|
| Events with a drawing on a screen, mean and most, over every place of the camera | 32, 53 | 30, 48 |
| Slots | 22 | 7 |
| Decorations painted into the map, of those that could be | 8 of 75 | 0 of 56 |
| Tiles of ground and above the hero | 170 and 166 | 117 and 66 |

Those frames were taken before still events side by side went in one object, which left up to 10 waiting on each map where 15 and 18 did.

**`baked_events_over_panoramas = [17, 37]` is not the way out**: built with it and without, it takes one event more on 37 and none on 17; the rest "move its colours or its tiles past the layouts", or stand above the hero.

**Read in the code**: `decor_fits` in Wally's `map.rs` lets painting cost pixels only for what `unseen_pixels` counts, the events the console's RAM left out. One that is an object is taken to be seen, so painting it may cost `GROUND_LOST_MAX` and no more; and here an object is one that may wait for a slot, or has no row, and is not seen either.

The other half, that who waits is measured from the hero while the camera is elsewhere, is [`vampires-dawn-the-execution-s-crowd-still-waits-far-from-the-hero`](vampires-dawn-the-execution-s-crowd-still-waits-far-from-the-hero.md).

## Log

### 2026-12-26, Carpintero: who plays there, and what limits it

* **Nobody plays on either.** The only ways in are map 6 to 17 and 17 to 37, and each has a page that starts on its own, asks for nothing and ends jumping to another map: the hero never has the control. But both are copies of maps that are played, with
  their people, and `MessageOptions` lets events move during the messages: the villagers walk about under the trees, so what is above whom still matters.
* **On 17 the limit was the rule, not the console.** With every decoration let cost as many pixels as it draws, 64 of 95 go in and nobody waits: 24 on a screen for 24 slots. It takes 189 tiles of ground and 234 above, of the 256 its layout has. The ground
  merges colours without any decoration, 19,557 pixels of 268,800, and 28,000 or so with them; in a picture the two grounds cannot be told apart.
* **On 37 it is the layout**: with all of them the ground takes 132 tiles and the layer above 179, and the layout with more than 128 above has 640 tiles of panorama, where its sky takes 768.
* **The house**, events 160 to 180: on the hero's layer and drawn past their cell, which alone keeps them out. One with commands, 176, the door, stays an object whatever is done. The 13 empty events under it close its cells.

### 2026-12-26, Carpintero: the rule: what waits is counted, and by how it looks

In the-advocate, branch `carpintero-credits`. A map with a cache of slots, where some event that is only a drawing stands on a screen where one waits, is converted a second time knowing who waits (`waits.rs` in Wally).

* **What an event that waits is worth**: its pixels, by the share of the places of the camera with it on screen where it has no slot, given by the console's rule from the middle of the screen. For the whole map and not one by one: a slot freed goes to somebody else.
* **In pixels it was not enough**: on 37 what waits is 3,950 pixels on average and painting merges some 9,000 of the ground. But a merged pixel is a shade off and a missing one is a trunk that is not there. So both are counted by how far each pixel is from its own colour, with the distance Adeleine merges with, and there is no number to choose.
* **What goes in**: on 17, 58 of 95, and on 37, 47 of 60, with the ones on the hero's layer past their cell in two, as those the RAM leaves out. By where they stand, nobody is left waiting on either: 0 of what was not seen.
* **37 gets 20 slots where it had 8**: with 170 tiles above, its panorama goes in the layout with 640 tiles for it, which has more sprite tiles too. The panorama loses some tiles, counted in the cost. Until now a map in mode 1 took the first layout its ground fitted, whether what goes above fitted it or not.
* **Found on the way**: what sticks up of an event painted in two went over the ChipSet's tiles above the hero, which RM2k draws over it. A plank of the house came out over the tree in front of it.

### 2026-12-26, Carpintero: painting them all was not the answer; what goes in, and the other ports

**What the last entry says went in, 58 and 47 pieces, is not what stays.** On the console the pan has text over it from end to end, and a box without its background takes the layer above the hero on its lines while the camera moves. A treetop that is an object stays there; painted, it is cut. So that is counted too, by row, and so is an object drawn in another's palette.

| | not shown before | now | how |
|---|---:|---:|---|
| 37 | 39% | 0% | its panorama goes in 640 tiles and not 768, and the cache has 15 slots where it had 7: nothing had to be painted |
| 17 | 6% | 3% | 24 events painted where it had 8, trunks and the hut's walls; its ground takes 180 of the 192 units its layout has, and what else would go in passes them or merges its colours |

The share is of all the events' pixels, by how far each is from its colour, over every place of the camera. Seen on the console: the hut, the villagers and the bats are there at the end of 17, and the bare trees of 37 whole, with their flames. **What got worse**: a white stone of 17 is brown, in another palette than before.

* **A hand edit of the two maps is not better.** The house into the ChipSet would take the same tiles of the same ground, which is what 17 has none of, and 37 needed none.
* **The other ports**: twelve of the thirteen come out byte for byte equal. In Vampires Dawn one map changes, 201: ten statues painted, 2% not shown to 1%. Its 57, the execution, is asked and stays as it was: painting would cost as much as it gives.
* Captures: `/shared/captures/2026-12-26-the-credits-events/`.
* Left: the ChipSet's treetops on the lines of the text, [`unterwegs-in-dusterburg-the-credits-trees-are-cut-on-the-lines-of-the-text`](unterwegs-in-dusterburg-the-credits-trees-are-cut-on-the-lines-of-the-text.md), taro's to decide.

It merges with Mulita's `mulita-rows` without a conflict, and compiles.

### 2026-12-26, Carpintero: the rest of the game

Of the maps of Unterwegs in Düsterburg asked, besides 17 and 37:

* **The panorama in fewer tiles**: 28 and 42, from 58% and 41% not shown to none; 202, 59% to 41%; 213, 33% to 6%; 215, 29% to none.
* **More painted**: 8, 110, 181, 199, 207, 214, 230, 325, 348 and 363. Pictures and banners on the castle's walls, the piano, the trees of a town by night, trees of the winter forest. The ground looked the same in all of them. 207 shows no more than before, 39%, but fewer in another's palette.
* **As they were, since it did not pay**: 86, 109, 123, 137, 150, 182, 206, 211, 256, 310, 312, 314, 316, 321, 337, 359 and 361.
* 7 and 99 change a little for the other fix, what sticks up going under the ChipSet's tiles.

Tried and taken back: a panorama's layout chosen for what goes above the hero too, [`a-map-with-much-above-the-hero-gives-up-its-panorama-though-a-layout-holds-both`](a-map-with-much-above-the-hero-gives-up-its-panorama-though-a-layout-holds-both.md).

### 2026-12-26, Carpintero: verified, on the final tree

The-advocate `8eef572f5`, with `main` at `10c9d955b` in it. Green: the test game, 2996 cases in both cores; the ports' boot, 670; A Blurred Line's suite, 666; `just test`, `just lint`, and Wally's tests. No golden changes. Unterwegs in Düsterburg builds whole and links: no free bank, as before, and bank 1 with 580 bytes. In the whole cartridge 17 ends at 4% not shown.

Two of the new tests are red with today's Wally: `the_ones_that_wait_for_a_slot_are_painted_as_those_nobody_draws` and `a_panorama_leaves_its_tiles_to_the_sprites_if_events_wait`.

**What no test covers**: the credits on the console, which were looked at; that who waits here is who waits there, since the count is by where everybody stands as the map loads and from the middle of the screen, where today's runtime measures from the hero; and the other maps of the game that changed, seen as pictures of their ground and not played.

To install when merging: `advocate`.

### 2026-12-26, hornero: merged

Merged as the-advocate `72334fbaa`, docs `122da33`. The merged tree is the one Carpintero ran the test game (2996), the ports' boot (670) and ABL's suite (666) on; `just test` and `just rust-test` were run again on it, green.

### 2026-12-26, hornero: delivered

In the builds to play: the-advocate 72334fbaa, ports 6cdaca1c (carpintero-dusterburg).
