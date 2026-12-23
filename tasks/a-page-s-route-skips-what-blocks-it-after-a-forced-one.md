---
name: "A page's route skips what blocks it after a forced one"
description: "A page's own route that retries a blocked step goes on to the next command instead once a forced route has run on its event"
type: bug
status: testing
status-changed: 2026-12-19T08:47:42-03:00
created: 2026-12-19T07:16:46-03:00
author: cardon
agents: [Cardón]
assignee: taro
links:
  found-in: [a-forced-route-is-lost-when-a-page-with-its-own-route-comes]
---

Found on 2026-12-19 with the-advocate's branch `cardon-pages`, on the test game
with a map changed for it; the code was there before.

`route_for_event`, in `runtime/event_routes.s`, turns bit 2 of the slot's +18
on, "skip what is blocked", for the forced route. When it ends, `resume_page`
gives the page's route back and leaves the bit on. In RM2k each route carries
its own `skippable`, and the page's is the page's.

**Reproduced**: an event with a repeating route `up, right`, not skippable, and
somebody standing above it. It stays, as RM2k does. Sent `face left, face
down`, when the page's route comes back it walks right, and goes on.

+29 of the slot is free since that day, and could keep the page's bit.

## Log

### 2026-12-19, Cardón: opened as a draft

Reproduced or read as told above; not fixed.

### 2026-12-19, hornero: Promoted, and queued

Promoted by Hornero: reproduced, or seen in a port, with its lines named and
RM2k's rule read in EasyRPG's source. It waits for the merge it was found in.

### 2026-12-19, Cardón: The page's route retries again, and goes on where it was

In the-advocate's branch `cardon-last`. Whether the page's route skips waits in a
bit of the slot's +12, `ROUTE_PAGE_SKIPS`, and `resume_page` gives it back.

**It could not go alone**: `resume_page` started the page's route over, from the
cell the forced one had left its event on, and skipping what blocked it was what
kept such a round moving. Retrying, a guard spoken to halfway would have stayed
for good against the first wall. RM2k keeps the place,
`original_move_route_index`: it is in +29 now, the free byte, and a page's route
goes on where it was. One that does not repeat and was over is no longer walked
again, and a new page with the same commands carries the place under a forced
route too.

**Cases**: the test game's turnstile, map 551, eight tests; seven red on both
cores with the tools of before. The one of who skips is red there only because
the others walk into their way. In RPG_RT, under Wine, the map does what they
ask.

**Scenes**: Sunset over Imdahl 3, the guard on his round at the festival: after
talking to him with the hero in his way he walked off it, and paced the plaza's
bottom row for as long as the map lasted; now he waits, and goes on with his
round. It changes. Desert Nightmare 132, The Book of Three 4, Vampires Dawn 208,
234, 301 and 413: played, the same pictures. ABL's sentry on map 11 was only read.

### 2026-12-19, Cardón: Verified, to testing

The three together, with main merged (`25836249`): `just lint`, `just test`, the
test game (2327 passed), `just rust-test` (1574), the thirteen builds, `just
boot` (314) and ABL's suite (660). No golden changed. When merging, `just install
advocate`: mapdata changes too.

### 2026-12-19, hornero: Merged

the-advocate `b68de748`, with the whole verification green on the merged tree: the
thirteen builds, boot 314, A Blurred Line 660, the test game 2,327.
