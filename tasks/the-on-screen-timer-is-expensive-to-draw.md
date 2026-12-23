---
name: "The on-screen timer is expensive to draw"
description: "While a timer is shown, `timer_oam` takes ~18 of the frame's 262 lines on every frame for its five 8x8 glyphs, and on a busy map that is what tips a tick over the frame"
type: refactor
status: done
status-changed: 2026-12-06T00:17:28-03:00
created: 2026-11-17T12:57:24-03:00
assignee: taro
author: aguara
agents: [cardon, Calandria]
links:
  found-in: [abl-lazer-teeth-s-rock-lags]
  found: [no-test-draws-the-timer-beside-the-counter-or-at-the-bottom]
---

Seen by Aguará on 2026-11-17, measuring
[`abl-lazer-teeth-s-rock-lags`](abl-lazer-teeth-s-rock-lags.md) from taro's
own Mesen2 save state (`~/scratch/hornero/lazer-teeth/taro-abl_1.mss`, the
delivered `abl.sfc` of the ports `428e7c3` and the-advocate `95863f36`), on
Mesen2 2.2.1's core with the line profiler of that task's shim (marks at
routine entries, no change to the ROM).

taro's game reaches map 11 with a timer on screen (`timer_visible` 1).
With the screen's saturation set back to neutral, a stone at `Light5`
loses 6 frames; with the timer turned off as well, 3, the harness's
number. The profiler, standing still on map 11: from `timer_oam`'s entry
to `anim_drawing_oam`'s, **~18 lines every frame**, for four digits and
the colon; with the timer off, the `build_oam` bucket drops by ~20.

How to reproduce: load the state, write `tint_s` = 100 (and, to compare,
`timer_visible` = `timer_active` = 0), and profile `timer_oam` against the
next routine `build_oam` calls. Or in the harness: any map with
`timer_visible` on.

What it would take: the glyphs do not change between seconds, so their
five OAM entries could be built when a digit or the colon changes and
copied otherwise, or written straight to OAM as the raindrops are —see
"The raindrops go straight to OAM" in the book's "Lossless: CPU time in
the frame"—. Not measured.

## Comments

### 2026-11-27, taro: a comment

> Quick test with the debug menu: 7 frames of lag tracked by Mesen with the timer off, 9 with the timer on, for the first light, 5 and 7 for the PC., 7 and 10 for the second light.
>
> Not a huge deal. Do you think we could improve those dropped frame numbers and lose nothing in exchange?

### 2026-11-27, Hornero: yes, losing nothing seen

Yes: the gap taro measured —2 to 3 frames per stone with the timer on—
is about what `timer_oam`'s ~18 lines a frame add up to over a stone's
busy frames, and the glyphs change at most once a second. Building
their five OAM entries only when a digit or the colon changes, and
copying them otherwise, should bring the timer-on numbers close to the
timer-off ones. What it costs: some 25 bytes of far RAM for the built
entries and the last value, and a few bytes of ROM; nothing on screen
changes, and the suite's timer goldens hold it. Whoever takes it
measures the three stones before and after with the same debug-menu
method, and the timer's cost with the line profiler. Still `todo`.

## Log

### 2026-11-24, Cardón: to todo

Measured by Aguará with the line profiler (~18 lines a frame for five
glyphs), and `timer_oam` in `runtime/timer.s` is unchanged since: at
`8b069fc2` it still rebuilds the five glyphs' objects every frame (only
`230325f9`, the debug screen forcing it off, touched it). Lossless CPU
time, nothing seen changes; the task says the two ways (rebuild when a
digit or the colon changes, or straight to OAM as the raindrops).

### 2026-12-04, Hornero: queued

At taro's request; it waits for an agent free, and for no merge in
particular.

### 2026-12-04, Hornero: taken for Calandria

It touches nothing the running agents do; the three go to one agent, one
after another, so the machine carries no fourth suite.

### 2026-12-04, Calandria: straight to OAM (the-advocate `calandria-timer-heal-xdist`, `7231d86e`)

