---
name: "The debug screen cannot be opened where the menu is closed"
description: "The debug screen is the pause menu's last row, so a game that disables the menu, or replaces it with its own, leaves no way to open it"
type: feature
status: doing
author: hornero
assignee: carpintero
agents: [Carpintero]
links:
  relates: [the-way-its-main-menu-is-not-drawn-on-52-maps]
---

Raised by taro on 2026-12-11, playing The Way:

> No puedo abrir el menú. Creo que el juego tiene su propio menu que impide usar el "normal", y no lo renderizamos así que no tengo ningún menú.
>
> Eso también nos deja una duda interesante para ver cómo podemos abrir el debug menu en juegos que no permiten acceder al menú normal... tal vez con START?

**What happens**: RPG_RT opens its debug screen with F9. The console has
no F9, so in a cartridge with `[debug] debug_screen` it is the last row
of the pause menu (`runtime/debug_screen.s` in the-advocate,
`menu_rows_build` in `custom_menu.s`). A game that runs
`ChangeMainMenuAccess` off, or opens its own menu instead (The Way, from
map 29 on), leaves no way in. Each button already does something: START
is the menu (RPG_RT's cancel/menu key), and in a debug cartridge SELECT
toggles phasing through walls (the book's
`divergences/phasing-is-a-toggle-on-select.md`).

## Comments

### 2026-12-11, Hornero: a question for taro

How should the debug screen open, in the cartridges that have it?

1. **SELECT + START together**: they open the debug screen directly,
   wherever you are on a map, menu or no menu. SELECT alone keeps
   phasing, and START alone keeps the menu. Nothing changes in a
   cartridge without the debug screen.
2. **Holding SELECT** (about a second): it opens the debug screen; a tap
   still toggles phasing. One button, but a wait.
3. **The pause menu's row, plus opening the pause menu even where the
   game closed it**, only in debug cartridges. That breaks games like
   The Way that read the key for their own menu.

I recommend **1**: it is one press, it cannot be hit by accident while
playing, and it is the same in every game.

### 2026-12-11, taro: a comment

> Let’s use START exclusively in debug builds to open de debug menu. The normal menu can still be accessed by pressing B. This solves it for both games with and without custom menues.

### 2026-12-11, hornero: START opens the debug screen

Done that way: in a cartridge with `[debug] debug_screen`, START opens the
debug screen directly, and the pause menu stays on B. A cartridge without
it keeps START as it is. It goes to `todo`.

## Log

### 2026-12-11, hornero: Opened by Hornero from taro's question

The question is in the comments.

### 2026-12-11, hornero: taro chose; status set by Hornero

taro's answer is in the comments; status follows it.

### 2026-12-11, hornero: Taken for Carpintero

taro asked for it to start as soon as possible. Started from the-advocate d2e6c40e, ports 5ba72754, book f14c488. Its test-game map, if it needs one, is Map0082.
