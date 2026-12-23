---
name: "A recording asked for below volume 100 plays louder than in RM2k"
description: "The ROM takes every song's volume as a MIDI's, squared; a WAV or an MP3 goes by DirectSound's curve, which at 70 is 4 dB lower and at 50 is 5.5 dB lower. 96 of LISA's 145 asks are below 100"
type: bug
game: lisa-the-first
status: draft
status-changed: 2026-12-17T04:54:39-03:00
created: 2026-12-17T04:54:39-03:00
author: tijereta
agents: [Tijereta]
links:
  found-in: [a-recording-s-track-is-normalized-to-full-scale]
---

Seen by Tijereta on 2026-12-17, at the-advocate `84ceecdd` and the ports
`04c7ab02`, checking what the ROM does with a recording's level once its
track is no longer normalized. By reading and by counting, not by ear.

`Level::new` (`rm2k-snes/bytecode/src/level.rs`) turns the volume a song is
asked for at into `(v / 100)²`, which is what easyrpg-player does with a
MIDI —the CC7 scaled—; its comment says "the games' songs are all MIDI".
They are not since the WAVs and the MP3s have their MSU-1 tracks. For
anything that is not a MIDI easyrpg uses `AdjustVolume`
(`audio_decoder_base.cpp`), which its comment calls RPG_RT's, DirectSound's:
35 dB from 0 to 100, straight in dB.

| volume | the ROM | easyrpg, a recording | the ROM is louder by |
|---|---|---|---|
| 90 | -1.8 dB | -3.5 dB | 1.7 dB |
| 80 | -3.9 dB | -7.0 dB | 3.1 dB |
| 70 | -6.2 dB | -10.5 dB | 4.3 dB |
| 60 | -8.9 dB | -14.0 dB | 5.1 dB |
| 50 | -12.0 dB | -17.5 dB | 5.5 dB |
| 40 | -15.9 dB | -21.0 dB | 5.1 dB |
| 20 | -28.0 dB | -28.0 dB | 0 |

At 100, the same. Who asks for a recording below 100, counted in each
port's `data/` —`PlayBGM`, `ChangeSystemBGM`, a map's own and the system's
songs, whether or not the cartridge carries them—: **LISA, 96 of 145**
(`se-torrent` at 70, 38 times, and at 40, 23); Ib, 22 of 148; The Way, 4 of
6; Desert Nightmare, 2 of 65; Sunset Over Imdahl, 2 of 3; The Book of
Three, its one; A Blurred Line, 14 of 16 (`nightbg`, the night forest's, 9
times at 40). Vampires Dawn, Zounds and Dooms 2, none.

**The fix**: the other curve when the song's track comes from a recording.
`Level` is computed in the event compiler —`PlayBGM`, `ChangeSystemBGM`, the
system's songs— and in the music's stage —the maps' own songs and the
title's—, and neither asks where a song comes from. A song that is
both a WAV and a MIDI has one level for two paths: the SPC700 plays the MIDI,
the MSU-1 the WAV.

**To check first**: the curve on RPG_RT itself. A WAV plays under Wine, so a
`PlayBGM` at 50 can be recorded and measured.

## Log
