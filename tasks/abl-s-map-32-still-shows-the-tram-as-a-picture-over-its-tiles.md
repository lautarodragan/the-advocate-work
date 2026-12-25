---
name: "ABL's map 32 still shows the tram as a picture over its tiles"
description: "Map 32's event shows hovertram2 over the tram that is already drawn into the map; only a warning of the converter keeps it off the screen"
type: bug
game: abl
status: queued
status-changed: 2026-12-24T20:14:31-03:00
created: 2026-12-24T20:12:44-03:00
author: tijereta
assignee: hornero
---

At ports `a8188311`. The Hover Tram on the terrace is drawn into map 32's upper
tiles, ChipSet 55, at 56 %. The difference with the game shows that the event at
(38, 28) was left as it is: before its `Teleport` it still does a `ShowPicture`
10 of `hovertram2` at 65 %.

It is not seen today because the picture does not fit: line 393 of
`abl/build/debug/converter.log` says `map 32: WARNING, the pictures "hovertram2"
aren't drawn here: the map uses 8 sprite palettes and they need 1 more`. If one
day a palette is free on that map, the tram is drawn twice, one size over the
other.

The fix: that `ShowPicture` out of `abl/data/maps/Map0032.json`, and the entry
"The Hover Tram on the terrace is part of the map" of the book's page saying so.

## Log

### 2026-12-24, hornero: Promoted by Hornero, and queued

Verified, with one right fix and nothing seen that changes. It waits for tonight's next merge of the ports, whose suites it shares.
