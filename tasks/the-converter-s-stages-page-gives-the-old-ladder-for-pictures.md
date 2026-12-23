---
name: "The converter's stages page gives the old ladder for a map's pictures"
description: "The book's `internals/the-converters-stages.md` says a map with pictures drops its still animations and then its pictures before trying turns or a slot cache; since the-advocate `7441553b` Wally tries the slots that lose nothing, and then the masks, first"
type: docs
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-06T00:17:52-03:00
author: huron
assignee: taro
agents: [Tijereta]
links:
  found-in: [the-converter-s-stages-and-what-each-spends]
---

Found by Hurón on 2026-12-05, reviewing
[`the-converter-s-stages-and-what-each-spends`](the-converter-s-stages-and-what-each-spends.md),
at the-advocate `206750ce` and the book's `133a5ea`.

**What is seen**: the ladder of `convert_fitting` in the book's
`src/internals/the-converters-stages.md` (its section 5, after "That is
one conversion") lists, for a map that shows pictures, step 2 "fewer
still events animating, and if that is not enough, without the
pictures", before step 3 (the still events taking turns) and step 4 (a
slot cache).

The code at `206750ce` (`convert_fitting_as_asked`,
`rm2k-snes/wally/src/map.rs` around line 1858) does, for a map with
pictures: the plain conversion; then `slots_with_pictures` (`:1693`)
—turns, or a cache where nobody waits, kept if the sprite bank is no
bigger than without the pictures (`no_bigger`)—; then without the
masks (`masks-for-pictures`); then `fewer_still_animations`; and only
then without the pictures. That order came with
`7441553b` ("Wally: a map's pictures go before its slots are given up",
2026-12-04, Desert Nightmare's warehouse, map 28) and `c4fde28e` (masks
yield to pictures). The page's section 5.5 already names
`masks-for-pictures`; the ladder below it was not updated.

The page is in `internals/`, which has to be current.

## Log

### 2026-12-06, Hornero: promoted to todo

An internals page out of date with the code since 7441553b; it holds back closing the-converter-s-stages-and-what-each-spends.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Tijereta

The documentation batch, with Tijereta.

### 2026-12-15, Tijereta: Step 2 of the ladder, as convert_fitting_as_asked does it

The book's `2c2aaf7`, read against `convert_fitting_as_asked` and `convert_fitting` in `rm2k-snes/wally/src/map.rs` at the-advocate `a0e4df2f`. With pictures, in order: `slots_with_pictures` (turns, or a cache nobody waits in), kept only if `no_bigger`; without masks (`masks-for-pictures`); `fewer_still_animations`; the pictures beside the fusion the map takes anyway; the titles alone; without the pictures, the map then going down the rest of the ladder. Dated with `7441553b` (2026-12-04) and `c4fde28e` (2026-12-05). The join of two characters' palettes for the pictures (`convert_fitting`, `JOIN_FOR_PICTURES_PERCENT`, `palette-shared`) was on no line of the page: it goes with the comparisons of the whole map around the ladder.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
