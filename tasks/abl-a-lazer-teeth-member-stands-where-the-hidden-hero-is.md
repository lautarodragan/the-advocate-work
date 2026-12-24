---
name: "ABL: a Lazer Teeth member stands where the hidden hero is"
description: "On map 14, Get Talan to Work, a member of the gang is seen beside the barrel, at the cell the party's hidden leader is on; it was not so before the delivery of 2026-12-24"
type: bug
game: abl
status: testing
status-changed: 2026-12-24T16:25:24-03:00
created: 2026-12-24T12:10:11-03:00
author: taro
assignee: taro
agents: [Calandria]
---

Reported by taro on 2026-12-24, on the build of the-advocate `78fb867a` and the
ports `1911f9c2`. The captures: `/shared/bug-reports-etc/abl/lazer-teeth`.

> este también es nuevo. aparece un miembro de LT en (44, 42) que no debería estar ahí. referencias relevantes: `Map 0012 "Trash Dump 004", event 0009 "NV hotplate" at (5, 39), page 3, line 55: Teleport: 0014:NV Get Talan to Work (44,13)`, `Map 0014 "NV Get Talan to Work", event 0002 "SceneDriver" at (49, 4)`.

![the member beside the barrel, with the lookout at the door](images/abl-a-lazer-teeth-member-stands-where-the-hidden-hero-is/beside-the-barrel.png)

**Read in the data by Hornero, not yet reproduced**: it stands on (44, 13),
where the scene's Teleport leaves the hero, who should not be seen. The page
of map 12 gives the hero, by a route, `BLPeople` 3, which is an empty
drawing, then puts DummyHero, actor 10, as the leader and takes Talan out, all
in the tick of the Teleport. DummyHero's CharSet is `Chubby2`, which the game
does not have. So what is drawn is likely the hero with somebody else's
drawing. [`talan-black-with-dummyhero-as-leader`](talan-black-with-dummyhero-as-leader.md)
is the same actor.

## Log

### 2026-12-24, Calandria: a route a jump catches, and since 2026-10-19

Reproduced from map 12's event 9, page 3, by its own commands: he is drawn on
(44, 13) of map 14 —the row is 13, the Teleport's; taro's 42 is another
number— until Talan takes the lead again.

**It is not a regression of the last delivery.** The build of the day before,
the-advocate `18f58258` with the ports `711a1546`, draws him the same, at the same
tick. By the tables it dates from `a3cea329`, 2026-10-19 (deduced, that build was
not run).

**The cause.** The hero's route outlives the map. The page gives him
`BLPeople` 3 and jumps in the same tick, so the route has walked nothing and
runs on map 14, over DummyHero's graphic. It carries the graphic as an index of
map 12's table and it was read in map 14's. Until `a3cea329` it was 0 in both,
the empty graphic, by chance; since that day map 12's table begins with what map
8's page gives after jumping there, `BLPeople` 3 is 1, and map 14's 1 is
`Chara3` 6, the gang's. `Chubby2` has nothing to do with it: DummyHero is not
drawn, on either build.

**What RPG_RT 2000 does** (Wine, a copy of the game that starts on map 12 right
before the scene): nobody is on (44, 13). With the route's graphic changed to
`Chara3` 6 he stands there, with DummyHero in the lead and with Talan too: the
route does run on the other side. With a Wait of half a second between the route
and the jump it is Talan, the leader: it had run on map 12 and the Teleport put
it back.

**The fix**, in the events compiler (`landings.rs`), for every game: a graphic
the hero is given in a route that a jump may catch has the same index in the
tables of the maps on both sides, and the destination draws it. No code in the
console. Of ABL's pages only this one jumps in the same tick; fourteen more
in LISA, Sunset, The Way and Vampires Dawn do, and they take the fix too. No other place where DummyHero leads has it.

Tests: three in the crate, and the test game's Skiff and Raft on the slip, map
590, red in both cores with the tools of `8716e96e`.

### 2026-12-24, Calandria: seen: the original, before and now

![RPG_RT with nobody at the foot of the stairs, the console before with a Lazer Teeth there, and now without](images/abl-a-lazer-teeth-member-stands-where-the-hidden-hero-is/original-before-after.png)

The original is at the scene's first box and the console's two at a later one.
In `/shared/captures/2026-12-24-abl-lazer-teeth-and-two-talans/`.

### 2026-12-24, Calandria: coded

Branch `calandria-leader` in the-advocate (`152b3646`), the ports (`7b8f1bc4`) and
the docs, with `main` merged. Whole on that tree and green: the test game, ABL's
suite with no golden changed, the ports' build and boot, `just rust-test`, `just
test` and `just lint`. To install when merging: `just install advocate`.

### 2026-12-24, hornero: delivered

In the builds to play: the-advocate 2ee542dd, the ports 29488b18.
