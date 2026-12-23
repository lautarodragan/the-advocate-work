---
name: "Wally compares a rescue's losses by kind, not by what is lost"
description: "When Wally tries a map again to fit its pictures, it takes the try if it loses nothing the map did not, and tells by the notes' kind alone: a palette lent for one event and then for another read as the same loss"
type: research
game: advocate
status: done
status-changed: 2026-12-18T06:06:35-03:00
created: 2026-12-18T01:01:32-03:00
author: hornero
agents: [Hornero, Carpintero]
assignee: taro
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

### 2026-12-18, Carpintero: counted: none in the four, one in a fifth

One cold conversion of the thirteen ports and the test game, each comparison of two tries written down with both sides' notes (`tries.py` in my scratch reads it).

| comparison | compared | taken | same notes | same kinds, other notes |
|---|---|---|---|---|
| the common events' pictures too | 456 | 165 | 165 | 0 |
| the ground fused with the pictures in | 38 | 13 | 12 | 0 |
| the pictures first in the bank | 3 | 3 | 3 | 0 |
| the pictures' join | 314 | 1 | 0 | 0 |

The two taken with different notes lose what the rule says they may: Vampires Dawn's 321 fuses the same 17 cells and gets its battle animations back, and Desert Nightmare's 28 is the pair joined on purpose (0.83 % of its pixels).

There is a fifth comparison the task did not list, `loses_more`, whether the rows a route dresses cost the map something. It goes by kind and event, so two notes about no event are the same loss to it. 126 tries, 123 taken, 22 with other notes: 21 are the costs its comment already accepts —a palette lent to the dressed one or to a tile, one to five more events waiting for a slot, raindrops— or the same loss with another reason in the text. **One is the hole**: Ib's map 104, where drawing Mary (events 16 and 17) adds a `palette-shared` note —`garry_02:2` with `mary:0`, 26.7 % of their shown pixels in another colour— and takes the last shared palette from 18.3 % to 29.7 %, of five characters' pixels. It passes because the map already had a `palette-shared`.

### 2026-12-18, Carpintero: closed: none in the four, and the fifth is right as it is

The comment in the code the first step asked for is the commit `f9f0bfe7` of `carpintero-colours` in the-advocate, comments only, apart from the instruments so that it can be taken alone. Comparing what is lost and not its kind would change one map of the thirteen ports, Ib's 104, and for the worse: Mary would not be drawn. The table, in the book's research "Real pixels per tile, and a packer that does not give up" (2026-12-18).
