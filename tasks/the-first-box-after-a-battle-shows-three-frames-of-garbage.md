---
name: "The first box after a battle shows three frames of garbage"
description: "The message window opens over the map with what the battle left in its text tiles: red and white noise in the lines below the first, one line less each frame, for three frames"
type: bug
status: doing
author: hornero
assignee: cardon
agents: [Hornero, Cardón]
game: abl
links:
  relates: [an-msu-1-video-player-tried-on-ib-s-storybook]
---

Seen by Hornero in a frame of the clip Aguará recorded for the MSU-1's video, and reproduced on
A Blurred Line built from the-advocate `d1584d06`: the playthrough's `tangle` play
(`test_playthrough_tangle_golden`), recorded field by field in snes9x with
`abl/experiments/msu-video/record.py` of the ports.

![The six fields from 3658 to 3663](images/the-first-box-after-a-battle-shows-three-frames-of-garbage/six-fields.png)

After the battle, the guards' "Bring us up!" opens at field 3660 with three lines of noise; 3661
has two, 3662 one, and 3663 is clean. It looks like the text's tiles being blanked one line a frame
with the window already up; that is a reading of the picture, not of the code.

**What to find out**: whether it is every first box after a battle, and whether anything else that
reloads the VRAM —a map, a big picture, the menu, the shop— leaves the same; since when. A golden
taken with the text already written does not see it.

**What it has to do**: no frame shows the window with tiles that are not its own. RM2k opens it empty.

## Log

### 2026-12-22, hornero: opened

Verified, and towards RM2k with nothing to choose: taken without asking.
