---
name: "Map 314's fountain is purple, and the game's is blue"
description: "The build puts sprite palettes together, two in one, to leave palettes 4 to 7 to a translucent character, and the fountain's water is drawn in another's colours"
type: bug
game: unterwegs-in-dusterburg
status: draft
status-changed: 2026-12-26T13:03:06-03:00
created: 2026-12-26T13:03:06-03:00
author: hornero
---

Seen by Hornero on 2026-12-26 in Mulita's captures of map 314 by day with the hero at (28, 16), `/shared/captures/2026-12-26-the-towns-with-the-ground-s-colours/map-314-by-day.png`: the water is blue in the original and
purple on the console, with the ground's rows and without them.

**The likely cause, not proved**: the log of the delivered build (the-advocate `5f5ec9c22`, ports `6cdaca1c`) says four times "two sprite palettes share one to leave 4 to 7 to the translucent events the colour math mixes", and `mb-portale-und-brunnen:3` and
`:7` are in two of them, with 16.77% and more of the shown pixels in another colour. All of it is for one graphic, `koenigsberger-4:3`.

**To look at**: which of the two is the fountain, its colours with that graphic left opaque, and whether what the mixing costs the rest is weighed against what it gives. Which one to lose is seen, so the two are shown to taro.
