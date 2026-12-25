---
name: "An effect played while it still waits for its upload is heard late"
description: "Since a teleport's sound effects go up after the fade, one played before its turn goes up in the tick that plays it: the picture freezes while it does, and with the .msu it was heard some thirteen frames after the ROM started it"
type: bug
status: doing
status-changed: 2026-12-24T22:23:34-03:00
created: 2026-11-22T07:08:30-03:00
assignee: calandria
agents: [cardon, Calandria]
author: chaja
links:
  found-in: [frozen-world-every-turn-re-uploads-the-battle-screens-audio]
  relates: [lashe-city-transitions-lag]
---

Seen by Chajá on 2026-11-22, doing
[`frozen-world-every-turn-re-uploads-the-battle-screens-audio`](frozen-world-every-turn-re-uploads-the-battle-screens-audio.md),
with the-advocate `e920866f` (branch `chaja-tfw-turn-audio`, before
`se_msu_chunk`), in A Blurred Line's `release` in snes9x.

**What was seen**: with the cartridge's `.msu`, case `sound-in-route` of
ABL's `test_with_msu_a_routes_sound_effect_plays_whole` —a forced route
on map 10 plays `Close1` on its first ticks—. `Close1` was still waiting,
so `effect_now_l` uploaded it whole from the `.msu` inside `sound_play`;
`SE_FRAMES` went up on the same frame the upload ended, but the recording
stayed silent for some 11 steps of 20 ms (~13 frames) before the effect,
whole and right, began: the test's envelope alignment, which allows five
steps, failed.

Not seen since: the `.msu`'s effects now go up in pieces in the idle end of
the ticks, and in that case `Close1` is up before the route plays it. The
path —an effect played while it still waits— is still there for a map that
plays one of its effects on its first ticks, and nothing measures how late
it sounds. Without the `.msu` it was not measured either. Why the sound
lags the upload by that much is not known: the music's IRQ is held back
one block at a time during it, not for the whole upload.

**To reproduce**: at that commit, ABL's `just tests
tests/abl/test_msu_effects.py`; or play any waiting effect on demand and
compare the frame `SE_FRAMES` goes up with the first frame of its audio.

## Comments

### 2026-11-24, Cardón: a question for taro

**What to decide**: whether this path is worth chasing. Not heard since
the `.msu`'s effects go up in pieces in the ticks' idle end; the path is
still there (an effect played before its turn uploads whole inside
`sound_play`), and Chajá's later measure says Lazer Teeth HQ's action
pages could play one up to ~21 frames late. Why the sound lags the upload
is not known, so the task does not say what to do yet.

**Options**: (a) to `todo` as a measurement first —a case that plays a
waiting effect on purpose, the lag with and without `.msu`— and then a
fix; (b) `wishlist` until a player hears it; (c) cancel.

**Recommendation**: (b): nobody heard it in a game, and the HQ figure is
an estimate; if taro hears a late effect on map 11, it becomes (a).

### 2026-12-14, taro: an answer: (b)

> (b)

### 2026-12-14, Hornero: To wishlist

To wishlist. If you hear a late effect in a game, it comes back as (a).

### 2026-12-24, hornero: To todo, and how: taro's, in chat

taro heard and saw it in A Blurred Line's race, so it becomes the (a) of
2026-11-24: measured first, and then fixed. Asked in chat on 2026-12-24, with
the fix that uploads during the fade what is about to sound:

> Dale. Me parece bien. Si hacer un análisis estático se vuelve complicado (asumo que sí — demasiadas cosas pueden cambiar), lo podemos dejar como opción por mapa. Justo la carrera es un mapa que justifica delay al cargar. Es más, puedo imaginar que es el tipo de caso que tendría una loading screen en PlayStation 1/2.

So:

1. **Measure**: a case that asks on purpose for an effect that has not gone
   up: how long the picture stops and how long after that it is heard, with and
   without the `.msu`.
2. **An option per map** in the game's `advocate.toml`: on the maps it lists,
   the package's effects go up whole before the map is shown, and the entry
   takes as long as it takes. A Blurred Line's race —49, 52 and 54— is the
   first to list, and how much longer each entry gets is measured.
3. **Knowing the maps by themselves is not asked for**: which effects sound in
   the first ticks depends on too much. If the build can cheaply say that a map
   has no time left for its uploads, it suggests the option, and no more.

## Log

### 2026-11-22, Chajá: on busy maps the effects wait for seconds

Measured in [`lashe-city-transitions-lag`](lashe-city-transitions-lag.md)
at the-advocate `ec672f4c`, on Mesen2's core, walking after each door: the
effects a teleport leaves waiting go up in two to three seconds on
Lashe's sectors with the `.msu` (121 to 161 ticks), but **in the Lazer
Teeth HQ (map 11) more than five and a half**: its ticks rarely end before
`PUMP_LINE`, so in 330 ticks one effect went up and two were still
waiting —likely `Glass` and `Dark1`, 21.6 and 20.2 KB in the `.msu`—;
without the `.msu`, 249 ticks. No gameplay tick got longer, and on these
doors no page played an effect in that window, but the HQ's puzzle plays
those from action pages: at ~1 frame a KB, up to ~21 frames late.

### 2026-12-14, Hornero: To wishlist: taro's (b)

taro chose (b): it waits until a player hears it.

### 2026-12-24, Carpintero: taro saw it, on the race's crash

Three effects waiting on A Blurred Line's map 49 stopped the picture for 20, 24 and 18 frames: [`abl-the-car-crash-stops-for-up-to-46-frames-and-shows-half-a-fire`](abl-the-car-crash-stops-for-up-to-46-frames-and-shows-half-a-fire.md). What that task did leaves fewer waiting —an effect the map before left in ARAM is not uploaded again— and shortens the stop of one that is half up, but the path is the same: one asked for before anything of it went up still goes up whole in that tick. The sound's own lag was not measured.

### 2026-12-24, hornero: What it waits for: an agent free tonight

And for `carpintero-crash`, which keeps the effects from a map to the next and is being tested, to be on main.

### 2026-12-25, hornero: Cut by the usage limit, and taken up again

Its two commits, WIP, are on `calandria-late`. Same agent's name, started anew.
