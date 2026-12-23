---
name: "Unterwegs in Düsterburg: the message window is two pictures, and most maps have no room for them"
description: "The game turns RM2k's window transparent and draws its own behind each message, the pictures xrahmen and xfarbe from common events 34-41, called 3,909 times from some 200 maps; on about 280 maps the converter says they aren't drawn, so the text would show over the map with no window"
type: feature
game: unterwegs-in-dusterburg
status: cancelled
status-changed: 2026-12-19T10:15:32-03:00
created: 2026-12-15T16:50:38-03:00
author: chaja
agents: [Chajá]
links:
  found-in: [unterwegs-in-dusterburg-what-it-takes-to-port]
  relates: [desert-nightmare-own-message-frame, alter-aila-the-message-frame-is-missing-on-97-maps, ib-the-dialogue-box-and-its-portraits-are-not-drawn, a-message-s-pictures-drawn-over-the-map]
---

Found by Chajá on 2026-12-15 measuring what porting Unterwegs in Düsterburg
1.3 (English) would take.

**What the game does**: its dialogue does not use RM2k's window. Common
events 34 (`Text oben`), 35 (`Text Mitte`), 36 (`Text unten`), 38 and 40
(`Sequenztext`) and 41 (`mehrere Items`) set `MessageOptions` to a
transparent window and show two pictures behind it, `xrahmen` —the frame—
and `xfarbe` —its fill—, each in three sizes (plain, `-klein`, `-schmal`);
the map's event then writes its `ShowMessage` over them. Counted in
`data/maps/`: 2,275 calls to 34, 1,436 to 36, 120 to 35, 37 to 41, 22 to
38 and 19 to 40, from 177, 138 and 59 maps for the first three. The first
map the player walks, 1, and its neighbours 2, 4 and 7 among them.

**What the converter does with them**: on about 280 maps it warns

    map N: WARNING, the common events' pictures "…xrahmen, xfarbe…" aren't drawn here: the map has no room …

—a band of BG2 of 32 cells by ten rows is more than the map's VRAM leaves—,
so the text would be shown over the map with no window under it. On the
sixteen maps where it does fit, the band's cells pass the byte that counts
them and stop the build:
[`unterwegs-in-dusterburg-a-band-of-more-than-255-cells-stops-the-build`](unterwegs-in-dusterburg-a-band-of-more-than-255-cells-stops-the-build.md).

**Why it is a question**: it is the game's look for every line of text.
What could be done, each with its cost:

1. Recognise the pattern —a transparent window over a picture the size of
   the window— and draw the engine's own window there with the game's
   frame: no VRAM beyond the window's, but a rule that guesses.
2. Edit the port's `data/`: the six common events show RM2k's window
   instead, opaque, with the game's System. The look changes from the
   game's frame to its System's; nothing of the engine changes.
3. Give the pictures room: the band in BG2 on every map, at the cost of
   what else the maps carry.

**What has been done before**: the same pattern is Desert Nightmare's
(`TextboxInnen`, `TextboxRahmen`), where taro chose on 2026-10-20 the
second way —the frame made the game's System, in the port's data—
([`desert-nightmare-own-message-frame`](desert-nightmare-own-message-frame.md)),
and Alter Aila's, measured the same day as this
([`alter-aila-the-message-frame-is-missing-on-97-maps`](alter-aila-the-message-frame-is-missing-on-97-maps.md));
Ib's dialogue frame is the same again
([`ib-the-dialogue-box-and-its-portraits-are-not-drawn`](ib-the-dialogue-box-and-its-portraits-are-not-drawn.md)). Four games
draw their box this way, which is a reason to look at the first way, in
the engine, once.

Not looked at further during the survey.

## Log

### 2026-12-19, Calandria: The converter finds it now

Its frame and its fill are the message window since
[`a-message-s-pictures-drawn-over-the-map`](a-message-s-pictures-drawn-over-the-map.md)
(the-advocate, branch `calandria-frame`), found by the converter in every
game. Run on this game's dump, the rule takes `xrahmen` over `xfarbe` on
281 maps at the bottom and 182 at the top, the `-klein` and `-schmal` pairs,
and `xgrau` under `xparadox`. Only the rule was run: the cartridge was not
built, so what its 93 colours look like in the window's palette is not seen.

### 2026-12-19, Chajá: Seen: it is the message window

Seen in the cartridge, on the-advocate `chaja-uid-stops`: the frame, its green and its gold are the window's on maps 41, 6 and 1, at the top and at the bottom, with the face, and beside the original under Wine it is the same look. Every one of the 3,909 calls is the window now; closed by `9a78ac18`. Captures in [`unterwegs-in-dusterburg-the-game-does-not-fit-the-cartridge`](unterwegs-in-dusterburg-the-game-does-not-fit-the-cartridge.md).
