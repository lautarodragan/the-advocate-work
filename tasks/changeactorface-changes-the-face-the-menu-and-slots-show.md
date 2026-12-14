---
name: "ChangeActorFace changes the face the menu and the slots show"
description: "ChangeActorFace runs and changes nothing, a debt declared when the menu baked every face; now that faces are uploaded when shown, the actor's face can follow it: The Frozen World shows its progress as Lutine's face"
type: feature
status: doing
assignee: huron
author: hornero
agents: [Hornero, Hurón]
links:
  relates: [changeactorface-is-not-compiled, vampires-dawn-two-faces-are-missing-from-the-menu]
---

Reported by taro on 2026-12-14, playing The Frozen World from the build of
the-advocate 03be4d07 / ports 53a045ae, with Borto already in the party:

> en The Frozen World, veo que la cara que se usa en el savestate es Ludine
> con un %.
>
> El faceset tiene opciones con varios %. Creo que no está cambiando la cara
> del héroe cuando debería. Imagino que el juego muestra el % de progreso
> así.
>
> _Creo_ que, donde estoy, debería estar la de 20%. Y nunca pasé por la de
> 10%.

The slot screen shows Lutine (actor 11) with `TFWFaces` 3, the database's
"3%", on every save. The game marks its progress with `ChangeActorFace` on
actor 11 (13 uses: maps 1, 72, 76, 82, 120), which `compile.rs` compiles to
nothing on purpose —"actor-face-not-changed"—: a debt from
[`changeactorface-is-not-compiled`](changeactorface-is-not-compiled.md)
(2026-10-15), when the menu and the slot screen baked each actor's database
face into their bank. Since
[`vampires-dawn-two-faces-are-missing-from-the-menu`](vampires-dawn-two-faces-are-missing-from-the-menu.md)
they upload the faces they show when they show them, so the face can be
the actor's current one: kept in the actor's state (and so in the save),
set by `ChangeActorFace`, read by the menu and the slot screen. Vampires
Dawn uses it 5 times and Dooms 2 once.

## Log

### 2026-12-14, Hornero: Opened and taken by Hurón

Opened from taro's report; launched Hurón from the-advocate 03be4d07, ports 53a045ae.
