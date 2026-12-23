---
name: "A 2003 actor's command window is the 2000 one"
description: "Since 2026-10-20 a 2003 game's battle commands carry the names of each actor's own list, but the window is still the 2000 battle's five in its order: not the actor's order, not its presence, no row or subskill commands, and a special escape stood in for by the 2000 one"
type: feature
status: done
status-changed: 2026-12-17T02:00:24-03:00
created: 2026-10-20T20:52:23-03:00
assignee: taro
agents: [cardon, Mulita]
author: cardon
links:
  found-in: [a-2003-game-s-battle-commands-are-its-own]
  relates: [the-2003-battle-commands-callcommonevent-and-forceflee, troop-pages-on-an-actor-s-command-never-run, changeclass-and-changebattlecommands-do-not-compile]
---

Seen by Cardón on 2026-10-20, doing
[`a-2003-game-s-battle-commands-are-its-own`](a-2003-game-s-battle-commands-are-its-own.md),
with the-advocate `cardon-2003-commands` (from `5971f850`), in Zounds'
`release` in snes9x —case `battle-commands` of the ports' `zounds/cases`,
which opens a battle with Unamë and Kazar against troop 23—.

**What is seen**: each actor's window reads Atacar, Tecnica, Defender,
Objeto (Kazar: Tirar-Usar), Escapar —the names are the game's since that
day—. In RPG Maker 2003 the window is each actor's list, in its order,
read by easyrpg's `Game_Actor::GetBattleCommands`:

* Unamë and Kazar carry the item command **before** Defender: Atacar,
  Técnica, Objeto / Tirar-Usar, Defender, Escapar.
* Bandurion carries no escape command: Atacar, Técnica, Objeto, Defender.
* The `0` that ends their lists is the row command (`terms.row`,
  "Posición"); easyrpg does not show it, and RPG_RT was not checked.
* Their Escapar is command 9, of type **special**: it does nothing by
  itself, and every troop has a page per actor conditioned on it
  (`command_actor`) that adds 1 to variable 186, writes "Escapando...
  \v[186]/\v[187]" and does `ForceFlee` when it reaches \v[187] —between
  1 and 5 depending on the troop—. Here the console's escape stands in,
  with RPG Maker 2000's chance of failing, and those pages never run: see
  [`the-2003-battle-commands-callcommonevent-and-forceflee`](the-2003-battle-commands-callcommonevent-and-forceflee.md).
* A **subskill** command —Zounds' "Robar" and "Juglarismo", type 2—
  would list only the skills of its set; no actor or class of Zounds
  carries one, and no skill belongs to a set.
* `ChangeClass` and `ChangeBattleCommands` change an actor's list while
  playing; the console's names are fixed when the cartridge is built.
  Zounds uses neither.

The book's divergence:
[A 2003 game's battle commands](https://github.com/lautarodragan/the-advocate-docs/blob/main/src/divergences/a-2003-game-s-battle-commands.md).

## Comments

### 2026-11-24, Cardón: a question for taro

Still as described: the divergence page
`divergences/a-2003-game-s-battle-commands.md` lists all four gaps, and
[`the-2003-battle-commands-callcommonevent-and-forceflee`](the-2003-battle-commands-callcommonevent-and-forceflee.md)
(done) says Zounds' 36 `ForceFlee` pages sit on its special Escape and
never run here.

**To decide**: whether a 2003 game's window follows each actor's list,
which undoes part of a written divergence and of the PLUS decision "Escape
is the fifth command" for 2003 games.

* (a) Order and presence from the actor's list —Unamë's item command
  before Defender, Bandurion with no Escape—, and a special command that
  only runs its troop pages, so Zounds' escape counts its turns as in
  RM2k3; row, subskill and `ChangeClass` left until a game uses them.
* (b) Only the order, keeping the console's Escape for everyone.
* (c) Leave it as the divergence says.

**Recommendation**: (a): it is what RM2k3 does with nothing to choose once
the scope is set, and Zounds is the only 2003 game; (b) if taro wants
Escape always there.

### 2026-12-14, taro: an answer: (a)

> (a)

### 2026-12-14, Hornero: To todo

To todo, as (a): the window follows each actor's list, and the special command runs only its troop pages.

## Log

### 2026-12-15, hornero: Taken by Mulita

Taken by Mulita, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, mulita: The window is the actor's list, as taro's (a)

the-advocate `b8ee0ce7` on `mulita-fixes` (from `26846bf1`).
`rules::actor_commands` gives each row's command and name.

- A 2000 game's rows are the console's five.
- A 2003 game's rows are the actor's `battle_commands` in order, without
  the row command (`0`) or the empty slots (`-1`). That is easyrpg's
  `Game_Actor::GetBattleCommands`.

The converter writes:

- `actor_command_kind`, eight bytes per actor;
- `actor_command_n`;
- `actor_command_n_stuck`, the count in a battle that cannot be escaped
  from. A 2000 game leaves its escape out there.

In the battle, `BA_COMMAND` is still the cursor's row, and
`ba_command_kind` turns it into the command. In a 2003 game, an escape in
a battle that cannot be escaped from is grey and does nothing, as
`SetBattleCommandsDisable` leaves it.

Checked on Zounds' release, built with these tools. The window's rows now
follow each actor's list:

- Unamë and Kazar: attack, skill, item, defend, escape.
- Bandurion: attack, skill, item, defend. He has no escape.

**Two stand-ins**, said in `KIND_OF_TYPE`'s comment:

- A **special** command (type 6), Zounds' Escapar, still escapes as the
  console's escape did. RPG_RT's special command only runs the troop
  pages conditioned on it, and the console runs none. That is
  [`troop-pages-on-an-actor-s-command-never-run`](troop-pages-on-an-actor-s-command-never-run.md),
  a draft waiting for taro. Doing nothing would leave Zounds unable to
  flee, so the special half of (a) waits for that one.
- A **subskill** command opens the whole skill list. No game carries one.

Tests: `rm2k-snes/battle/tests/command_names.rs` gained two, for the 2000
rows and a Zounds-like 2003 list, alongside the new function. The test
game's battle tests, whose rows are the 2000 five, are green. No ROM test
runs a 2003 window.

The book's divergence "A 2003 game's battle commands" still says the
order and the presence are the console's. It has to be updated when this
merges.

### 2026-12-16, mulita: The ports' tests

The ports' boot suite, built with these tools one game at a time, was red in Zounds' three battle tests and in Desert Nightmare's load screen. The Zounds tests navigated by the console's fixed command numbers; ports `e49230b0` makes them go by the rows of Zounds' lists (item at 2, Defender at 3). Goldens `e5e12da9` hold the two windows in each actor's order and Desert Nightmare's slot with its HP. All of them are in `/shared/captures/2026-12-15-mulita-fixes/`, and the boot suite is green after this.

### 2026-12-16, Hornero: Merged and verified

Mulita's series is merged into main: the-advocate d037a8b3, ports 138dd61b. Verified on the merged tree, together with Carpintero's series, with the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores, with Carpintero's patched bsnes core (1752 passed; one bsnes flake, the-name-box-and-items-screen-test-is-flaky-in-bsnes, which passed alone four times); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). The book's divergence on a 2003 game's battle commands now describes each actor's own list.
