---
name: "The timer's reach does not look at switches"
description: "timer_reach walks each page in order without its branches or page conditions, so it errs both ways: ABL needs timer_never_runs_in = [66] and timer_stays_in = [108] by hand, the latter leaves Paradise's houses without the timer during the quarry job, and the code's comment says it can only err one way"
type: feature
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-06T02:07:17-03:00
assignee: taro
author: hornero
agents: [Hornero, Hurón]
links:
  relates: [abl-the-quarry-timer-does-not-fit-on-108, abl-manage-quarry-timer-jumps-to-a-map-not-carried]
---

Seen by Hornero on 2026-12-06, answering taro, at the-advocate `4f121c77`
and the ports `9c7c1bca`.

**What is seen**: `timer_reach`, in `rm2k-snes/convert/src/scan.rs` of
the-advocate, decides which maps carry the timer's digits —a sprite
palette— by walking each compiling page **in order, without its branches
and without its page conditions**, following its `Teleport`s while the
timer runs. That has not changed in substance since `16c9abfd`
(2026-10-14). Which exit a game takes with the timer running depends on
switches the walk does not see, so ABL corrects it by hand in its
`advocate.toml`, each key with its reason:

* `timer_never_runs_in = [66]`, the world: a map the walk carries the
  timer to and where it never runs. The morning timer starts in 7 and
  stops at work; Lashe Area's exit to the world is only open after the
  farewell in 64, days later. Without it Yun Town (67) did not fit.
* `timer_stays_in = [108]`, Paradise: the timer does run there —the
  quarry job, 150, and Talan can walk out to 108—, but from 108 the walk
  follows every cutscene that leaves the town, which is the rest of the
  game: 283 maps with digits instead of 64. What actually keeps it in the
  town is switch 396 closing the tunnel. What the key costs: 108's pages
  start with the timer stopped, so it does not reach Paradise's houses
  either, and it is not drawn if Talan enters one during the job.

Both are the same thing: knowing that the switch that opens a way is set
only **after** the `Timer stop` is a question about the order of switches
in time, which in general cannot be decided and which the walk does not
try.

**The comment is wrong too**: it says the approximation "can only fail by
leaving a map without digits". It fails both ways: by **too many maps**,
following `Teleport`s that never happen with the timer running (66, 108),
and by **too few**, taking a `Timer stop` inside a branch not taken as if
it always ran.

**What there is to decide** (taro's):

1. **Only the comment**: it says it errs both ways, and the keys stay.
   Free.
2. **An approximation that looks at switches**: page conditions and
   `ConditionalBranch` on a switch, with what a page that runs before can
   have set. It would have to remove both of ABL's keys —and give the
   timer back to Paradise's houses— to be worth it, and it is more
   machinery in the converter, with its tests; the same walk is shared by
   the weather's reach (`weather_reach`), which could use it too.

The comment's fix (1) is worth doing whatever is chosen for 2.

## Comments

### 2026-12-06, Hornero: a question for taro

Two options, in "What there is to decide" above: (1) only fix the comment, free; (2) an approximation that looks at switches, which would have to remove both of ABL's keys and give the timer back to Paradise's houses to be worth it, at the cost of more machinery in the converter. Recommendation: (1) now, as a todo of its own; (2) only if more games need such keys.

### 2026-12-10, taro: a comment

> Let’s try (b). If it can’t be done without adding too much complexity to timer_reach, or if the walk becomes O(n^2), just update the comment.
>
> As a last resort, we could evaluate entries in timer_stays_in as start points for walks, so setting it to 108 would find the houses (but this too can start adding incorrect maps back, maybe), or, worst option, list every map we need to in the toml.

### 2026-12-10, Hornero: your answer, noted

Noted: (2), the approximation that looks at switches, within your limits —no O(n²) walk and not much more machinery in `timer_reach`—; otherwise only the comment. The fallbacks in your order: `timer_stays_in` entries as start points of the walk, then the list in the toml. It stays in `todo` until you ask for an agent.

### 2026-12-15, Hurón: a question for taro

Looking at switches does not remove ABL's keys (the log has the numbers),
so only the comment changed, as you said. What is left is your first
fallback, measured: walking Paradise's (108) pages one step with the
timer running gives the digits to 12 more maps —107, 109, 110, 112, 113,
115, 116, 117, 119, 120, 126, 127—, the houses and a few cutscene
destinations, a sprite palette each.

1. **Only the comment**: as it is now; the digits do not show in
   Paradise's houses during the quarry job.
2. **One step from `timer_stays_in`**: those 12 maps get the digits;
   whether ABL still fits is measured when it is done.

Recommendation: 2, if the houses are where the job is played; 1 if
nobody goes into them with the timer running.

## Log

- 2026-12-06, Hornero: opened as a draft at taro's request, after taro
  asked whether static analysis still cannot tell that the timer never
  reaches 66, and saw the same applies to 108.

### 2026-12-15, hornero: Taken by Hurón

Taken by Hurón, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Hurón: Switches measured: they do not mend it; only the comment

Option 2 tried and measured, and it does not pass taro's bar: only the
comment changes. Branch `huron-fixes` of the-advocate.

**The measure**, over ABL's `data/` at the ports `814eebb4`, with a
throwaway replay of `timer_reach`'s walk in Python
(`~/scratch/huron/fixes/timerwalk2.py`), which gives 63 maps with ABL's
two keys and 301 without (the converter says 64 and 283: it skips pages
that do not compile). The approximation: a page walked with the timer
already running carries it only if the switches its conditions ask for
can be on while it runs —turned on by a command walked while running, or
the conditions of the page where it starts—, a fixpoint over the same
walk, linear in the pages per round. Result: **257 maps**, still with 66
and 108, which it reaches by other doors (311 starts a timer whose
chain reaches 66 through 312's event 81, on switch 846, which a page
walked while running does turn on), and **without 44 of the 63** it does
run in —maps 1 to 64—, whose pages ask for switches the story turned on
long before the timer started. Both ways wrong, so not worth its
machinery.

Taro's first fallback, `timer_stays_in` entries as start points: walking
108's pages one hop with the timer running adds 12 maps to the keyed 63
—107, 109, 110, 112, 113, 115, 116, 117, 119, 120, 126, 127—, the houses
and some cutscene destinations; more hops are the 283 again. Not done: it
costs a sprite palette on maps that may not need it, so it is taro's to
choose (question in the comments).

**The comment** of `timer_reach` now says it fails both ways, and why
looking at switches does not mend it, with this task named.

### 2026-12-16, Hornero: Merged and verified

Hurón's series is merged into main: the-advocate 8562ddcd, ports 7f375839. Verified on the merged tree, with Hurón's and Cardón's series together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1775 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). At the merge, Cardón's four opcodes moved up one, to 0x62-0x65, after Mulita's OP_EQUIP_HANDS.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
