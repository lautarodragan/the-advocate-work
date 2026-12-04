---
name: "A heal from the menu rolls on uninitialised RAM"
description: "`sk_heal_use` seeds the battle's randomness with BATTLE_SEED only if BA_SEED is 0, but nothing clears BA_SEED at power-on: snes9x leaves it $5555 and bsnes garbage, so a healing skill used from the menu before any battle rolls differently on each core and console"
type: bug
game: test-game
status: doing
assignee: calandria
agents: [calandria]
author: calandria
links:
  found-in: [the-move-menu-shop-title-and-saving]
---

Seen by Calandria on 2026-11-30, on the-advocate's `calandria-move2`
(from `a79d5543`), moving A Blurred Line's healing skill tests to the test
game, doing
[`the-move-menu-shop-title-and-saving`](the-move-menu-shop-title-and-saving.md).

`sk_heal_use`, in `runtime/skills_screen.s`, seeds the battle's
randomness before a heal from the menu:

    lda f:BAT_LENGTH + BA_SEED
    bne seeded
    lda #BATTLE_SEED            ; nothing drew from it since the power-on

But `BA_SEED` is not cleared at power-on. Read right after the test game's
boot, on the meadow (`(BAT_LENGTH + BA_SEED) & $1FFFF`, two bytes): snes9x
gives `[85, 85]` —its $55 fill— and bsnes `[138, 58]`, garbage. So
`BATTLE_SEED` is never taken: the heal rolls from whatever the WRAM held.

How it shows: the test game's
`test_skills_menu.py::test_a_heal_on_the_party_heals_everyone_once_for_its_sp`
—Wren's Campfire Song on the singed party, the first heal since the boot—
leaves numbers on bsnes 156 pixels away from snes9x's golden
`heal-skill-campfire-healed`. Both are inside RM2k's range, which is what
the test asserts; the `-healed` goldens are compared on snes9x alone, with
a comment pointing here. On a console the roll would differ from both.

It is AGENTS.md's class of bug that only `test_cores.py` sees: the ROM
depending on uninitialised memory. The fix looks like clearing `BA_SEED` at
power-on (or at boot with the battle's RAM), which moves the snes9x
`-healed` goldens and nothing a battle does —a battle seeds itself every
time—; not done here because it is the runtime's and changes those goldens.

## Log

### 2026-11-30, Hornero: promoted

Promoted by Hornero: measured on both cores; the ROM reading uninitialised RAM is a bug with nothing to choose, and clearing the seed changes nothing beyond which roll comes out.

### 2026-12-04, Hornero: queued

At taro's request; it waits for an agent free, and for no merge in
particular.

### 2026-12-04, Hornero: taken for Calandria

It touches nothing the running agents do; the three go to one agent, one
after another, so the machine carries no fourth suite.
