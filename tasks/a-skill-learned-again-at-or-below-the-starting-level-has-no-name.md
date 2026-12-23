---
name: "A skill learned again at or below the starting level has no name in the level-up message"
description: "The level-up message of ChangeLevel or ChangeExp says \" learned!\" with no skill name when the skill is one the actor's table teaches at or below its starting level —forgotten, the level dropped, and the level raised again—: the converter only carries the names of skills taught past the starting level, which is all a victory can teach"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-11-30T08:51:01-03:00
assignee: taro
agents: [tijereta, Mulita]
author: tijereta
links:
  found-in: [the-move-events-and-commands]
---

Seen by Tijereta on 2026-11-30, with the-advocate `tijereta-move2` (from
`a79d5543`), in the test game's `release`, snes9x, moving
`test_event_experience.py`.

**What is seen**: a page that makes Kael —actor 7, starting at level 5,
whose table teaches Weaken at 3— forget Weaken with `ChangeSkills`, drops
him to level 1 with `ChangeExp` and raises him two levels with
`ChangeLevel` and its message shows two lines, "Kael  3 reached!" and
" learned!": the second without "Weaken". RM2k's `LearnLevelSkills` teaches
Weaken again, and its line says it. The skill itself is learned: only its
name is missing.

**Why**: `taught` in `rm2k-snes/battle/src/model.rs` keeps the skills an
actor's table teaches **past its starting level** —"whose whole name the
victory says"—, and `skill_pair_learns_txt` in
`rm2k-snes/mapdata/src/emit.rs` gives $FFFF to every other pair, which
`runtime/level.s` writes as no name. That is right for a victory, which
only goes up from where the actor is; `ChangeLevel` and `ChangeExp` can
take an actor below its start and back.

**To reproduce**: the test game's `level-with-message` case as it was
first written in `tijereta-move2` —`ChangeSkills [1, 7, 1, 0, 9]`,
`ChangeExp [1, 7, 1, 0, 999999, 0]`, `ChangeLevel [1, 7, 0, 0, 2, 1]`—
and `test_event_experience.py`'s `pages`. The test went to Mira and
Firestorm, at 9, which is taught past her start.

How likely a game is to do it: a skill has to be forgotten, or the level
dropped below where it is taught and the skill forgotten; a debug room
that sets levels could. Fixing it is carrying the name of every pair that
`ChangeLevel` or `ChangeExp` can reach, at a few bytes of text each, when
some page uses those commands with a message.

## Log

### 2026-11-30, Hornero: promoted

Promoted by Hornero: verified with its case; the level-up line naming the skill is what RM2k shows, a fix towards RM2k with nothing to choose.

### 2026-12-15, hornero: Taken by Mulita

Taken by Mulita, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, mulita: Every skill learned past level 1 carries its name

the-advocate `a92241dc` on `mulita-fixes` (from `26846bf1`).

easyrpg's `ChangeLevel` calls `LearnLevelSkills(old + 1, new)`, and that
names every skill it learns, including one forgotten on the way down. The
battle model's `taught` held only the skills past the starting level. It
now holds every skill learned at level 2 or above. The victory's line
check keeps the old set, as `taught_in_victory`.

Test: `test_a_skill_learned_again_below_the_start_is_named`, on case
`level-relearned`, which ends as the other experience cases do,
setting variable 2311 to 9. Kael forgets Weaken, drops to level 1
and climbs two levels. It was red before this, with
`['Kael  3 reached!', ' learned!']`.

### 2026-12-16, Hornero: Merged and verified

Mulita's series is merged into main: the-advocate d037a8b3, ports 138dd61b. Verified on the merged tree, together with Carpintero's series, with the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores, with Carpintero's patched bsnes core (1752 passed; one bsnes flake, the-name-box-and-items-screen-test-is-flaky-in-bsnes, which passed alone four times); the ports' just build and just boot (269 passed); and ABL's suite (659 passed). The book's divergence on a 2003 game's battle commands now describes each actor's own list.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
