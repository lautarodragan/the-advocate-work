---
name: "The maps' pictures are converted one after another"
description: "Before Wally starts, the converter prepares every map on one thread, and in Vampires Dawn that is a minute of `rm2k-snes-images background` calls —the big pictures a map shows— with fifteen cores idle"
type: optimization
game: vampires-dawn
status: doing
assignee: aguara
author: carpintero
agents: [Aguará]
links:
  found-in: [where-a-cold-build-spends-its-time]
---

Measured by Carpintero on 2026-12-04, doing
[`where-a-cold-build-spends-its-time`](where-a-cold-build-spends-its-time.md),
on the-advocate `0b9a27d1` and the ports `300d21d1`.

**What is seen**: in a cold build of Vampires Dawn the first 66 s keep
one core busy. 62 s of them are the loop that prepares each map
(`rm2k-snes/convert/src/convert.rs:670`, `maps::prepare`), and 57 s of
those are 38 calls of the images stage's `background`
(`rm2k-snes/convert/src/images.rs:160`), the dearest 9.8 s, then 7.2,
4.5 and 4.2 s; the rest are 22 animations (2 s) and 154 small pictures
(0.2 s).

**The bound**: the calls do not depend on each other —each is a picture
and its request—, so in parallel the minute goes to about the dearest
one, 10 s: some 50 s of a cold build on a machine with more than a few
cores. They could also run alongside Wally's maps instead of before
them. In a warm build they come from the cache.

The loop is serial because `maps::prepare` takes the `Animations` cache
by `&mut`; the pictures do not need it.

### 2026-12-04, Hornero: promoted to `todo`

Promoted by Hornero when merging: measured, independent calls run in
parallel, and the ROM must come out byte for byte the same.

### 2026-12-04, Hornero: taken for Aguará

At taro's request, to shorten the build further.
