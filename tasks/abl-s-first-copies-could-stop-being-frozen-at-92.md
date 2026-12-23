---
name: "ABL's first copies could stop being frozen at 92"
description: "ABL's [music] effect_slots_of_first_copies = 92 freezes the first round of sample copies as taro heard it on 2026-09-26; every other game has 0, which uses the entries the effects really take. Two ROMs without .msu, 92 against 0, for taro to hear what the SPC700's music gains or loses"
type: research
game: abl
status: done
status-changed: 2026-12-06T23:48:31-03:00
created: 2026-12-06T02:20:19-03:00
assignee: taro
author: hornero
agents: [Hornero]
links:
  relates: [every-audio-package-at-its-own-quality-in-the-msu, the-bank-s-copies-become-versions-from-the-rom]
---

Opened by Hornero on 2026-12-06 at taro's request, at the-advocate
`4f121c77` and the ports `9c7c1bca`.

**What there is**: in ABL's `advocate.toml`, `[music]
effect_slots_of_first_copies = 92`. The SPC700's sample directory has 255
entries, shared by the music's instruments and the sound effects; a
**copy** is an instrument duplicated for the songs of one package, so the
rest stop paying the rate the tightest package allows. `bank::copies`, in
`rm2k-snes-audio/src/bank.rs` of the-advocate, makes them in two rounds:
the first, worst first, until the directory is full leaving `usual`
entries for the effects; the second, with the entries the effects did not
take, only copies that lower no (song, key). `usual` is the number of
effects capped by this key, and never below the entries they really take
(`compile.rs`).

92 is what the effects took in `release` on 2026-09-26, when each had its
own entry: the first round taro listened to. Counting effects instead
made each new one take a copy away from it even when it took no entry
—Flash1 in 13 and Earth4 in 21 lowered a step of `bubstix` from 19.3 to
13.9 kHz on 2026-09-27—. Every other port has 0.

**It only matters without MSU-1**: with the `.msu` and its tracks the
music plays from the PCM and the effects come from the `.msu` at their
own rates.

**What to do**: once the veil's suites are done, build ABL's cartridge
twice in a worktree of the ports, with 92 and with 0, and leave both
ROMs without `.msu` in `/shared/audio/`, with which songs and keys change
rate between them, for taro to hear. What taro decides is theirs: keep
92, or 0 like the other games.

## Comments

### 2026-12-06, Hornero: a question for taro

Two ROMs to hear in `/shared/audio/2026-12-06-abl-first-copies-92-vs-36/`, without .msu: 92 (today) and 36 (the lowest that fits; 0 runs out of far RAM by 19 bytes). On paper 92 is better: the mean rate drops from 15.6 to 14.6 kHz with 36, many 22 kHz notes fall to 10-11, while the gains are mostly 8-10 kHz notes going to 10-16. Options: (1) keep 92, and rewrite its comment in advocate.toml so it says what it does; (2) a lower value, if what you hear says otherwise. Recommendation: (1), unless your ears disagree with the numbers.

## Log

- 2026-12-06, Hornero: opened at taro's request; queued behind the
  veil's merge, whose suites are running on the ports.
- 2026-12-06, Hornero: built `release` in two worktrees of the ports at
  `9c7c1bca`, with the-advocate `4f121c77`. **0 does not link**: it makes
  28 more copies (SAMPLES_N 227 against 199), `FAR_ARAM_OF` and
  `FAR_WANTS` in `runtime/audio_package.s` take 3 bytes of far RAM each,
  and `SWITCHES` overflows `FARRAM` by 19 bytes. A bisection over the
  value found 36 the lowest that links (35 overflows by 1). Compared
  92 and 36 from each build's `audio.json`, the rate of every (song,
  key): of 970, 362 go up, 295 down, 313 stay; the mean goes from 15.6
  to 14.6 kHz. The first round, worst first, lifts 8-10 kHz notes; but
  the entries it takes are the ones the second round used to lift many
  keys to 22 kHz, which fall to 10-11. Both ROMs, without `.msu`, and
  the list in `/shared/audio/2026-12-06-abl-first-copies-92-vs-36/`.
- 2026-12-06, Hornero: taro, on the measurement: "imagino que no querré
  eliminar este feature. Pero no me resulta particularmente intuitivo."
  Whatever value stays, the key's name and its comment tell its history
  —"the effects' slots"— rather than what it does today: where the first
  round of copies stops, which is how many entries are left to the
  second. Proposed: rename it (e.g. `first_copies_stop_at`) and rewrite
  the comment in `advocate.toml` and in `game.rs`/`bank.rs` with what a
  package, a copy and the two rounds are.

- 2026-12-06, Hornero: the rename to `first_copies_stop_at` is dropped:
  at taro's word the N itself is to go, in
  [`the-bank-s-copies-become-versions-from-the-rom`](the-bank-s-copies-become-versions-from-the-rom.md).
  92 against 36 by ear is still worth hearing, as what today's bank does.

### 2026-12-06, Hornero: done

Closed by taro. The value stays 92; with ABL's `.msu` the packages' own
versions play instead of the bank, so 92 against 36 matters only for the
`.sfc` alone, and the N itself is to go in
[`the-bank-s-copies-become-versions-from-the-rom`](the-bank-s-copies-become-versions-from-the-rom.md).
