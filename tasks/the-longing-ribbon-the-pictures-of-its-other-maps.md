---
name: "The Longing Ribbon: the pictures of its other maps are not drawn"
description: "The crashed car's smoke, the stairs down, map 12's cliffs, the last boss, \"The End\" and others: twenty-odd maps whose sprite bank or palettes have no room for their pictures, and taking turns gives them none"
type: feature
game: the-longing-ribbon
status: draft
status-changed: 2026-12-23T22:14:27-03:00
created: 2026-12-23T22:14:27-03:00
author: tijereta
links:
  found-in: [the-longing-ribbon-its-credits-and-chapter-pictures-are-not-drawn]
---

What is left of
[`the-longing-ribbon-its-credits-and-chapter-pictures-are-not-drawn`](the-longing-ribbon-its-credits-and-chapter-pictures-are-not-drawn.md)
after its first point, the intro's road. By the map each is shown on, with the
tools of `tijereta-turns` —the build's log used to count a picture on the map
of the page that shows it, though the page had jumped to another—:

* **No sprite palette left**: map 2, the stairs down, `Downstairs`; 17, the
  crashed car, its smoke and a patch of forest; 27, a key; 40, two patches of
  road.
* **No tiles left**: 12, the three cliffs, 832; 18, `Chapter5` as a card; 57,
  two black pieces; 77, Reschen; 80, the painting 43; 95, `WayneBrady` and
  `TheEnd`; 96, the last boss.
* **Shown by a page that jumped there**: 18 and 65, a back of Darxyll's and of
  Jeannine's; 20, the ribbon; 21, eleven faces of Alanis and Darxyll and Luke's
  bed; 38, the clouds.

Tried with their pictures taking turns in the same tiles, as map 1's: it gives
none of them room. Most show one picture, or several at once. What each could
have is not looked at.

**To reproduce**: `pictures-not-drawn` in the port's
`build/debug/degradations.json`, one per map, with why.
