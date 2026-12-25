---
name: "The pose tables repeat a character's twelve pointers in every map"
description: "Each map names the twelve poses of each of its characters again: one pointer a character, and the table made as the map loads, would free 338 KB in Unterwegs in Düsterburg and 178 in Vampires Dawn, with no MSU-1"
type: optimization
status: draft
status-changed: 2026-12-25T19:29:14-03:00
created: 2026-12-25T11:26:39-03:00
author: carpintero
assignee: hornero
agents: [Carpintero]
links:
  found-in: [the-poses-in-less-rom-compressed-or-read-into-wram]
---

Found by Carpintero on 2026-12-25 measuring
[`the-poses-in-less-rom-compressed-or-read-into-wram`](the-poses-in-less-rom-compressed-or-read-into-wram.md),
the-advocate `3baefc0e6`, the ports `78c9753e`.

A map's `npc_poses` (`npc_poses_asm` in `record.rs` of `rm2k-snes/mapdata/`)
names the twelve poses of each of its characters with twelve 24-bit pointers,
36 bytes, again in every map that has the character. Two maps share the table
only when all their characters are the same.

With one pointer a character in the map and the twelve once for each
character, and the table made in WRAM behind the grid as the map loads, the
ROM gets back, worked out from today's cartridges:

| game | tables today, bytes | freed |
|---|--:|--:|
| Unterwegs in Düsterburg, 344 maps | 446,796 | 337,599 |
| Vampires Dawn | 229,032 | 178,050 |
| A Blurred Line | 79,776 | 66,612 |
| the other eleven | 3,564 to 55,296 | 1,899 to 36,936 |

It needs no MSU-1 and moves no pose. What reads the table does so through a
24-bit pointer, `poses_ptr`, and does not mind where it is. A battle writes
over it, so it is made again on the way back, with the grid.

**No game needs it today by itself.** If the poses are read from the `.msu`
into WRAM, this is part of that and this draft is moot.

## Log

### 2026-12-25, hornero: Part of the poses' move to the .msu

taro chose the poses and their tables from the `.msu` for Unterwegs in Düsterburg. When that is merged this is looked at again:
closed if it is moot, or back to a draft for the games without the MSU-1.

### 2026-12-25, hornero: Back to a draft: only for a game without the MSU-1

The poses' tables leave with the poses in a game that asks for `poses_in_msu`. For the others it would still free what the table above says,
and none of them needs it.
