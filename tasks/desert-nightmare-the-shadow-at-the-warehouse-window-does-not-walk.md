---
name: "Desert Nightmare: the shadow at the warehouse's window does not walk"
description: "On map 21 a person's shadow should walk past the window, behind the wall; on the console it shows over the wall, jumps to the middle of the window, and stays there until the scene ends"
type: bug
game: desert-nightmare
status: doing
assignee: tijereta
author: taro
agents: [Hornero, Tijereta]
links:
  blocked-by: [a-movepicture-does-not-move-a-picture-fixed-to-the-map]
---

taro, 2026-12-18, with every frame and EasyRPG's captures
(`/shared/bug-reports-etc/dn/lagerhaus-window-shadow/`, `bug.txt`):

> la sombra de persona que se ve moviéndose a través de la ventana
> tiene más fluidez/movimiento en el original que nuestro port
>
> y en nuestro port tiene dos detalles raros:
> - parece aparecer un pedazo de la sombra sobre la pared
> - la sombra queda en la ventana, sin moverse, hasta volver
>   de la pantalla de save que abre el evento automáticamente

It has been so since the scene could first be played.

![Above, the console: no shadow, a piece on the wall, then still in the window. Below, EasyRPG: it comes in on the right, stands in the middle, leaves on the left, and the window is empty](images/desert-nightmare-the-shadow-at-the-warehouse-window-does-not-walk/console-and-easyrpg.png)

**The scene**: map 21 "Lagerhaus", event 8, autostart. All its pictures go with
the map:

| command | picture | place |
|---|---|---|
| show | 2, `Lagerhaus_Szene1`, opaque | (160, 120) |
| show | 1, `Lagerhaus_Szene2`, 50 % | (160, 117) |
| move, 3 s, wait | 1 | (145, 117) |
| show, 2 s | 1, `Lagerhaus_Szene3`, 50 % | (145, 117) |
| show | 1, `Lagerhaus_Szene2`, 50 % | (145, 117) |
| move, 3 s, wait | 1 | (132, 117) |

`Szene1` is a copy of the piece of wall around the window, with the window cut
out: picture 2 is over picture 1, so it hides the shadow everywhere but in the
glass, as taro guessed. Over both goes the room's light, picture 5.

![The three pictures, transparent in magenta: the wall with its hole, the shadow walking, the shadow facing](images/desert-nightmare-the-shadow-at-the-warehouse-window-does-not-walk/the-three-pictures.png)

**Why it is wrong here**, four things:

1. The two moves are compiled without their place: see
   [`a-movepicture-does-not-move-a-picture-fixed-to-the-map`](a-movepicture-does-not-move-a-picture-fixed-to-the-map.md).
2. `Szene1` is not shown, so nothing hides the shadow on the wall.
3. `Szene3` is not shown. Frames 18152 to 18511 are the same one, through the
   two seconds it should be up. Not known why.
4. The shadow that stays in the window follows from 1 and 2: in RM2k its last
   place is behind the wall, until `ErasePicture` takes it.

## The mask

taro:

> podríamos usar una máscara de la SNES para lograr el recorte de la ventana?
> de ser así, tenemos que pensar cómo lograrlo de una forma no-hacky.
> no podemos detectar estos casos estáticamente (o tal vez sí, pero no vale la pena),
> y tampoco podemos lograr este resultado con comandos de RPG Maker 2000 originales.
> tendríamos que introducir algo como "ShowPictureMask"

It may need no new command: in RM2k the mask is the order of the numbers. **An
opaque picture that stays still over one of a lower number that moves hides it**,
and the converter knows both. To measure, none decided:

* **Cut the shadow itself**: the places it takes are known, so the pixels the
  wall hides can be left out when building, for each place. Exact to the pixel;
  the shadow is 6x7, one 8x8 object. How many tiles a longer walk costs.
* **The wall in front, by the map's cells**: the priority bit, as the pictures
  drawn into the map already do. No tiles, but by 8x8 cells, and the glass
  —(182, 85) to (201, 98)— is off the grid.
* **The console's window** over the objects: exact, but it cuts every object on
  those lines, the hero too.
* **The wall as objects over the shadow**: its light and its fifteen colours
  have to match the map's.

## Log
