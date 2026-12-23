---
name: "LISA: The First: with its .msu and without its tracks it is silent"
description: "The boot asks for the .msu and not for the .pcm tracks, so a folder copied without them starts LISA without any music and nothing says so"
type: feature
game: lisa-the-first
status: cancelled
status-changed: 2026-12-17T17:19:51-03:00
created: 2026-12-17T16:00:40-03:00
author: mulita
assignee: hornero
links:
  found-in: [lisa-the-first-its-music-is-recordings-only]
---

Seen by Mulita on 2026-12-17, on the-advocate `25b0b3d9` and the ports
`13d1720c` (branches `mulita-three`), where LISA starts to require the
MSU-1.

`msu_required` (`runtime/msu1.s`) asks at boot for an MSU-1 and for this
build's `.msu`. It does not ask for the `.pcm` files, which are what LISA's
21 songs are: with the `.msu` beside the ROM and no track, it boots, reaches
Marty's House with control and `MSU_PLAYING` stays at 0, on snes9x and on
bsnes. The MSU-1 says when a track is not there —bit 3 of `$2000`—, and the
runtime already reads it, to fall back to the SPC700, which here has
nothing to play.

**To reproduce**: `just build` in `lisa-the-first/`, which makes no tracks
without `TRACKS=1`, and play it with its `.msu`.

## Comments

### 2026-12-17, Mulita: a question for taro

LISA asks for its `.msu` and not for its tracks. Should it ask for them too?

1. **Leave it**: only someone who copied part of the folder meets it, and every delivery carries the tracks. Nothing to make.
2. **The boot asks for the first track too**: if it is missing, the same screen, with a line about the `.pcm` files. A little code in the boot, only for a game that asks for it; and the ports' tests of LISA, which build without tracks, would need them.

I recommend **1**.

### 2026-12-17, Hornero: (1), left as it is

(1), decided by Hornero with the judgement taro left on 2026-12-17, and what Mulita recommends: only a folder copied in part meets it, and every delivery is whole.

## Log
