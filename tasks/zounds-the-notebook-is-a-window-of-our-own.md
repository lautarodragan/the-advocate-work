---
name: "Zounds: the notebook is a window of our own"
description: "Zounds' notebook (common events 29, 30, 41), made of pictures that fit beside no map, becomes a full-screen window with its options, drawn with a System graphic made by hand from its own background"
type: feature
status: doing
assignee: aguara
author: hornero
agents: [Hornero, Aguará]
links:
  relates: [zounds-pick-axe-and-notebook-fit-beside-no-map, a-window-system-for-rm, custom-menu-of-our-own-not-made-of-pictures, show-window-a-window-command-of-our-own]
---

Asked by taro on 2026-12-14:

> Qué tan complicado sería implementar el sistema custom de ventanas en
> Zounds para el cuaderno de notas? Lo imagino simplemente como una ventana
> con opciones, pantalla completa, pero, idealmente, usando la imagen que
> se muestra en pantalla como fondo. Lo que haría es agarrar un pedazo de
> esa imagen y repetirlo. Seguramente así armé la original en primer
> lugar, o tal vez lo armé con Photoshop y algún patrón, pero deberíamos
> lograr lo mismo de una u otra — es bastante repetitivo el patrón de esa
> imagen.
>
> Los bordes de la imagen los podemos quitar.
>
> Básicamente serían dos pasos:
> - armar un gráfico de System, 100% a mano, a partir de esa imagen
> - usar el sistema de ventanas custom con ese gráfico de system, mostrando
>   las opciones
>
> Podés hacer ambas?

The notebook today: common event 29 with 30 and 41, `Zounds_Notas_Fondo`
as a big picture and five lines of notes as 190x20 pictures, 704 tiles;
it fits beside no map, so "Cuaderno de Notas" (item 35) shows nothing
([`zounds-pick-axe-and-notebook-fit-beside-no-map`](zounds-pick-axe-and-notebook-fit-beside-no-map.md)).
Since 2026-12-14 big pictures of up to 768 tiles keep small pictures over
them, so measure first whether it draws now as it is; the window is what
taro asks for either way.

Two steps:

1. **A System graphic for the notebook, by hand**: a patch of
   `Zounds_Notas_Fondo`'s repeating pattern, cut and tiled with a script
   (no image generation), its frame without the image's borders, in RM2k's
   System layout, in Zounds' `data/System/` with its why in `data/README.md`.
2. **The notebook as a window**: a full-screen window with the notes as its
   options, drawn with that System, built on what exists —ABL's console menu
   described as data
   ([`custom-menu-of-our-own-not-made-of-pictures`](custom-menu-of-our-own-not-made-of-pictures.md)),
   the RPG Maker 2000 PLUS `ShowWindow`
   ([`show-window-a-window-command-of-our-own`](show-window-a-window-command-of-our-own.md))—,
   the common events edited in `data/`. It is a piece of
   [`a-window-system-for-rm`](a-window-system-for-rm.md): what is new in the
   engine is for any game, not Zounds'.

## Log

### 2026-12-14, Hornero: Opened and taken by Aguará

Opened from taro's request; launched Aguará from the-advocate 03be4d07, ports 53a045ae.
