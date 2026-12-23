---
name: "Vampires Dawn's summons don't compile"
description: "Parallel common events 1, 2, 5, 6, 8 and 9 (the summons), 30, 48 and 49 stop at ControlVars and branches the compiler leaves out, and 52 is on a switch past 1023"
type: bug
status: done
status-changed: 2026-12-15T02:04:20-03:00
created: 2026-10-12T17:20:23-03:00
author: aguara
assignee: taro
agents: [Aguará]
links:
  relates: [controlvars-from-an-item-count, vampires-dawn-transformations-dont-compile, vampires-dawn-a-black-band-in-a-message-after-an-erased-face]
  blocked-by: [variables-are-capped-at-256-slots, vampires-dawn-s-600-variables-overflow-far-ram]
  found: [vampires-dawn-the-mage-s-timer-is-drawn-only-in-the-tent]
---

Seen by Aguará on 2026-10-12, with the-advocate `6ed7c4a0` and the ports
`0e1d9ba` (`parallel-common-events-dont-run.md`), in Vampires Dawn.

**What is seen**: summoning a skeleton, a skeleton mage, a demon or a
golem does nothing: their parallel common events —1, 2, 5, 6, 8 and 9— do
not compile, nor do 30 (`Lebensstatus`), 48 (`Geschick`) and 49
(`Staerke`).

**Where they stop**, by `rm2k-snes-events culprits`:

* the summons: `ControlVars` from "other: party size" (operand 7, 2) and
  from an item count (operand 4), a branch on a variable against 4 with
  "less than" (`[1, 461, 0, 4, 4, 1]`), and 8 and 9 also `ChangeLevel` by
  a variable;
* 30: `ControlVars` from an actor's parameter and `ChangeCondition`;
* 48 and 49: `ChangeParameters` by a variable, and a random
  `ControlVars`;
* and 52, `Diebestour`, is on switch 1621, past the 1024 the ROM's bitmap
  holds: no page can turn it on, so it is left out whole.

**How to see it**: the line "parallel common events" of
`vampires-dawn/build/release/converter.log`, and `just culprits`.

## Defined

**2026-10-16, Hurón**, checked against the-advocate `f4709d0b` and the ports `66ed09c`.
Summoning is one of Vampires Dawn's mechanics and does nothing, so todo.
**Done** is the parallel common events 1, 2, 5, 6, 8, 9, 30, 48, 49 and 52
out of the "do not compile" line of `converter.log`, or each that stays
with its measured culprit written here. First step: `just culprits` in
`vampires-dawn/` with today's tools, since Mulita read that several
culprits compile now; what is left by her reading is `ControlVars` from
"other: party size", `ChangeCondition` that sets a state, and
`ChangeParameters`, each a small piece of the compiler and the runtime.

## Comments

### 2026-12-08, Hornero: a question for taro: the mage's timer

Once the summons compiled, a page of the mage in the tent (map 425) started a timer that kept running across most of the game, and in Shannar its digits took three of the sprite cache's slots: a door showed the gap. Aguará kept the digits to maps 254 and 426 with `timer_stays_in = [426]` in VD's project file, as ABL does with its own timer.

What it costs: if the timer is still running when the hero leaves the tent's maps, it is not drawn elsewhere, while RM2k would draw it on every map. Nobody played it.

Options: **(a)** keep it as merged; **(b)** draw it everywhere, as RM2k does, and let the crowd's rule (queued for the execution and Shannar's doors) decide who waits; **(c)** look first at what the timer is for in the game. Recommendation: (a) for now, and (c) when someone plays the tent.

## Log

### 2026-10-16, Mulita: checked

**Checked on 2026-10-16 (Mulita)**, at the-advocate 759aa0ba, **reading the compiler, not with `culprits`**: several of the
culprits above compile now —`ControlVars` from an item count
(`557b3ea2`), a random operand in any range (`6d3b12b7`), from any of an
actor's stats (`06710c31`), and switches past 1023, since the switch
table is the game's (`782e1931`)—. Still refused: `ControlVars` from
"other" but gold and the timer (the party size), `ChangeCondition` that
sets a state, and `ChangeParameters`, which the compiler does not know.
So the summons and 30, 48 and 49 most likely still stop, and 52 should
not; a `just culprits` in `vampires-dawn/` says which.

