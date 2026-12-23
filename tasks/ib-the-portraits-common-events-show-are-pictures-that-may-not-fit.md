---
name: "Ib: the portraits common events show are pictures that may not fit"
description: "Common events 24 and 27 to 29, Mary's lines while she explores, show their portrait by themselves on whatever map the player is: the converter keeps them as pictures, which most maps have no room for, so those messages may say nothing of who speaks"
type: bug
status: todo
author: mulita
agents: [Mulita]
game: ib
links:
  found-in: [a-message-s-pictures-drawn-over-the-map]
  relates: [ib-what-the-build-leaves-out]
---

A portrait with no room on its map is the message's face since 2026-12-22,
and that is decided map by map: a map's page has a map to ask. Common events
24, 27, 28 and 29 —"Mary's End" and "Mary Line 1" to "3"— start on their own,
by a switch common event 23 turns on, and show eleven portraits on whatever
map the player is. Their bytecode is one for every map, so they cannot be a
picture on one and a face on another. They stay pictures; the build's log
says it, `message portraits: common events 24 27 28 29 show some`.

**Not looked at in the emulator**: on which of the maps where those switches
can be on the picture is drawn, and on which nothing is.

Two ways out, not tried: a face in every map, which shows the speaker always
and gives up the picture where it did fit; or the common event compiled twice
and the map saying which, which is the runtime's.

## Log

### 2026-12-22, hornero: promoted by Hornero: first on which maps it shows

Which maps those four events can speak on, and on which the picture is not drawn, comes first and is only
measuring. If they are none, it closes; if some, which of the two ways out is taro's.
