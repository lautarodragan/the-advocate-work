---
name: "A sound effect's voice gets garbage registers back"
description: "When an MSU-1 sound effect ends on a voice the song never played, `se_extras_before` writes that voice's eight DSP registers from `MUS_SHADOW`, which for it still holds whatever the WRAM held: garbage sent to a keyed-off voice, inaudible, and different between bsnes and snes9x"
type: refactor
status: draft
status-changed: 2026-12-08T06:28:18-03:00
created: 2026-12-08T06:28:18-03:00
author: aguara
agents: [Aguará]
links:
  found-in: [the-pitch-versions-test-sees-pitches-past-14-bits-on-bsnes]
---

Found by Aguará on 2026-12-08 reading the-advocate `d5f62523`, doing
[`the-pitch-versions-test-sees-pitches-past-14-bits-on-bsnes`](the-pitch-versions-test-sees-pitches-past-14-bits-on-bsnes.md).
Read in the code, not reproduced: no test looks at the DSP's registers of
a silent voice.

`MUS_SHADOW` (`runtime/far_ram.s`) is never zeroed, on purpose: a voice's
first note in a song writes its registers without looking at the cache
(`first_note`, `mus_write` in `runtime/music.s`), and `MUS_VIEWS` says which
voices have had one. Everything that reads the shadow for the music looks
at `MUS_VIEWS` first —`voices_refresh`— or comes after a note.

`se_extras_before` (`runtime/msu_effects.s`) does not: when a sound effect
on voices 0 to 5 ends, it gives the voice back its eight registers from the
shadow, whether or not the song ever played it. On one it did not, that is
VOL, PITCH, SRCN, ADSR and GAIN out of uninitialised WRAM —garbage on
bsnes and on a console, zeros on snes9x—.

Why it is a draft and not a bug: the voice is keyed off by then —the
effect's end wrote its KOF, and the music's KOF is restored without
keying it on—, so its envelope is at zero and nothing sounds; the song's
first note on it rewrites all of them. The fix, if wanted, is skipping the
voices not in `MUS_VIEWS` there, which costs a few bytes and cycles in the
IRQ for nothing heard; or zeroing `MUS_SHADOW` in `music_clear`, so the
two cores agree on what the DSP holds.
