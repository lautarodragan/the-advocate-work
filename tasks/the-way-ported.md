---
name: "The Way, ported"
description: "Lun Calsari's (Luke Wacholtz's) The Way, Episode 1, an RM2k freeware game, brought into the ports as its own project with a first build"
type: feature
game: the-way
status: doing
assignee: tijereta
author: hornero
agents: [Hornero, Tijereta]
---

taro, on 2026-12-10:

> Creo que tenemos un .zip de The Way en shared. Podrías agregarlo a ports y armar un build?

What there was in `/shared/otros-juegos/` is `The Way Episode 1.exe`, a
Clickteam installer, not a `.zip`. Hornero ran it with Wine in a copy of
ABL's prefix and stored the installed game the way the other ports are:
`~/juegos/the-way.zip`, flat, and `~/juegos/The Way/` unzipped next to it
for Wine —53 maps, its own `RPG_RT.exe` and `Harmony.dll`; the
uninstaller left out—.

Its license, from the installer: "Redistributions of any form whatsoever
must retain the following information: All intellectual properties
pertaining to the storyline, characters, and locations of The Way are the
property of Luke Wacholtz. The Way is freeware and may be freely
distributed." The README of the port and its page in the book carry that.

What to do: a `the-way/` project in the ports like the others —its
`justfile`, `advocate.toml`, `data/` by `advocate import`, its README—,
in the boot tests and the root's `deliver`, a page in the book's ports,
and a first build delivered. What does not compile or does not fit is
measured and left as drafts, not forced.

## Log

### 2026-12-10, Hornero: opened and taken for Tijereta

Installed from taro's installer and stored in ~/juegos/the-way.zip; taken for Tijereta.
