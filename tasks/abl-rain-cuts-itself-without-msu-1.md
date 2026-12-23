---
name: "ABL's opening rain cuts itself without MSU-1"
description: "Without MSU-1, each new Rain1 on map 1 restarts the voice of the one still playing, and the rain dips almost to silence every four seconds"
type: bug
status: done
status-changed: 2026-11-16T21:14:13-03:00
created: 2026-10-11T23:15:08-03:00
assignee: taro
author: mulita
agents: [Mulita]
---

Seen by Mulita on 2026-10-11 (`more-voices-for-the-sound-effects.md`),
tools `f29ec27a`, ports branch `mulita-voces`, ABL's `release`.

**What is heard**: on map 1, without MSU-1 —or with MSU-1 while the SPC700
plays music—, the rain fades almost to silence for about half a second
every four seconds, and comes back. With MSU-1 and the theme on its track it
no longer happens.

**What was measured**: a parallel process on map 1 (EV0013) plays `Rain1`
and waits 4.0 s, in a loop; `Rain1` lasts 5.0 s, fades in over its first
second and out over its last. In RM2k the two copies overlap for that
second. In the ROM a new copy with the same sample restarts the voice of
the one playing (`sound_play`, "the one already playing this same sample"),
so the old one loses its last 61 frames and the new one starts from its
quiet beginning: in the core's audio, without MSU-1, the mix drops from
~1,400 to ~110 RMS in a tenth of a second and climbs back over ~0.8 s. Without MSU-1 there are two effect voices,
and giving the rain a second one would take it from the thunder; a third
voice is point 2 of the task.

**How to see it**: case `lightning` of ABL's suite on `release`, without the
`.msu`, and listen from the second rain on —or the wavs in the task—.

## What to try

taro, on 2026-10-11, after hearing the fix with MSU-1 (in
`more-voices-for-the-sound-effects.md`): this goes to todo, with three
angles to compare. The first two reuse what was built for MSU-1; the third
needs no extra voice at all.

1. **More voices for effects**, with the same runtime allocator
   (`se_msu_choose` in `runtime/msu_effects.s`): a third voice, or more,
   taken from the music. It costs the music's polyphony —the voice
   allocation of `rm2k-snes/rm2k-snes-audio/src/voices.rs`—: measure how
   much, and how often the game really has three effects at once.
2. **The allocator over the two voices there are**: today a copy of the
   same sample restarts its own voice so that the rain doesn't take the
   thunder's. With the allocator, the second rain takes the other voice
   and overlaps; the thunder only competes when it sounds, which is not
   all the time, and then it steals —the voice closest to its end—. Measure
   how often the thunder lands on two rains and what is heard then.
3. **Loop points for effects, with the crossfade baked in**: let an
   effect declare a loop —in the project or by patch, as the rest of what
   the converter decides— and bake the overlap of the fade out and the
   fade in as the middle stretch of the sample, so a looping ambience like
   the rain needs a single voice and never cuts itself. That also changes
   how the parallel process that retriggers it is honoured: it has to know
   the effect is already sounding.

Compare them by ear —wavs, as in the MSU-1 fix— and by what each costs,
and say which one, or which combination.


## Done (Mulita, 2026-10-20)

Hornero's assignment: the rain on map 1 does not dip without MSU-1, with a
test red before —the voices, and the level of the core's audio if the
harness can measure it—, and before/after audio in
`/shared/audio/2026-10-20-abl-rain/`.

## What RM2k does (Mulita, 2026-10-20)

easyrpg's `GenericAudio::SE_Play` (`audio_generic.cpp`) gives every
`PlaySound` the first free channel of its own, and never looks at what the
others play: two copies of the same sound add up. The same as what taro
described on 2026-10-11. The original under Wine was not recorded.

## Which of the three angles (Mulita, 2026-10-20)

The second, alone: the timeline of map 1's parallel page (EV0013) leaves
no moment where it is not enough. The page is a loop of `Rain1`, wait 4.0
s, `Thunder9` with a 1.2 s tint that waits, then four times `Rain1` and wait
4.0 s; `Rain1` lasts 5.0 s. So, per turn of ~17 s:

    0.0  rain A           voice 7   (until 5.0)
    4.0  thunder          voice 6   (free)
    5.2  rain B           voice 7   (A ended at 5.0: free)
    9.2  rain C           voice 6   (the thunder ended long before)
    13.2 rain D           voice 7   (B ended at 10.2)
    17.2 rain E           voice 6   (C ended at 14.2)
    ...

With a free voice first, two rains overlap for their second as in RM2k, and
the thunder never lands on two rains at once. The order is now: a free
voice, then the one already playing the same sample —so that when both are
busy a sound still cuts its own copy and not a different one, which was
the reason for the old order—, then the one that ends sooner. The gap
between 5.0 and 5.2 is the original's too: the page waits the tint there.

The first angle —a third voice taken from the music— and the third —a loop
with the crossfade baked in— are not needed for this: a third voice costs
the music's polyphony all the time to cover a case that does not happen
here, and the loop ties the sample to the page's period, which is the
page's and not the sound's. What the second one costs: voice 6 is busy one
second in four more than before on map 1, and the music's voice there is
its first percussion one (`EFFECT_VOICES`).

## How it was checked (Mulita, 2026-10-20)

`test_the_returning_rain_does_not_cut_the_previous_one`, in ABL's
`tests/abl/test_rain.py`, case `lightning` without MSU-1 over 1,400 ticks:
it looks at both effect voices and at the core's audio in tenths of a
second. Red before: "on tick 551 the rain started again on voice 7, which
still had 61 frames of the previous one", and the mix fell to 109 RMS at
17.2 s against a median of 1,454. Green after: the rains alternate on 7
and 6, the thunder (ticks 239 and 1,272) always finds a free voice, and the
lowest tenth is ~970 RMS.

The recordings, before and after, in `/shared/audio/2026-10-20-abl-rain/`
with a `README.txt`. The original under Wine was not recorded.

## On merging

The runtime, in the-advocate `mulita-abl-rain` (`sound_play`): it reaches
the ROMs through `cartridge`, which assembles the runtime of the checkout
it was installed from, so with the global tools from `~/the-advocate` the
merge there is enough. Bank 0 is 10 B larger in every cartridge (Sunset 25
→ 35, Vampires Dawn 45 → 55, ABL's `test-change-system` 53 → 63, the
tightest); no other line of `just space` moves but the gaps and far RAM of
the games whose packages changed (see the other task).

**2026-11-16, taro**: declared done.
