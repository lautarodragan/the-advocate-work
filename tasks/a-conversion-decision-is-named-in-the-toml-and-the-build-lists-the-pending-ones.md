---
name: "A conversion decision is named in the .toml, and the build lists the pending ones"
description: "Some cases need a person to decide: lossless where they are but not decidable from the game alone, or lossy whatever is done. The build lists each one not yet decided, with its default and options; the project's .toml names the decision, by meaning and not by line, and the build applies it"
type: feature
status: draft
status-changed: 2026-12-20T20:28:55-03:00
created: 2026-12-20T20:28:55-03:00
assignee: taro
author: hornero
agents: [Hornero]
links:
  relates: [desert-nightmare-the-warehouse-silhouette-lands-beside-the-skylight, advocate-import-reads-xyz-images]
---

taro, in chat, 2026-12-20, after the silhouette of Desert Nightmare's map 28:

> Básicamente estamos de casos localmente lossless, pero no decidibles globalmente, ergo lossy globalmente (posiblemente); y casos que sí o sí son lossy — todos los casos en los que una decisión manual se amerita.
>
> La solución puede ser editar los datos del juego o la podemos ofrecer opcionalmente como un parámetro de conversión.
>
> Supongo que llamar a algunas "lint" nos impide agruparlas conceptualmente, cuando lo que realmente nos importa es el hecho de que hay que tomar una decisión manual.
>
> Si siempre son decisiones, entonces no hace falta "apagar" el lint — se apaga haciendo explícita la decisión tomada en el .toml. Entonces, en lugar de proponer modificar los datos originales, podemos simplemente aplicar el cambio en la etapa de build y ya.
>
> Ambas tienen ventajas y desventajas. Me parece más elegante proponer y facilitar modificar los datos, pero para la persona promedio será mejor experiencia reducir todo lo posible al .toml. Les podemos ahorrar el uso de git, y eventualmente hasta podríamos permitir que `advocate build` reciba un .zip del juego como parámetro y ya — haga el `advocate import` 100% en RAM, sin pasar por disco.

And on `cropped_pictures`:

> Es discutible si este caso no es una transformación. Tal vez el error es defaultear a hacer resize de imágenes arbitrariamente y tener una lista de exclusión. Y me estoy preguntando si `cropped_pictures` es realmente necesario, ahora que lo pienso. Para el caso de ABL, no alcanza con mostrarla normalmente, como si el mapa entrara entero en pantalla, anclada a 0,0 (x, y), y simplemente dejar que caiga fuera de la pantalla?

## The proposal

