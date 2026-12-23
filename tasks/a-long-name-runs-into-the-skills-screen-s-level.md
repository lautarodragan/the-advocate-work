---
name: "A long name runs into the skills screen's level"
description: "On the skills screen's status line, \"Bartholomew\" is wider than its cell and its last letter overlaps the \"Lv12\" after it; unknown whether RM2k draws it the same"
type: bug
game: test-game
status: draft
status-changed: 2026-11-30T09:54:05-03:00
created: 2026-11-30T09:54:05-03:00
assignee: hornero
agents: [calandria]
author: calandria
links:
  found-in: [the-move-menu-shop-title-and-saving]
---

Seen by Calandria on 2026-11-30, on the-advocate's `calandria-move2`, in the
test game's golden `skills-bartholomew` (`test_skills_menu.py`): the status
line above Bartholomew's skill list reads "Bartholome" with the "w" under
"Lv12" —the name, 54 px wide, runs past its cell into the level's—.

To see it: the camp's whole party (`play.the_whole_camp`), B, Skill, and A
on Bartholomew; or the golden itself.

Not known: whether RM2k's `Window_SkillStatus` overlaps too —it draws the
name at a fixed x and the level after it, without cutting—, which would
make this faithful. A Blurred Line's names are shorter and never showed
it. The converter's battle already says it cuts "Bartholomew" to
"Bartholo" there (`names-cut` in `degradations.json`).
