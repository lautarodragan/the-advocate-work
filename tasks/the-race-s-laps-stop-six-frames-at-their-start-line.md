---
name: "The race's laps stop six frames at their start line"
description: "Not an upload: a lap's page changes the party seven to nine times in a row, and that tick lasts six or seven console frames with the car still standing"
type: bug
game: A Blurred Line
status: wishlist
status-changed: 2026-12-25T04:40:09-03:00
created: 2026-12-25T03:15:48-03:00
author: calandria
assignee: hornero
---

Found while measuring [`an-effect-played-while-it-still-waits-is-heard-late`](an-effect-played-while-it-still-waits-is-heard-late.md), in A Blurred Line, the-advocate `b8c9f68b`, ports `4c2f88b1`, in snes9x, and the same without that task's option.

With the car still at the start line, before it moves, one tick of map 52 lasts **6 console frames** and one of 54, **7**, with MSU-1 and without. On 49 there are two: **14 frames** when A takes the instructions picture off, and 6 on the later page.

What the RAM shows changing in them: on 52, and in 49's 6 frames, `party_n`, `hero_poses`, `hero_pal` and `refresh`, which are the seven to nine `ChangePartyMembers` in a row of `RaceController1`; in 49's 14, `LZ2_BUFFER` and the map's columns, `strip_col`: the big picture leaves and what it covered comes back. No sound effect is waiting in any of them. 54 was not looked at inside; its page does the same as 52's.

**To reproduce**: enter (52, 0, 26) as a door does and count the console frames of each `ticks`; about a second after the lap is shown one lasts six.

Not seen by any player: the car stands still in all of them. What would shorten them is not measured: whether each party change recomposes the hero is where to look first.

## Log

### 2026-12-25, hornero: To the wishlist, by Hornero

Measured, and seen by nobody: the car stands still in all of them. If a player sees it, whether each party change composes the hero again is where to look.
