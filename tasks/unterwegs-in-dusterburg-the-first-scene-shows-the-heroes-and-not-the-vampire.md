---
name: "Unterwegs in Düsterburg: the first scene shows the heroes and not the vampire"
description: "The intro's first scene slides the three heroes away to uncover the vampire behind them, over a sky of clouds: three big pictures at once, and the console shows only the top one, the heroes"
type: bug
status: doing
status-changed: 2026-12-25T23:52:47-03:00
created: 2026-12-24T20:59:52-03:00
author: carpintero
assignee: carpintero
agents: [Carpintero]
links:
  relates: [big-picture-that-slides-down-past-the-screen-comes-back-in-at-the-top]
---

Found by Carpintero on 2026-12-24, comparing the intro with the original.

![The original uncovers the vampire; the console shows the heroes alone](images/unterwegs-in-dusterburg-the-first-scene-shows-the-heroes-and-not-the-vampire/first-scene.png)

**What is seen**: after "Play Intro?", the heroes, `Introface3`, slide down for five seconds while the
vampire, `Wahnfried1`, comes down behind them over the clouds, `Wolken`. On the console the heroes are
over black, and the vampire is seen for an instant, at the flash that ends the scene. That they also
come round at the top is another task:
[`big-picture-that-slides-down-past-the-screen-comes-back-in-at-the-top`](big-picture-that-slides-down-past-the-screen-comes-back-in-at-the-top.md).

**Why**: one big picture is on the screen at a time, the highest number's: "What large pictures do not
model", in the book. The heroes are 5, the vampire 2, the clouds 1.

**How to reproduce**: `just build` in `unterwegs-in-dusterburg/` of the ports' `carpintero-dusterburg`,
New Game, "Yes" to "Play Intro?".

## Comments

### 2026-12-24, Carpintero: a question for taro

How the intro's first scene goes, on map 41 of the game's `data/`:

1. **The heroes vanish**: they are erased where they begin to slide, and the vampire comes down whole, over black instead of over the clouds. The scene's surprise is kept, and the heroes' slide is lost.
2. **As it is**: the heroes slide away over black, and the vampire is only the flash at the end. Their coming round at the top is fixed apart.

Carpintero recommends 1: who is behind them is what the scene tells, and it is one command.

### 2026-12-25, hornero: a question for taro

This takes the place of the question above. How the first scene goes:

1. **One picture that scrolls**: the heroes and the vampire drawn in one tall picture over the clouds, and the camera goes up it. The start and the end are the original's; the three planes go at one speed.
2. **Three planes, in the engine**: each at its own speed, as in RM2k. It takes new work in the engine for several large pictures at once, not measured, and it may not fit in the VRAM.
3. **The heroes vanish**: they are erased and the vampire comes down over black.

Recommendation: **One picture that scrolls**. It is an edit of this game's data, and what is lost is only the difference of speed.

### 2026-12-25, hornero: taro likes the one picture

taro, in chat, on the mock-up:

> esto quedó espectacular. me encanta tu solución :D

So it is option 1, one picture that scrolls. Not started: it waits for their go.

## Log

### 2026-12-25, hornero: Reported by taro, and what the scene is

taro, in chat, with captures of both (`/shared/bug-reports-etc/uid/intro-settings-weird-scroll/`):

> creo que lo que ocurre en el original: la "cámara" se mueve hacia arriba, y hay tres planos que se mueven a distinta velocidad: los 3 personajes, el fondo, y otro personaje más grande que aparece al moverse la cámara.
>
> `Map 0041 "Intro", event 0001 "EV0001" at (10, 7)`
>
> deben ser los MovePicture después del `Show Choice: Yes/ No`, con el camino `Yes`
>
> las imágenes en pantalla parecen estar compuestas de varias imágenes, para "mover" los ojos y la boca, estilo anime.

It is so. In the same five seconds the heroes (picture 5) go down 380 pixels, the vampire (2) 240 and the clouds (1) 120. `Introface1` and `2` are the heroes' eyes over `Introface3`, and `Wahnfried2` and `3` the vampire's eyes and fangs over `Wahnfried1`. In taro's frames of the console, 7551 to 7850, the heroes alone go round the layer, over black.

**A third way, found today**: the vampire comes down 240 pixels and the heroes are 240 tall. So one picture of 320x480, with the heroes drawn at the foot of the vampire's and scrolled 240, starts and ends as the original does; in between, the three planes go at one speed. An edit of the game's `data/`. Mock-up in `/shared/captures/2026-12-25-dusterburg-first-scene/`:

![Above, the original's three planes; below, one picture](images/unterwegs-in-dusterburg-the-first-scene-shows-the-heroes-and-not-the-vampire/one-picture.png)

**Not tried on the console**: a picture that tall is fed row by row, as The Longing Ribbon's credits are; whether it goes well downwards, how its 105 colours look, the black frame as it takes the heroes' place, and how the eyes and the fangs come at the end, since no small picture is seen over one that is fed.

### 2026-12-25, hornero: Started

taro, in chat, asked whether to start: "Dale." Carpintero takes it.
