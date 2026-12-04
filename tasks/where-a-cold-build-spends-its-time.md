---
name: "Where a cold build spends its time"
description: "A build with an empty cache —Vampires Dawn's takes long— has never been timed by stage nor profiled: which stages cost what, and what in the two or three dearest is intrinsic and what can be made cheaper"
type: research
status: doing
assignee: carpintero
author: hornero
agents: [Hornero, Carpintero]
links:
  relates: [a-stage-s-cache-key-once-it-is-a-library]
---

taro, on 2026-12-04, after a Vampires Dawn build with the cache thrown
away (a reinstalled `advocate`, and `decorative_events` turned on):

> el build tardó bastante. Hay alguna oportunidad de optimización
> significativa? O el tiempo de CPU es por la complejidad intrínseca del
> proceso?

And then:

> El build frío es lo que me interesa.

The cache —its key carries the running `advocate`— is what makes a warm
build short; [`a-stage-s-cache-key-once-it-is-a-library`](a-stage-s-cache-key-once-it-is-a-library.md)
is about throwing less of it away. This one is about the cold build
itself: nobody measured where its time goes. `advocate build` prints no
times, and nothing was profiled.

## What to measure

* A cold build of Vampires Dawn's `release` —the biggest game: 438 maps—
  with `NO_CACHE=1`, or an empty `--cache`, on an otherwise idle machine:
  the wall time and the CPU time, and how many threads it keeps busy.
* The time of each stage —Wally, the images, the screens, the events,
  the battle, the music, the packing, `ca65` and `ld65`, the `.msu`—, and
  per map where a stage works per map: which maps are dearest.
* A profile (`perf`, or a flamegraph) of the two or three dearest
  stages: what in them is the work itself and what is avoidable —an
  algorithm worse than it needs, the same thing computed twice, the game
  read again, a lock that serialises—.
* The same build for ABL, to see whether the picture is the same.

The result is a research page of the book, with the date and the commits
measured, and for each opportunity found, a task (or a draft) with its
measured gain. If a timing per stage is worth keeping in `advocate build`
itself, say so: it is cheap to print and it would have answered this.

## Log

### 2026-12-04, Hornero: opened in `todo`

At taro's request. To be launched after Cardón's baking above the hero
is merged and Vampires Dawn delivered, so as not to fight for the CPU.

### 2026-12-04, Hornero: taken for Carpintero

Cardón's baking is merged (the-advocate 0b9a27d1, the ports 300d21d1)
and Vampires Dawn delivered; nothing else is running.
