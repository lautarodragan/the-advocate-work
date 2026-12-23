---
name: "A small thing of one shade can be lost whole"
description: "When colours run out, a reduction counts pixels and distance, not shapes: the test game's moon loses its shadow, 358 pixels together, to keep a hundred scattered stars blue"
type: research
status: draft
status-changed: 2026-12-20T01:23:10-03:00
created: 2026-12-20T01:23:10-03:00
author: hornero
agents: [Hornero]
links:
  found-in: [a-panorama-s-cells-do-not-know-the-backdrop-is-theirs-too]
---

The test game's `Stars.png`, a panorama at 2 bits, has eleven colours and four palettes
of three besides the backdrop. With its colours compared in Lab the moon's shade,
(25, 24, 20) of 31, goes with its light, (30, 29, 25): 358 pixels, all of the shadow. In
exchange the blue stars, some 120 pixels, and the dark bands of the sky stay. By the
sum of squared distances that is right; to the eye the shadow is worth more, since it is
one shape and the stars are dots.

![The original, by luma, in Lab, and in Lab with 40 starts](images/a-small-thing-of-one-shade-can-be-lost-whole/moon.png)

**Already tried**: more starts of the search. With 40 the cost is lower, 144,619 against
160,819, and the moon comes out in squares, so the cost itself is what does not see it.

**To look at**: whether a cost that counts a colour's pixels together as more than the
same ones apart keeps the shadow, and what it does to the seventeen panoramas of the
games, looked at and not only measured. The last
weighting tried, by the real pixels of each cell, was better in the mean and worse to see.

## Log

### 2026-12-20, hornero: Opened, while taro approved the capture without the shadow

Not started. No game is known to lose something like this: the sheets of the seventeen
panoramas show none.
