---
name: "A parallel common event's write refreshes the pages a frame late"
description: "What a parallel common event writes changes the active pages only on the next frame, after the autostart pages were already looked at; in RM2k it is refreshed before the map's events look"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-10-19T00:59:41-03:00
author: calandria
assignee: taro
agents: [Hurón]
links:
  found-in: [zounds-entering-map-88-loops-on-a-teleport]
  relates: [a-common-event-s-variable-write-refreshes-pages-no-one-looks-at, a-map-s-parallel-events-first-run-after-the-fade-in-not-in-its-black]
  found: [an-autostart-page-a-refresh-activates-starts-in-that-frame]
---

Seen by Calandria on 2026-10-19, at the-advocate `54ec3daf`, reading the
frame's order while looking into
[`zounds-entering-map-88-loops-on-a-teleport`](zounds-entering-map-88-loops-on-a-teleport.md).
It was not the cause of that one, and it is not seen in any game yet: no
test or play has shown it.

EasyRPG's `Game_Map::Update` runs `UpdateCommonEvents` and then
`UpdateMapEvents`, and each interpreter's `Update` ends with `if
(Game_Map::GetNeedRefresh()) Game_Map::Refresh();`. So a parallel common
event that writes a variable or a switch has the pages refreshed **before**
the map's events run `CheckEventAutostart` in that same frame.

`map_events` in `runtime/event_pages.s` does the pending refresh first,
then `compar_tick`, then `wait_autostart`, with no refresh between the
last two: what a parallel common event writes is refreshed at the start of
the next frame. An autostart page that the write deactivates is still
marked waiting on that frame, and `events_tick` can start it once more
than RM2k would; one that the write activates starts a frame late.

To reproduce it a case would need a parallel common event that writes,
on the frame a map is entered or in the middle of play, the variable or
switch an autostart page of the map asks for.

## Defined

On 2026-10-20, by Tijereta.

Checked against the-advocate `8f290c39`: still so. `map_events`
(`runtime/event_pages.s`) does the owed refresh, then `compar_tick`, then
`wait_autostart`, with no refresh between the last two. **Done**: a
refresh a parallel common event owes is done after `compar_tick` and
before `wait_autostart`, as each interpreter's `Update` does in easyrpg;
a test-game case where a parallel common event turns on the switch an
autostart page of the map asks for, which starts on the same frame RPG_RT
starts it —and one that turns it off, which does not start once more—.
**First step**: that case, red; and how much a second refresh pass costs
on the frames where nothing changed (it has to cost nothing there).

## Log

### 2026-12-15, hornero: Taken by Hurón

Taken by Hurón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Hurón: Refreshed after the parallel common events, and no mark from the refresh

Branch `huron-fixes` of the-advocate, commit "What a parallel common event
writes is seen by the map's events that frame". Two halves, both
RPG_RT's order as easyrpg-player writes it (`Game_Map::Update`,
`Game_Interpreter::Update`'s refresh at its end, `RefreshPage`,
`CheckEventAutostart`):

* `map_events` refreshes again after `compar_tick`, on a frame a parallel
  common event ran (`compar_saved`).
* The refresh no longer marks an autostart page that has just become
  active (`mark_waiting` in the page walk): `wait_autostart` does on the
  next frame's events. It came from 348cf58c (2026-09-06), from before
  `wait_autostart` existed; the mark an event had stays.

Test: the vespers, map 147, `test_parallel_common_refresh.py`, common
events 146 (Tally) and 147 (Snuffer). Red with the global tools of main:
the Candle started twice; with the first half alone, once —the start in
the Lighter's own frame—; with both, never. The Echo's half (Tally's first
count seen on its frame) was already right, and stays as the guard.

### 2026-12-16, Hurón: The refresh's mark comes back

Half of it back (`huron-fixes`, 1fbb1692): the refresh marks a newly active autostart page again. Without that mark ten of Desert Nightmare's boot tests went red, measured with main's tools (green but for one, `test_the_load_screen_from_the_title_draws_its_cursor`) and with the series' tools with and without the mark (all 37 green with it). What stays is the refresh after the parallel common events: the Echo copies Tally's first count. The Candle's half of the test is a strict `xfail`, and what remains goes to the draft `an-autostart-page-a-refresh-activates-starts-in-that-frame`.

### 2026-12-16, Hornero: Merged and verified

Hurón's series is merged into main: the-advocate 8562ddcd, ports 7f375839. Verified on the merged tree, with Hurón's and Cardón's series together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1775 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). At the merge, Cardón's four opcodes moved up one, to 0x62-0x65, after Mulita's OP_EQUIP_HANDS.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
