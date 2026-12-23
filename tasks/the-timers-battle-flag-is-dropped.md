---
name: "The timer's battle flag is dropped"
description: "TimerOperation's 'also in battle' flag is compiled and ignored, on the comment that there are no battles; there are"
type: bug
status: wishlist
status-changed: 2026-10-16T20:41:20-03:00
created: 2026-10-14T19:42:48-03:00
author: cardon
---

Seen by Cardón on 2026-10-14 (`what-the-compiler-ignores-silently.md`),
tools `14e200fc`, ports `f775b66`.

**What is seen**: not played. A timer started with "also in battle" keeps
counting through a battle in RM2k, and one without it pauses. The arm of
`compile_command` for `TimerOperation` drops the flag with a comment ("here
there are no battles"), and the battle has been in the ROM for a long time.
What the ROM's timer does inside a battle was not looked at.

**How much ABL uses it**: 1 command sets it, map 150 event 4, the quarry
job's timer (see `abl-the-quarry-timer-does-not-fit-on-108`). No other game
sets it.

**How to see it**: parameter 4 of code 10230 in that command; changing it
leaves `events.json` unchanged.

## Defined

On 2026-10-16, by Carpintero.

Still dropped at the-advocate `f4709d0b` (`compile.rs`, "no battles").
One command in ABL, the quarry's timer. **Done**: a timer without the
flag pauses during a battle and one with it keeps counting, with a ROM
test of each. **First step**: what the ROM's timer does in a battle
today.

## Comments

### 2026-12-04, taro: a question for Hornero

> Does this affect the initial 10m timer ABL uses for the get-to-work-on-time? There’s one event battle with the Lazer Teeth while the timer runs, but I don’t remember how it plays in the original game.

### 2026-12-04, Hornero: the 10-minute timer: not affected

No. The run-to-work timer is started on map 7, event 3:
`TimerOperation [1, 0, 0, 1, 0]`. Its last parameter, "also in battle",
is 0. In RM2k that timer pauses during a battle
(`Game_Party::UpdateTimers`: it counts only if `timerN_battle` or no
battle is running).

Ours pauses every timer during a battle, flag or not. `timer_tick` is
called only from the map's loop (`runtime/boot.s`), and a battle runs as
its own screen. So the Lazer Teeth fight during the run freezes the clock
both in the original and in the ROM. I read this in the source and did not
play it.

Only the quarry's timer on map 150 sets the flag
(`[1, 0, 300, 1, 1]`). That is where the ROM differs today: the clock
stops in a battle there, and in RM2k it keeps running. The task stays as
it is, for that one.

## Log
