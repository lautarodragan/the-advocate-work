---
name: "The characters show in front of a band"
description: "A picture drawn as a band of BG2 —Vampires Dawn's place titles— shows the hero and the events in front of it, where RM2k draws every picture over the characters"
type: bug
game: vampires-dawn
status: draft
status-changed: 2026-12-08T18:24:45-03:00
created: 2026-12-08T18:24:45-03:00
assignee: hornero
agents: [calandria]
author: calandria
links:
  found-in: [a-picture-too-wide-for-the-objects-shows-as-a-band-of-bg2]
  relates: [a-band-s-inked-cell-hides-the-layer-above-under-it]
---

Seen by Calandria on 2026-12-08, on the-advocate's `calandria-band`, on
Vampires Dawn's Eingang Schloss (map 56) arriving with switch 42: the
"Asgar's Castle" title, a band of BG2 since that branch, has the hero and
the castle's two doors drawn over its letters, in snes9x and in bsnes
alike. In RM2k a picture goes over every character.

Why: in mode 3 the objects at priority 2 —the characters— go in front of
BG2 at its high priority, which is where the band is, the layer above's
place. Only objects at priority 0 or 1 go behind it, and the characters
cannot drop to those on the band's lines without going behind the map's
own layer above there too.

To see it: `/shared/captures/2026-12-08-the-band-of-bg2/`, or the
probe of the band's task (`go_to_map(56, 8, 8)` with switch 42, about
tick 90).

What there is to choose, and it changes what is seen: leave it —the title
whole, the characters over it— or look for a way to put the characters
under it on its lines (an HDMA on OBSEL or on the objects' priority is not
there: priority lives in each object's OAM entry, which the band's lines
would have to rewrite mid-frame). Before the band the title was drawn as
objects and cut.
