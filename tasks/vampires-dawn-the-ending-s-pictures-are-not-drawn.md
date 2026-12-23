---
name: "Vampires Dawn: the ending's pictures are not drawn"
description: "Map 249's seven ending pictures, ende41 to ende47, take 852 tiles and fit no VRAM layout as small pictures; they are left out"
type: bug
game: vampires-dawn
status: draft
status-changed: 2026-12-08T22:24:23-03:00
created: 2026-12-08T22:24:23-03:00
assignee: hornero
author: hornero
links:
  found-in: [a-title-the-vram-cannot-hold-is-not-drawn]
---

Split on 2026-12-08 from
[`a-title-the-vram-cannot-hold-is-not-drawn`](a-title-the-vram-cannot-hold-is-not-drawn.md),
its option (f): the converter warns on map 249 that "the pictures
"ende41, ende42, ende43, ende44, ende45, ende46, ende47" aren't drawn here:
with their 852 tiles the map fits no VRAM layout". They are not a
place's title: they look more like the big pictures, drawn in BG1 in
mode 1 with the map hidden (`runtime/big_picture.s` in the-advocate).

Not looked at yet: what the ending shows over, how long each picture
stays, and whether the big pictures' route takes them.

## Log
