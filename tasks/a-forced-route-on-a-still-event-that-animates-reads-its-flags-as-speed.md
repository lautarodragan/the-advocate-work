---
name: "A forced route on a still event that animates reads its flags as speed"
description: "The runtime takes a forced route's speed from +13 of the event's row, which on a still event that animates also carries bit 7 —and bit 6 since 2026-10-15—"
type: bug
status: done
status-changed: 2026-12-19T04:11:58-03:00
created: 2026-10-15T18:46:47-03:00
author: calandria
agents: [Cardón]
---

Seen by Calandria on 2026-10-15, reading the runtime for
[`book-of-three-the-intros-torches-stand-still`](book-of-three-the-intros-torches-stand-still.md),
with the-advocate `1a2df48e`. Not seen in a game.

**What is there**: when a forced move route takes an event, the route's
speed is `lda npc_buf + 13, y` of its row, as is —`runtime/event_routes.s`,
"At the speed of the page it is drawn with"—. On a still event that
animates, +13 is the speed with bit 7 set, and on the one that uploads for
its twins, bit 6 too: the route would get a speed of `$83` or `$C3`.

**Why it has not shown**: the converter does not animate a still event that
some compiled page sends a route to —`moves` in Wally—, so in the eight
ports no route reaches such a row. A route on "this event" from a common
event, or a test page's `also_walk`, could.

**How to see it**: a map with a still event with continuous animation that
only a common event moves.

## Defined

Wishlist, on 2026-10-16, by Cardón, checked at the-advocate `f4709d0b`: still `lda npc_buf
+ 13, y` as is in `runtime/event_routes.s`. No route of the eight ports
reaches such a row, so nothing is seen today.

**Done** means a forced route on a still event that animates goes at the
page's speed, without bits 6 and 7, with a test-game case —a still event
with continuous animation moved only by a common event— red before the
fix. **First step**: the case, and `git blame` of the flag bits of +13 to
see which other readers of +13 mask them.

## Log

### 2026-12-19, Cardón: Fixed along the way

Fixed with [`a-page-that-stops-the-animation-does-not-stop-a-still-character`](a-page-that-stops-the-animation-does-not-stop-a-still-character.md), which made it reachable: a character that steps in place and that a route also moves now has bit 7 until the route takes it. `route_for_event` masks the byte, and takes the bit off the row. The test game's parade has one, *Drilled*, whose steps during its route are looked at. A route from a common event goes through the same routine, and has no case of its own.
