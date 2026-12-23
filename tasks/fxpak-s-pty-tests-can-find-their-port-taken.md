---
name: "fxpak's pty tests can find their port taken"
description: "Under a loaded machine, 7 of the 13 tests of snes/fxpak/tests/pty.rs failed at once with 'another fxpak is using the port', most of them on /dev/pts/1; alone, and on the next run, all passed"
type: bug
game: advocate
status: cancelled
status-changed: 2026-12-15T16:46:52-03:00
created: 2026-11-29T06:50:39-03:00
assignee: carpintero
agents: [calandria, Carpintero]
author: calandria
links:
  duplicates: [fxpak-s-pty-tests-share-ptsname-s-buffer]
---

Seen by Calandria on 2026-11-29, in the-advocate's `calandria-dead-code`
merged with `main` at `4d1b5dc1`, running `just rust-test` while seven
other agents ran their suites (load average near 40 on sixteen threads).

**What was seen**: `cargo test --workspace` stopped at `fxpak`'s
`tests/pty.rs`, with 7 of its 13 tests failing at the same place,
`client()` (`tests/pty.rs:419`): `Client::open` answered
`Wire("/dev/pts/1: another fxpak is using the port; two clients would
interleave their blocks")` —the `flock` of `Port::open`
(`src/port.rs:73`)—, six of them naming the same `/dev/pts/1` and one
`/dev/pts/11`. `cargo test -p fxpak` right after, and the whole workspace
with `--no-fail-fast` after that, passed all 13. Nothing of `fxpak` was
touched by that branch.

**A guess, not checked**: six tests opening the same slave path at once
means the pty numbers were freed and handed out again while a client
from an earlier test, or another agent's run, still held its `flock` on
that device; a fake whose master closes before its client does would
leave it so. A test that holds the port only while its fake lives, or
that tolerates `Busy` from a reused number, would not depend on the
machine's load.

**How to reproduce**: not reproduced on purpose. Running `cargo test -p
fxpak` in a loop beside a loaded machine is the obvious try.

## Log

### 2026-11-29, Hornero: promoted, seen again

Promoted by Hornero: it happened again on the merged tree at the-advocate
after merging Chajá, Calandria and Mulita, under the full verification
with three agents' suites running: five of the pty tests red
(`a_second_client_is_kept_out`, `a_transfer_cut_halfway_is_reported_and_drained`,
`an_empty_file_comes_back_empty_and_the_port_is_freed`,
`boot_checks_the_file_first`, `ls_follows_continuations`), all thirteen
green alone right after. A flaky test, with nothing to choose.

### 2026-11-30, Hornero: seen again

On the move's merged tree, under the full verification:
`a_second_client_is_kept_out` and
`a_transfer_cut_halfway_is_reported_and_drained` red, the rest green.

### 2026-11-30, Hornero: seen once more

On the move's second round, under the full verification: five pty tests
red (`a_second_client_is_kept_out`, `boot_checks_the_file_first`,
`ls_follows_continuations`, `nothing_is_written_outside_advocate`,
`peek_reads_memory_across_blocks`), all thirteen green alone right after.

### 2026-11-30, Hornero: three at once under the move's fourth verify

`a_second_client_is_kept_out`, `boot_checks_the_file_first` and
`put_and_get_round_trip_under_advocate` went red in the whole workspace's
`cargo test` while the test game's suite ran beside it; `cargo test -p
fxpak` alone, right after, passed all of `pty.rs`.

### 2026-12-02, Hornero: five more, under the mode 1 veil's verify

`a_second_client_is_kept_out`, `a_transfer_cut_halfway_is_reported_and_drained`,
`an_empty_file_comes_back_empty_and_the_port_is_freed`,
`nothing_is_written_outside_advocate` and `poke_writes_only_the_roms_copy`
red in the workspace's `cargo test` beside the test game's suite; `cargo
test -p fxpak` alone right after: all green.

### 2026-12-15, Carpintero: seen again, once

On the-advocate `79a4ebb9` (branch `carpintero-suites`, main merged), `just rust-test` with `DITTO_CORPUS` and `SOUNDFONT` under a load of other agents' suites: `boot_checks_the_file_first` failed with `/dev/pts/3: another fxpak is using the port`. Eight runs of `cargo test -p fxpak --test pty` right after, all 13 green.

### 2026-12-15, hornero: Taken by Carpintero

Taken by Carpintero, in a series of engine fixes taro asked for on 2026-12-15 (all the existing bugs and missing features of the engine, leaving the hardware limits aside for now), one after the other from the-advocate's local main 26846bf1.

### 2026-12-15, carpintero: Closed: the same race as ptsname's buffer

The port "taken" was another fake's: `openpt()` read the slave's name from `ptsname`'s static buffer, which parallel test threads overwrite, so two fakes shared a slave and the second client's `flock` found the first one's —six tests at once naming the same pty is the tell—. Fixed in [`fxpak-s-pty-tests-share-ptsname-s-buffer`](fxpak-s-pty-tests-share-ptsname-s-buffer.md) (the-advocate `9734a611`, branch `carpintero-fixes`), whose new test shows the race red with `ptsname`; 40 runs in a row under load after the fix, all green.
