---
name: "A fade out drops the screen's tint"
description: "While the screen is tinted, a fade to black loses the tint a few frames before it is black: the last frames fade the untinted colours, a visible jump; seen on ABL's map 45, not that scene's alone, and not new"
type: bug
status: done
status-changed: 2026-12-15T02:47:13-03:00
created: 2026-12-14T02:26:13-03:00
assignee: taro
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

### 2026-12-14, Aguará: The cause: the tint shows on the fade's first frame, RM2k fades a capture

From the-advocate 52e16ee9 and ports c4eff242, branches `aguara-tint-fade`.

taro's frames are the end of map 45: the map is entered with the tint
(70, 60, 50, 0) that map 44 leaves, and its first page ends with
`TintScreen (40, 40, 30, 70)` at once, `ChangeScreenTransitions` and the
`Teleport` to map 40, on the same tick. Frames 15470-15492 are identical;
15493 is the first darker frame and already the new tint —the curtains
red at 70 % saturation, not "untinted"—, then the ramp, then black at
15513. So what changes is not the fade losing the tint: it is the new
tint arriving on the fade's first frame.

RM2k does not show it: easyrpg's `Transition::Init` takes
`DisplayUi->CaptureScreen()` —the screen as last drawn— and the erasing
transitions fade that picture, so a tint asked for on the teleport's frame
only shows after the black. The ROM runs `event_tint` right after the
interpreter (`boot.s`, there since 2026-09-29 so a tint does not come a
frame late), and on the teleport's tick it uploads the tint in the vblank
that also writes the fade's first step. Nobody had thought of a fade
there: the intent was the frame, not the fade. The same holds for
`EraseScreen` and for a jump to the same map.

### 2026-12-14, Aguará: The fix: event_tint holds a tint while a fade goes down

the-advocate `aguara-tint-fade`: 8e9484ea the test, f7dfb565 the fix.

`event_tint` (`runtime/tint.s`) returns without touching a pending tint
or a fade's half while `fade` is on and the fade goes down: a teleport
whose load is pending (`fade_kind`) or an `EraseScreen` (`SCREEN_ERASED`
with its fade running). A `ShowScreen` draws live in RM2k, so its tint is
not held. What is held is done in the black: a load already tints the new
map, and `enter_map_no_events` now clears `tint_pending` and `tint_half`
so it is not done again after the fade; a jump to the same map applies it
in `load_requested` next to `move_hero_to`; after an erase, `event_tint`
on the first tick that is not frozen, still black. 37 bytes of bank 0
(ABL's `just space`: 2,519 B left before, 2,482 after).

The test: `test-game/tests/test_tint_before_a_fade.py`, three workshop
cases from the tester's "Commands" —`tint-then-teleport` (to the garden),
`tint-then-teleport-here` (another cell of the workshop),
`tint-then-erase`—, each tinting (100, 0, 0, 100) and then fading on the
same tick; it asks every tick for green on the way down and none on the
way up. Red at 52e16ee9 on both cores, the three cases; green with the
fix. No map handed out was needed (Map0094 and the switches stay free).

Captures of ABL's map 45, before and after, tick by tick:
`/shared/captures/2026-12-14-tint-fade/`. Before reproduces taro's frames
(the fade's first darker tick already has the red curtains); after, the
sepia goes down to black and map 40 comes up with the new tint.

Not covered: a battle started on the tick of a `TintScreen` (its own
fade, `battle_fade.s`); and the same class of thing for what else a page
changes on the teleport's tick —a picture shown or erased right before a
`Teleport` (ABL has five: maps 32, 81, 267, 286, 311), the hero's
graphic—, which RM2k does not show during the fade either and the ROM
probably does; not verified.

### 2026-12-14, Aguará: Verified, to testing

What ran, with the branch's `advocate` (`.local-tools`):

* the test game, `just test` with FluidR3_GM: 1712 passed, 53 skipped,
  1 xfailed;
* ABL, `just tests`: 659 passed, 2 skipped; no golden moved;
* the ports, `just boot` (builds every game first): 264 passed.

`abl.sfc` of the branch: sha256 59d03c82ec173b38…. To install when
merging: `advocate`. The ports branch had no commits and is gone.

### 2026-12-14, Hornero: Merged and verified

Merged as the-advocate 3ed06671; main had not moved, so the merged tree is the branch's byte for byte (checked) and Aguará's run stands: test game 1712 passed, ABL 659, ports boot 264. Captures looked at. Delivered.
