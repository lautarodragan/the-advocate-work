---
name: "A picture beside a shadow is drawn black"
description: "A shadow says sprite palette 0 and has no colours, and the picture after it in that palette pointed at the shadow's sixteen blacks"
type: bug
status: done
status-changed: 2026-12-25T07:19:05-03:00
created: 2026-12-25T06:06:39-03:00
author: tijereta
assignee: tijereta
agents: [Tijereta]
---

Found following `rm2k-snes/convert/src/pictures.rs` into `rm2k-snes/mapdata/src/emit.rs` at the-advocate `cf7ba48e1`, in the
review [`a-review-of-the-converter-s-new-code`](a-review-of-the-converter-s-new-code.md). No port shows it; a unit test does.

## What is seen

In `picture_tables` the pictures of a map that share a palette point at its colours once, by the palette's number. A shadow
—`[graphics]`'s, a window the console darkens— has no colours and its number is 0, so where it comes before a picture in the
first palette, **that picture's entry points at the shadow's colours: sixteen blacks**. A band is kept apart for the same
reason, two lines below. The one shadow of the ports, A Blurred Line's on map 311, is its map's only picture.

Shown by `a_picture_beside_a_shadow_has_its_colours`, red before the fix.

## Log

### 2026-12-25, Tijereta: fixed

A shadow's entry is kept apart from the palettes, as a band's. the-advocate `d8e6d60fb`, branch `tijereta-review`.

### 2026-12-25, hornero: On main: the-advocate 8018e7ac5, ports 15249b11, docs 8fbb97e

Every suite green on the merge: test game 2914, A Blurred Line 665, ports' boot 669, lint, just test and rust-test. Done and not testing: no port reaches it, so there is nothing to play.