### 2026-10-20, Chajá: checked

The first step, done: `rm2k-snes-events culprits --every-map` with the
global tools (installed from the-advocate `8f290c39`) over the
`events-request.json` of Vampires Dawn's `release` built that morning
(ports `68bf55b`), and that build's `converter.log`: "parallel common
events: 23 run, 12 do not compile [1, 2, 5, 6, 8, 9, 10, 11, 18, 30, 48,
49]". **52 runs** —switches past 1023 since `782e1931`—; 10, 11 and 18 are
[`vampires-dawn-transformations-dont-compile`](vampires-dawn-transformations-dont-compile.md).
What each of the others stops at today:

* **1, 2, 5, 6** (the summons): `ControlVars [0, 461, 461, 0, 7, 2]`
  —from "other: party size", which `compile.rs` still refuses: only gold
  and the timer compile— and the branch `[1, 461, 0, 4, 4, 1]` on that
  variable;
* **8, 9**: the same two, and `ControlVars` from an actor's stat
  (`[0, 402|463, …, 5, 11]`) with `ChangeLevel` by those variables;
* **30**: only `ChangeCondition` that sets state 5 on actors 11, 2 and 13
  —setting a state still does not compile—;
* **48, 49**: `ControlVars` random 30–60 into variable 417, and
  `ChangeParameters` by it.

The `ControlVars` from an actor's stat and the random one compile by
themselves since `06710c31` and `6d3b12b7`, so when they are still named
the likely reason is that their variable —402, 417, 461, 463, all past the
256th— has no slot:
[`variables-are-capped-at-256-slots`](variables-are-capped-at-256-slots.md).
Not confirmed one by one. So what is left is that cap, "other: party size",
`ChangeCondition` that sets a state, and `ChangeParameters`.

### 2026-12-07, Hornero: taken

At taro's word on 2026-12-07: the functional ones first, what it takes to
go on in the game. From the-advocate `b1db0d13` and the ports `c84211b8`.

### 2026-12-07, Aguará: measured, and the variables' cap taken

From the-advocate `b1db0d13` and the ports `c84211b8`, over today's
`release` of Vampires Dawn (`culprits.json` and `slots.json` beside the
ROM): "parallel common events: 24 run, 11 do not compile [1, 2, 5, 6, 8,
9, 10, 11, 18, 48, 49]". 30 and 52 compile.

What stops each of mine, read in the build's culprits and the compiler:

* **1, 2, 5, 6**: `ControlVars [0, 461, 461, 0, 7, 2]` —"other: party
  size", which only compiles gold and the timer— and the branch on 461.
  Variable 461 has slot 460: **past the 256th**, so both stop for it
  first.
* **8, 9**: the same, and `ControlVars` from actor 11's level (operand 5,
  11) into 402 and 463, and `ChangeLevel` by them: those compile, and stop
  only for the slots (401, 462).
* **48, 49**: a random 30–60 into 417 (slot 416), and `ChangeParameters`
  by it on the whole party, which the compiler does not know.

**The measured limit**: Vampires Dawn names **600** variables —all of 1 to
600—, so 1,200 B of far RAM and save against 512 today. The others: ABL
169, Desert Nightmare 207, Frozen World 207, Zounds 174, Sunset 30, Book of
Three 28, El Dorado 12, Doom S2 7. So
[`variables-are-capped-at-256-slots`](variables-are-capped-at-256-slots.md)
is what every summon waits on, and I take it too (Hornero takes it on
`main`).

The way, of the two the blocker's Defined opens: **the slot is a word in
every opcode that carries one**. The other, a wide form only where a
slot past 255 appears, needs a second form for each of a dozen opcodes, the
page record and the text; and a variable keeps its slot across ROMs only
if every form exists. What a word costs, a byte per operand, is measured
on the cartridges when it builds.

