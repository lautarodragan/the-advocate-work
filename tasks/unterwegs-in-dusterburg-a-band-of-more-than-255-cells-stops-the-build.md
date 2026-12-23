---
name: "Unterwegs in Düsterburg: a picture band of more than 255 cells stops the build"
description: "The game's window pictures (xrahmen, xfarbe) go as a band of BG2 of 392 to 430 cells on sixteen maps, the shop beside the inn among them, and the pictures' table counts a picture's objects in a byte: \"map 22: too many objects\" stops the whole build"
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

**What is seen**: the build stops with

    rm2k-snes-mapdata: map 14: too many objects

and, with 14 excluded, the same on map 22 (Shop Zwergenrüstung). Map 14 is
the shop beside the inn, map 4. The converter's log for 22 says what it is:

    map 22: the picture "xrahmen-schmal" takes 32 of a line's 34 slivers at its widest: a band of BG2, rows 9 to 18
    map 22: the pictures "xrahmen-schmal, xfarbe-schmal", 392 objects in 183 tiles from 192, 0 palette(s) from the top

The game draws its shop and status windows as pictures —`xrahmen`, the
frame, and `xfarbe`, its colour, in three sizes—, wide enough to go as a
band of BG2 rather than objects. By the converter's log, thirteen more maps
carry the large pair as a band of 430 cells: 50, 52, 59, 67, 82, 96, 100,
104, 172, 258, 291, 296 and 299; and map 190, where the pair goes as
"titles" over a cache of slots and the log gives no count. Sixteen maps in
all.

**Where**: `rm2k-snes/mapdata/src/emit.rs`, the picture entry's byte 4,
`u8::try_from(image.objects.len())`. A band keeps its cells as the
picture's `objects` (see `band_words` in the converter's `pictures.rs`),
and a band 32 cells wide and ten rows high passes 255 where 128 objects
never could. Only the first map is said: the emission stops there.

**How to reproduce**: the-advocate `0bf2118c` on `chaja-uid`, the ports'
`chaja-uid`; take 14 and 22 out of `excluded` in
`unterwegs-in-dusterburg/advocate.toml` and `just build`.

**What is right**: a band's cell count in a word, or the band split; what
RM2k shows is the window whole, so nothing to choose about the looks.

## Log

### 2026-12-19, Chajá: Its pictures are the message window now

Moot: the-advocate `chaja-uid-stops`, the ports' `chaja-uid` with today's main, every map back in. The pictures that went as bands of 392 to 430 cells were the game's message frame, which is the message window since `9a78ac18`; no map stops the emission, and 14 and 22 and the other fourteen are in. The byte is still there for a band that would pass it: none does, in this game or in the thirteen ports.
