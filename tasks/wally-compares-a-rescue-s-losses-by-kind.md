---
name: "Wally compares a rescue's losses by kind, not by what is lost"
description: "When Wally tries a map again to fit its pictures, it takes the try if it loses nothing the map did not, and tells by the notes' kind alone: a palette lent for one event and then for another read as the same loss"
type: research
game: advocate
status: doing
author: hornero
agents: [Hornero, Carpintero]
assignee: carpintero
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

### 2026-12-18, Hornero: Queued by taro: measured first, the three together

> Los juegos se ven bien en general, pero si se pueden ver un poquito mejor sin perder nada, mejor aún. Vale la pena medirlo.

taro, 2026-12-18, the order left to Hornero. One agent takes the three,
`a-colour-s-pixels-are-shared-evenly-among-its-tiles-when-adeleine-reduces`,
`overload-and-remove-for-try-pack` and
`wally-compares-a-rescue-s-losses-by-kind`, because they need the same
thing: every call to Adeleine and every try of Wally's in a whole cold
conversion of the twelve games, written down once and replayed. **This
round changes no ROM**: it ends in numbers and, for what is worth it, in
captures before and after for taro. The two of Adeleine are measured alone
and together, since a better packing leaves fewer calls to reduce. They go
after `desert-nightmare-the-dream-keeps-its-first-light`, which is small, and
before the rest of the queue.

### 2026-12-18, Carpintero: the instruments, before the dump

Two instruments on branch `carpintero-colours` of the-advocate, from `d7fe4e21` and off unless their variables are set: `ADELEINE_TRACE` writes down every request of `reduce_colors` with the real pixels of each tile and every comparison of two tries of Wally's with both sides' losses, and `ADELEINE_VARIANT` answers with the real counts, with overload-and-remove where best-fit says `None`, or with both. `snes/adeleine/examples/replay.rs` replays what was written. The old harness of 2026-11-16 was no longer in my scratch. The three tasks go to one research of the book, `src/research/2026-12-18-….md`.
