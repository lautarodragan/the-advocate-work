---
name: "A shield equipped by an event does not compile"
description: "ChangeEquipment that puts on a shield, or a weapon on an actor with two weapons, is left out by the event compiler, because what RM2k's two-handed business does depends on what the actor holds, which only the ROM knows"
type: bug
status: doing
assignee: mulita
agents: [mulita, Mulita]
author: hornero
links:
  found-in: [the-hover-tram-scene-played-by-its-script]
---

Met by Mulita on 2026-12-01, building the debug map's door after the Rat
Tracks: the door has to leave Talan with the shield (item 98) on, and the
`ChangeEquipment` that does it is left out; the shield stays in the bag,
and the door's `Comment` says so.

The compiler knows it and says it, in `rm2k-snes/events/src/compile.rs`
(the-advocate `74ed7cb0`, the `ChangeEquipment` arm, around line 4932):
equipping compiles for armour, helmets and accessories, and for a weapon on
an actor without two weapons; "The shield, and any weapon on an actor with
two, still do not compile", because `CommandChangeEquipment` and
`Game_Actor::ChangeEquipment` take a two-handed weapon off when a shield
goes on (and the second weapon's business on an actor with two), which
depends on what the actor holds at run time.

What to do: emit it with the check at run time —an `OP_EQUIPMENT` on the
weapon when the one held is two-handed, which the ROM can look up—, as
RM2k does it, and a case in the test game that equips a shield over a
two-handed weapon and over a one-handed one.

## Log

### 2026-12-01, Hornero: opened, straight to todo

From Mulita's report. Promoted by Hornero: verified (the compiler's own
comment and the door that needed it), a bug against what RM2k does with
nothing to choose, and the task says what to do.

### 2026-12-15, hornero: Taken by Mulita

Taken by Mulita, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, mulita: OP_EQUIP_HANDS: the shield, and the two-handed weapon it takes off

the-advocate `e0812171` on `mulita-fixes` (from `26846bf1`). There is a
new opcode, `OP_EQUIP_HANDS` (0x61), and its body is `equipment_hands`,
in FAR4.

What RPG_RT does, from easyrpg's `CommandChangeEquipment` and
`Game_Actor::ChangeEquipment`:

- A shield on a `two_weapon` actor is skipped.
- A weapon on such an actor goes to the second hand when the first holds
  a weapon, the second is empty, and neither weapon is two-handed.
- After the change, with both hands full and either item two-handed, the
  other hand is emptied.

The compiler emits the opcode for a shield, and for a weapon on a
`two_weapon` actor.

Test: `test_a_shield_takes_a_two_handed_weapon_off`, on case
`shield-over-two-hands` (variables 2201–2206):

- Wren with the Boar Spear and then the Pot Lid keeps the lid, and the
  spear goes back to the inventory.
- With the Hunting Knife, the lid comes off and goes back on beside it.

It was red before this, because the page did not compile and never
ended.

No test runs the ROM's choice of the second hand: the test game has no
`two_weapon` actor.
