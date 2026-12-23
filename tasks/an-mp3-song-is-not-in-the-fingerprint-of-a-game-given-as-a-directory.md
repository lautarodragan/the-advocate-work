---
name: "An MP3 song is not in the fingerprint of a game given as a directory"
description: "GAME_EXTENSIONS, the extensions whose files go into a cartridge's fingerprint when GAME_DIR is a directory, lacks mp3 since MP3s in Music/ became songs: changing one does not make the cartridge stale"
type: bug
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-16T17:03:33-03:00
author: mulita
assignee: taro
agents: [Tijereta]
links:
  found-in: [lisa-the-first-what-it-takes-to-port]
  relates: [ib-and-lisa-the-first-become-ports]
---

Seen by Mulita on 2026-12-15 measuring LISA: The First, and read again on
2026-12-16 at the-advocate `c4dc5f6c`; written down while making Ib and
LISA ports (`ib-and-lisa-the-first-become-ports`).

**What is wrong**: `GAME_EXTENSIONS` in
`rm2k-snes/cartridge/src/cartridges.rs` (line 77) is
`["png", "bmp", "xyz", "mid", "wav"]`, and its comment says "the
executable, the `.mp3` and the videos, never" are read, and that "a lookup
that starts accepting another extension adds it here". Since Cardón's
`20044e2f`, merged, an MP3 in `Music/` is a song and its MSU-1 track is
decoded from it, so the lookup reads `.mp3` and the list was not touched.

**What it does**: `Cartridges::game_files` puts into the fingerprint every
file below `GAME_DIR` with one of those extensions. A game given as a
directory —Zounds, or any copy a measurement points `GAME_DIR` at— whose
MP3 changes keeps its cartridge "up to date", with the old track. A game
given as a `.zip`, which is every port but Zounds, is fingerprinted by
the whole `.zip` and is not reached; no port today has an MP3 and a
directory at once.

**The fix**: `mp3` in the list, its comment without "the `.mp3`", and a
test that a changed MP3 makes the cartridge stale. It changes nothing seen or heard.

## Log

### 2026-12-16, Hornero: Promoted to todo

The build has to be redone when any of its inputs changes. The fix only adds an extension, and nothing that is seen or heard changes.

### 2026-12-17, Hornero: Queued: second

taro asked to queue it on 2026-12-17, the order left to Hornero. With a-recording-s-track-is-normalized-to-full-scale, by the same agent, in a commit of its own.

### 2026-12-17, Tijereta: mp3 in the list, with its test

the-advocate, branch `tijereta-level`, 301b76c0: `mp3` in
`GAME_EXTENSIONS` and its comment without it. The test is in
`everything_that_builds_the_rom_is_in_the_fingerprint`: an MP3 in `Music/`
that changes changes the fingerprint. Seen red before.

### 2026-12-17, Tijereta: verified

Merged with main in `tijereta-level`. Run: the rm2k-snes-cartridge crate's
tests, and all that
[`a-recording-s-track-is-normalized-to-full-scale`](a-recording-s-track-is-normalized-to-full-scale.md)
ran, on the same branch. No ROM changes. Only Zounds is a directory, and it
has no MP3, so no port shows the difference.

### 2026-12-17, Hornero: Merged

Merged into main and pushed: the-advocate eb11b58d, docs 6af2e1e4; nothing in the ports. On the merged tree: cargo fmt, just test, the rm2k-snes-audio crate's tests (with the real SoundFont), the cartridge and advocate ones, and just lint, all green. The test game was not run again: Tijereta compared the ports' ROMs and .msu before and after, equal but for the build's id.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