* **The build lists the pending decisions**: each case the converter cannot decide from
  the game alone, once per object, with what it does by default (today's behaviour), the
  options, and the key to write in the `.toml`. A summary line at the end of `advocate
  build`; the whole list with a command of its own, and later in the TUI.
* **A decision taken in the `.toml` is no longer pending.** Nothing to silence: leaving the
  default is a decision too, and is written as one.
* **A decision names its object by meaning, not by place in the dump**: "map 28, picture
  `LagerhausDach_Szene2`, over the room", not a line, so a new `just dump` does not break it.
* **`data/` keeps what is not a decision**: a menu rebuilt as a choice, Zounds' debug room,
  Ib's Mary menu. That is rewriting the game, and no parameter holds it.
* **With every decision in the `.toml`**, the game's `.zip` and the `.toml` are enough:
  `advocate build <game>.zip` could import in memory, with no `data/` on disk.

## The first kinds, from cases already met

1. **A screen picture drawn over a room RPG_RT never scrolls**: map of 20x15 or less, not
   looping —easyrpg-player clamps its display to 0—, picture placed by a constant with the
   screen. Desert Nightmare's map 28 (today an edit of its `data/`, which taro wants moved
   here as the system's first case), its dog on map 11 (today `screen_on_map`, a rule of the
   converter's), and **probably ABL's Diff photos**: they are RM2k's screen with the camera
   at (0, 0) on maps of 20x15, so shown with the map at (160, 120) they fall on the map
   pixel for pixel, the part off the console's screen falling off. That would make the four
   offsets of `[graphics.cropped_pictures]`, worked out by hand from where the hero arrives,
   unneeded. To measure: whether a big picture with the map scrolls with it in the runtime
   as a small one does, and map 217's montage, which shows the four over no map.
2. **Pictures placed by variables read from an event's screen position**: Desert
   Nightmare's nights, maps 32, 59, 61, 62, 66, 68, 69 and 70, today an edit of its `data/`.
3. **The losses with a choice**: names cut in battle, a System window with more colours than
   its palette. Today warnings; the decision would be to cut, or a name or image given in
   the `.toml`.

Whether resizing a screen picture should stay the default at all, or become itself a
decision, is part of the question below.

## Comments

### 2026-12-20, hornero: a question for taro

The rule of 2026-12-12 says the ports edit `data/` and put no transformations in the `.toml`.
This task puts decisions in the `.toml`, and the build applies them. What does that rule cover
now?

1. **Decisions are parameters**: a decision named by its meaning ("this picture is drawn over
   the room", "cut this name") goes in the `.toml`, which the build applies; the rule keeps out
   only patches —bytes of the game changed from outside— and `data/` keeps what rewrites the
   game. Resizing screen pictures stays the default, a decision that can be changed per picture.
2. **The same, and resizing stops being a default**: a screen picture on a map that scrolls is
   still scaled, but one that does not fit a known case is a pending decision too, with no
   silent default.
3. **Everything a port decides goes in `data/`**: the build only warns, as the silhouette's
   warning does today, and the `.toml` is for the machine.

Recommendation: 1. It is what lets `advocate build <game>.zip` work, and a pending list where
every resize is a decision would be long for a game like Sunset; 2 can come per kind later if
one of them keeps going wrong.

### 2026-12-21, hornero: taro, in chat

taro, 2026-12-21:

> Tengo pendiente eso. Aún no tengo una división clara en mi mente.

## Log

### 2026-12-20, hornero: A Blurred Line's .toml, read as decisions

taro and Hornero, in chat, 2026-12-20, reading `abl/advocate.toml`:

* **Decisions of what is lost**, which nothing detects: `[sound_effects]` (rates, the whole
  ones, the ones the music pays for), `[windows.background]` (black for ablskin's gradient;
  taro: "una transformación trivial y es buena UX que sea parte de `advocate build`"),
  `[events] opaque` and `[events] counters`. Counters is not a lossless recognition, as Hornero
  first said: `runtime/counter.s` draws the value with the timer's glyphs, not the game's digit
  pictures, and takes on trust what the common event's chain means. It would become a lossless
  recognition only if the opcode drew the game's own ten digits.
* **Decisions of scope**: `[maps]` `below` and `excluded`. Much of `excluded` is detectable
  —a folder of the tree, a map no `Teleport` reaches— and the build could offer it as a
  pending decision.
* **`opaque = ["savept"]`** dates from 2026-09-12, before translucent events were baked against
  their floor and before the colour math for the ones that move (2026-12-13). Baked, a still
  save point animates and blends exactly; what it cannot do is show the hero through it when he
  stands behind it, and no priority bit helps: an object's priority orders it against the
  background layers, objects among themselves go by OAM order, and the colour math never mixes
  two objects. Measuring it baked against opaque, with captures, is the next step.

### 2026-12-20, hornero: ABL's save point: opaque still pays

Measured with the ports at `main`, ABL's `release` built twice in a worktree: as it is, and with
`opaque = []`. All 33 save points are on the layer below the hero, so in RM2k the hero is always
drawn over them and nobody is ever seen through one: the only question is colour.

[Left opaque, right baked, maps 8, 37, 68, 69, 114, 20 and 32 from the top](images/a-conversion-decision-is-named-in-the-toml-and-the-build-lists-the-pending-ones/abl-save-point-opaque-and-baked.png)
(snes9x, the hero teleported to the cell below each one). Baked, it blends over its floor and
still animates; but on maps 8, 37, 68 and 69 it has no palette of its own and is drawn with
someone else's (the converter's log: "graphic(s) without a palette of their own"): map 68's comes
out grey, and on map 69 the joins move a villager's shirt from brown to red. On 114 it drops to
13 colours for the timer, and on 166 and 278 the rain is lent a worse palette. So `opaque` still
earns its place in ABL: a decision of the port, as it was.

### 2026-12-20, hornero: taro: the save point stays opaque

taro, in chat, 2026-12-20, after the captures: "Listo, lo dejamos opaco, entonces." Nothing
changes in `abl/advocate.toml`; when the decisions move to their new form, this one goes with its
measurement as its why.
