---
name: "advocate import reads XYZ images"
description: "RPG Maker 2003 keeps its images as .xyz; the tools read PNG and BMP only, and Zounds was converted once by hand with EasyRPG's xyz2png. taro, 2026-12-20, reconsiders: a decoder is small and isolated next to what the tools already are"
type: feature
status: doing
assignee: chaja
author: hornero
agents: [Hornero, Chajá]
links:
  relates: [the-tools-do-not-read-xyz-images, a-conversion-decision-is-named-in-the-toml-and-the-build-lists-the-pending-ones]
---

[`the-tools-do-not-read-xyz-images`](the-tools-do-not-read-xyz-images.md) was closed on
2026-10-15 without touching the tools, at taro's word ("I have no good reason to use XYZ"):
Zounds' 186 XYZ files were converted once with EasyRPG's `xyz2png`, and Ib and The Way keep
theirs as PNG in their `data/`. taro, in chat, 2026-12-20:

> Y respecto a las imágenes XYZ: en su momento me opuse a agregar complejidad al proyecto, pero ahora creo que estoy cambiando de opinión. Creo que en su momento tenía algo de sentido: aún no había una arquitectura definida, y creo que ni si quiera estaba convencide de que el proyecto fuera posible — que pudiéramos hacer una conversión que realmente permita jugar y disfrutar un juego de RM2k en SNES. Comparado con la complejidad que ya tenemos, soportar lectura de XYZ sería trivial, y sería código completamente aislado. Tal vez podríamos incluso ofrecer un `advocate import --xyz-to-png` o similar...

**The format**, from the old task: `"XYZ1"`, width and height as `u16` little-endian, then a
zlib stream of 768 bytes of RGB palette and `width * height` indices. Lossless and indexed,
like a PNG with a palette.

**Where it could go**: `advocate import` already writes the game's images into `data/`; if it
writes each `.xyz` as its PNG there, nothing past it changes, and `advocate build <game>.zip`
in memory (the decisions task) reads 2003 games with no step by hand. RPG_RT reads a PNG
before an XYZ of the same name (EasyRPG's `IMG_TYPES`: bmp, png, xyz), which the import has
to keep: Zounds' `ChipSet/Zounds_MenuChip` has both, different.

## Comments

### 2026-12-20, hornero: a question for taro

Where does the reading of XYZ go?

1. **In `advocate import`**: each `.xyz` written to `data/` as its PNG, keeping a PNG of the
   same name first, as RPG_RT does; nothing after the import knows XYZ exists.
2. **In the renderer**: `rm2k-render` reads `.xyz` like `.png`, and `data/` keeps the game's
   files as they are.
3. **Only a command**, `advocate import --xyz-to-png`, to run once per game, as was done by hand.

Recommendation: 1. It is the smallest, isolated in one place, and it also serves a build from
the `.zip` in memory.

### 2026-12-20, hornero: taro chose 1, in chat

taro, in chat, 2026-12-20:

> Me gusta tu propuesta. No es buena UX tener un parámetro más, XYZ -> PNG no es lossy, y no existe caso en el que alguien pueda querer mantener los XYZ.

So `advocate import` writes each `.xyz` into `data/` as its PNG, a PNG of the same name first,
with no flag. To `todo`.

## Log

### 2026-12-20, hornero: Promoted to todo: taro chose the import

### 2026-12-21, hornero: Taken for Chajá

taro lifted the pause of 2026-12-20 in chat, 2026-12-21:

> podemos encarar muchas tareas :D
