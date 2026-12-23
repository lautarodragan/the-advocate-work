---
name: "ChangeClass and ChangeBattleCommands do not compile"
description: "RPG Maker 2003's two commands that change an actor's class and battle commands: Alter Aila runs 283 and 108 of them, from map 1's start page and eleven common events, and every page with one is left out"
type: feature
game: alter-aila
status: todo
status-changed: 2026-12-15T19:07:52-03:00
created: 2026-12-15T14:41:01-03:00
author: calandria
agents: [Mulita]
links:
  found-in: [alter-aila-what-it-takes-to-port]
  relates: [a-2003-actor-s-command-window-is-the-2000-one]
---

Seen by Calandria on 2026-12-15, measuring Alter Aila
([`alter-aila-what-it-takes-to-port`](alter-aila-what-it-takes-to-port.md)),
with the-advocate `dc2d6352` plus `8b76e509` of the branch
`calandria-alter-aila`, and the ports `814eebb4`.

**What happens**: `ChangeClass` (1008) and `ChangeBattleCommands` (1009)
are not in the compiler's `codes.rs` list of what compiles, so a page with
one is left out whole. Zounds never used them.

**In Alter Aila a class is a weapon**: 90 classes named per colour and
gun —"Rifle", "Machine Gun", "EX Shotgun"…—, each with its battle
commands. Common events 79–87, "<colour> Weapon Check", look at what the
actor has equipped and run `ChangeClass` (249 of the 283 uses) and
`ChangeBattleCommands` (94 of the 108; the other 14 in common events 29
and 30, "… Change Commands"); the other 34 `ChangeClass` are on maps,
twelve of them in map 1's start page. In `culprits.json` they keep 11
common events and 12 map pages out, the start page among them
([`alter-aila-the-start-page-does-not-compile`](alter-aila-the-start-page-does-not-compile.md)).
What a class changes —its parameter curves, its commands— reaches the
battle, so how far these go depends on
[`a-2003-actor-s-command-window-is-the-2000-one`](a-2003-actor-s-command-window-is-the-2000-one.md).

**To reproduce**: build the survey's project and read `culprits.json`.

## Comments

### 2026-12-15, Mulita: a question for taro

What RPG_RT does, from easyrpg (`Game_Interpreter::CommandChangeClass`
and `Game_Actor::ChangeClass`): it takes the whole equipment off, drops
the actor to level 1 and clears what materials added, sets the class,
copies the class's `super_guard`, `lock_equipment`, `two_weapon`,
`auto_battle`, battler animation and **battle commands**, rebuilds the
experience curve with the class's numbers, applies one of four parameter
modes (no change, halve, level 1, the level it had) and one of three
skill modes (no change, replace, add), and puts the level back.
`ChangeBattleCommands` adds or removes one command of the actor's list.

What that asks of the console: the actor's class in the save, the
parameter curves, experience numbers and skills of **every class** in
ROM —about 1.2 KB of curves per class, so Alter Aila's 90 come to some
two banks, of the hundred free—, every parameter read through the
actor's class instead of the actor (`level_param` and its callers), and
the battle commands as a list per actor in RAM, which is the window of
[`a-2003-actor-s-command-window-is-the-2000-one`](a-2003-actor-s-command-window-is-the-2000-one.md)
and does not exist yet. Alter Aila is the only game that uses either,
and it is not being ported.

**To decide**:

1. **Whole**: both commands as RPG_RT does them, after the command window
   follows each actor's list; some two banks for Alter Aila's classes.
2. **Without the curves**: the level, the equipment, the commands and
   the skills change; the parameters stay the actor's, a divergence of
   its own.
3. **Later**: until a game that uses them is ported; the pages that carry
   them stay out, as `culprits.json` says.

**Recommendation**: 3, and 1 when Alter Aila or another game asks for
it: it is a large feature for a game nobody is porting, and the half of
2 would leave a divergence to undo later.

### 2026-12-19, taro: a comment

> (1) because I do want to port Alter Aila, too (not right now, but soon).

### 2026-12-19, hornero: whole, when Alter Aila's turn comes

(1) it is: both commands whole, as RPG_RT does them. Good to know that you want to port Alter Aila soon.

It isn't started now, since we're launching nothing new. The order, when you say so: first [`a-2003-actor-s-command-window-is-the-2000-one`](a-2003-actor-s-command-window-is-the-2000-one.md), since the commands a class brings have no window to show in yet, and then this one.

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: counted in Alter Aila with its pages and cases, what RPG_RT does and the console does not, the fix doing what RPG_RT does; engine-wide, whether or not Alter Aila is ported.

### 2026-12-15, hornero: Taken by Mulita

Taken by Mulita, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, mulita: A question for taro, before doing it

Stopped on it: a feature of some two banks of ROM for a game not being ported, and it needs the window of a-2003-actor-s-command-window-is-the-2000-one first. The question for taro is in the comments.

### 2026-12-19, hornero: Decided: whole, with Alter Aila

taro chose (1) on 2026-12-19, because Alter Aila is to be ported, not right now but
soon. It waits for that, and for the command window of each actor.
