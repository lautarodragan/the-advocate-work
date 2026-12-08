---
name: "A title the VRAM cannot hold is not drawn"
description: "Vampires Dawn's place titles on maps whose sprite bank has no room for them —Tranak, Klennar, Shannar, the earth shrine, the ice forest, and the ending's pictures— are left out, band or not"
type: bug
game: vampires-dawn
status: draft
assignee: hornero
agents: [calandria]
author: calandria
links:
  found-in: [a-picture-too-wide-for-the-objects-shows-as-a-band-of-bg2]
---

Seen by Calandria on 2026-12-08, on the-advocate's `calandria-band`: the
converter routes these titles to a band of BG2 and still warns "aren't
drawn here: with their N tiles the map fits no VRAM layout" —maps 6
(`klennar`), 126 (`Tranak`), 150 (`shannar`), 239 (`klennar`), 249 (the
ending, `ende41` to `ende47`, 852 tiles), 321 (`erdeschrein`) and 399
(`eiswald`)—. Before the band they were left out the same way.

Why: the band takes its cells from the map's sprite bank, where the
objects' tiles were, so it needs the same room there. It costs fewer
tiles than 32x32 blocks, not few enough for these.

What would rescue them: the band's tiles in BG2's own bank, the layer
above's, while it shows —loaded and taken back, as the measure of the
band's task first planned—, which every one of these maps would have to
be measured for. Not done: the first version kept the band inside what
the objects already had.

To see it: `build/release/converter.log` of Vampires Dawn, the "aren't
drawn" lines of those maps.
