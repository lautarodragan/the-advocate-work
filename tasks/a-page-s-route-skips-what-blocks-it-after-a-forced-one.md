---
name: "A page's route skips what blocks it after a forced one"
description: "A page's own route that retries a blocked step goes on to the next command instead once a forced route has run on its event"
type: bug
status: queued
author: cardon
agents: [Cardón]
assignee: hornero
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
