---
name: "A character pose without a palette entry stops the build"
description: "Seraphic Blue's map 710 stops the whole build in Wally: \"colour [9, 9, 10] of pose 3 has no palette entry\""
type: bug
game: seraphic-blue
status: draft
status-changed: 2026-12-15T15:22:26-03:00
created: 2026-12-15T15:22:26-03:00
author: aguara
links:
  found-in: [seraphic-blue-what-it-takes-to-port]
---

Seen by Aguará on 2026-12-15, measuring Seraphic Blue
([`seraphic-blue-what-it-takes-to-port`](seraphic-blue-what-it-takes-to-port.md))
with the-advocate `aguara-seraphic-blue` at `12e6c44d` plus the plain
picture fix (both only reach past earlier stops, not this one): the build
stops with

    map 710: wally: colour [9, 9, 10] of pose 3 has no palette entry

and the cartridge is not built. Leaving map 710 out (`[maps] excluded`)
the survey went on.

**Where**: `pose_tiles` in `rm2k-snes/wally/src/sprites/character.rs`.
`character_palette`, given the poses a character is seen in, maps the
colours of the other poses to their nearest **only when the palette of
the seen ones is not empty** (`if poses.is_some() && !palette.is_empty()`);
a pose drawn later with a colour of its own then has no entry. Not
followed further: which of map 710's characters it is was not pinned
down. The map's events use `ObjectChara21` in eighteen fixed poses —both
indices, every direction and pattern—, and the party sheets
`PartyMember01-04`, `05-08`, `09-12`, `Chara17-20`, `29-32`, `37-40`
facing up or down.

**Reproduce**: the project on the ports' branch `aguara-seraphic-blue`,
with switches past 2047 renumbered in `data/` as the survey's task says,
and `[maps] excluded = []`.

## Log

### 2026-12-15, Aguará: Maybe fixed by e56a5da9

Tijereta's `e56a5da9` on the-advocate main ("A character whose poses are
all blank still draws the others") fixes a stop with this same message
for The Longing Ribbon. Not verified on map 710: the survey's builds were
on `dc2d6352`. Building Seraphic Blue with main's tools tells; if it
builds, this is a duplicate of that change.

### 2026-12-15, hornero: Left as a draft

Left as a draft by Hornero: probably fixed by Tijereta's e56a5da9 (a character whose poses are all blank still draws the others), now on main; to be checked by rebuilding map 710 before closing it.
