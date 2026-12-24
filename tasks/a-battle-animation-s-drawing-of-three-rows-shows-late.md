---
name: "A battle animation's drawing of three rows or more shows late"
description: "One row of blocks goes up a vblank and a frame lasts two: a bigger drawing is late and the next may be skipped"
type: improvement
game: abl
status: testing
status-changed: 2026-12-24T10:56:04-03:00
created: 2026-12-23T18:08:49-03:00
author: carpintero
assignee: taro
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

## Log

### 2026-12-23, Carpintero: At speed, against the original: the count, and two rows a vblank measured

At the-advocate `18f58258` and the ports `711a1546`, the debug build, with the tools of `main`. Four animations whose drawings take three rows or more, each in the scene of the game that plays it: 82 (`global`, twice) on map 311, 81 on 215, 93 on 212 and 62 at 95 % on 147. Both sides sent into the scene the same way —the game's start, the scene's switch, the jump—; the original is RPG_RT_2015 under Wine, captured at 60 frames a second. The videos, side by side at real speed and six times slower, and the whole count: `/shared/captures/2026-12-23-abl-animations-at-speed/`.

#### The count

Read on every console frame from the runtime's own state —which drawing each of the map's rows shows, `ANIMR_PTR`—, not from the pixels; a console frame the loop did not finish its turn in counts with the state of the one before.

| animation, map | rows: its biggest drawing / the map | frames | console frames it lasts: ROM / RM2k | on time by its own clock | late by its own clock: 1, 2, 3+ ticks | never shown | console frames with rows of two drawings | console frames of lag |
|---|---|---|---|---|---|---|---|---|
| 82, 311, first | 3 / 4 | 28 | 90 / 56 | 16 | 7, 3, 1 | 1 | 16 | 34 |
| 82, 311, second | 3 / 4 | 28 | 86 / 56 | 16 | 7, 3, 1 | 1 | 16 | 30 |
| 81, 215 | 4 / 4 (20 of its 25 frames are three rows) | 25 | 95 / 50 | 3 | 1, 7, 7 | 7 | 56 | 45 |
| 93, 212 | 5 / 5 | 22 | 64 / 44 | 10 | 6, 4, 1 | 1 | 13 | 20 |
| 62 at 95 %, 147 | 3 / 3 | 24 | 56 / 48 | 18 | 3, 1, 1 | 1 | 9 | 8 |
| for contrast: 91, 212 | 3 / 5 (one frame of three rows) | 28 | 57 / 56 | 25 | 2, 1, 0 | 0 | 0 | 1 |
| for contrast: 77, 212 | 1 / 5 | 20 | 40 / 40 | 20 | none | 0 | 0 | 0 |

What it says:

* **By its own clock the drawings are not far behind**: most are on time, the rest one to three ticks late, and one frame of each is never shown —on 81, seven, every third one—.
* **The clock itself falls behind RM2k's, and that is most of what is seen**: the game's loop takes two console frames on most of the turns that build a row of a big drawing —81: 45 of 45 such turns; 82: 32 of 35; 93: 17 of 22; 62: 8 of 29; the one-row 77 on the same map 212: none of 18—. So 82 lasts 1.6 times RM2k's time, 81 1.9, 93 1.45 and 62 1.17, their last frames 35, 48, 20 and 7 console frames late on the wall, and the sounds and the flashes with them, since they follow the same clock. This task's body counts a frame as two vblanks; with these drawings it is two to four.
* **Rows of two drawings on the screen**: 81 on map 215, on 56 of its 95 console frames. Its drawings are three rows and the map has four, so each goes over the one before, a row every two console frames. On maps with rows for both (93 on 212) it is 13.

#### Two rows a vblank: they do not fit, and the vblank is not the first limit

Measured with a cartridge of the same commits built with `--vblank-probe`, which leaves the line `flush_video` ended on (`VBLANK_END_LINE`) and the latest line the map's uploads ended on (`VBLANK_MAP_LINE`), on every console frame of the four scenes:

