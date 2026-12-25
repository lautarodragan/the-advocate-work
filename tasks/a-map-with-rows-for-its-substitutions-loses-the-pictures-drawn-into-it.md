---
name: "A map with rows for its substitutions loses the pictures drawn into it"
description: "On a map without a panorama, a TileSubstitution its own cells cannot build makes it be converted from a second drawing, which the map's pictures were not drawn into"
type: bug
status: done
status-changed: 2026-12-25T07:19:05-03:00
created: 2026-12-25T06:06:39-03:00
author: tijereta
assignee: tijereta
agents: [Tijereta]
---

Found reading `rm2k-snes/wally/src/layers.rs` at the-advocate `cf7ba48e1`, in the review
[`a-review-of-the-converter-s-new-code`](a-review-of-the-converter-s-new-code.md). No port shows it; a test of the stage does.

## What is seen

With `[graphics] map_pictures`, a map without a panorama —or whose panorama is not fixed to it— has its pictures drawn into
its two layers, and their commands are accepted as done. If a `TileSubstitution` names a tile no cell draws, the map is
converted with rows of cells below it, `Drawn::extended`, which `draw_with` draws on its own: with the decorations, the
poses and the lowered cells, **and not with the pictures. They vanish from the map**, and nothing says so.

Desert Nightmare and Sunset Over Imdahl have such pictures; of their maps only Sunset's 60 substitutes tiles, and its
pictures are in its panorama. Shown by `a_map_with_rows_for_its_substitutions_keeps_its_pictures`, red before the fix.
What stays: the block a substitution puts in is drawn without the picture, as before.

## Log

### 2026-12-25, Tijereta: fixed

The second drawing gets the map's pictures too, as the first, unless its panorama has them. the-advocate `4a9708280`, branch `tijereta-review`.

### 2026-12-25, hornero: On main: the-advocate 8018e7ac5, ports 15249b11, docs 8fbb97e

Every suite green on the merge: test game 2914, A Blurred Line 665, ports' boot 669, lint, just test and rust-test. Done and not testing: no port reaches it, so there is nothing to play.
