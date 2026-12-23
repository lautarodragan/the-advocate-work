---
name: "Without the MSU-1 a MIDI's balance follows a recording's curve"
description: "RPG_RT plays a MIDI's balance by moving every channel's pan, and the SPC700 scales the two sides with easyrpg-player's curve for a recording: at 40, the far side drops 6 dB instead of some 4.4, and at 100 it is still 30 dB down instead of off"
type: bug
status: testing
status-changed: 2026-12-19T15:59:03-03:00
created: 2026-12-19T13:46:44-03:00
author: huron
assignee: taro
agents: [Hurón]
links:
  found-in: [with-the-msu-1-a-song-s-balance-is-ignored]
---

Found by Hurón on 2026-12-19, measuring RPG_RT for the MSU-1's tracks;
the-advocate `2dd054ec`.

**What RPG_RT does** with a MIDI, seen with the 2000 runtime under Wine and a
MIDI device that writes down its messages: every channel's pan —the CC10—
moved by twice what the balance is from 50, and held in 0 to 127. At 40, 44
where there was 64.

**What the ROM does** without the MSU-1: `sides`, in rm2k-snes-bytecode's
`level.rs`, lowers the far side 6 dB every 10, which is what easyrpg-player
does with a recording.

**How far apart they are**, worked out with the pan law the stream's own pans
are baked with and not heard: in the middle of the stage, at 40 the far side is
4.4 dB under the near one, and here 6; from 18 or less, and from 82, it is off,
and here it is at most 30 dB down. A channel with a pan of its own goes further
wrong: its pan should move, and it is scaled.

**Who asks for it** with a MIDI: Vampires Dawn's `MW-Battle` at 40, and one
song of A Blurred Line's, `Pretty_Good_Year_2_JW`, at 100. Neither says a pan
of its own, so for both a curve over the two sides could be exact: `side_drops`
is one table.

**What would be done**: that table by the pan law for a song that is a MIDI,
which on the SPC700 is every one, and the recording's stays for the tracks.
Nobody has noticed it by ear.

## Log

### 2026-12-19, huron: written

Not fixed with the MSU-1's: it is the SPC700's, and what is heard is little.

### 2026-12-19, hornero: Promoted, and queued

Promoted by Hornero: measured in RPG_RT itself, and it is one table. It waits for
the merge it was found in.

### 2026-12-19, Hurón: the pan law

**The table** `side_drops` is the pan law the stream's own pans are baked with,
for a channel at 64: the far side over the near one, off from 18 down and 82
up. `sides`, the recording's curve, stays for the tracks. Not a byte of code.

**The near side stays as written**, and the law raises it: 1.7 dB at 40, 3 at
the most. Both songs ask for volume 100, and the mix has no room above that:
`ceilings.rs` leaves each song's peak just under the cap. A Blurred Line also
asks for its own at 60, where there would be room; it was not worth a case.

**How far each song lands** from the MIDI with the pans RPG_RT sends, rendered
by fluidsynth with the ports' SoundFont, fourteen seconds of each:

| song | between its sides: RPG_RT | before | now | the whole song |
|---|---|---|---|---|
| Vampires Dawn's `MW-Battle`, at 40 | 4.4 dB | 6.3 | 4.75 | 1.7 dB softer than it, as before |
| A Blurred Line's `Pretty_Good_Year_2_JW`, at 100 | off, but for the drums | off | off | 3 dB softer, as before |

* The 0.35 dB left in the first is the voices' volumes, small whole numbers the
  gain truncates. The map's sound effects are taken out of the measure.
* **A Blurred Line's sounds the same as before**: 30 dB down already truncated
  to zero. What it lacks is the drums of the far side, which a SoundFont pans on
  its own: a draft,
  [`without-the-msu-1-the-drums-all-sound-in-the-middle`](without-the-msu-1-the-drums-all-sound-in-the-middle.md).

**The tests**, in `test_msu_balances.py`, on both cores: backstage, map 621, the
same song at 50 and at 40 —6.03 dB apart before, 4.4 now—, and the side stage at
10 and at 90, whose far side is off. Red before.

Heard in `/shared/audio/2026-12-19-a-balance-on-the-spc700/`.

**Not covered**: a channel with a pan of its own, which is scaled and not moved;
neither of the two songs has one.

### 2026-12-19, Hurón: verified, to testing

On the-advocate `3f3b7393`, with Cardón's boxes merged, ports `69c98489` and
the book's `386303e`:

* `just lint`, and `just test`: 41;
* `just test-game` with FluidR3: 2,487, on snes9x and bsnes;
* `just rust-test`: 1,586;
* the thirteen builds, `just boot`: 326, and A Blurred Line's suite: 660, its
  `abl.sfc` with md5 `e76f4efc91c36d618d1bdb5b78c4a1df`.

No golden changed. **To install when merging**: `just install advocate`.

### 2026-12-19, hornero: Merged

the-advocate `f31deb27`, with the whole verification green on the merged tree: boot
326, A Blurred Line 660, the test game 26
2487. Not in the builds delivered on 2026-12-19.