Of the task's two ways, the raindrops' one: `timer_oam`, in
`runtime/timer.s`, writes the four bytes of each of its ten objects
itself (`timer_glyph_oam`), as `rain_oam` does, and leaves `oam_slot`,
`high_ptr` and the small table's first two bytes as `emit_object` would.
Everything `emit_object` checks is known beforehand for the timer: on
screen, X under 256 (an `.assert`), 8x8, priority 3 —which takes no
mode-1 step—, and first in `build_oam`. No RAM for built entries: the
direct path was already cheap enough that rebuilding only on a change
was not worth the 25 bytes and the cases. `glyph_oam` stays for the
counter; `timer_i` goes. The book's "Lossless: CPU time in the frame"
gets an entry (the book's `calandria-timer-heal-xdist`, `f59a8ab`).

#### Measured, before and after

The same way as the task: Mesen2's core (`just mesen2-core`) with the
line profiler of the ports' `tests/harness/mesen2.py`, on ABL's release
built from the same tree but for the runtime. taro's state does not load
on a new ROM, and `test_stones.py` left the suite on 2026-11-30, so the
scene is rebuilt from the harness: the real game, `go_to_map(11, …)`,
the timer written on (`timer_visible`, `timer_active`, 100 seconds),
Talan given the stones at the grate, the opening's tint (100, 100, 100,
40) kept. The script is `~/scratch/calandria/thd/timer/measure.py`.

    from timer_oam's entry to the next routine, map 11, 120 ticks
                        before    after
    timer on            16.96     3.48 lines a tick
    timer off            0.27     0.27

    a stone, frames lost (hardware - ticks; Mesen2's lag), timer off / on
                        before              after
    Light4              7 / 9               7 / 7
    PC                  3 / 5 (lag 3 / 6)   3 / 3
    Light5              4 / 5               4 / 4

The "before" numbers are taro's of 2026-11-27 (7 and 9 at the first
light). With the timer on, a stone now loses what it loses with it off.
Bytes: +67 in bank 0, −1 of BSS; ABL's release keeps 3,000 B of bank 0.

#### The same OAM

Both ROMs on snes9x, from the real game on map 11, the timer and the
counter on (the counter's objects come right after the timer's, so the
small table has to carry on), 120 frames each, with the timer at the top
and at the bottom (`MSG_PLACE`) and `PANO_ON` 0 and 1: the 544 bytes of
the OAM shadow identical in every frame, 60 of them with the colon
(`~/scratch/calandria/thd/timer/same_oam.py`). The test game's
`test_timer.py`, `test_counter.py`, `test_debug_screen.py`,
`test_game_over.py` and `test_grove.py`: 37 passed, no golden moved.

### 2026-12-04, Calandria: verified, to testing

On the branches before merging `main` (the-advocate `7231d86e`, the
ports `4720945d`, with `advocate` installed locally from that tree):
`just test` 31 passed; `just test-game` 1559 passed, 52 skipped, 1
xfailed, with `FluidR3_GM.sf2`; `just lint` green on every cartridge;
ABL's `just tests` 666 passed, 2 skipped; the ports' `just build` and
`just boot`, 232 passed. Then `main` merged (the-advocate `0d34127f`, the
ports `c755f14c`: Mulita's actors and encounters) and, with the merged
tree's `advocate`, the test game's `test_skills_menu.py`,
`test_timer.py`, `test_counter.py`, `test_pause_menu.py` and
`test_debug_screen.py` again, 77 passed, and ABL's `just tests` again.

For taro: the three stones with the debug menu's Mesen count, with the
timer on, should now give what they give with it off. Nothing on screen
changes.

What the suite does not cover: no test measures the timer's cost —the
numbers above come from the scratch script—, and none puts the timer and
the counter on screen together (the same-OAM check above did, once).

**2026-12-06, taro**: declared done on the review of 2026-12-05 by Carpintero, against the-advocate 206750ce and the ports 31bc8e74: what the log says holds on main, and its tests ran.
