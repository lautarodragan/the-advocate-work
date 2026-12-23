---
name: "A page that starts to fix the facing does not turn who it comes to, if it draws the same"
description: "An event turned by a route or by the hero gets a page of animation type 2 to 4 with the same drawing: RM2k faces it where that page says, and the console leaves it as it was"
type: bug
status: testing
status-changed: 2026-12-19T15:19:15-03:00
created: 2026-12-19T13:40:02-03:00
author: cardon
assignee: taro
agents: [Cardón]
links:
  found-in: [a-route-that-unlocks-the-facing-unlocks-a-fixed-page-too]
  found: [who-talks-to-the-hero-turns-back-if-its-next-page-answers-nobody]
---

Found on 2026-12-19 in the test game's turnkey, map 593, with the-advocate's
branch `cardon-landed`. Seen on the console; for RM2k, read in easyrpg-player's
`Game_Event::SetupFromPage`, not asked of RPG_RT.

*Loose* has two pages with the same character and the same pose, facing up; the
second, on switch 2864, fixes the direction. With a route slot and facing right,
it gets the second: its facing is locked, and it goes on looking right. RM2k sets
the page's direction on an event whose facing is locked, `if (IsFacingLocked())
SetFacing(page->character_direction)`, whatever it draws.

**The cause**: a page's drawing —its +20 to +23— goes into the cartridge only for
an event whose pages draw different things. `page_pose_into_slot` takes the
direction from there, finds that the page draws nothing, and leaves it.

**To reproduce**: in `Map0593.json`, take the 12 out of the Bell's route to event
4, `[12, 27, 1, 1]`; it walks facing right, and in RM2k it would face up.

**In the ports**, events that look the same on all their pages, only some of
which fix the direction, and that something can turn, by reading: Desert
Nightmare's maps 40, 73, 92, 161, 175 and 178, whose first page spins; El
Dorado's 2; The Frozen World's 117; LISA: The First's 11; Sunset over Imdahl's
3, 20 and 45; The Way's 16; and Zounds' 49 and 144, which spin too. None was
played, and some change pages with the map out of sight.

A way: the converter gives the drawing too to an event whose pages differ in
whether they fix the direction.

## Log

### 2026-12-19, Cardón: opened as a draft

Found writing the case of the 27; not fixed.

### 2026-12-19, hornero: To todo, RPG_RT first

Promoted by Hornero: seen on the console and in seven ports' data. RM2k's side is
only read, so RPG_RT is asked first.

### 2026-12-19, Cardón: RPG_RT does it, and the row follows such a page

**RPG_RT first**, under Wine with the runtime of 2015, on a new map of the test
game, the barracks, 610: people turned right, and a switch that brings everybody's
second page, which draws the same. Who gets a page that fixes the direction or the
graphic faces up again; who gets one that does not, goes on facing right; who was
spinning stops facing up; and who talks to the hero turns in the middle of his page.

![RPG_RT: before, turned, and with the new pages](images/a-page-that-starts-to-fix-the-facing-does-not-turn-who-it-comes-to/barracks-rpg-rt.png)

In the-advocate's branch `cardon-boxes`, `follow_facing` in Wally: the pages of
who something turns —a route, a spin, the hero it talks to— are followed if only
some of them fix the direction. Nothing of the runtime changes.

**What it costs**: compared with the ROMs of before, seven of the thirteen are the
same byte for byte. The gaps of the other six change by -30 bytes in Desert
Nightmare, -12 in Sunset over Imdahl, -6 in LISA: The First, -4 in Vampires Dawn,
-2 in The Way and +6 in Zounds. No port loses a bank.

**Played**, before above and now below: Desert Nightmare's maps 40, 161 and 175,
whose papers stopped in the middle of their gleam, and Zounds' 49 and 144, whose
save points were left as a speck and are a ring. Sunset's, The Way's, LISA's and
Vampires Dawn's were not.

![Desert Nightmare and Zounds](images/a-page-that-starts-to-fix-the-facing-does-not-turn-who-it-comes-to/facing-in-the-ports.png)

### 2026-12-19, Cardón: Verified, to testing

The three tasks together, with main merged —the-advocate `cfb7038f`, the ports
`69c98489`—: `just lint`, `just test` (41 passed), `just rust-test` (1585), the test
game (2461), the thirteen builds, `just boot` (326) and A Blurred Line's suite (660).
No golden changed. The new cases are red on both cores with the tools of before.

After `lint`, `rust-test`, `boot` and A Blurred Line only the test game changed: its
cases moved off the tester, whose pages no longer fitted in WRAM, and the parlour's
clock, which jumped under an open choice.

Branch `cardon-boxes` in the-advocate and the book. When merging, `just install
advocate`. Captures in `/shared/captures/2026-12-19-boxes-of-parallels/`.

### 2026-12-19, hornero: Merged

the-advocate `80256ab8`, with the whole verification green on the merged tree: boot
326, A Blurred Line 660, the test game 26
2461. Not in the builds delivered on 2026-12-19.
