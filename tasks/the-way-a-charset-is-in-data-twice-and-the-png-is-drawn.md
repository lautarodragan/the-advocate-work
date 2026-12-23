---
name: "The Way: a CharSet is in data/ twice, and the port draws the one RM2k does not"
description: "CharSet/WayAuraIcons2 is in the game as .bmp and .png, which differ in one sword and a few pixels; RM2k looks for the .bmp first, and the port draws the .png, because a lookup takes whichever the directory lists first. LISA's CharSet/Diary is twice too, and nothing names it"
type: bug
status: testing
status-changed: 2026-12-21T22:54:35-03:00
created: 2026-12-21T21:15:42-03:00
author: chaja
agents: [Chajá]
game: [the-way]
assignee: taro
links:
  found-in: [advocate-import-reads-xyz-images]
---

Found by Chajá on 2026-12-21, with the-advocate `9c556f25` and the ports `34c612ca`.

The Way ships `CharSet/WayAuraIcons2.bmp` and `CharSet/WayAuraIcons2.png`, and
`the-way/data/CharSet/` has both. They are not the same picture: the sword of character 3 facing
left, 87 pixels, and 11 pixels of character 6 facing right. The `.bmp` on the left, the `.png`
on the right:

![The two sheets, the .bmp and the .png](images/the-way-a-charset-is-in-data-twice-and-the-png-is-drawn/bmp-and-png.png)

easyrpg-player looks for `.bmp`, then `.png`, then `.xyz` (`IMG_TYPES` in `filefinder.h`), so
the game shows the `.bmp`. The tools' lookups, `find` in `rm2k-snes/convert/src/resources.rs`
and `find_resource` in `rm2k/rm2k-render/src/source.rs`, take the first file `read_dir` gives,
with any of the extensions: on this disk, the `.png`, and on another it could be the other one.

**Measured** by building The Way three times: with both files and with the `.png` alone, the ROM
is the same byte for byte but for its id; with the `.bmp` alone, it differs.

**Where it shows**: map 51, event 23, pages 7 and 13, the only ones with those two drawings. Not
looked at in an emulator.

`advocate import` brings only the `.bmp` since the task this was found in, so a fresh import of
The Way shows the `.png` as deleted. The committed `data/` was left as it was because taking it
out changes the ROM.

`lisa-the-first/data/CharSet/Diary` is there as `.bmp` and `.png` too, also different; no map
nor database record names it. No other port has an image twice.

## Log

### 2026-12-21, hornero: Promoted

Promoted by Hornero: verified (map 51, event 23, and the ROM changes without the PNG), and it is
what RPG_RT reads: BMP before PNG. It moves the picture towards RM2k with nothing to choose.

### 2026-12-21, hornero: In main

Merged and pushed: the ports `771273e9` with the tools of the-advocate `33532998`. `just boot` 326
passed; `advocate compare` against the builds of `9c556f25`: only El Dorado, Frozen World and The
Way differ, and Ib for the common events' copies. Not delivered yet.
