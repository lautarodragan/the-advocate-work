---
name: "The Longing Ribbon: the intro's title and credits, and other pictures, are not drawn"
description: "On twenty-odd maps the sprite bank or its palettes have no room for the map's pictures: the intro loses the game's name and its credits over the road, map 12 the cliffs, map 96 the last boss"
type: feature
game: the-longing-ribbon
status: doing
author: tijereta
agents: [Tijereta]
assignee: tijereta
links:
  found-in: [the-longing-ribbon-becomes-a-port]
---

Found by Tijereta on 2026-12-18, playing the port at the-advocate
`tijereta-ribbon-port` (from `f87f0f63`) beside RPG_RT under Wine.

![The original above, the cartridge below: the title over the house, and Gibmaker's card over the road](images/the-longing-ribbon-its-credits-and-chapter-pictures-are-not-drawn/credits.png)

**What is seen**, in the order the player meets it:

* **The credits' road, map 1**: the original writes "The Longing Ribbon"
  growing over a white screen and the house behind it, and then four cards,
  Gibmaker's and the names, over the road. In the cartridge the house comes
  up dark over black instead of light over cream —it is a veil, at half,
  `picture-as-veil`—, with nothing written, and the road goes by empty. `Title` is 422x42
  and is zoomed from 25 % to 87 %; `Credits1` 243x108.
* **The crashed car, map 17**: the smoke over it, and two patches of
  road and forest.
* **The stairs down**, `Downstairs`, 160x208, shown on maps 2, 3, 5 and 6.
* **Map 12**: the three cliffs, 832 tiles; **77**, Reschen; **80**, the
  painting 43; **90**, eleven faces of Alanis and Darxyll; **95**,
  `WayneBrady` and **`TheEnd`**; **96**, `FinalBoss`, 118x173.
* `Chapter5` as a card on maps 14, 18, 45 and 46; the cards of chapters on
  map 102 are drawn.

**Why**: the converter says it for each, `pictures-not-drawn` in
`degradations.json`: "with their N tiles the map fits no VRAM layout", or no
sprite palette left. They are the known limits of small pictures, shown
over a map that is also drawn; none is a bug by itself. What each could be
done with is not looked at: the intro's are the ones everyone sees, and map
1 has few characters, so a layout of its own, or the cards as a layer, may
give them room.

**To reproduce**: New Game and A through the first scene.

## Log

### 2026-12-18, Tijereta: Found, and left as a draft

Research, not mechanical: where each picture fits is a design.

### 2026-12-18, Hornero: Promoted to todo, as research

Promoted by Hornero, as research: seen or counted, and towards RM2k, but where the room comes from is a design.

### 2026-12-20, hornero: taro met it

2026-12-20, on map 1, event 1: of its pictures only `TitleBack` is seen; `Title`,
`Credits1` to `Credits4` are not. It is this task's first point. They are small pictures
over a map, and the one that is seen is a full screen, which goes another way.

### 2026-12-23, hornero: Given to Tijereta, map 1 first

Only its first point for now, the credits' road of map 1, after the end's credits. The other maps stay as they are.
