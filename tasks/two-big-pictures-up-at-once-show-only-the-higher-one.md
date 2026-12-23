---
name: "Two big pictures up at once show only the higher one"
description: "RM2k draws every picture over the ones under it; the console's layer holds one big picture and shows the highest number over black, so a photo with its frame, or a scene under a black one that fades, is not seen at all"
type: feature
status: draft
status-changed: 2026-12-23T00:24:37-03:00
created: 2026-12-23T00:24:37-03:00
author: huron
links:
  found-in: [ib-what-the-build-leaves-out]
  relates: [the-way-the-logo-and-the-title-are-shown-over-black, small-pictures-under-a-big-one-are-hidden]
---

It is the documented limit —"Only one at a time on screen" in the book's
[What large pictures do not model](https://lautarodragan.github.io/the-advocate-docs/divergences/what-large-pictures-do-not-model.html)—,
and in Ib it hid what the player had come for: the credits whole, the endings with Garry and with Mary and
map 48's mirror were black. They were drawn as one picture each in Ib's `data/` on 2026-12-23
(`ib-what-the-build-leaves-out`), as its menu for Mary was on 2026-12-18. Nothing in the build says it: neither
the log nor `degradations.json` has a line for a big picture that another one hides.

Two shapes of it, both of which a converter could see in the page's commands:

* **still pictures one over another**, whose composite is a picture;
* **a black one over the rest that fades**, which is the one under it fading.

**Which other games show it**, by counting in the ports' `data/`, page by page, the full-screen pictures up at
once under different numbers —it counts what the page writes, not what is played, and some of these are
already drawn into their map by `advocate.toml`—: Sunset Over Imdahl, 335 pages, its roofs, lights and mists;
Desert Nightmare, 58, among them the intro's and the game over's texts over `Schwarz`; The Longing Ribbon, 10,
its fires and `BlackScreen` under the dragons. The others, none, or not found by this count, which does not
follow common events.

## Log

### 2026-12-23, Hurón: Found going through what Ib's build leaves out
