---
name: "A small picture's fifteen colours lose a whole hue"
description: "A face shown as a picture keeps its fifteen most used colours: Unamë's green hair and eyes on Zounds' skill screen come out orange, the skin's"
type: bug
status: testing
status-changed: 2026-12-22T04:12:29-03:00
created: 2026-10-20T18:29:30-03:00
assignee: taro
agents: [cardon, Hurón]
author: calandria
links:
  found-in: [small-pictures-under-a-big-one-are-hidden]
  relates: [zounds-pictures-and-the-picture-made-screens, battle-animations-keep-their-most-used-colours]
---

Seen by Calandria on 2026-10-20, with the-advocate `3bc68ac4` plus the
branch `calandria-skill-screen`, on Zounds' map 190 —the golden
`zounds-skill-screen-down.png` in the ports' `tests/golden/`—, while
doing
[`small-pictures-under-a-big-one-are-hidden`](small-pictures-under-a-big-one-are-hidden.md).

**What it is**: `Zounds_Face_Unamë.png`, 48x48 with 123 colours, has green
hair and green eyes over brown skin. As a small picture it goes in one
sprite palette, and `convert_shown` in `rm2k-snes/images/src/show_picture.rs`
keeps the fifteen colours the picture uses most (`most_used`) and sends
every other to the nearest of them. The skin's shades are each used more
than any green, so the fifteen are all skin and the hair comes out orange:
a whole hue gone, not a gradient banded. `Zounds_Face_Kazar.png`, dark
hair over the same skin, comes out right.

The book already says pictures in sprites have "fifteen colours, counted
by use: gradients get banded" (`divergences/what-pictures-as-sprites-do-not-model.md`);
this is the case that rule does not describe. What would fix it is a
quantiser that keeps the hues —Adeleine's grouping, or a median cut— for
the pictures, as the big ones already have.

How to see it: Zounds' `release`, switch 294 on from anywhere (the skill
screen's common event), then Down: the face in the right panel.

## Comments

### 2026-11-24, Cardón: a question for taro

Still so by the draft (`convert_shown` in
`rm2k-snes/images/src/show_picture.rs` keeps the fifteen most used
colours). Changing the quantiser changes every small picture of every game
—arguably towards the original, but goldens of all games move and the
book's divergence "What pictures as sprites do not model" changes.

**To decide**: (a) Adeleine's grouping for small pictures, as AGENTS.md
says colours are Adeleine's to decide; (b) a median cut inside the images
stage; (c) leave it.

**Recommendation**: (a): one answer to "which colour was lost", and the
big pictures already go that way.

### 2026-12-07, taro: an answer: (a)

> (a)

### 2026-12-08, Hornero: noted

(a) it is: Adeleine groups the small pictures' colours. To todo.

## Log

### 2026-12-08, Hornero: to todo

Promoted by Hornero: taro chose (a).

### 2026-12-18, Hornero: Two notes on the scope

From `the-cases-an-outside-audit-found-in-the-converter`, checked by reading.
Neither changes what this task does.

* `animation.rs` and the battle's backdrop, `scene.rs`, choose their
  colours by use as well. No loss like Unamë's has been seen there: to be
  looked at with what this one builds, and only then.
* `share_palettes` gives a picture the first palette that takes its colours
  within `NEAR`, two steps of 31, even when a later one has them exactly.
  Two steps are hardly seen. Whoever is in that function may try the exact
  ones first, and look at whether the map's pictures then need more palettes.

### 2026-12-22, huron: Done with the small pictures' new colours

Branch `huron-pictures`, with
[`a-picture-reduced-to-fifteen-colours-keeps-the-most-used-ones`](a-picture-reduced-to-fifteen-colours-keeps-the-most-used-ones.md):
Adeleine merges what shows the least, and Unamë's hair and eyes are green on the skill screen. The two
goldens `zounds-skill-screen` moved. `share_palettes` and `NEAR`, of the second note above, are gone.
Before and after: `/shared/captures/2026-12-22-small-pictures-colours/2-zounds-uname.png`.
`animation.rs` and `scene.rs`, of the first note, still choose by use: not touched.

### 2026-12-22, hornero: In main

the-advocate `4d296312`, ports `45ac15e9`, with the merged tree checked whole: `just test` 41, lint, boot 337, A Blurred Line 660, the test game 2573 and the digit's two goldens after, crates adeleine, wally, images, convert and mapdata
