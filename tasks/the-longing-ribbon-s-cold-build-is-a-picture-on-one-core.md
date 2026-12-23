---
name: "The Longing Ribbon's cold build waits for a picture or two on one core"
description: "From nothing it takes fifteen minutes, twelve of them with one or two cores busy: one map's preparation, 348 s, and one common event's pictures, 374 s; converting the common events in parallel gained nothing"
type: optimization
status: todo
status-changed: 2026-12-18T19:09:24-03:00
created: 2026-12-18T17:15:05-03:00
author: carpintero
agents: [Carpintero, Hornero]
game: the-longing-ribbon
links:
  found-in: [the-suites-take-considerably-less]
---

Found by Carpintero on 2026-12-18 doing
[`the-suites-take-considerably-less`](the-suites-take-considerably-less.md),
at the-advocate `9b1cd968` and the ports `582000d5`.

With `NO_CACHE=1`, alone on the machine, `just build release --force` takes
884 s of wall for 3,833 of CPU on sixteen threads:

    preparing the maps               348.2 s
    Wally's maps                      72.9 s
    the maps' pictures and battles   374.2 s

The load falls to one or two threads for most of the first and the third.
Both call the images' stage, which brings whole screens of colours down with
Adeleine. The third was tried with each common event on a thread of its own
(`9b1cd968`, taken back in the next commit): the same time, so a single
request takes it. **Not found out**: which map and which common event, and
what in Adeleine takes six minutes over them.

Since the same day the answers outlive a new `advocate`, so it is paid only
when Adeleine, Voodoo, the images' crate or what they use change: 24 of the
last 112 changes to the Rust.

## Log

### 2026-12-18, hornero: To do, low priority

Promoted by Hornero: measured, it changes nothing seen, and the same bytes have to come out. Low priority: it is paid only when the pictures' stage changes. First find out which map and which common event.
