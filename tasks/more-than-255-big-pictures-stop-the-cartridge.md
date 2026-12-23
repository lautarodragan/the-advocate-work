---
name: "More than 255 big pictures stop the cartridge"
description: "Seraphic Blue's maps show 492 distinct pictures past the plane of objects, and a byte names the cartridge's big pictures: the build stops"
type: bug
game: seraphic-blue
status: testing
status-changed: 2026-12-19T09:57:02-03:00
created: 2026-12-15T15:22:26-03:00
author: aguara
assignee: taro
links:
  found-in: [seraphic-blue-what-it-takes-to-port]
---

Seen by Aguará on 2026-12-15, measuring Seraphic Blue
([`seraphic-blue-what-it-takes-to-port`](seraphic-blue-what-it-takes-to-port.md))
with the-advocate `aguara-seraphic-blue` (`dc2d6352` plus the walk and
plain-picture fixes the survey made to get this far), every map but 710:

    the maps show more big pictures than the 255 the cartridge's table names

and the cartridge is not built.

**What the game does**: its cutscenes are drawn as pictures —320x180
"Vis" scenes framed by black bars, 320x160 battle backdrops and ability
animations, 320x240 screens—. Counted from the maps' own pages
(`ShowPicture` whose file is past 256x128 on the console), **492 distinct
big files on 212 maps**; but the cartridge's layer is a file *where it
is drawn* —its centre, its zoom, the panorama under it—, and counted as
`pictures::number_big` counts them **they are 1,047**, four times the
byte (a build with that stop turned into a count). Leaving out the 26
maps that bring the files to 217 is not enough: the build stops the same.

**Where it stops**: `convert.rs` in rm2k-snes-convert, after
`pictures::number_big`: `BIG_IMAGES`, a byte, names the cartridge's big
pictures. The common events' already give way to the maps' with a
warning; the maps' own stop the build.

**Reproduce**: the project on the ports' branch `aguara-seraphic-blue`,
with the switches past 2047 renumbered in `data/` as the survey's task
says and `[maps] excluded = [710]`.

## Log

### 2026-12-15, hornero: Left as a draft

Left as a draft by Hornero: a limit of the cartridge's tables (WRAM, a byte's reach), which taro asked to leave aside for now (2026-12-15); only Seraphic Blue needs it so far.

### 2026-12-19, Chajá: The table holds 2,048 now

Fixed by [`unterwegs-in-dusterburg-more-than-255-big-pictures`](unterwegs-in-dusterburg-more-than-255-big-pictures.md): the table holds 2,048, and this game's count was 1,047. Not built here.
