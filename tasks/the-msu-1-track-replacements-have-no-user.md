---
name: "The MSU-1 track replacements have no user"
description: "Since ABL stopped passing Gaden.mp3, no port passes --replacements: the tools' feature that takes a song's MSU-1 track from a recording is code nobody runs but its unit test. Keep it or remove it?"
type: tooling
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-12T21:39:42-03:00
assignee: taro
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

### 2026-12-21, aguara: Removed

Branch `aguara-tidy` in the-advocate, the ports and the docs. Gone: the flag and its value in
`environment.rs`, `replacements` of `Tracks` and its lookup, the mentions in the READMEs, `LAYOUT.md`
and the book, and the one ABL's justfile still had. The project file and `machine.just` said nothing of
it.

Two tests of `tracks.rs` gave their audio through a replacement: the track shared by two worktrees, and
the level a recording keeps. They stay, and take it from the game's `Music/`, the path a game's own
recording goes by.

**Every MSU-1 track is rendered again once**, on the first build with `TRACKS=1`: the source of
`tracks.rs` is in the key of the tracks' cache. The bytes do not depend on what went.

### 2026-12-21, aguara: Verified

The three tasks are one branch, `aguara-tidy`, with one verification, at the-advocate `d27964b5` and the ports `169ee306`:
`just lint` and `just test` (41) green; `just test-game`, 2530 passed, 8 skipped, 1 expected failure; `just boot`, 328
passed; ABL's `just tests`, 660 passed, 2 skipped; and the crate tests of events, convert, audio, cartridge and project.

No ROM changes for this one: of the thirteen ports, the nine without copies or a debug-room change are byte for byte equal. No track was rendered in this verification: the ports' builds go without them. The test game's `release` carries its own, rendered again.

### 2026-12-22, hornero: In main

Merged and pushed, the-advocate `e3cc6e3c`, the ports `04587f54`, with the whole verification green on
the merged tree: `just test` 41, lint, `just boot` 328, ABL 660, the test game 2534, and the crates
rm2k-snes-audio and events.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