### 2026-12-07, Aguará: the summons compile; Vampires Dawn's far RAM is short by 110 bytes

Branch `aguara-summons` in the-advocate (`a9460d38`), the ports
(`fd1bcc98`) and the book (`52e8646`), with `main` merged —Mulita's
flight and Hurón's transformations—. Not pushed.

What stopped each one, and what was done:

* **1, 2, 5, 6, 8, 9** (the summons): the slots of 461, 402, 463 past the
  256th —a slot is a word now, `4f8143fb`; see
  [`variables-are-capped-at-256-slots`](variables-are-capped-at-256-slots.md)—,
  and `ControlVars` from "other" 2, the party's size, which the ROM
  answers from `party_n` since `33c78d18`.
* **48, 49**: the slot of 417, and `ChangeParameters`: OP_PARAMETERS,
  0x5F —0x5E stays `OP_RESERVED_5E`, held for Hurón, who took none—, its
  body `param_change` in `runtime/medicine.s`, in FAR4: easyrpg's
  `CommandChangeParameters`, adding to `FAR_GROWTH` clamped to ±999 and
  capping the HP or SP at a new maximum.

Vampires Dawn's converter now says "parallel common events: 35 run, 0 do
not compile []". But compiling them moved three walls, one after the
other:

1. **The `.msu` index**, 8,834 entries against 8,190 before the backdrops:
   format 3, the backdrops at `$20000` (`f8814a9a`).
2. **`se_msu_rows`**, 69,952 B against Hurón's 64 KB bank: a row is six
   bytes, without the loop that was always 0 (same commit).
3. **A set of common pictures** —3, 26, 27, 28, 43, 44— of 2,289 tiles,
   whose bytes did not fit `picture_sets`' word; it fit on no map anyway,
   and now it is left out with its line (`a9460d38`).

And the fourth is not done: **far RAM**, 110 bytes short —600 variables
take 1,200 B—: draft
[`vampires-dawn-s-600-variables-overflow-far-ram`](vampires-dawn-s-600-variables-overflow-far-ram.md),
with what is in the pool and the options. Until then **Vampires Dawn does
not build with this branch**; every other game does.

Also measured, not decided: the boot map's audio package goes from 23,121
B and 45 frames to 54,171 B and 89 (`BOOT_FRAMES` 90): the summons'
sound effects go in every package, and the boot holds 0.75 s more.

