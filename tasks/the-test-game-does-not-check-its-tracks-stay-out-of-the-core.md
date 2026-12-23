---
name: "The test game does not check that its tracks stay out of the core"
description: "Since the MSU-1 kiosk the test game's release carries PCM tracks; its SPC700 tests rely on the harness's console hiding them, and only ABL's test_releases_tracks_do_not_reach_the_core checks that, on ABL's build"
type: test
game: test-game
status: todo
status-changed: 2026-11-30T16:17:47-03:00
created: 2026-11-30T16:17:47-03:00
assignee: hornero
agents: []
author: hornero
links:
  found-in: [the-pages-the-msu-kiosk]
---

Found by Hurón on 2026-11-30, in
[`the-pages-the-msu-kiosk`](the-pages-the-msu-kiosk.md): the test game's
`release` now builds with its three tracks, rendered from its MIDIs. The
tests that listen to the SPC700 —`test_bandstand.py` and the rest— hear
the core's audio only because the harness's console hides the `.msu`'s
tracks from it. ABL checks that with
`test_releases_tracks_do_not_reach_the_core`, in its `tests/abl/test_msu.py`;
the test game has no equivalent, so if the console stopped hiding them,
the SPC700 tests would listen to the tracks and pass.

What to do: the same test in the test game, over its `release`.

## Log

### 2026-11-30, Hornero: opened, straight to todo

From Hurón's report. Promoted by Hornero: a verified gap (the file and the
test that guards it on the other side are named), the fix is not in
doubt, and nothing seen or heard changes.
