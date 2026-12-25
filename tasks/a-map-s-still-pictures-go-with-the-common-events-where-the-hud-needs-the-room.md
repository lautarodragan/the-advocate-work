---
name: "A map's still pictures go with the common events' where the hud needs the room"
description: "Where the pictures of the common events yield their room to the project's hud, the still ones of the map that had gone in with them were left out too, and nothing said so"
type: bug
status: done
status-changed: 2026-12-25T07:19:05-03:00
created: 2026-12-25T06:06:39-03:00
author: tijereta
assignee: tijereta
agents: [Tijereta]
---

Found reading `convert` in `rm2k-snes/wally/src/map.rs` at the-advocate `cf7ba48e1`, in the review
[`a-review-of-the-converter-s-new-code`](a-review-of-the-converter-s-new-code.md). No port shows it; a test of the stage does.

## What is seen

A map whose still pictures that come and go went in as objects with the common events' —`pictures_tried`— and that then has
no room for `[graphics] hud` is converted again with `picture_own` alone and no `picture_tries`: **the still ones are neither
objects nor drawn into the map**, and the log names only the common events'. Only a game with both `hud` and `map_pictures`
can show it: the test game, on no map of its own.

Shown by `the_still_pictures_stay_where_only_the_common_events_give_way`, red before the fix. If the map's own with the still
ones leave no room either, the `hud` goes without it and the log says so, as where the map's own do not.

## Log

### 2026-12-25, Tijereta: fixed

The conversion without the common events' pictures asks for the still ones again, as any map's does. the-advocate `fb588e8cb`, branch `tijereta-review`.

### 2026-12-25, hornero: On main: the-advocate 8018e7ac5, ports 15249b11, docs 8fbb97e

Every suite green on the merge: test game 2914, A Blurred Line 665, ports' boot 669, lint, just test and rust-test. Done and not testing: no port reaches it, so there is nothing to play.
