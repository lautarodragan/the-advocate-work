---
name: "The battle's party lines say Normal for whatever condition"
description: "In battle the party's lines show Normal or the dead one's name; a poisoned actor says Normal, where RM2k names its condition"
type: bug
status: testing
status-changed: 2026-12-25T11:00:52-03:00
created: 2026-12-25T01:16:42-03:00
author: hornero
assignee: taro
agents: [Mulita]
---

Seen by Hornero on 2026-12-25 in the test game's golden `order-battle.png`:
Wren says "Poison" in the menu and in her status screen, and "Normal" in the
battle's party lines right after.

**What happens**: the battle has the condition —`ba_states` holds Wren's
Poison from the moment it opens, and hurts and counts with it— but
`ba_party_line`, in `runtime/battle.s`, only knows two words: the database's
`normal_status` and the dead one's name. Its comment said that actors have
no other conditions, which stopped being so on 2026-11-01.

**What RM2k does**: `Window_BattleStatus` draws `DrawActorState`, as the
menu: the held condition of highest priority, in its colour.

**To reproduce**: the test game's case `party-conditions`, or any battle
with a poisoned actor.

## Log

### 2026-12-25, Mulita: The lines name the condition

Branch `mulita-panel` of the-advocate and the book, from `9851ec3bb` and
`9a754b8`. Read from the RAM first: `ba_states` has Wren's Poison from the
battle's opening to the command, with an order and without one, so nothing
is lost on the way in.

`ba_st_shown` takes the held condition of highest priority from the battle's
own places, and `state_name_write`, split from the skills screen's
`menu_state_write`, writes it. One given or cured during the battle changes
the line too. **It goes in white**, where RM2k has its colour: the battle's
text has two palettes and the backdrop the others. It is in the book's "What
battle conditions do not model".

The golden of the test game's `party-conditions` in its battle is new —Kael's
Poison, and Mira's Blind over her Poison—, and `order-battle` was red with
the fix and changes in Wren's line alone. Run: the test game's battle, party,
status, medicine, victory and troop tests on both cores, clippy, Goombario
and the battle crate's tests. No test looks at the line after a condition is
given or cured in the middle of a battle, nor were the ports built: their
goldens of a battle with a condition would change.

Captures: `/shared/captures/2026-12-25-battle-party-conditions/`. To install:
`just install advocate`.

### 2026-12-25, hornero: On main

the-advocate `735d71c9`, docs `158f4ac`, both on `9851ec3bb`. On the merged tree: the test game 2876 passed, A Blurred Line 661, the ports' boot 656, `just lint`, `just test` and `just rust-test` green. With the suggestion alone, El Dorado's and Vampires Dawn's ROMs are main's, byte for byte but for the build's id.

### 2026-12-25, hornero: delivered

In the builds to play: the-advocate 3baefc0e6, the ports 78c9753e.
