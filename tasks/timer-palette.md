---
name: "The timer's palette"
description: "Reserve it only while the timer is running"
type: refactor
status: cancelled
status-changed: 2026-12-04T18:08:02-03:00
created: 2026-09-20T15:59:10-03:00
author: hornero
---

# What

Timer improvement: reserve the palette only when the timer is running, free it when it isn't.

# Status

Noted, not started.

# Why

Today the converter reserves the digits' palette on **every** map of the
cartridge when the timer is set, because in RM2k the timer is global: once
started it stays visible on any map you go to, so statically it is not known
where it is needed.

What it cost, measured on 2026-09-20 on `abl`: **map 18 was left without
raindrops** for lack of a free palette after reserving the timer's. **Today it
costs nothing there**: since the Auditorium's audience was baked into its
ChipSet, map 18 has palettes to spare and it rains. The other seven maps
without drops —2, 3, 8, 9, 10, 13 and 17— are so for other reasons, so today
this gives the rain back to none of them; the converter says so when building
`abl`, with one warning per map.

It is work for the ROM, not the converter: reserve and free when starting and
stopping the timer, with what that implies for what is already drawn with that
palette.

## Comments

### 2026-12-04, taro: a question for Hornero

> Still valid?

### 2026-12-04, Hornero: no longer as written

Not as written. The converter no longer reserves the digits' palette on
every map. It gives the digits only to the maps the timer can run in
(`timer_maps` in `convert.rs`, with the game's `timer_never_runs_in`). And
Wally (`sprites/split.rs`) puts its colours in a palette with room, or
takes one colour from the character that loses the fewest pixels, only
when nothing has room. What this task wanted, a palette that costs
nothing where the timer cannot show, is done that way at build time,
without the runtime reserving and freeing. Closed as `cancelled`.

## Log

### 2026-10-16, Mulita: checked

**Checked on 2026-10-16 (Mulita)**, at the-advocate 759aa0ba: the converter no longer gives the digits to every map. A walk hands
them to the maps the timer can reach by teleports from where it starts
(`[graphics] timer_never_runs_in` and, since `16c9abfd`, `timer_stays_in`
cut it), and since `7b6bc482` a map with no free sprite palette lends the
timer the nearest one instead of stopping. Reserving and freeing at run
time is still not done; what it would give back today was not measured.

### 2026-12-04, Hornero: cancelled

The converter and Wally already give the timer a palette only where it
can run, and only when nothing has room: see the comment.
