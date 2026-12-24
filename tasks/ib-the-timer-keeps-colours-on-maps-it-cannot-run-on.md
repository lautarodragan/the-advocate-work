---
name: "Ib: the timer keeps colours on maps where it cannot run"
description: "The converter reserves the timer's colours on every map of Ib, because it cannot tell where the timer can be running; following the game by hand may leave most maps out, with what the .toml already has for it"
type: research
status: doing
status-changed: 2026-12-23T20:30:34-03:00
created: 2026-12-23T15:01:50-03:00
author: taro
assignee: chaja
game: ib
agents: [Chajá]
links:
  found-in: [ib-a-character-is-drawn-in-five-colours-to-make-room-for-the-timer]
---

taro's, 2026-12-23:

> We still can't correctly calculate where the timers can really run — we both under- and over-estimate in our static
> analysis, and I'm guessing there's no way to complete analyze it statically. It would need simulations, and it's
> 100% not worth it. But if you can refine that number "by hand", we could use our existing .toml features to manualy
> leave more maps out, which would further improve how some maps look.
>
> This is basically two tasks in one, so let's instead create a new one for the manual analysis of Ib, to see whether
> we can reduce the amount of maps that reserve colors _at all_

**What there is to do**: find each place where Ib starts, shows, hides and stops a timer, and follow by hand which
maps the player can be on while it is shown. What comes out goes in Ib's `advocate.toml`, with `timer_stays_in` or
what there is, and its why beside it. **A map left out where the timer does run loses its digits**, so each one left
out needs its reason, and the scenes with a timer are played afterwards.

**What to measure**: how many maps reserve the colours before and after, and what the characters on the maps let go
get back.

## Log

### 2026-12-23, hornero: Opened from taro's comment, and queued

It waits for Tijereta's credits: by day, one agent at a time. It goes before the timer's own colours, whose maps it makes fewer.
