---
name: "ABL: a Lazer Teeth member stands where the hidden hero is"
description: "On map 14, Get Talan to Work, a member of the gang is seen beside the barrel, at the cell the party's hidden leader is on; it was not so before the delivery of 2026-12-24"
type: bug
game: abl
status: doing
status-changed: 2026-12-24T12:10:11-03:00
created: 2026-12-24T12:10:11-03:00
author: taro
assignee: calandria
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
