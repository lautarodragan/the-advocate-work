---
name: "ABL's three title-song package cases wait on a title song the test game does not have"
description: "test_music_package.py in ABL keeps three cases 'until the test game's release has a title'; it has had one since 2026-11-29, but no title_music, and no task moves them"
type: test
game: abl
status: todo
status-changed: 2026-12-05T23:39:58-03:00
created: 2026-12-05T23:36:05-03:00
author: calandria
---

Seen by Calandria on 2026-12-05, reviewing
[`the-move-music-and-the-msu-pair`](the-move-music-and-the-msu-pair.md),
on the-advocate `206750ce` and the ports `31bc8e74`.

**What is seen**: `abl/tests/rpgmaker/test_music_package.py` in the ports
keeps `test_the_title_song_has_its_samples_in_aram`,
`test_the_title_song_plays_at_its_level` and
`test_entering_the_game_brings_back_the_map_songs_samples`, and its
docstring says they stay "until the test game's `release` has a title".
Cardón's log in that task says the same: "Once `release` has one, they are
three cases on it with `title_music` in `db/system.json`".

The test game's `release` has had a title since 2026-11-29 (its
`advocate.toml`, the comment above `[cartridges.release]`), but
`test-game/src/db/system.json` has no `title_music` —only `battle_music`
and `battle_end_music`—, so its title is silent and the three cases have
nothing to run on. No open task moves them: the move's tasks are in
`testing` and
[`abl-s-step-to-3-becomes-a-test-game-case`](abl-s-step-to-3-becomes-a-test-game-case.md)
took only the step from 2 to 3.

The docstring's condition is now true and the cases have not moved, so
either the docstring or the test game is out of step.

## Log

### 2026-12-05, Hornero: promoted to todo

The move's own plan: the test game's release gets a title_music and the three cases move to it, ABL's leave. Its golden or audio goes to taro like the move's.
