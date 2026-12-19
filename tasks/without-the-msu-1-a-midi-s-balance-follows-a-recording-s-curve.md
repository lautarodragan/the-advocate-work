---
name: "Without the MSU-1 a MIDI's balance follows a recording's curve"
description: "RPG_RT plays a MIDI's balance by moving every channel's pan, and the SPC700 scales the two sides with easyrpg-player's curve for a recording: at 40, the far side drops 6 dB instead of some 4.4, and at 100 it is still 30 dB down instead of off"
type: bug
status: doing
author: huron
assignee: huron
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
