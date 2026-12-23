---
name: "Select is RM2k's Shift, or phasing in a debug build"
description: "The pad has no Shift, so what a game does with it is lost: leaving a tape in LISA, going back to the title in Ib. Select becomes Shift; a debug build can turn it into phasing from the debug screen's options, and the project's .toml says which of the two it starts as"
type: feature
status: testing
status-changed: 2026-12-23T20:11:40-03:00
created: 2026-12-23T15:07:45-03:00
author: taro
assignee: taro
agents: [Calandria]
links:
  relates: [lisa-the-first-the-marty-tape-has-no-way-out-without-shift, ib-shift-returns-to-the-title, ib-a-dimmed-map-is-a-black-one]
  found: [lisa-and-ib-name-the-keyboard-s-keys]
---

taro's, 2026-12-23, about LISA's tape and any other task it answers:

> hagamos esto: shift = select _o_ phasing, con un toggle en las opciones del debug menu que permita invertir la
> asignación. Establecemos el valor default via advocate.toml. En el release build, no hace falta esta opción — siempre
> es select.
>
> Números y operadores quedan afuera. Cuando los necesitamos, veremos cómo resolverlo. Es medio edge case.

**What it is**

* **Release**: Select is Shift, always, with nothing to configure.
* **Debug**: Select is Shift or phasing, one at a time, with a switch among the debug screen's options. The project's
  `advocate.toml` says which one the cartridge starts with. Without the entry it is phasing, as today: Hornero's reading,
  so that a game that never asks for Shift does not change.
* **Number keys and operators** stay as they are: noted as lost, and never pressed.

**Where**: `KeyInputProc` in `rm2k-snes/events/src/compile.rs`, whose comment says the pad has no Shift, and the value
it stores for it is 7; `runtime/phasing.s`; the debug screen's options. Who asks for Shift in the ports, counted in
their `data/`: Ib in 6 commands, LISA in 1, Zounds in 7.

**In the ports**: LISA and Ib start as Shift. The texts that tell the player to press Shift have to name the button there is, in
each port's `data/`; LISA's TV has one per tape. Ib's "Return to title?" is back with this
([`ib-shift-returns-to-the-title`](ib-shift-returns-to-the-title.md)).

**In the book**: the divergence "Phasing is a toggle on Select", "The pause menu", the `.toml`'s reference, and what
is said of the keys the pad lacks.

## Log

### 2026-12-23, hornero: Opened from what taro decided, and queued

First in line after Tijereta's credits: by day, one agent at a time.

### 2026-12-23, hornero: The divergence in the book goes too

"A wait for a key the pad does not have", linked from Ib's and LISA's pages, says Shift has no button. It keeps the number keys and the operators only.

### 2026-12-23, hornero: Given to Calandria

From the-advocate `59bdf3db`, the ports `6939bb08` and the book `13a790f`.

### 2026-12-23, Calandria: Select is Shift, with its switch and its default

In `~/scratch/calandria/select/`, branch `calandria-select` of the three repos.

* **The compiler**: a new flag of `OP_KEY`, `$20`, for Shift. A page that asks for Shift alone compiles; Shift is no
  longer a `key-not-on-the-pad`, the numbers and the operators still are.
* **`key_value`**, in `runtime/menu.s`: 7, before cancel, the order of `CheckInput`; by the press when the command waits
  and held when it does not. The flag is Select's own bit in the pad, which keeps it to a few bytes of bank 0.
* **Debug**: `select_shift`, a byte in far RAM, says whether Select is Shift or phasing. The debug screen's `Select is
  Shift`, last of `Settings`, turns it; `dbg_off` had no bit left for it. **Turning it ends phasing.** A reset goes back to
  the start value and the save does not carry it.
* **The project**: `[pad] debug_select = "shift"` or `"phasing"`, phasing without it, anything else refused. It reaches the
  converter as `--select-is-shift`, which a cartridge's own `flags` can also say.
* **The ports**: LISA and Ib start as Shift, and the four lines that said SHIFT say SELECT.

**Who else asks for Shift or names it**: Zounds, common events 3, 7 (five times) and 40, always beside every other key, so
there Select now ends those waits too in a clean build; no text of it names Shift, so its repository needs no change, and
it starts as phasing. No text of the other ports names the key: the ones that say "shift" are A Blurred Line's guard
duties.

**Nothing else read Select**: the runtime's only reader was `phasing_keys`, and in the harness it is only a button's name.
ABL's model of the pad, `events.key_value`, learnt it.

**Seen red first**: with the tools of `59bdf3db`, the test game's `key-held-shift` gives 0 and not 7 on both cores; the page
that waits for Shift alone was left out. The goldens, `/shared/captures/2026-12-23-select-is-shift/`: three that show
`Settings` have the new row, and two are new.

### 2026-12-23, Calandria: Verified, and in testing

With the branch's tools: `just lint`; `just test`; the tests of the five crates touched; the test game, on both cores; ABL's
suite; and the ports' build and boot. In the boot, `test_debug_screen_room.py` counted five switches in `Settings` for
every game: six now, and that file ran again whole, not the boot. One unit test of mine was wrong, not the compiler: fixed
after the suites, with the five crates and `just lint-rust` run again.

New: in the test game, Shift alone and waiting, Select held from before, the form that does not wait with its order of
keys, and the debug switch both ways; in the ports, LISA's tape and Ib's "Return to title?".

**What no test covers**: a clean build of LISA or Ib, since the ports' tests play the debug one —the test game's
`release`, which is a clean build, does cover Select as Shift there—; common events 14 and 25 of Ib, the same as the one
played; and a cartridge with phasing and without the debug screen, which no project builds.

**When merging**: `just install advocate`. A draft opened,
[`lisa-and-ib-name-the-keyboard-s-keys`](lisa-and-ib-name-the-keyboard-s-keys.md), with its question.

### 2026-12-23, hornero: Merged

the-advocate `3f7f4e5b`, the ports `d03ca5b0`, the book `058db99`: the trees Calandria handed back. The ports' whole boot runs again on them before the push.

### 2026-12-23, hornero: delivered

In the builds to play: the-advocate 18f58258, the ports 711a1546.

### 2026-12-23, hornero: what the delivered builds start as

What is delivered is the debug build of every game, so Select starts as phasing in all but Ib and LISA the First, whose `advocate.toml` says `shift`; the debug screen's settings change it.
