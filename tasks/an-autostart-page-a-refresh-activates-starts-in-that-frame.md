---
name: "An autostart page a refresh activates starts in that frame"
description: "The refresh marks an autostart page the moment it becomes active, so one activated by another page's last command starts in that page's frame, before a parallel common event of the next frame can turn it off; RPG_RT marks it on the next frame's CheckEventAutostart. Taking the mark out broke ten of Desert Nightmare's tests"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-16T09:36:28-03:00
author: huron
agents: [Hurón]
assignee: taro
links:
  found-in: [a-parallel-common-events-write-refreshes-pages-a-frame-late]
  relates: [a-map-s-parallel-events-first-run-after-the-fade-in-not-in-its-black]
---

Seen by Hurón on 2026-12-15, fixing
[`a-parallel-common-events-write-refreshes-pages-a-frame-late`](a-parallel-common-events-write-refreshes-pages-a-frame-late.md),
with the-advocate's branch `huron-fixes`.

**What is seen**: the test game's vespers, map 147. The Lighter, an
autostart page, turns on 2023 and 2026 with its last command; the Candle's
autostart page asks for 2026, and Snuffer, a parallel common event on 2026,
turns 2026 off on its first frame. In RPG_RT the Candle never starts:
`RefreshPage` schedules nothing, and `Game_Event::CheckEventAutostart`, on
the next frame's events, comes after `UpdateCommonEvents` has already
turned it off (easyrpg-player, `Game_Map::Update`). On the console the
Candle counts one start (variable 2217 is 1): the refresh's page walk
marks an autostart page the moment it becomes active (`jsr mark_waiting
; still autostart: the mark comes back` in `event_pages.s`, from
348cf58c, 2026-09-06, before `wait_autostart` existed).

`test_parallel_common_refresh.py::test_a_page_a_parallel_common_event_turns_off_never_starts`
holds it, as a strict `xfail`.

**What was tried**: taking that mark out, leaving the marking to
`wait_autostart` on the next frame, as RPG_RT. The vespers then pass, but
ten of Desert Nightmare's boot tests go red —its menus drawn without the
game's own frame (`Systemset_Spiel`, set by its Init common event, which
map 1's autostart page calls), the safe's digits not coming up on map 28, a
teleport on map 2 not taken— and ABL's playthrough
(`test_tasgarde_eisen_and_the_bridge`) stopped at "Arden's plan" waiting
for a ShowChoice. With the mark back all 37 of Desert Nightmare's pass, and
ABL's suite too. Not found yet:
which frames `wait_autostart` does not run on, where the refresh's mark
was the only one —likely a frame where `map_events` is not reached, such
as a map's arrival or a page's end—.

## Log

### 2026-12-16, Hornero: Promoted to todo

Reproduced on the test game's map 147 with a strict xfail. It is a bug against RPG_RT's CheckEventAutostart, and the fix only moves the console towards RM2k. What it takes is in the task: Desert Nightmare's ten boot tests depend on the mark, so the fix has to keep them green.

### 2026-12-16, Hornero: The missing frame is likely a map's arrival

The loop skips `map_events`, and `wait_autostart` with it, for the whole of
a teleport's fade (`runtime/boot.s`), where RPG_RT does one pass in the
black. That is [`a-map-s-parallel-events-first-run-after-the-fade-in-not-in-its-black`](a-map-s-parallel-events-first-run-after-the-fade-in-not-in-its-black.md), which goes first; then the mark can be tried
out again. By reading, not tested.

### 2026-12-16, Hornero: Queued behind the pass in the black

taro said to launch both, in order. This one waits for [`a-map-s-parallel-events-first-run-after-the-fade-in-not-in-its-black`](a-map-s-parallel-events-first-run-after-the-fade-in-not-in-its-black.md), which Hurón does first.

### 2026-12-17, Hurón: it was not a missing frame but a lost turn

the-advocate `f34ad724`, branch `huron-black-pass`, over the pass in the black.

**Tried first**: the mark taken out and nothing else, with the pass in. The
same ten of Desert Nightmare's tests go red: a map's arrival was not it.

**What it was**: the page walk unmarks every event with autostart pages at
its first page, and the mark also gave its turn back to one that was already
waiting. RM2k's `RefreshPage` returns before
`ClearWaitingForegroundExecution` when the active page is the same, so an
event waiting behind the running page starts in the same frame that page
ends, refresh or not. Without the mark it lost that frame.

**Now** the refresh marks nobody new, and keeps the turn of the one waiting
with the same page: `turn_note` and `turn_kept` in `event_pages.s`. Ten
bytes of bank 0 and two of far RAM.

**Tests**: the Candle's `xfail` is off; and the compline, map 163, two
autostart pages waiting since the same frame, red on both cores with the mark
just taken out (the second started on frame 3 and not 2). `just test`, `just
lint`, the test game (1835), the ports' `just boot` (277, Desert
Nightmare's among them) and ABL's suite (659). No golden moved.

**Not covered**: an action or touch page waiting on an event that also has
autostart pages still loses its turn at a refresh, as before; by reading,
RM2k keeps it. No game seen to do it.

### 2026-12-17, Hornero: Merged and verified

Merged into main: the-advocate 406db83c, ports 08d4c3dd, docs 74b71c5. Verified on the merged tree with its tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores; the ports' just build and just boot; and ABL's suite, all green. The goldens looked at by Hornero: steps of phase.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
