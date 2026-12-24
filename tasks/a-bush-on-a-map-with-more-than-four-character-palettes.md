---
name: "A bush on a map with more than four character palettes"
description: "The hero's feet in a bush stay opaque on a map whose characters take sprite palettes 4 to 7: the color math would blend them too"
type: bug
status: doing
status-changed: 2026-12-24T20:22:14-03:00
created: 2026-11-01T19:19:27-03:00
assignee: huron
author: aguara
agents: [Aguará, cardon, Hurón]
links:
  found-in: [terrains-encounter-rates-and-bushes]
  relates: [an-event-in-a-bush-is-drawn-whole]
---

Found by Aguará on 2026-11-01, doing
[`terrains-encounter-rates-and-bushes`](terrains-encounter-rates-and-bushes.md),
with the-advocate `e1627246` and the ports `e0659e1`.

**What is seen**: on The Book of Three's map 56, *Tylwyth Teg*, the hero
walks into the water —terrain 11, "Water in Tylwyth", `bush_depth` 2— and
is drawn whole; in the original its lower half is half transparent. The
same on Vampires Dawn's maps 201, 236 and 240 with the Giftwasser (depth 1)
and on A Blurred Line's map 5, *Core Retrospective*, in the forest (depth
1). On The Book of Three's 84 and Vampires Dawn's 435 it is drawn.

**Why**: the console draws a bush with the color math, which blends every
object in sprite palettes 4 to 7, and on those maps the characters take
eight or seven palettes: blending would turn the ones in 4 to 7 half
transparent too while the hero stands in the bush, so `bush_oam` refuses.
See "What a bush does not model" in the book's divergences.

**What would do it**: limiting the math to the feet —a color window for
the columns and an HDMA channel for the lines—, which needs a channel free
while a message is up, or the leaders' palette in 4 to 7, which is where
the pictures and their color math are. Each has its own cost.

**How to see it**: the debug map to Book of Three's 56 and a step into the
water; or ABL's `tests/rpgmaker/test_bush.py`, which guards that the feet
stay whole there.

## Comments

### 2026-11-24, Cardón: a question for taro

Still so: ABL's `tests/rpgmaker/test_bush.py` guards that the feet stay
whole on those maps, and the book's divergence "What a bush does not
model" says why. It changes what is seen towards RM2k, but each way has a
cost to choose: a colour window plus an HDMA channel for the lines, which
must be free while a message is up; or the leaders' palette in 4 to 7,
where the pictures and their colour math live.

1. **Leave it as the written divergence**: five maps in three games,
   half-transparent feet, unless taro sees it while playing.
2. **A colour window plus an HDMA channel** for the lines, which must be
   free while a message is up. It touches no palette.
3. **The leaders' palette in 4 to 7**, where the pictures and their colour
   math live.

**Recommendation**: 1; if not, 2, which touches no palette.

### 2026-12-24, taro: a comment

> First of all, let's see if we can have the converter log this as a warning. we could keep it simple: "Map X has a bush tiles that can't make characters transparent due to palettes 4 to 7 being shared by more than one object" or something like that.
>
> Then, let's try (2), if it doesn't introduce more/different issues. If it's too costly or has too big a downside, then we stick with (1).

### 2026-12-24, taro: a comment

> Also: related to an-event-in-a-bush-is-drawn-whole, right?

### 2026-12-24, hornero: The warning first, then the window; and yes, they are related

In that order, and queued for tonight:

1. **The warning**, by map: it has bush tiles, and its characters take
   palettes 4 to 7, so nobody's feet go transparent there. Close to your
   words.
2. **The colour window with its HDMA channel**, as a trial: what it costs in
   the frame, and which channel is free with a message, a tint or a picture
   up. If the downside is big, the warning stays and the window does not.

And yes, it is related to
[`an-event-in-a-bush-is-drawn-whole`](an-event-in-a-bush-is-drawn-whole.md):
there it is the events, which are never transparent, on any map. What stopped
both is the same, that the blending goes by palette. With the window it goes by
place on the screen, so it might serve an event too, though the console has only
two windows: how many characters at once is part of what the trial looks
at. That one waits for its result.

## Log

### 2026-12-11, hornero: Its question's options, numbered

Hornero rewrote the options of Cardón's question of 2026-11-24 as a numbered list (README, "A task's comments"). The question gave them in prose, and the tasks page could not show them as options. What they say did not change.

### 2026-12-24, hornero: What it waits for: an agent free tonight

Its colour math is near Cardón's bare letters, which goes first.
