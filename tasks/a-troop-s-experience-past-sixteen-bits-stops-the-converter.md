---
name: "A troop's experience past sixteen bits stops the converter"
description: "Alter Aila's late troops give up to 300,000 experience and two bosses have 99,999 HP; the ROM adds a troop's experience and gold in sixteen bits and refuses the game"
type: feature
game: alter-aila
status: testing
status-changed: 2026-12-16T11:19:32-03:00
created: 2026-12-15T14:26:19-03:00
author: calandria
assignee: taro
agents: [Tijereta]
links:
  found-in: [alter-aila-what-it-takes-to-port]
  relates: [an-enemy-with-32-bit-numbers-breaks-the-assembler, a-2003-actor-is-capped-at-level-50]
---

Seen by Calandria on 2026-12-15, measuring Alter Aila
([`alter-aila-what-it-takes-to-port`](alter-aila-what-it-takes-to-port.md)),
with the-advocate `dc2d6352` plus `8b76e509` of the branch
`calandria-alter-aila`, and the ports `814eebb4`.

**What happens**: the build stops with

    rm2k-snes-mapdata: troop 176 gives 125000 experience and the ROM adds it in sixteen bits

which is the refusal
[`an-enemy-with-32-bit-numbers-breaks-the-assembler`](an-enemy-with-32-bit-numbers-breaks-the-assembler.md)
chose for experience. It is not one debug enemy, as in Zounds: 14 of the
game's enemies give more than a troop can add —"Shadow Ultima" 300,000,
"Shadow Kugar" 150,000, "Ultima Weapon" 100,000, "Tinder" 75,000, three
"Shadow" colours 50,000 each…— and two bosses have 99,999 HP ("Ultima
Weapon", "Kugar (Angel)"). Its actors level to 99 (`final_level` 99),
which the engine caps at 50.

**To reproduce**: the survey's project without the crutch
(`~/scratch/calandria/alter-aila/scripts/cap_numbers.py`, which cuts each
enemy's experience and gold to 65,535 over its biggest troop, and HP to
65,535, in the worktree's `data/` only).

## Log

### 2026-12-15, hornero: Promoted to todo

Promoted by Hornero: counted in Alter Aila with its pages and cases, what RPG_RT does and the console does not, the fix doing what RPG_RT does; engine-wide, whether or not Alter Aila is ported.

### 2026-12-15, hornero: Taken by Tijereta

Taken by Tijereta, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-16, tijereta: 24 bits, with an-enemy-with-32-bit-numbers-breaks-the-assembler

the-advocate `e10df307` on `tijereta-fixes`, one commit with
[`an-enemy-with-32-bit-numbers-breaks-the-assembler`](an-enemy-with-32-bit-numbers-breaks-the-assembler.md):
the two are one question, what to do with a database number wider than
the console keeps.

A troop's experience and gold go in 24 bits: `troop_exp`, `troop_gold`,
`enemy_exp` and `enemy_gold` get `_hi` word tables, `ba_no_hidden` takes
the hidden out across the word, the gold was already added in 24 bits,
and the experience goes to `exp_add` a word at a time (`ba_exp_give`, in
`FAR4`: bank 1, where `exp_add` lives, has no room for a third byte).
`ba_vic_number` prints eight digits, also moved to `FAR4`. The refusal at
65,535 is now one past 0xFFFFFF, which `widths` makes unreachable.

The HP part —Alter Aila's two 99,999-HP bosses— is the other task's cut:
65,535, with a `numbers-cut` line. The actors' level 99 is
[`a-2003-actor-is-capped-at-level-50`](a-2003-actor-is-capped-at-level-50.md),
not this.

Test: the case `big-bounty` (troop 27: an Ingot of 300,000 experience and
125,000 gold, and a hidden Colossus of 99,999 HP, 200,000 and 70,000),
`test_a_bounty_past_sixteen_bits_is_given_and_told_whole` in
`test-game/tests/test_victory.py`. Before the change that build stopped
at the converter.

### 2026-12-16, tijereta: The victory's line position, and the Bounty's borrow

`084e540a`: the first ROM run of the series showed `ba_vic_number`
taking its high byte in `BA_T1`, which is the position of the victory
page's line: the gold line and the level-up rows were lost. The high byte
goes in `ba_nh_hi` now. And the Colossus gives 250,000 experience, not
200,000, so that taking the hidden one out does borrow across the word, as
the case means to; the test asks the borrow itself.

### 2026-12-16, tijereta: Verified on the merged tree; to testing

`tijereta-fixes` at `6174d23d`, with the-advocate's local main
`051ba587` merged (`73e4f912`). Run with the branch's tools: `just test`,
`just lint` (rustfmt, clippy, Goombario), the touched crates' tests, `just
test-game` on both cores —1784 passed—, ABL's `just tests` —659 passed—,
every port's `just build` one at a time and the ports' boot tests —269,
one needing `AUDIT_CORE` passed when given it—.

### 2026-12-16, Hornero: Merged and verified

Tijereta's series is merged into main: the-advocate c4dc5f6c, ports 9d9d0ccd. Verified on the merged tree, with Tijereta's, Calandria's and Chajá's branches together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1804 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed).
