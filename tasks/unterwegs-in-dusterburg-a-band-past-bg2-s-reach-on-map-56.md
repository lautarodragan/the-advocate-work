---
name: "Unterwegs in Düsterburg: a band past BG2's reach stops the build on map 56"
description: "On map 56 (Schlucht, beside the inn) a picture drawn as a band of BG2 lands at tile 256 of the sprite bank in layout WINDOW_ABOVE, which BG2 cannot reach, and the whole build stops"
type: bug
game: unterwegs-in-dusterburg
status: cancelled
status-changed: 2026-12-19T09:57:02-03:00
created: 2026-12-15T16:50:38-03:00
author: chaja
agents: [Chajá]
links:
  found-in: [unterwegs-in-dusterburg-what-it-takes-to-port]
---

Found by Chajá on 2026-12-15 measuring what porting Unterwegs in Düsterburg
1.3 (English) would take.

**What is seen**: with the maps that stop earlier excluded, the build
stops with

    map 56: a band's tile 256 of the sprite bank is past BG2's reach in layout WINDOW_ABOVE

Map 56 is Schlucht, the gorge reached from the inn (map 4), which is a
neighbour of the first map the player walks on.

**Where**: `band_words` in `rm2k-snes/convert/src/pictures.rs`, the
`word >= 1024` check. Since `edccf96b` ("A band past BG2's reach goes
first in the sprite bank") a band is put first in the bank so BG2 reaches
it; here the band's tiles still start at 256, so something takes the bank's
first tiles before it, or the band is more than one. Not looked into
further.

**How to reproduce**: the-advocate `0bf2118c` on `chaja-uid`, the ports'
`chaja-uid`; take 56 out of `excluded` in
`unterwegs-in-dusterburg/advocate.toml` and `just build`.

## Log

### 2026-12-19, Chajá: Map 56 goes in

Moot: the-advocate `chaja-uid-stops`, the ports' `chaja-uid` with today's main, every map back in. Map 56 goes in: what reached past BG2 was the game's message frame, the message window since `9a78ac18`. And if another map's band ever does, that map is left out with a warning and the rest is built: the-advocate `chaja-uid-stops`, "More than 255 big pictures in a cartridge".