* **On a quiet map** (212, 147): `flush_video` ends on line 236 on a vblank without a row and on 249 or 250 with one; the row's upload itself ends on line 247 or 248. A row is 13 lines of the vblank, 12 of them its 2048 bytes of DMA. The last line a write may end on, `VBLANK_WRITES_END`, is 253: **5 or 6 lines are left after a row, some 850 to 1000 bytes, 26 to 31 tiles**, on a vblank that uploads nothing else. A second whole row would end on line 260, seven past `VBLANK_WRITES_END` and one before the vblank's last, with no pose and no strip in that vblank: it does not fit in the margin the runtime keeps.
* **On a busy map** there is nothing left: on map 311 with a row the uploads end on line 248 or 249, and on 253 on a quarter of the vblanks; on map 215, whose walkers upload poses every frame, they end on line 252 or on 257, four past `VBLANK_WRITES_END`, on 18 of the 46 vblanks with a row.
* **And the turn's time breaks first**: the turns that build a row of a big drawing —its tiles decompressed into `ANIMB_BUF`— are the ones that run over the frame, as the count shows, with one row a turn; where in the turn the time goes was not profiled. Two rows a vblank would need two built a turn. What the measure leaves open is the other way round: a row that takes no building, its tiles carried as they go to VRAM, and a row's upload cut to the tiles it draws, which would let the 26 to 31 tiles left take the short last row of many drawings. Neither is built, and the first costs ROM.

**What no test covers**: none of this is in a suite; `test_zz_speed.py` and `count.py`, in the agent's scratch folder with the takes of the original, read it again from another build in a minute.

### 2026-12-23, Carpintero: Smooth by default, whole by the game's list: built, and what it leaves

Two rows a vblank do not fit (the entry above), so there was something to choose, and the choice is built as Hornero's comment says: **an animation is drawn for no more than two rows of blocks unless the game lists it** in `[graphics] whole_battle_animations` of its `advocate.toml`. The-advocate `25e34816`, branch `carpintero-rows`. Nothing new on the console: on a map with more rows, the animation's entry for that room points at the version converted for two. A Blurred Line lists none: which of its animations has to line up with its map is taro's to say.

#### The table: A Blurred Line's animations whose drawings take three rows or more

Whole, counted in the entry above on the maps that were recorded; smooth, from the converter's log and the same count run again (`/shared/captures/2026-12-23-abl-animations-rows-and-smooth/counts-smooth.txt`).

| animation | where | whole: never shown / console frames with rows of two drawings | smooth: its percent | smooth: never shown / rows of two drawings | lasts, console frames: whole / smooth / RM2k |
|---|---|---|---|---|---|
| 82 | 311, `global` | 1 of 28 / 16 | 72 % | 0 / 0 | 90 / 87 / 56 |
| 81 | 215 | 7 of 25 / 56 | 72 % | 0 / 0 | 95 / 96 / 50 |
| 93 | 212 | 1 of 22 / 13 | 53 % | not played in the count's stretch | 64 / — / 44 |
| 62 | 147, three rows | 1 of 24 / 9 | 70 % | 0 / 4 | 56 / 52 / 48 |
| 91 | 212 | 0 / 0 | 86 % | 0 / 0 | 57 / 58 / 56 |
| 79 | 3 | not counted | 99 % | not counted | |
| 72 | | not counted | 84 % | | |
| 96 | | not counted | 65 % | | |
| 35 | | not counted | 38 % (it was 52 % in four rows) | | |
| 148 | | not counted | 31 % (42 % in three) | | |

62 on map 2 stays at 47 %, one row. The 4 console frames of 62 on map 147 are that map's three rows: two drawings of two rows do not fit beside each other.

#### What smooth does not fix

**On maps 311 and 215 the animation still lasts 1.5 and 1.9 times RM2k's**, with every drawing shown: the game's loop takes two console frames on most turns that build a row there, at two rows as at three, so the animation's clock runs at half speed. It is the turn's cost on those two maps —82 is `global`, some twenty objects a drawing at several points of the grid; 215 is the map whose vblank was already past its end—, not the rows a vblank. Draft: [`a-big-battle-animation-plays-at-half-speed-on-abl-s-maps-215-and-311`](a-big-battle-animation-plays-at-half-speed-on-abl-s-maps-215-and-311.md).

Captures of the default, to look at before it is merged: `/shared/captures/2026-12-23-abl-animations-rows-and-smooth/` —map 3 and map 105, each whole and smooth, sheets and videos—.

Not covered by a ROM test: a smooth animation on a map with more than two rows; the test game's only big animation is listed as whole, for the cases of the rows. A unit test covers the choice of the version.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 78fb867a, the ports 1911f9c2.
