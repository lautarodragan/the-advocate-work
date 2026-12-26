---
name: "Vampires Dawn: the execution's crowd still waits, far from the hero"
description: "On map 57 about ten villagers still wait for a sprite slot through the execution; with the camera on the scaffold and not on the hero, the ones by the scaffold can be those that wait"
type: bug
game: vampires-dawn
status: doing
status-changed: 2026-12-26T16:26:05-03:00
created: 2026-12-08T06:34:36-03:00
author: Calandria
assignee: calandria
agents: [Calandria]
links:
  relates: [a-crowd-too-big-for-the-sprite-cache-takes-turns]
---

What vampires-dawn-the-execution-s-crowd-vanishes-under-a-message left.
Since 2026-12-08, when the cache of sprite slots is full, the furthest from
the hero wait (the book's divergence "A full sprite cache makes the
furthest wait"). On map 57 there are more characters on screen than the
map has slots, so on the scene from map 56 (switch 42), sampled every
third frame, about ten wait on average.

Two things are seen:

* **The crowd is never whole.** The ones furthest from Asgar are missing on
  every frame. A whole crowd needs more slots or fewer rows: the map
  already has the most slots its VRAM layout gives.
* **The camera is not always on the hero.** While the townsfolk shout
  "KILL HIM!", the picture is the scaffold, and Asgar is off it. Distance
  is still measured from his cell, so the villager at the foot of the
  scaffold (event 96, 11 cells) waits, and one by the houses (event 83,
  8 cells) is drawn instead. Measuring from the camera's centre instead
  of the hero would follow the picture, at the cost of a different
  rule when the camera is panned.

Captures: /shared/captures/2026-12-08-vd-sprite-slots/
(`execution-scaffold-before.png`, `execution-scaffold-after.png`).

## Comments

### 2026-12-08, Hornero: a question for taro: measure from the camera?

Calandria's opening entry asked it in the log, where the page does not
show it as a question; here it is.

Today, with the sprite cache full, the furthest **from the hero** wait.
During the execution the camera is on the scaffold and Asgar is off the
picture, so a villager at the foot of the scaffold (event 96, 11 cells)
waits while one by the houses (event 83, 8 cells) is drawn.

- **(a) Measure from the camera's centre** instead of the hero. It
  follows the picture: the same as today while the camera follows the
  hero, and different while it is panned.
- **(b) Leave it.**
- **(c) Fold it into
  [`a-crowd-too-big-for-the-sprite-cache-takes-turns`](a-crowd-too-big-for-the-sprite-cache-takes-turns.md)**:
  the fixed group and the turns measured from the camera's centre.

Recommendation: (a) inside (c). The camera's centre is what is seen, and
it is the same point as the hero whenever the camera follows him.

### 2026-12-14, taro: a comment

> let’s do (a), separate from the other task. this one seems like an obvious improvement — the other, I’m still not completely sure.

### 2026-12-14, Hornero: To todo

To todo, on its own: measure from the camera's centre.

## Log

### 2026-12-08, Calandria: opened

Opened as a draft from vampires-dawn-the-execution-s-crowd-vanishes-under-a-message. That task's fix (the furthest wait) is in testing, and this is what it does not fix. Whether to measure from the camera, and whether anything more is worth doing for this crowd, is a question for taro: it changes what is seen.

### 2026-12-14, Hornero: To todo: taro's (a), on its own

taro chose (a), separate from a-crowd-too-big-for-the-sprite-cache-takes-turns: measure from the camera's centre instead of the hero's. Their words are in ## Comments.

### 2026-12-26, hornero: Taken by Calandria

taro's (a), chosen on 2026-12-14, was never written. Unterwegs in Düsterburg's credits need it too: the camera pans for a minute over maps built of events, and who waits is measured from a hero who is somewhere else: [`unterwegs-in-dusterburg-the-credits-lose-their-events-as-the-camera-moves`](unterwegs-in-dusterburg-the-credits-lose-their-events-as-the-camera-moves.md).
