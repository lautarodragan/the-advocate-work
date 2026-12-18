---
name: "Wally compares a rescue's losses by kind, not by what is lost"
description: "When Wally tries a map again to fit its pictures, it takes the try if it loses nothing the map did not, and tells by the notes' kind alone: a palette lent for one event and then for another read as the same loss"
type: research
game: advocate
status: todo
author: hornero
agents: [Hornero]
links:
  relates: [posed-event-takes-a-merge-the-map-already-made, the-cases-an-outside-audit-found-in-the-converter]
---

Pointed out by an analysis of the code taro asked of ChatGPT on 2026-12-18,
and checked by Hornero at the-advocate `79600fe2`, by reading
`rm2k-snes/wally/src/map.rs`. **Whether it happens on any map was not
looked at.**

| the try | how it compares |
|---|---|
| the common events' pictures too (`convert_fitting_as_asked`) | the list of kinds, sorted, with repeats |
| the ground fused with the pictures in | the set of kinds, and no more cells fused |
| the pictures first in the bank (`first_if_unreached`) | the set of kinds: a second loss of a kind already there passes |
| the pictures' join | the set of kinds, and a size |

The comments say the rule is to lose nothing the map had before: the notes
carry what is lost, and the comparison leaves it out.

**First step**: count it. A conversion of the twelve games that says each
time a try is taken with the same kinds and other notes, with the map and
both notes. If it is none, this closes with the number and a comment in the
code; if some, comparing what is lost where the rule promises it.

## Log

### 2026-12-18, Hornero: written, and to todo

With the count of `overload-and-remove-for-try-pack`, which needs the same
whole cold conversion: one run serves both.
