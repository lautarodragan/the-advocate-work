---
name: "Select is RM2k's Shift, or phasing in a debug build"
description: "The pad has no Shift, so what a game does with it is lost: leaving a tape in LISA, going back to the title in Ib. Select becomes Shift; a debug build can turn it into phasing from the debug screen's options, and the project's .toml says which of the two it starts as"
type: feature
status: doing
author: taro
assignee: calandria
agents: [Calandria]
links:
  relates: [lisa-the-first-the-marty-tape-has-no-way-out-without-shift, ib-shift-returns-to-the-title, ib-a-dimmed-map-is-a-black-one]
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
