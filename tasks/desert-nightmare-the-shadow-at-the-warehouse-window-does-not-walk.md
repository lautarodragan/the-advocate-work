---
name: "Desert Nightmare: the shadow at the warehouse's window does not walk"
description: "On map 21 a person's shadow should walk past the window, behind the wall; on the console it shows over the wall, jumps to the middle of the window, and stays there until the scene ends"
type: bug
game: desert-nightmare
status: done
status-changed: 2026-12-22T22:31:37-03:00
created: 2026-12-18T22:45:19-03:00
assignee: taro
author: taro
agents: [Hornero, Tijereta]
links:
  blocked-by: [a-movepicture-does-not-move-a-picture-fixed-to-the-map]
  found: [of-several-pictures-under-one-number-the-map-keeps-one-and-loses-the-rest]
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
   two seconds it should be up. Why, in the log.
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

### 2026-12-18, hornero: Why each piece is lost: taro's reading, the frames and the code

taro, 2026-12-18, in chat:

> si la imagen no la movemos, entonces por qué aparece sobre la pared por un momento, y luego en el centro de la ventana?
>
> la máscara debería ocultarla, sí, pero si no la movemos, entonces tienen que ser dos ShowPicture distintos […]
>
> en el medio de esos dos está el `Show Picture: 1, Lagerhaus_Szene3, (145,117)`, que no se muestra en nuestro caso. eso tiene que tener una explicación distinta. se entendería si no existiera el `Wait: 2.0s ` entre el segundo y el tercer `ShowPicture`.

**The frames say so to the frame.** From 18152, the first show, to 18512, the
third, there are 360: the wait of 1 s, the move of 3 and the wait of 2. And 301
from there to the door at 18813: the second move and its wait of 2. So every
wait is kept, both moves stay where they are, and the second show does nothing:
the first shadow is on the wall through all of it.

**Why `Szene3` and `Szene1` are lost**, read in `map_pictures.rs` of
rm2k-snes-convert and not yet run: both stay still with the map, so the rule
that draws still pictures into the map takes them, and then draws neither.

* `Szene1` is erased by its own page: a scene's, which is not drawn in, and
  whose commands are accepted without being done. The rule was written for this
  very map, where drawn in it stayed over the hero for good. "The scene loses it
  while it plays", says its comment: here that loses the mask.
* `Szene3` is not erased but replaced by the next show of number 1, so it is not
  a scene's; of the pictures under one number the map keeps one, the light
  `Lichteffekt_Lager1_2`, and the others' commands are not done either.
* `Szene2` escapes because a `MovePicture` moves it: it goes as objects.

So taro's second guess was close: it is the baking, though of the pictures that
stay still and not of the first one shown. A scene's small pictures could be
shown as objects, as `Szene2` is, instead of lost.

### 2026-12-19, Tijereta: the shadow walks, behind a mask

![Above, the game's own RPG_RT under Wine; in the middle, the console before; below, now](images/desert-nightmare-the-shadow-at-the-warehouse-window-does-not-walk/original-before-after.png)

**Why each piece was lost** is as the entry above read it, run and confirmed:
the rule of the pictures drawn into the map took `Szene1` and `Szene3` and drew
neither. Both are small by what they draw, and go as objects now
—[`of-several-pictures-under-one-number-the-map-keeps-one-and-loses-the-rest`](of-several-pictures-under-one-number-the-map-keeps-one-and-loses-the-rest.md)—;
and the moves move
—[`a-movepicture-does-not-move-a-picture-fixed-to-the-map`](a-movepicture-does-not-move-a-picture-fixed-to-the-map.md)—.

**The mask.** `Szene1`'s pixels are the room's own panorama, to one step of 255:
3,205 of them, measured. So the wall does not have to be drawn: it only has to
hide. It goes as objects at **priority 0, behind the map's BG1, and before the
shadow in OAM**. Between objects the PPU keeps the first in OAM, whatever their
priorities, and only then holds it against the layers: where the wall covers the
shadow it keeps the wall, finds the map in front, and draws the map, with its
light. Exact to the pixel.

The ways there were, on this scene:

| way | to the pixel | costs | falls short |
|---|---|---|---|
| **objects behind the map** | yes | the wall's tiles, 64 to 128 here; no cycles | only where the picture is the map's own pixels, in BG1 |
| cut the shadow for each place | yes | a tile for each place it is half hidden, 11 here, and a runtime that picks them | grows with the walk; a place by a variable is not known |
| the map's cells in front | no | nothing | the glass is off the grid by up to 7 pixels |
| the console's window | yes | two registers a line | cuts every object on those lines, the hero too |
| the wall as objects in front | yes | the same tiles | a lighter patch on the wall: the light is in the map. Where the picture is not the map's pixels, this is what is done |

**No knob and no command**: the converter holds every opaque small picture that
stays still against the map under it, in every game. `alike` in Wally's
`map_pictures.rs`, `PIC_MASK` in `runtime/picture_far.s`.

**How often**: an opaque picture that stays over a lower number that moves, page
by page over the thirteen ports: Desert Nightmare on 21, 28, 82, 95 and the game
over's text, El Dorado's credits, and no other. Of those only 21's is the map's
own pixels and small. Two more pictures that hide only the hero came out masks:
Desert Nightmare's 121 and Sunset's 51.

**Tests**: the port's scene, tick by tick
(`test_desert_nightmare_shadow_at_the_window.py`), and the test game's
`test_mask.py` on both cores. Captures in
`/shared/captures/2026-12-19-shadow-at-the-window/`.

### 2026-12-19, Tijereta: to testing, the three

Branches `tijereta-shadow` in the-advocate, the ports and the docs, with `main`
merged —the-advocate `ce9642b2`—. To install when merging: `just install
advocate`.

Run on the merged tree, once each: the test game, 2,182 passed on both cores,
and its lint; the ports' boot, 309, one of them apart with the audited bsnes;
A Blurred Line's suite, 660. New goldens, four, the test game's: none of the old
ones moved, in any suite.

**What taro can look at**: the warehouse of Desert Nightmare, map 21, from the
message on; the flag on Sunset's wall, maps 30 and 65; the credits' "End".

**Not covered**: a picture that goes with the map moved by variables, on the
console; a mask over the hero; and the maps of the two ports that were looked at
only in a capture —121, 171 and Sunset's 51—. The game over's text and the big
pictures are as they were.

### 2026-12-19, hornero: Merged

the-advocate `331d05ac`, ports `c11f4fda`, with the whole verification
green on the merged tree: boot 311, A Blurred Line 660, the test game 2,190. All
thirteen ROMs change, since the move is in the runtime they share. It goes in
the delivery of today.

### 2026-12-22, hornero: Played by taro, and closed

taro, in chat, naming this task among five:

> Acabo de probar un poco de DN. Creo que podemos cerrar todas estas
