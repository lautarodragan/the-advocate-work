---
name: "Unterwegs in Düsterburg: the first scene shows the heroes and not the vampire"
description: "The intro's first scene slides the three heroes away to uncover the vampire behind them, over a sky of clouds: three big pictures at once, and the console shows only the top one, the heroes"
type: bug
status: draft
status-changed: 2026-12-24T20:59:52-03:00
created: 2026-12-24T20:59:52-03:00
author: carpintero
assignee: taro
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
