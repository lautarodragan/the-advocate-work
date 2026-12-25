---
name: "Pictures of the two sides of a branch could take turns"
description: "The walk that says which pictures are ever up together lets one side of a branch run on into the next, so Ib keeps more portraits together than it has to"
type: performance
game: ib
status: draft
status-changed: 2026-12-25T07:43:34-03:00
created: 2026-12-25T07:43:34-03:00
author: mulita
---

Found on 2026-12-25, at the-advocate `mulita-branches`, making the walk of the messages' frames follow
each side of a branch apart.

`next_of` in `rm2k-snes/convert/src/together.rs` adds to every command the one after it, so the end of a
branch's first side goes on into the second, and a loop falls out at its end. It is safe: it only keeps
more pictures together. Without it —`paths::next_of` as it is— twelve ports come out byte for byte the
same and Ib does not:

* map 71 has room for its portraits as pictures, and they are no longer the message's face: 42 maps with
  pictures and 44 with faces, where it was 41 and 45;
* maps 55, 64 and 122 take some 80 tiles less of the sprite bank, and `degradations.json` has 859 entries
  where it had 868;
* but maps 64 and 122 then share **one** sprite palette among all their portraits, where they had two and three.

**What is missing**: whether those portraits look worse with one palette, side by side with the original's;
and if they do, why the converter takes one when two fit before.

**How to reproduce**: make `next_of` in `together.rs` return `paths::next_of(commands)`, and `just build` in the
ports' `ib/`; the lines "share N sprite palette(s)" and "message portraits" of its `converter.log`.

## Log
