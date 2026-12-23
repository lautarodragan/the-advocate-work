---
name: "The battle leaves teleport and escape skills out of the list"
description: "RM2k 2000 lists every skill an actor knows in battle, a teleport or escape one grey; this battle leaves them out, so Zounds' Teleport is not in its party's battle list"
type: bug
status: done
status-changed: 2026-12-16T16:42:10-03:00
created: 2026-10-20T12:13:04-03:00
author: cardon
agents: [Cardón, Tijereta]
links:
  found-in: [battle-offers-skills-that-are-only-for-the-map]
---

Seen by Cardón on 2026-10-20, **reading the code and the data**, with
the-advocate `8f290c39` and the ports `68bf55b`, while fixing
[`battle-offers-skills-that-are-only-for-the-map`](battle-offers-skills-that-are-only-for-the-map.md).
Not run in the ROM nor in the original.

**What RM2k does**, in easyrpg: RM2k 2000's `Window_Skill::CheckInclude`
lists in battle every skill the actor knows, and `Algo::IsSkillUsable`
answers no for a `teleport` or `escape` skill in battle, so it is there,
grey, and A on it buzzes.

**What the port does**: `skill_usable` in `rm2k-snes-battle`'s `rules.rs`
carries only `normal` and `switch` skills, so the converter gives a
teleport or escape one `$FF` in `skill_pair_k` and the battle's list skips
it. Since that task the list greys by `usable_in_battle` —the converter's
`skill_in_battle`, read by `ba_skill_reaches`—, which already answers no
for both types: carrying them would be enough to draw them grey.

**Where it shows**: Zounds' party learns Teleport (skill 30, type
`teleport`) with a `ChangeSkills` on the whole party; once learned, it is
in the original's battle list, grey, and not in the port's. No actor of ABL,
Book of Three or Vampires Dawn knows one, by their learning lists and fixed
`ChangeSkills`.

**What it costs**: the small game of `rm2k-snes-battle`'s tests has a
teleport skill (7) and an escape one (12), so carrying them changes the
stage's answer for that game, whose hashes are the deleted Python's
(`tests/model.rs`): they would be another place where the Python was
wrong, said there like the critical and like `usable_in_battle`.

## Log

### 2026-11-24, Cardón: to todo

Still so at the-advocate `8b069fc2`: `skill_usable` in
`rm2k-snes/battle/src/rules.rs` 93 takes only `normal` and `switch`, while
`usable_in_battle` (104) already answers no for both. Towards RM2k with
nothing to choose: carry them, greyed, as the draft says; the model tests'
hashes move, said there.

### 2026-12-15, hornero: Taken by Tijereta

Taken by Tijereta, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, Tijereta: skill_usable carries the four types

`skill_usable` in `rm2k-snes/battle/src/rules.rs` takes RM2k 2000's four
skill types —normal, teleport, escape, switch—, so the converter gives a
teleport or escape skill a row and the battle lists it; `usable_in_battle`
already answered no for both, so it is drawn grey and A on it stays.
easyrpg's `Window_Skill::CheckInclude` (`src/window_skill.cpp`) returns true
for every skill in a 2000 battle. The screens' `worst_page_pairs` filter,
which repeated the rule by hand, takes the four too.

The map's skills screen walks the same `skill_pair_k`, so a teleport or
escape skill now shows there too, grey: `usable_on_the_map` in `rm2k/rules`
answers no for both, as it did. Before, it was not in either list.

Tests: `a_teleport_or_escape_skill_is_listed_and_never_usable_in_battle` in
`rm2k-snes/battle/tests/map_only_skills.rs`, red before; and in the test
game, two new skills —72 Homeward, teleport; 73 Bolt Hole, escape— that
the arena's Herald teaches Kael next to Recall and Rally, with
`test_recall_is_grey_and_a_does_not_choose_it` asking both grey in his
battle list. Red before on both cores: "Homeward is not in the list once".

### 2026-12-16, tijereta: Verified on the merged tree; to testing

`tijereta-fixes` at `6174d23d`, with the-advocate's local main
`051ba587` merged (`73e4f912`). Run with the branch's tools: `just test`,
`just lint` (rustfmt, clippy, Goombario), the touched crates' tests, `just
test-game` on both cores —1784 passed—, ABL's `just tests` —659 passed—,
every port's `just build` one at a time and the ports' boot tests —269,
one needing `AUDIT_CORE` passed when given it—.

### 2026-12-16, Hornero: Merged and verified

Tijereta's series is merged into main: the-advocate c4dc5f6c, ports 9d9d0ccd. Verified on the merged tree, with Tijereta's, Calandria's and Chajá's branches together, using the merge's tools: cargo fmt; just test; the screens, mapdata, convert, wally and events crate tests; just lint; just test-game on both cores with Carpintero's patched bsnes core (1804 passed); the ports' just build and just boot (269 passed); and ABL's suite (659 passed).

### 2026-12-16, Hornero: Done: taro saw it working

taro played ABL's build of 2026-12-16 (the-advocate c4dc5f6c) and confirmed it in chat:

> Nice. Excepto lo de las cajas antes de primer face, pude ver todo andando bien en ABL
