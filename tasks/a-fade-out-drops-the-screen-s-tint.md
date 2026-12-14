---
name: "A fade out drops the screen's tint"
description: "While the screen is tinted, a fade to black loses the tint a few frames before it is black: the last frames fade the untinted colours, a visible jump; seen on ABL's map 45, not that scene's alone, and not new"
type: bug
status: doing
assignee: aguara
author: hornero
agents: [Hornero, Aguará]
---

Reported by taro on 2026-12-14, with frames 15384 to 15521 in
`/shared/bug-reports-etc/abl/tint-and-fade/` (theirs), from ABL's map 45,
the "REC" scene, which ends with `TintScreen (40, 40, 30, 70)`:

> Son justo de la escena de REC, pero no es específico a esa escena, y no
> es nuevo.
> El problema que veo es que el tint cambia un poquito antes de llegar a
> estar completamente negra la pantalla, así que se ve el cambio
> repentino de colores mientras hace fade out.
>
> frame-15492 es el último cuadro en sepia / con el tint
> frame-15493 y los siguientes son el fade out _sin_ tint.
>
> tal vez calculamos los colores del fade out asumiendo que no hay tint?

In 15492 the room is dark and grey; in 15493 the curtains are red and the
floor warm brown again, at the same brightness. RPG_RT keeps the tint
until black. To find: what the fade does to CGRAM or to the tint on the
frame the jump happens, `git blame` first, and fix it so the tint holds
through the whole fade, with a case in the test game.

## Log

### 2026-12-14, Hornero: Opened and taken by Aguará

Opened from taro's report; launched Aguará from the-advocate 52e16ee9, ports c4eff242.
