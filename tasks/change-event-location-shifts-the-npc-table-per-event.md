---
name: "ChangeEventLocation shifts the NPC table once per event"
description: "Each ChangeEventLocation of an event with a graphic re-sorts its row with an mvp of the rows it passes: a page that sends eleven events away costs ~600 of the frame's 262 lines, two frames lost"
type: refactor
status: testing
status-changed: 2026-12-15T07:40:48-03:00
created: 2026-11-17T03:22:19-03:00
agents: [cardon, Calandria]
author: aguara
assignee: taro
links:
  found-in: [abl-lazer-teeth-s-rock-lags]
---

Seen by Aguará on 2026-11-17, measuring
[`abl-lazer-teeth-s-rock-lags`](abl-lazer-teeth-s-rock-lags.md), with
the-advocate `865163eb` plus that task's branch, in snes9x with a line
profiler.

**What was seen**: in ABL's map 11, the page of `Light4` that a stone
breaks sends the ten events of its cone and itself to (54,82) with eleven
`ChangeEventLocation`s and turns a switch on. That tick costs 380-600
lines —one stone at `Light4` from (15,48) loses two frames there, one at
`Light5` one—. Each `op_place` of an event with no route slot goes through
`plant_event`: a linear `event_npc`, and `fit_far`, which moves the row to
its sorted place with an `mvp` of every row in between —sixteen bytes per
row, seven cycles a byte—. The cones go from y 41-48 to 82, past twenty to
forty rows each, ~50 lines per event.

**To reproduce**: `tests/abl/test_stones.py`'s `frames_lost_throwing` from
(15,48) up, and look at the tick switch 47 turns on.

What might do: one shift for a run of `ChangeEventLocation`s, or a sorted
index instead of moving whole rows. Neither is small: route slots and the
OAM walk read the rows by offset.

## Log

### 2026-11-24, Cardón: to todo

Measured (380-600 lines on the tick that breaks `Light4`), and
`fit_far`/`plant_event` are untouched since (no commit in `runtime/` since
2026-11-17 mentions `fit_far`). It is the rest of the lag taro played in
[`abl-lazer-teeth-s-rock-lags`](abl-lazer-teeth-s-rock-lags.md), done;
nothing seen changes but frames not lost. Which of the two ways (one shift
per run, or a sorted index) is a technical choice the task makes and
measures.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Calandria

Taken for Calandria.

### 2026-12-15, Calandria: the planted rows wait and are settled together: the tick 708 lines to ~350

Measured with Mesen2's line profiler on ABL's map 11, the stone thrown
up from (15,48) at `Light4` —the page that sends its cone's ten events and
itself to (54,82)—, with `build_oam`'s task already in (branch
`calandria-frame-costs` of the-advocate):

    the tick of the eleven ChangeEventLocation    lines
    before                                         708   fit_far 432 (13 calls), event_npc 160 (12)
    after                                         ~350   npc_settle ~150 (1), op_place 62 (11), npc_late_mark 38 (12)
    frames lost in the throw                    4 -> 3

What changed:

1. `plant_event` no longer fits the row: it marks it as waiting
   (`npc_late_mark`, a list of up to sixteen offsets), and `npc_settle`
   puts them all in their place before anyone reads the order: at the
   start of `build_oam`, and in `fit_npc`, which settles them together
   with the row it is fitting. The position goes to the row at once, as
   before. The order is unique —key, X, id—, so the rows end exactly where
   one `fit_far` per event left them: a check that reads `npc_buf` after
   every frame of the throw finds it sorted on all of them.
2. Settling moves each row once: the waiting ones are copied behind the
   table's last row, sorted, each one's place found in one pass down the
   table, and the runs of rows between those places slide with one
   `mvn`/`mvp` each. It all lives in `npc_buf` itself —the table's room for
   `NPC_MAX` rows, which no map fills—: far RAM gets only seven words.
   A map whose rows leave no room behind them fits each row at once, as
   before.
3. `event_npc` —which every `ChangeEventLocation` of an event with no slot
   asks— compares eight rows a pass: 160 lines to about 70.

**Where it breaks**: the settle is now the tick's biggest piece, and it
is mostly the rows that have to move: every row between where the cone
was and (54,82) moves once, which is the floor of keeping a sorted table.
The throw's busiest tick is no longer this one but the hero's step
(`move_hero`, ~210 lines), which this task does not touch.

### 2026-12-15, Calandria: a sprite lost on the way, the case that would have caught it, and the room

The first version of the settle handed the slide up the wrong end of a
run: ABL's suite caught it in `opening-1330`, a tank missing and another
event's row written twice, which the throw's check above never went
through. Fixed, and the test game has the case that sees it:
`place-crowd`, on the yard (`test_routes.py`), which plants six events
three times in a frame each, crossing up and down the table and stacked
in a column, and reads the table every tick —sorted and each event
once—. With the bug put back it goes red at tick 60. It does not reach
the settle that `LATE_MAX` waiting rows force, nor `fit_npc` settling
with rows waiting: no case plants sixteen events in a frame, or plants
while another walks across rows.

What it costs, against 80dda272, with `build_oam`'s commits in, on
every cartridge of the ports: bank 0 9-13 B, bank 1 nothing, `FAR4` 949 B,
far RAM 14 B (Vampires Dawn: 221 B left). No data bank moved. The test
game's tightest banks did not move either.

ABL's suite on the branch: 659 passed, 2 skipped.

### 2026-12-15, Calandria: verified on the merged tree, to testing

On the branch merged with main (the-advocate `e12b0b6b`, ports
`96d8a542`), with the branch's tools: `just test` 31 passed, `just lint`
green, `just test-game` 1737 passed, 55 skipped, 1 xfailed on both cores,
the ports' `just build` and `just boot` (269 passed), ABL's `just tests`
659 passed, 2 skipped. No Rust touched, so no crate tests. The merge of
main left the meadow's generated `Map0001.json` matching neither
`hub.toml` —both sides added a tester case—: written again by
`tests/hub.py`, in its own commit.

### 2026-12-15, hornero: Merged and verified

Merged into main with Calandria's, Carpintero's and Tijereta's batches together (the-advocate 6abd879c, ports f11ed804, docs 905b17b) and verified on the merged tree: just test, lint, rust tests with DITTO_CORPUS, the test game on both cores with the frame-skip bsnes (1740 passed), the ports' boot (269 passed) and ABL's suite (659 passed). The patched bsnes is now the machine's global core.
