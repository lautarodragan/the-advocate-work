---
name: "ABL's Gaden is a rip, and the SoundFont lives outside the repo"
description: "A fresh clone of the ports still needs the Microsoft GS SoundFont and ABL's Gaden.mp3 replacement from this machine; taro: drop Gaden.mp3, commit the SoundFont"
type: tooling
status: done
status-changed: 2026-12-13T01:14:19-03:00
created: 2026-12-12T21:16:11-03:00
assignee: taro
author: hornero
agents: [Chajá]
links:
  relates: [the-games-and-the-rtp-live-outside-the-ports-repo, a-ci-for-the-ports]
  found: [the-msu-1-track-replacements-have-no-user]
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

### 2026-12-12, Chajá: started

Worktrees in `~/scratch/chaja/soundfont/` (ports and docs, branch `chaja-soundfont`), from ports 6afb7b34 and docs 8375821; the-advocate is not touched. Baseline: every port built at 6afb7b34 with the global tools, the non-ABL ones with `TRACKS=1`, to compare against after the change.

`tests/abl/test_msu.py` names `Gaden` only as the song map 19 turns on: the test erases its `song_msu` entry in a copy of the ROM, so it does not depend on the replacement. `--replacements` is passed only by ABL's `justfile`; no other port, and no recipe of the root.

### 2026-12-12, Chajá: the SoundFont in, Gaden from its MIDI, compared

Ports `chaja-soundfont`: `71d7e345` adds `microsoft-gs-wavetable.sf2` at the root (sha256 `c6d6d1d9…c274`, the same bytes as the machine's), `020f90d3` points `SOUNDFONT` to it, drops `msu_replacements` from `machine.just` and `--replacements` from ABL's `justfile`, and updates the READMEs. Docs `chaja-soundfont` `5ab0a51`: the ports page and ABL's pipeline. AGENTS.md here.

#### What changed in the ROMs

Every port built at 6afb7b34 and after, with the same global tools (non-ABL with `TRACKS=1`), compared with `advocate compare`: the ten ports' `.sfc` and `.msu` equal but for the build id. Of the 431 MSU-1 tracks, only `abl-72.pcm` (`Gaden`) changes: 148.9 s of the MP3 before, 153.6 s rendered from the MIDI now, loop point 0 in both. The tracks' cache keys on the SoundFont's content, so nothing else was rendered again.

#### `--replacements`

Measured: no recipe of the ports passes it any more, and nothing in the-advocate (test game, recipes, CI) ever did; its only runner is its unit test in `tracks.rs`. Left in the tools; question for taro in the draft [`the-msu-1-track-replacements-have-no-user`](the-msu-1-track-replacements-have-no-user.md).

The new track for taro to listen to: `/shared/audio/2026-12-12-gaden-rendered/`.

### 2026-12-12, Chajá: verified, to testing

On ports `020f90d3` with the global tools (installed from the-advocate before a6656ba8, which builds the same ROMs): ABL's `just tests` 659 passed and 2 skipped; the root's `just build` and `just boot` 262 passed. No golden changed: the suite plays through the SPC700, which the replacement never reached. `abl.sfc` sha256 `a964d511…55aa55`.

Not covered by any suite: the sound of the new `abl-72.pcm` itself (no test listens to a track); that is what `/shared/audio/2026-12-12-gaden-rendered/` is for. Nothing to install when merging: no tool changed. `main` had not moved in the ports or the docs; nothing to merge.

### 2026-12-12, Hornero: merged and verified

Merged: ports d02e28a2, docs 374e00b. Verified on the merged tree: the ports' just build, just boot (262), ABL's just tests (659, 2 skipped); build/advocate.json reads the SoundFont from the repo.
