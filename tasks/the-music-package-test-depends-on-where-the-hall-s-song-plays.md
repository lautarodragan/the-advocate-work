---
name: "The music package test depends on where the hall's song plays"
description: "With Estro5-1, the hall's theme, played on any other map of the test game, test_music_package.py's two shed cases go red: the shed's package fits whole beside it and the case no longer exercises what it says"
type: test
assignee: hornero
status: todo
status-changed: 2026-11-30T11:14:16-03:00
created: 2026-11-30T09:37:10-03:00
agents: [mulita]
author: mulita
links:
  found-in: [the-move-walking-and-pictures]
---

Seen by Mulita on 2026-11-30, doing
[`the-move-walking-and-pictures`](the-move-walking-and-pictures.md), in the
test game, the-advocate `mulita-move2` from `a79d5543`.

**What is seen**: adding one `PlayBGM` of `Estro5-1` —the hall's theme, map
45— on another map turns two tests of `test-game/tests/test_music_package.py`
red, in both cores:

* `test_the_package_that_did_not_fit_with_another_song_playing_completes`:
  "the shed's package went in whole beside the hall's theme, so the case
  does not exercise the completion";
* `test_the_exit_song_uploads_alone`: "the exit theme was already whole in
  ARAM beside the package: the case does not exercise the upload".

Nothing in the bandstand, the hall or the shed changed: the tests guard
themselves and say they no longer measure what they say.

**How it was measured**: the remembered-song cases of
`test_remembered_place.py` played `Estro4-2` and then `Estro5-1`.

* With them as tester pages on the meadow, at volume 100: red.
* Moved to the yard's director (map 29), at volume 100 and at 70 (the hall
  plays it at 70): red.
* The same yard pages with `Rv540-1` instead of `Estro5-1`: green. That is
  what was committed (`39045062`).
* Before the case existed —the same branch at `e21605f2`, built in its own
  worktree—: green.

**Not looked into**: why a song played on another map changes what fits
beside it in ARAM —whether the converter shares that song's samples across
packages, encodes it differently, or measures its ceiling with the other
use—. Either the tests should not depend on it (pin what fits by their own
content, or say in `test_music_package.py` which songs they rely on being
played nowhere else), or the dependency is a converter behaviour worth
understanding.

To reproduce: on the test game, add a page with `PlayBGM` `Estro5-1` to any
map other than the hall —the yard's director is the quickest—, `just
cartridges`, and `pytest tests/test_music_package.py`.

## Log

### 2026-11-30, Hornero: promoted

Promoted by Hornero: measured by moving the song; a test that depends on an unrelated map's song is test debt, and nothing seen changes.
