---
name: "Vampires Dawn: the execution's crowd still waits, far from the hero"
description: "On map 57 about ten villagers still wait for a sprite slot through the execution; with the camera on the scaffold and not on the hero, the ones by the scaffold can be those that wait"
type: bug
game: vampires-dawn
status: queued
status-changed: 2026-12-26T19:06:06-03:00
created: 2026-12-08T06:34:36-03:00
author: Calandria
assignee: taro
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

### 2026-12-26, hornero: a question for taro

Measuring from the camera, as you chose on 2026-12-14, is written and works, on the branch `calandria-camera` and not in `main`. In the execution it gains and it loses: the fire of the pit and who lies by it are there twice as long, and **the top of the guillotine, five cells from the middle of the screen, is missing for some seconds** where it was always there.

![Before and after, by pairs; the guillotine at 0:40 and 0:58](images/vampires-dawn-the-execution-s-crowd-still-waits-far-from-the-hero/stills.png)

In Unterwegs' credits it is a small gain: fewer things come back after going, 2 for 6. Videos in `/shared/captures/2026-12-26-who-waits-from-the-camera/`.

1. **Merge it as it is**: the picture is followed everywhere, and the guillotine loses its top for those seconds.
2. **Wait for what makes room**: leave `main` as it is until more of the still pieces are painted or joined, and look at the execution again with both.

I recommend the second: the guillotine is what that scene is about, and what the credits lack most is room.

## Log

### 2026-12-08, Calandria: opened

Opened as a draft from vampires-dawn-the-execution-s-crowd-vanishes-under-a-message. That task's fix (the furthest wait) is in testing, and this is what it does not fix. Whether to measure from the camera, and whether anything more is worth doing for this crowd, is a question for taro: it changes what is seen.

### 2026-12-14, Hornero: To todo: taro's (a), on its own

taro chose (a), separate from a-crowd-too-big-for-the-sprite-cache-takes-turns: measure from the camera's centre instead of the hero's. Their words are in ## Comments.

### 2026-12-26, hornero: Taken by Calandria

taro's (a), chosen on 2026-12-14, was never written. Unterwegs in Düsterburg's credits need it too: the camera pans for a minute over maps built of events, and who waits is measured from a hero who is somewhere else: [`unterwegs-in-dusterburg-the-credits-lose-their-events-as-the-camera-moves`](unterwegs-in-dusterburg-the-credits-lose-their-events-as-the-camera-moves.md).

### 2026-12-26, Calandria: Measured from the picture while the camera is not the hero's

In the-advocate's branch `calandria-camera`, from `46df7dd73`: `65aecac76` the runtime (`cache_look` in `cache_slots.s`), `8f0b8fb15` the test game's esplanade, map 941, and `d080f7cd5` its golden.

**The rule**: with a pan or a lock, the distance is from the middle of the screen; while the camera is the hero's, from him, as before. Not the middle always, which is the same point only away from the edges: by a simulation over the maps of the ports that have somebody waiting, near an edge he would lose somebody within three cells of him —on Unterwegs' 337, on 174 of its 1400 cells, and 85 of those a usable one; on 310, 51 and 24; on Desert Nightmare's 35, 82 and 48; on The Way's 7, ten and ten—. With this rule he loses nobody: five maps of Vampires Dawn walked for 740 ticks each, most of them against an edge, draw the same rows on every tick with and without the change.

**What is left at an edge**: when a pan starts with him against one, the point jumps from him to the middle of the screen, and back when it ends; the slots change hands over the ticks after.

**The execution, map 57**, played from 56 with switch 42, 4580 ticks, a row and a tick at a time:

| | Before | After |
| --- | --- | --- |
| Rows in view not drawn | 47.8% | 39.6% |
| With the camera off the hero, the nearest that waits, in cells from the middle | 1.3 | 7.0 |
| The furthest drawn | 8.7 | 7.3 |
| Times one drawn goes while in view, and those that come back | 7, 1 | 17, 7 |

Better: the pit's fire and who lies by it, drawn on some 1000 ticks and now on 2170. **Worse**: two pieces of the guillotine were drawn on all of some 4140 ticks, and now on 3068 and 3857: its top is missing for some seconds, as it stands five cells or more from the middle.

**Unterwegs in Düsterburg's credits, 17 and 37**, along their own pan:

| | Before | After | After, and nobody on screen gives up a slot |
| --- | --- | --- | --- |
| 17: not drawn, never drawn while they cross | 4.1%, 8 of 66 | 3.4%, 6 | 4.0%, 10 |
| 17: go while in view, come back | 4, 2 | 5, 0 | 0, 0 |
| 37: not drawn, never drawn | 25.1%, 6 of 34 | 23.7%, 7 | 25.4%, 8 |
| 37: go while in view, come back | 5, 4 | 6, 2 | 0, 0 |
| Vampires Dawn's 57: not drawn, never drawn | 47.8%, 2 of 33 | 39.6%, 3 | 54.6%, 7 |

**So yes, one in view gives its slot up**, and keeping it is what stops it, for more that are never seen. The third column is measured with a change that is not in the branch: it is a choice of who is missing.

Cost: four bytes of bank 1 and four of far RAM; 0.002 frames a tick at the execution, Mesen2. Captures and two videos: `/shared/captures/2026-12-26-who-waits-from-the-camera/`.

### 2026-12-26, Calandria: Run, and coded

On the branch before merging `main`: the test game, 2998 passed; `lint`, green; the ports' boot, 672 passed and 3 red, all three on a stray copy of a cartridge I had left among the ports; Unterwegs in Düsterburg's tests, 12 passed and the 3 red it already had; A Blurred Line's suite, 666. Every port links. On the merged tree, with Tijereta's shop money: `just test`, the cache's, the pan's, the camera's and the shop's tests of the test game, and `lint-runtime`.

**What no test covers**: a camera locked and not panned; a map that loops, where both the camera and the rows are on their own lap; and the execution and the credits themselves, looked at in the videos.

To install when merging: `advocate`, for the runtime.
