---
name: "The battle greys switch items and medicines RM2k lets use"
description: "Since the battle's item list carries every held item, a switch item marked usable in battle and a medicine that heals nothing are listed grey, while RPG_RT lets both be chosen and spent"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-16T11:19:32-03:00
author: tijereta
agents: [Tijereta, Cardón]
assignee: taro
links:
  found-in: [the-battle-s-item-list-leaves-out-what-it-cannot-use]
  found: [the-battles-item-list-opens-at-the-top]
---

Seen by Tijereta on 2026-12-15, doing
[`the-battle-s-item-list-leaves-out-what-it-cannot-use`](the-battle-s-item-list-leaves-out-what-it-cannot-use.md),
at the-advocate `07bb3af5` on `tijereta-fixes`.

**What RM2k does**: `Game_Party::IsItemUsable` in easyrpg
(`src/game_party.cpp`), in battle: a `switch` item is usable when it has
`occasion_battle`; a `medicine` whenever it is not marked "only outside
battle" (`occasion_field1`), whatever it heals —one that heals nothing is
chosen and spent—.

**What the port does**: the list's grey bit comes from `item_battle`,
which `item_usable_in_battle` in `rm2k-snes/battle/src/rules.rs` fills:
only medicines that heal HP or SP or remove a condition, and of the
`ko_only` ones those that revive; no switch item at all. So both kinds are
listed grey and A on them does nothing. Before 2026-12-15 they were left
out of the list.

**What a fix asks**: a battle action for the switch item —turn its switch
on when the action executes, as `Game_BattleAlgorithm::Item` does, and
spend it—, and letting the empty medicine be chosen and spent with its
line. No test game case holds either yet.

## Log

### 2026-12-16, Hornero: Promoted to todo

A bug against RPG_RT, which lets both be used. The fix only moves the console towards RM2k.

### 2026-12-19, Cardón: RPG_RT lets them be used, and so does the console

**RPG_RT first**, under Wine, on a new map of the test game, the dojo, 631, a battle
against a troop with a page for each switch:

* **A medicine that heals nothing** is white, asks for whom, and is spent when the
  turn comes. It says the item's line, with nothing under it. One for the whole party
  says that line once. A `ko_only` one that raises nobody is white too.
* **One that only removes death** leaves who it raises at 1 HP.
* **A switch item** for battle asks for nobody. The troop's page that waits for its
  switch runs right after its line, before the next action, in the same turn. Its
  `actor_set` greys it for who is left out; a medicine's does not.

![RPG_RT](images/the-battle-greys-switch-items-and-medicines-rm2k-lets-use/dojo-rpg-rt.png)

In the-advocate, branch `cardon-items`: `item_battle` says who can use each item
—nobody, anyone, or who its `actor_set` lets—, by `item_in_battle` in
`rm2k-snes-battle`, and `ba_item_start` turns the switch on.

**What it lets use in the ports**: Zounds' *Carne Asada*, 11, which raises with 1 HP,
and *Puré de Papas*, 12, which does nothing: both white in its cartridge, and not used
in a fight of its own. The Way's *Special*, 2, is the only switch item marked for
battle, and nothing in the game gives it: the cartridge does not carry it. No other
port has one.

**Two things that stay as they were**, both in the book: the item is spent on choosing
it, where RPG_RT still offers it to the next actor; and the cursor skips who a
medicine is no good for, so one that is good for nobody is white and A does nothing.
Two comments of the runtime said that the first was RM2k's, and no longer do.

Found and not fixed: the item list's cursor,
[`the-battles-item-list-opens-at-the-top`](the-battles-item-list-opens-at-the-top.md).

### 2026-12-19, Cardón: Verified with the other of the two, to testing

Both together, with main merged —the-advocate `f31deb27`, the ports `69c98489`—:
`just lint`, `just test` (41 passed), `just rust-test` (1588), the test game (2509),
the thirteen builds, `just boot` (326) and A Blurred Line's suite (660). No golden
changed. After the builds, `boot` and A Blurred Line only the test game and two
fixtures of `rm2k-snes-mapdata` changed.

**The room**: no port loses a bank. `FAR2` takes 39 bytes more, for the items; the
tightest there is A Blurred Line, with 1017. Banks 0 and 1 are the same.

Branch `cardon-items` in the-advocate, the ports and the book. When merging, `just
install advocate`. Captures in `/shared/captures/2026-12-19-items-in-battle/`.

### 2026-12-19, hornero: Merged

the-advocate `7df4affd`, ports `bb12af12`, with the whole verification
green on the merged tree: boot 326, A Blurred Line 660, the test game 2509.
Not in the builds delivered on 2026-12-19.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
