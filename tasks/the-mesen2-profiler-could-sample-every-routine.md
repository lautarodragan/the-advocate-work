---
name: "The Mesen2 profiler could sample every routine"
description: "harness/mesen2.py's --watch only times the routines it is told, from one to the next; watching every byte of the code segments and charging each scanline to the instruction that crossed it gives every routine's own and inclusive time, with no list to keep"
type: tooling
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-06T18:19:14-03:00
assignee: taro
author: cardon
agents: [Cardón]
links:
  found-in: [vampires-dawn-klennar-and-asgars-schloss-lag]
  relates: [shannar-still-loses-a-frame-now-and-then-drawing-its-villagers, a-row-of-the-map-window-costs-a-fifth-of-a-frame]
---

Seen by Cardón on 2026-12-06, doing
[`vampires-dawn-klennar-and-asgars-schloss-lag`](vampires-dawn-klennar-and-asgars-schloss-lag.md)
with the-advocate `ecc54b43`.

**What was seen**: ABL's `tests/harness/mesen2.py` `--watch` takes a list
of routines —by default the main loop's calls, as of 2026-11-17— and
says how many lines went from each to the next watched one. It does not
see inside a call, or a routine nobody listed. For that task a throwaway
script, `~/scratch/cardon/vd-lag/prof.py`, watched every byte of the five
code segments through the same `mesen2_watch`, so the core noted every
instruction; each scanline that passes between two instructions charged
to the first one's routine is a sample at about 15.7 kHz, and a shadow
call stack —pushed by a call's operand, popped by a return that lands
after a call, the IRQ and the NMI pushed until their `rti`— gives the
inclusive times. It costs some 20 s of wall time per 100 ticks of Vampires
Dawn, and it answered the task's questions routine by routine with no
list.

It is not a tool today: it lives in one agent's scratchpad, reads
`games.py`'s sessions of the ports, and its naming of a routine is the
innermost `.proc` of the `.dbg`.

**To reproduce**: the script's header says how it is run; the research
page of that task, "How it was measured", what it does.

## Comments

### 2026-12-06, Hornero: a question for taro

A new tool is yours to decide. Cardón's sampling profiler over Mesen2's
core answered the lag research routine by routine; today it is a script
in one agent's scratch.

1. **Make it a tool**: a recipe in the ports —`just profile <map>
   <ticks>`— over `games.py`'s sessions, with its tests, so the next
   performance task starts with it.
2. **Leave it as is**: whoever needs it again starts from the script and
   the research page's "How it was measured".

Recommendation: 1. Six of the drafts it gave are performance work, and
each one's gain is measured with it.

### 2026-12-06, taro: keep the script in the ports

In the chat, to Hornero's question:

> hmm genial. guardemos el script en el repo de ports, como sugerís.

### 2026-12-06, Hornero: to todo

Done: to `todo`, as a recipe in the ports.

## Log

- 2026-12-06, Hornero: promoted to `todo` at taro's word: option 1, a
  recipe in the ports over `games.py`'s sessions, with its tests; the
  script is `~/scratch/cardon/vd-lag/prof.py`.

- 2026-12-06, Hornero: taken for Cardón, one of a chain of Vampires Dawn's lag cuts done one after the other, at taro's word (see `vampires-dawn-klennar-and-asgars-schloss-lag`).

### 2026-12-06, Cardón: `just profile`, in the ports

On branch `cardon-vd-cuts` of the ports (`ead1047d`, from `bbfb62b3`):
`tests/profiler.py`, run by the root's `just profile <game> <spec>...`, a
spec being `map:x:y[:flag...]` —switches and variables written before the
jump, `w=` the weather's bytes after it, `refr` a refresh asked on every
tick, `walkh<n>`/`walkv<n>` the hero walking back and forth—. Each spec is a
new game through `games.py`'s `Session`, on Mesen2's core, in its own
process, `PROCESSES` at a time. What it prints and how it samples, at the
top of the file; what it changed from the scratch script: the analyser and
the `.dbg` reading are classes that take their inputs, so
`tests/test_profiler.py` drives them on a made-up cartridge —calls, returns,
a dispatch by `rts`, an interrupt between a `jsl` and its callee, a tick
past a frame— with no core; and the rows are counted in rows, not bytes.

No test of the suite runs the profiler itself, as ABL's `mesen2-core` says
of Mesen2's core. What ran: `pytest tests/test_profiler.py` (7 pass), and
`just profile vampires-dawn` over eleven states of maps 28, 15, 6 and 9 with
the tools of the-advocate `ecc54b43`: map 28 in Regen's state 2.91 frames
per tick and a refresh every tick 2.99, as the research measured. Every
measurement of the cuts that follow is this recipe.

### 2026-12-06, Cardón: to testing

What ran, on the stack of the six cuts (the-advocate `17fe9bb1`, ports
`ead1047d`, with `.local-tools/bin` of that worktree on the PATH): `just
test`; `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`, 1581 passed; `just
lint` with the same SoundFont, Goombario clean; ABL's `just tests`, 664
passed; the ports' `just build` —every game links— and `just boot`, 241
passed. No golden moved. For taro to play:
`/shared/builds/vampires-dawn-cuts/` (sha1 `ba11cb82`), from the branch.
To install when merging: `advocate` (the event compiler and the runtime).

Nothing of the-advocate is needed for this one: it is the ports' `tests/profiler.py` and the root's `just profile`.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
