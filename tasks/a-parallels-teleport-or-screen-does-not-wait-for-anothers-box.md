---
name: "A parallel's teleport, battle, shop or save does not wait for another's box"
description: "RPG_RT holds a `Teleport`, a battle, a shop, an inn or a save menu asked by a parallel while any box is open; the console runs it at once, and the map changes under an unanswered question"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-17T01:42:33-03:00
author: calandria
agents: [Calandria, Cardón]
assignee: taro
links:
  found-in: [a-choice-asked-by-a-parallel-page-reads-the-foreground-s-code]
  relates: [a-teleport-from-a-parallel-page-under-an-open-box]
  found: [a-parallels-paid-inn-writes-over-anothers-box-in-rpg-rt]
---

Found by Calandria on 2026-12-17 while fixing
[`a-choice-asked-by-a-parallel-page-reads-the-foreground-s-code`](a-choice-asked-by-a-parallel-page-reads-the-foreground-s-code.md), with the runtime of `calandria-choice` in the-advocate (`7a5d0bc5`, on `b51ee95e`).

**What RPG_RT does**, read in easyrpg-player (`9e67927`,
`game_interpreter_map.cpp`): `CommandTeleport`, `CommandRecallToLocation`,
`CommandEnemyEncounter`, `CommandOpenShop`, `CommandShowInn`,
`CommandEnterHeroName`, `CommandOpenSaveMenu` and `CommandOpenMainMenu` all
start with `if (Game_Message::IsMessageActive()) return false;`: the command
is tried again on the next frame, until the box closes. And when the map does
change with a parallel's box just opened, `OnMapChange` closes it.

**What the console does**: `op_teleport`, `op_battle`, `op_shop`, `op_inn`,
`op_save` and `op_menu_open` have no such guard; `op_message`, `op_choice`,
`op_number`, `op_game_over` and `op_return_to_title` do. The foreground
never gets there with a box open, so it is only parallels.

**Reproduced** for the teleport, in the test game on snes9x: on the parley,
map 170, with common event 210's "Leave the game?" open (the case
`parallel-choice`), turning switch 2097 on by hand makes common event 213
teleport to the clearing 24 ticks later, with the question unanswered. The
question is asked again on the clearing, whole, because `pick_drop` closes a
parallel's choice when the map changes; **a plain box is not closed**, and is
left over the new map —not looked at—. The battle, the shop, the inn and the
save are only read: the shop would also write over the choice's own bytes,
since it uses `pick_cancel` and `pick_table`.

No port is known to do it. The fix is the guard `pick_claim` has, in
`number_input.s`, at the top of each; bank 0 pays a `jsl` and a branch for
each one.

## Log

### 2026-12-17, Calandria: opened as a draft

Reproduced as told above; not fixed.

### 2026-12-17, Hornero: Promoted to todo

Promoted by Hornero: the teleport is reproduced in the test game, the fix is RPG_RT's own guard, and it changes what is seen only towards it. Whoever takes it reproduces the battle, the shop, the inn and the save too, which are only read.

### 2026-12-19, Cardón: RPG_RT holds them, and here they wait

**RPG_RT**, under Wine with the runtime of 2015, on a new map of the test game, the
reception, 611: a teleport, a recall, a battle, a shop, a free inn, a save and an
`EraseScreen` asked by a parallel all wait for another parallel's box. A paid inn
does not, and writes over it:
[`a-parallels-paid-inn-writes-over-anothers-box-in-rpg-rt`](a-parallels-paid-inn-writes-over-anothers-box-in-rpg-rt.md).

![RPG_RT: teleport, recall, battle, shop, free inn, paid inn and save](images/a-parallels-teleport-or-screen-does-not-wait-for-anothers-box/reception-rpg-rt.png)
![RPG_RT: EraseScreen](images/a-parallels-teleport-or-screen-does-not-wait-for-anothers-box/erase-screen-rpg-rt.png)

On the console, with the runtime of before, every one of them went ahead, on both
cores, the name screen and the custom menu too. In `cardon-boxes` the guard is the
second entry of `scene_waits`, `box`; `EraseScreen` and `ShowScreen` have it as
well, which this task did not name. And a parallel's message shown in the frame of
its `Teleport` stayed up over the new map: `pick_drop` closes it.

`ShowScreen`'s guard has no case of its own.

**In the ports**, by reading: A Blurred Line's race, maps 49, 52 and 54, where a car
can crash, and teleport, with another one's box up; Zounds' 145 and 147 to 149, two
guards who see the hero at once; and LISA: The First's commons that go back to the
lobby. Zounds' 145 and 147 were played with the ROM of before and of after, and go
the same, for only one guard spoke; the others were not.

**What it costs**, against main's ROMs: 47 bytes of bank 0, 53 with a `Teleport`
that carries a facing, as Zounds' and Desert Nightmare's, and 8 of `FAR4`, this task
and the box over a wait together.

A `Teleport` after the page turns its own switch off is lost if a box makes it wait,
since the page is gone by then: so it is in easyrpg-player. The test game's parlour
had one.

### 2026-12-19, Cardón: Verified, to testing

The three tasks together, with main merged —the-advocate `cfb7038f`, the ports
`69c98489`—: `just lint`, `just test` (41 passed), `just rust-test` (1585), the test
game (2461), the thirteen builds, `just boot` (326) and A Blurred Line's suite (660).
No golden changed. The new cases are red on both cores with the tools of before.

After `lint`, `rust-test`, `boot` and A Blurred Line only the test game changed: its
cases moved off the tester, whose pages no longer fitted in WRAM, and the parlour's
clock, which jumped under an open choice.

Branch `cardon-boxes` in the-advocate and the book. When merging, `just install
advocate`. Captures in `/shared/captures/2026-12-19-boxes-of-parallels/`.

### 2026-12-19, hornero: Merged

the-advocate `80256ab8`, with the whole verification green on the merged tree: boot
326, A Blurred Line 660, the test game 26
2461. Not in the builds delivered on 2026-12-19.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
