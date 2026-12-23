---
name: "Ib: the rose in the corner shows on 58 of the 146 maps"
description: "The rose with its number of petals, Ib's health, and Garry's, are pictures two common events keep in the corner: the rose fits on 58 maps and Garry's on 46, and on the rest nothing says how much life is left without opening the menu"
type: bug
status: draft
author: huron
assignee: taro
game: ib
links:
  found-in: [ib-what-the-build-leaves-out]
---

Common events 5 and 6 keep the rose —Ib's and Garry's— in the top left corner, with the petals left in
a digit: it is the player's health, and with none left the game is over. The converter says "common events 5:
their small pictures fit on 58 of the 146 maps", and 46 for 6; on the others the corner is empty. The
menu, on cancel, shows the rose too, so the number can be asked for.

The-advocate `94e742b0`, ports `55fbfaae`. Seen on the console: it is there on maps 13, 16 and 23, and not
on 20 nor 27. `degradations.json` counts it as `pictures-not-drawn`, one per map, together with the portraits.

![Map 13, with it, and map 20, without](images/ib-the-rose-in-the-corner-shows-on-58-maps/map-13-and-map-20.png)

What is missing on each map, by the converter's own count: mostly a free sprite palette —52 maps want nothing
else—, on 17 a palette and tiles, and on 4 only tiles. The rest was not told apart.

## Comments

### 2026-12-23, Hurón: a question for taro

The rose does not fit beside the characters on 88 maps for Ib, 100 for Garry. What should it cost to show it?

1. **A palette kept for it**: each map gives the rose one of the eight sprite palettes, and its characters
   merge theirs into seven. The health is always seen; some characters change colour on the maps that use
   the eight. How many, and how they look, would be measured and shown first.
2. **In the window's layer**: a small rose and its digit drawn with the message window's tiles and colours,
   where text goes. No character loses anything; the rose has few colours, and it hides under a message.
   Not tried.
3. **Leave it**: the menu shows it.

I recommend 1, starting with the measure: the health is what a player looks at while something chases them.

## Log

### 2026-12-23, Hurón: Found going through what Ib's build leaves out
