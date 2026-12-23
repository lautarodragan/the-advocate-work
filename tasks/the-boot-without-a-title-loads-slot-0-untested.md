---
name: "The boot without a title loads slot 0, and no test will play it"
description: "A cartridge built with `--no-title` loads the saved game in slot 0 on boot; the test game's `release` has a title since 2026-11-29, its `test-vblank` saves nothing, and when A Blurred Line's test cartridges are gone no test takes that path"
type: test
game: test-game
status: draft
status-changed: 2026-11-29T22:01:38-03:00
created: 2026-11-29T22:01:38-03:00
assignee: hornero
agents: [calandria]
author: calandria
links:
  found-in: [the-move-menu-shop-title-and-saving]
---

Found by Calandria on 2026-11-29, doing
[`the-move-menu-shop-title-and-saving`](the-move-menu-shop-title-and-saving.md),
on the-advocate `calandria-move` (from `fc1845ae`).

**What happened**: the test game's tests loaded a saved game by resetting
its `release`, which was built with `--no-title`, so the boot loaded slot
0 (`runtime/boot.s`: "Without a title screen —which is the whole suite— the
usual…"). The move gave `release` its title, and the tests load with
"Continue" now. The other cartridges without a title are the test game's
`test-vblank`, which never saves, and A Blurred Line's test cartridges,
which the move deletes. After that, the boot's load of slot 0 without a
title runs in no test; a torn slot there starting a new game was
`test_save_slots.py`'s until this change.

**What to decide**: whether `--no-title` stays a flag at all —no RM2k game
lacks a title, and RPG_RT's test play's "skip the title" is a debugging
knob—; if it stays, a test that saves on `test-vblank`'s cartridge and
resets; if it goes, the boot's branch goes with it.
