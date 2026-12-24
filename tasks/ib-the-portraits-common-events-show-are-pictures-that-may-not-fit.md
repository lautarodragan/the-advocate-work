---
name: "Ib: the portraits common events show are pictures that may not fit"
description: "Common events 24 and 27 to 29, Mary's lines while she explores, show their portrait by themselves on whatever map the player is: the converter keeps them as pictures, which most maps have no room for, so those messages may say nothing of who speaks"
type: bug
status: todo
status-changed: 2026-12-22T12:55:42-03:00
created: 2026-12-22T07:22:10-03:00
author: mulita
agents: [Mulita, Hurón]
game: ib
assignee: taro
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

## Comments

### 2026-12-23, Hurón: a question for taro

Mary's lines while she explores the gallery alone show no portrait on the console, on any of the seven maps
where she can say them. How should she get it?

1. **A face on every map**: the common events' portraits become the message's face, as the maps' that do not
   fit already are. In Ib nothing is lost: the picture fits on none of the seven, so there is no map where
   the face would replace it. The converter alone, small.
2. **Compiled twice**: the picture where it fits and the face where it does not. In Ib it would look the
   same as 1, and costs an opcode and room in the runtime.
3. **Leave it**: her lines go on without a portrait.

I recommend 1. A game where they do fit on some maps could ask for 2 when there is one.

## Log

### 2026-12-22, hornero: promoted by Hornero: first on which maps it shows

Which maps those four events can speak on, and on which the picture is not drawn, comes first and is only
measuring. If they are none, it closes; if some, which of the two ways out is taro's.

### 2026-12-23, Hurón: On none of the maps where they speak does the portrait show

Measured with the-advocate `94e742b0` and the ports' `55fbfaae`.

**Where they can speak: maps 1, 4, 5, 6, 7, 8 and 9**, the gallery. Common event 23 starts them, and it runs
with switch 532, "Lights out", which only map 1's event 4 turns on, when Mary walks out of the gallery alone
after the ending where she takes Ib's place. The seven are closed: their only other doors ask for a switch
or a variable of another part of the game —map 5's to map 10, map 7's to map 56—. Common event 24, the last
to speak, turns 532 off.

**On none of the seven does the picture fit.** The set of common event 24 fits on none of the cartridge's
146 maps; those of 27 and 29 on 58 and that of 28 on 46, none of them these: the gallery's maps have their
eight sprite palettes taken, and 1 and 9 no tiles either.

Seen on the console on maps 5, 6, 7 and 9, beside the original in EasyRPG: the frame, the line, and
nothing where Mary's portrait goes. The first of her lines is `.....?`, and the last one is said in the dark,
so nothing says who speaks. It loses a part of the story and stops nobody.

![Common event 27 on map 5: the console and the original](images/ib-the-portraits-common-events-show-are-pictures-that-may-not-fit/mary-line-1.png)

### 2026-12-23, Tijereta: Pictures taking turns draw them on map 9, and on none of the other six

With `tijereta-turns` of the-advocate —a map's pictures that are never up
together share their tiles, uploaded as each is shown—, the seven portraits
ask for 228 tiles instead of 454 and three palettes, and go in on 74 of the
146 maps. Of the seven where they can be shown, **only map 9**: 1, 4, 5, 6, 7
and 8 still have no room. So Hurón's "on none of the seven" is now six, and
what is asked above stands: his option 1 would give up one map's picture for a
face, and 2 would keep it.

On twelve maps it does change what is seen, though not what these common events
say: 14, 46, 59, 70, 72, 75, 89, 95, 128, 130, 135 and 140, whose own portraits
were the message's face for lack of room, show them as the original's pictures.
The converter's log now says pictures on 31 maps and the face on 55, where it
said 19 and 67.

The other maps carry a copy of the common events that nothing starts there. They
take four of the cartridge's free data banks, 20 to 16, and make the build
from nothing some eight minutes longer on a loaded machine.
