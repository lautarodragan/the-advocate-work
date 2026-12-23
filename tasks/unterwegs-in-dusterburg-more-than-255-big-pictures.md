---
name: "Unterwegs in Düsterburg: more than 255 big pictures stop the build"
description: "The game shows some 440 full-screen pictures across 141 maps, and the cartridge's table of big pictures is named with a byte: the whole build stops with \"the maps show more big pictures than the 255 the cartridge's table names\""
type: feature
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-19T09:57:02-03:00
created: 2026-12-15T16:50:38-03:00
author: chaja
agents: [Chajá]
assignee: taro
links:
  found-in: [unterwegs-in-dusterburg-what-it-takes-to-port]
---

Found by Chajá on 2026-12-15 measuring what porting Unterwegs in Düsterburg
1.3 (English) would take.

**What is seen**: once every map that stops on its own is excluded, the
build stops with

    the maps show more big pictures than the 255 the cartridge's table names

**Why**: a big picture —too big for the objects, drawn in the background
layer— is named by `OP_BIG_SHOW` with a byte, and $FF is the runtime's
`PIC_NONE` (`BIG_IMAGES` in `rm2k-snes/convert/src/pictures.rs`,
`big_picture.s` in the runtime). The common events' big pictures already
give way with a warning when the maps' pass it; the maps' own stop the
conversion (`convert.rs`, after "the maps' pictures and battles").

**How many**: a throwaway count of the pictures wider than 256 or taller
than 128 on the console, by name, zoom and place, gives some 440 over 141
maps; the converter's own count —it also tells apart the panorama under
them and the zoomed ones— was not printed. The cutscenes carry most: map
353 (reiter) about 80, 289 (Labor-Verfolgung) 34, 351 (abspann) 24, 208,
325, 202, 350 near 20 each. To build the rest the survey excluded nine of
them —353, 351, 350, 255, 325, 354, 202, 289, 208, the ending's maps
first—.

**How to reproduce**: the-advocate `0bf2118c` on `chaja-uid`, the ports'
`chaja-uid`; take those nine out of `excluded` in
`unterwegs-in-dusterburg/advocate.toml` and `just build`.

**What there is to choose**: a word for the number —the opcode, the
picture state, the save—, or the maps' big pictures past the byte left out
with a warning as the common events' are. The second loses what is seen.

## Log

### 2026-12-19, Chajá: Fixed: a word

Fixed on the-advocate `chaja-uid-stops`, "More than 255 big pictures in a cartridge": the number is a word in `OP_BIG_SHOW`, in the RAM and in a piece's entry, and the table holds 2,048. It costs a byte per `ShowPicture` of one. Every map of the cutscenes is in. The test game's album, map 562, shows one numbered past 255, under another and back, on both cores.
