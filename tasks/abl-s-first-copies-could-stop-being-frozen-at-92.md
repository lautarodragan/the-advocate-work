---
name: "ABL's first copies could stop being frozen at 92"
description: "ABL's [music] effect_slots_of_first_copies = 92 freezes the first round of sample copies as taro heard it on 2026-09-26; every other game has 0, which uses the entries the effects really take. Two ROMs without .msu, 92 against 0, for taro to hear what the SPC700's music gains or loses"
type: research
game: abl
status: queued
assignee: Hornero
author: hornero
agents: [Hornero]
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

## Log

- 2026-12-06, Hornero: opened at taro's request; queued behind the
  veil's merge, whose suites are running on the ports.
