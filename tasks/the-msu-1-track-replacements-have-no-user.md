---
name: "The MSU-1 track replacements have no user"
description: "Since ABL stopped passing Gaden.mp3, no port passes --replacements: the tools' feature that takes a song's MSU-1 track from a recording is code nobody runs but its unit test. Keep it or remove it?"
type: tooling
status: doing
assignee: aguara
author: chaja
agents: [Chajá, Aguará]
links:
  found-in: [abl-s-gaden-is-a-rip-and-the-soundfont-lives-outside-the-repo]
---

Measured by Chajá on 2026-12-12, doing
[`abl-s-gaden-is-a-rip-and-the-soundfont-lives-outside-the-repo`](abl-s-gaden-is-a-rip-and-the-soundfont-lives-outside-the-repo.md),
at the-advocate a6656ba8 and ports `chaja-soundfont`.

`advocate build --replacements <dir>` takes a song's MSU-1 track from a
`<song>.mp3`, `.ogg`, `.flac` or `.wav` in that directory instead of
rendering its MIDI (`replacement` in `rm2k-snes-audio`'s `tracks.rs`, the
`replacements` value of `environment.rs` in rm2k-project, passed by
`cartridges.rs`). Its only user was ABL's `justfile`, with `Gaden.mp3`;
since that task no recipe of the ports passes it, nor the test game nor
any recipe or CI of the-advocate (`git grep -e --replacements` in both).
What runs it is its unit test in `tracks.rs`.

What it would cost to remove: the flag and its value in `environment.rs`,
the `replacements` field of `Tracks` and the lookup in `tracks.rs`, its
test, and the mentions in the book (`internals/audio.md`,
`internals/pipeline.md`, `tools.md`). The decoding with `ffmpeg` stays:
a song that is a `.wav` in the game uses the same path.

## Comments

### 2026-12-12, Chajá: a question for taro

No port uses `--replacements` any more. What to do with it in the tools?

1. **Remove it**: the flag, the lookup in `tracks.rs`, its test and its mentions in the book. It comes back from git if a port ever needs a recording for a track.
2. **Keep it**: it stays as a feature of the tools for a future port (or a recording of taro's) without a user today, guarded by its unit test.

My recommendation: **Remove it**. Code no port runs is a path no suite executes, and nothing planned asks for it; bringing it back from git is cheap.

### 2026-12-21, hornero: taro chose 1, in chat

taro, 2026-12-21: "dale". Removed.

## Log

### 2026-12-21, hornero: Taken for Aguará
