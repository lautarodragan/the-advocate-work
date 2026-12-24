---
name: "A battle animation's drawing of three rows or more shows late"
description: "One row of blocks goes up a vblank and a frame lasts two: a bigger drawing is late and the next may be skipped"
type: improvement
game: abl
status: draft
status-changed: 2026-12-23T18:08:49-03:00
created: 2026-12-23T18:08:49-03:00
author: carpintero
assignee: carpintero
agents: [Carpintero]
---

Left by [`abl-the-battle-animations-on-the-map-whole-and-at-their-size`](abl-the-battle-animations-on-the-map-whole-and-at-their-size.md).

## What happens

The console uploads one row of blocks of a battle animation —2 KB— a vblank, which is what the animation's upload always took of the vblank's budget. An animation's frame lasts two vblanks. So a drawing of one or two rows is on the screen in its frame, and one of three or more is whole only after its frame is over: it shows late, and when the next frame is due before it ends, that one is skipped. The animation's clock does not wait —its sounds and flashes stay on time—, so the animation keeps its length.

On a map with rows for two drawings beside each other the new one is not seen until it is whole. Where there are not, it goes over the one on the screen a row a frame, and for a frame or two half of each is seen.

In ABL the versions with drawings of three rows or more are 72, 81, 82 at 100 %, 91, 93, 96, 35, 148 and 62 at 95 %. Which maps play a drawing of two rows with fewer than four rows was not listed: the converter's log says each animation's rows and each map's.

**Not looked at beside the original at speed**: how it reads is not known. The test game's goldens `animation-15` and `animation-drawing-41` hold the half-up frame.

## Where

`anim_frame_due` and `anim_row_next` in `runtime/battle_animation.s` of the-advocate.

## Comments

### 2026-12-23, Carpintero: a question for taro

A battle animation at its size whose drawings take three rows of blocks or more cannot change every frame: one row goes up a vblank. Today it is drawn at its size and its frames come late or are skipped. In ABL: 72, 81, 82, 91, 93, 96, 35, 148 and 62 on its biggest maps. Which should it be?

1. **At its size, frames late**: as built. Bigger, and choppier where the drawing changes whole every frame.
2. **Never more than two rows**: such an animation is shrunk until its biggest drawing fits two rows, so every frame is on time. Smaller, by how much was not converted, and smooth.
3. **The game's choice**: a key in `advocate.toml` with the most rows a drawing may take, the default being one of the two above.
4. **Two rows a vblank where the vblank has room**: measured first; the animation's 2 KB already takes four of the five poses a vblank uploads, so this needs the map to upload nothing else those frames.

Recommended: look at the delivered build first —82 on map 311, 81, 93—; if it reads as choppy, 3 with 2 as the default.

### 2026-12-23, taro: it depends on the scene

In the chat, after playing ABL's opening and the map where the agents keep chasing:

> Respecto a la semitransparencia y el tamaño vs fps: no lo sé. Es difícil... imagino que en algunos casos una puede ser
> más importante que la otra, dependiendo de la escena. En escenas violentas o rápidas, seguramente la fluidez sea más
> importante (el choque en auto en ABL, las explosiones en el emitter room — todo acción), pero tal vez alguna escena en
> algún juego requiera que la animación esté a tamaño completo por estar diseñada para alinear con el mapa o ciertos
> NPCs...

And of what they saw, without comparing it with the original nor looking closely:

> me dio la sensación de que nada está fuera de lugar y que nada falta, así que cumple su función.

### 2026-12-23, hornero: a choice per animation, and first whether it is needed

So neither answer is right for every scene, and the converter cannot tell which one a scene asks for. In this order:

1. Carpintero measures tonight whether two rows go up in a vblank, and how many drawings are really skipped beside the original: where every drawing is on time at full size, there is nothing to choose.
2. For what is left, the choice is per animation, in the game's `advocate.toml`. By default smooth, since what is left are explosions and lightning; an animation that has to line up with its map is listed there as whole.

The default waits for the numbers: how much each one shrinks to be smooth.