Ran, with the branch's tools (`.local-tools`): `just crate-test` of
events, mapdata, convert, bytecode, text and rm2k-snes-audio; `just
test`; `just lint`; `just test-game` (1596 passed, the new
`test_variables_past_the_byte` among them, which was red on both cores
before the party's size and ChangeParameters compiled); ABL's `just tests`
(664 passed); the ports' `just build` (red: Vampires Dawn, far RAM) and
their tests without Vampires Dawn (204 passed; the 4 red are Vampires
Dawn's, with no cartridge).

What no test covers: a summon itself in Vampires Dawn —it does not
build—; `ChangeParameters` on a party of several, and with an actor
without experience slot; a page condition on a variable past the 256th
(the word record is exercised by every condition of the test game, but
none past 255); a `\V[n]` past 255 in a box on screen; the `.msu` rows of
six bytes are read by the test game's MSU cases, but no game there has
more than 8,190 entries.

### 2026-12-07, Aguará: what the boot pays, and OP_PARAMETERS at 0x5E

At Hornero's word: the boot map's audio package goes from 23,121 B and 45
frames (`main`) to 54,171 B and 89 frames with the summons compiling: the
converter's `BOOT_FRAMES` becomes 90, and **Vampires Dawn's boot holds
three quarters of a second more** (45 frames at 60 Hz) on a black screen
before the title. It is the summons' sound effects —Barrier, Dark2 to
Dark5, Monster1, Cold5, Flash3 and their animations'— that every
package carries, the boot's too, because a skill calls them anywhere.
Left as is; Hornero tells taro.

And `OP_PARAMETERS` is 0x5E since `efc73be8`: Hurón took no opcode, so
the hold and its `page_ends` alias went.

Still blocked by
[`vampires-dawn-s-600-variables-overflow-far-ram`](vampires-dawn-s-600-variables-overflow-far-ram.md),
which found no durable room outside the pool.

### 2026-12-08, Aguará: the first summon, played: the Skeleton joins and leaves

With the battle's own far RAM out of the pool
(`vampires-dawn-s-600-variables-overflow-far-ram`), Vampires Dawn builds,
and `parallel common events: 35 run, 0 do not compile`; 48 and 49 are
not among the shared ones left out (25 and 51 are).

`tests/test_vampires_dawn_summon.py` in the ports (`1388816c`) plays
common event 1 on both cores: Valnar alone on Shannar, five Soulstones,
variable 37 at 1 and 31 —the summon's length— at 2, switch 18 on by hand.
The Skeleton, actor 7, joins, the stones are taken, variable 461 reads
the party's size, and two seconds later the Skeleton is out and switch
18 off. Green on both. Captures in
`/shared/captures/2026-12-07-vd-summons/`.

Two things it brought up. The ROM's move turned the test game's
`variables-past-the-byte` red on both cores: `param_one` took B into Y
with `tay`, and capped the HP at whatever the ROM had past
`level_param`'s table; fixed in the-advocate `e65a4ac5`. And the
"Skeleton summoned" box carries a black band that is not the same in the
two cores, which is not the battle's far RAM —zeroing it changes
nothing—: draft
`vampires-dawn-a-black-band-in-a-message-after-an-erased-face`, and in
the book's Known issues.

Not covered by any test: summons 2, 5, 6, 8 and 9, and 48 and 49's
`ChangeParameters` in the game itself (the test game's case covers the
command).

### 2026-12-08, Aguará: the mage's timer, and the whole chain green

With the game's pages past the 256th variable compiling, the chain's
`just boot` had three Vampires Dawn goldens red (the road on Shannar,
Klennar's blood at the bend on both cores), green on main. The cause:
the mage in the tent (425) starts a timer in a page that now compiles,
and the timer's walk carried it out of Wacktheman (426) to 427 of 438
maps; on Shannar its digits took three of the sprite cache's slots and a
door showed its doorway. `timer_stays_in = [426]` in the game's project
(ports `4a902c1f`): digits on 254 and 426, cache back to 13, 40 of 40
Vampires Dawn tests green. Not played: the timer leaving 426 while it
runs.

Run on the branch (the-advocate `e65a4ac5`, ports `4a902c1f`, main
merged, nothing new on it): the crate-tests of events, mapdata, convert,
bytecode, text, rm2k-snes-audio and cartridge, `just test`, lint
(FluidR3), `just test-game` 1598 passed, ABL's `just tests` 665 passed,
the ports' `just build` all eight, `just boot` 246 passed with the three
above red, then those fixed and `-k vampires` 40 passed.

### 2026-12-08, Hornero: merged, verified and delivered

Merged in the-advocate ba1578f6, the ports 40807a68 and the book ff7c406. Verified on the merged tree, with advocate reinstalled: just crate-test for events, mapdata, convert, bytecode, text, cartridge and rm2k-snes-audio; just test; just lint with FluidR3; just test-game; the ports' just build and just boot; and ABL's just tests. All green. Delivered to /shared/builds/ for every game, ABL included.

### 2026-12-08, Hornero: done, taro's

taro, on 2026-12-08, after playing the build in Mesen:

> podemos cerrar todas estas :D acabo de probar el juego en Mesen. está andando mucho mejor

### 2026-12-08, Hornero: back to testing

taro, on 2026-12-08: it was closed by mistake; what they played were the transformations, not the summons.

> Ah! Me confundí. No probé eso. Probé las transformaciones.

### 2026-12-08, Hornero: the timer's question, split

taro's, 2026-12-08: the mage's timer question goes to its own task, vampires-dawn-the-mage-s-timer-is-drawn-only-in-the-tent, so this one closes on the summons alone.
