---
name: "A heal from the menu rolls on uninitialised RAM"
description: "`sk_heal_use` seeds the battle's randomness with BATTLE_SEED only if BA_SEED is 0, but nothing clears BA_SEED at power-on: snes9x leaves it $5555 and bsnes garbage, so a healing skill used from the menu before any battle rolls differently on each core and console"
type: bug
game: test-game
status: done
status-changed: 2026-12-07T02:46:40-03:00
created: 2026-11-30T09:53:53-03:00
assignee: taro
agents: [calandria]
author: calandria
links:
  found-in: [the-move-menu-shop-title-and-saving]
  found: [just-test-game-with-a-file-runs-the-whole-suite]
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

### 2026-12-04, Calandria: fixed (the-advocate `calandria-timer-heal-xdist`, `b0f106d3` and `b88ef959`)

`git blame` first: the `bne seeded` and its comment are `5507f77b`
("Healing skills from the menu…"), which took the WRAM to start at zero
—"nothing drew from it since the power-on"—; nothing ever cleared
`BA_SEED`. So the intent stands and the reading of zero stays: boot
(`runtime/boot.s`, beside `encounter_boot`) now writes zero to
`BAT_LENGTH + BA_SEED`. Eleven bytes, run once. A battle seeds itself
in `battle_run`, so nothing a battle does changes.

The test: the test game's `test_skills_menu.py` compared the two
`-healed` goldens on snes9x alone, with a comment pointing here; now on
both cores. Red before the fix, on bsnes only (18 and 148 pixels off
snes9x's goldens, and another count on another run: garbage). After it,
snes9x and bsnes give the same image, identical at 15 bits, and it is
not the old golden: the heal rolls from `BATTLE_SEED` and not from
snes9x's $5555. The two goldens move in their own commit, only the
healed numbers, inside RM2k's range: side by side in
`/shared/captures/2026-12-04-heal-seed/`. The file passed three times
in a row on both cores (36 passed each).

ABL's `test_cores.py` was not needed: the test game's `core` fixture
runs every case on both.

### 2026-12-04, Calandria: verified, to testing

The same runs as the timer's
([`the-on-screen-timer-is-expensive-to-draw`](the-on-screen-timer-is-expensive-to-draw.md)),
on the same branch: the whole test game, `just test`, `just lint`, ABL's
suite and the ports' build and boot, green; and after merging `main`
(Mulita's actors, which moved menu goldens), `test_skills_menu.py` again
on both cores, green: the two `-healed` goldens did not move with it.

For taro: a heal from the menu right after turning the console on now
rolls the same on every emulator and on the console; the numbers are
other than before, inside RM2k's range.

### 2026-12-07, Hornero: done

Closed by taro, after the goldens' side by side;
`/shared/captures/2026-12-04-heal-seed/` deleted with it.
