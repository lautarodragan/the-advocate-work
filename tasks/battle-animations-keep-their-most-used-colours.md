---
name: "Battle animations and full screens still keep their most used colours"
description: "The rule taro took out of the small pictures, which loses the hue of what is small, is still the one of the battle animations' fifteen colours, of a battle backdrop's and of a full screen's image: whether something is lost there has not been measured"
type: bug
status: todo
status-changed: 2026-12-22T12:32:12-03:00
created: 2026-12-22T04:12:29-03:00
author: huron
agents: [Hurón]
links:
  found-in: [a-picture-reduced-to-fifteen-colours-keeps-the-most-used-ones]
  relates: [a-small-picture-s-fifteen-colours-lose-a-whole-hue, abl-the-battle-animations-on-the-map-whole-and-at-their-size]
---

Found by Hurón on 2026-12-22 with the-advocate `e9239003`, by reading.

`rm2k-snes/images/src/pixels.rs`' `most_used` —black and the most used, every other colour to the nearest
of them— has three callers left:

* `animation.rs`, `convert`: a battle animation's colours, a sprite palette's fifteen, which is where it
  took the eyes and the hair from the small pictures;
* `scene.rs`, `backdrop`: a battle's backdrop, with many more colours;
* `fullscreen.rs`, `convert`: a full screen's image, idem.

**Not measured**: how far each of the ports' animations lands from its file with this rule and with
`least_visible`, which is one call away in the same file. The first is the likely one. If it is the same
gain as in the pictures, `most_used` and `adeleine::keep_most_used` can go.

## Log

### 2026-12-22, hornero: promoted by Hornero: measure, and change where it is nearer

The rule is the one taro already chose for the small pictures, and it goes towards the game's file. It is
measured first on every port, by the distance to the file and by looking at the worst: a backdrop has many
more colours, and may gain nothing.
