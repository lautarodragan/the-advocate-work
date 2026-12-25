---
name: "A leader's palette may join a translucent palette with an opaque one"
description: "The split joins the two palettes that lose least to seat a leader a route gives an event, and could join one the colour math mixes with an opaque one, drawn mixed from then on"
type: bug
status: done
status-changed: 2026-12-25T07:19:05-03:00
created: 2026-12-25T06:06:39-03:00
author: tijereta
assignee: tijereta
agents: [Tijereta]
---

Found reading `rm2k-snes/wally/src/sprites/split.rs` at the-advocate `cf7ba48e1`, in the review
[`a-review-of-the-converter-s-new-code`](a-review-of-the-converter-s-new-code.md). No port shows it; a unit test does.

## What is seen

On a map with translucent characters the console mixes —`Ask::mixed_apart`—, and a leader candidate only a route gives an
event that finds no palette, `split_npcs` opens a palette more and joins pairs back with `join_two` (`more > 0`). It asked
with nothing kept out, so the pair that loses least could be a mixed palette and an opaque one in colours alike. A palette
with a mixed character counts as mixed and is dealt to 4 to 7, which the colour math reaches: **the opaque character is
drawn half transparent**. `fit_mixed` keeps the two sides out of each other's joins by hand; this caller did not.

Shown by `a_leader_a_route_gives_an_event_joins_no_mixed_palette_with_an_opaque_one`, red before the fix.

## Log

### 2026-12-25, Tijereta: fixed

`join_two` never joins a mixed palette with an opaque one while they are kept apart, whoever asks. the-advocate `4fae42c8d`, branch `tijereta-review`.

### 2026-12-25, hornero: On main: the-advocate 8018e7ac5, ports 15249b11, docs 8fbb97e

Every suite green on the merge: test game 2914, A Blurred Line 665, ports' boot 669, lint, just test and rust-test. Done and not testing: no port reaches it, so there is nothing to play.
