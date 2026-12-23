---
name: "Unterwegs in Düsterburg: a map that substitutes more than 16 blocks stops the build"
description: "Maps 36 (Gespensterhöhle unten, off the forest beside the start), 157 and 35 substitute 20 to 22 distinct blocks with TileSubstitution, and the ROM's table holds 16 pairs: the whole build stops"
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

**What is seen**: with the maps that stop earlier excluded, the build stops
with

    map 36 substitutes 22 distinct blocks and the RAM table carries 16: see SUB_MAX

Map 36, Gespensterhöhle unten, is the ghost cave reached from the forest,
map 2, which is beside where the player first walks. Only the first map
over the cap is said: the check is in a loop that stops there
(`convert.rs`, "The ROM's substitution table has a fixed cap"). Excluded,
map 157 stops the same way with 21; by a count of the distinct
`TileSubstitution` parameters in `data/`, map 35 (Kanalisation, 20) is
the third, and no other map passes 9.

**Why**: `SUB_MAX`, 16 block pairs, is written in the converter and in the
runtime's `low_ram.s`; the table lives in bank 0's low RAM, two words a
pair (`sub_key`, `sub_value`). Raising it to 32 costs 64 bytes there,
which is the tightest RAM the console has —"How much room is left" in
AGENTS.md—; moving the table to far RAM would cost the reads.

**How to reproduce**: the-advocate `0bf2118c` on `chaja-uid`, the ports'
`chaja-uid`; take 36 out of `excluded` in
`unterwegs-in-dusterburg/advocate.toml` and `just build`.

## Log

### 2026-12-19, Chajá: Fixed: 32, in far RAM

Fixed on the-advocate `chaja-uid-stops`, "A map can change 32 tiles at once": the table is in far RAM and holds 32, which gives the BSS back 64 bytes; a lookup with nothing substituted costs what it did. 36, 157 and 35 are in. A map past 32 goes in too, with a `tiles-not-changed` in the degradations: the pairs past the table are not set. The test game's mosaic, map 560, changes 24 and then 25; seen red, the converter stopped at it. No test runs the warning past 32.

To install when merging: `just install advocate`.
