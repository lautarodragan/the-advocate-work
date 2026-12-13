---
name: "ABL's Gaden is a rip, and the SoundFont lives outside the repo"
description: "A fresh clone of the ports still needs the Microsoft GS SoundFont and ABL's Gaden.mp3 replacement from this machine; taro: drop Gaden.mp3, commit the SoundFont"
type: tooling
status: doing
assignee: chaja
author: hornero
agents: [Chajá]
links:
  relates: [the-games-and-the-rtp-live-outside-the-ports-repo, a-ci-for-the-ports]
---

After [`the-games-and-the-rtp-live-outside-the-ports-repo`](the-games-and-the-rtp-live-outside-the-ports-repo.md)
a build of the ports still reads two files from outside the repo (Chajá's
list in that task's log): the Microsoft GS Wavetable SoundFont (3.1 MB),
which every port's music is rendered from and its goldens were taken
with, and `Gaden.mp3` (5.7 MB), ABL's one MSU-1 replacement, a rip of
Albert Odyssey's music, passed with `--replacements` from `machine.just`.
taro, on 2026-12-12:

> Dejemos de usar Gaden.mp3 y subamos la soundfont.

What to do:

- **The SoundFont into the ports repo**, at its root beside `rtp.zip`,
  `SOUNDFONT` defaulting to it as `RTP_DIR` does; same bytes (sha256 in the
  commit). Every port's ROMs byte for byte equal before and after
  (`advocate compare`).
- **ABL without `Gaden.mp3`**: no `--replacements` in ABL's build (or none
  by default), so `Gaden` gets its MSU-1 track rendered like every other
  song. What changes in ABL's `.msu` and tracks is said, and any golden or
  test that leaned on the replacement (`tests/abl/test_msu.py` names
  `Gaden`) is looked at; a golden that changes goes in its own commit with
  why. Whether `--replacements` stays in the tools for anyone else is
  measured, not decided here.
- READMEs, `machine.just`'s comment, AGENTS.md (`~/assets/msu`) and the
  book where they name either.

## Log

### 2026-12-12, Hornero: opened and taken for Chajá

Taken for Chajá; from the-advocate a6656ba8, ports 6afb7b34, docs 8375821 (Mulita's import merge, its chain still running).
