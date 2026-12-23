---
name: "Unterwegs in Düsterburg: the music's sounds pass one bank"
description: "The game's songs ask for 12,814 sounds —76,884 B of six-byte records— and the table the 65816 reads in the music's interrupt lives in one 64 KB bank: \"the music's sounds go over one bank\" stops the whole build"
type: feature
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-19T09:57:02-03:00
created: 2026-12-16T10:14:19-03:00
author: chaja
agents: [Chajá]
assignee: taro
links:
  found-in: [unterwegs-in-dusterburg-what-it-takes-to-port]
  relates: [music-sounds-in-more-than-one-bank]
---

Found by Chajá on 2026-12-15 measuring what porting Unterwegs in Düsterburg
1.3 (English) would take.

**What is seen**: once every map stop is out of the way, the build stops
with

    rm2k-snes-audio: the music's sounds go over one bank: 76884 B

and nothing is built. The game has 333 MIDIs (the most of any game
measured), and a song's "sound" is each distinct pitch, sample and
envelope its notes ask for, six bytes each in `music_sounds`.

**Where**: `rm2k-snes/rm2k-snes-audio/src/emit.rs`, after "And the music's
sounds": every song's sounds in one table, indexed with a 16-bit X from
`MUS_BASE` in `runtime/music.s` —`lda f:music_sounds + k, x` in the
interrupt that plays the notes—. The limit was 32 KB until 2026-10-11,
when Vampires Dawn reached it with 41,118 B, and became the bank's 64 KB.

**What could be done**: a bank per song, or per group of songs —a bank
byte beside `MUS_BASE`, read with a long indirect, or two tables and a
bit of the base choosing one—, in the interrupt's hot path; or fewer
records, sharing the ones every song repeats. Neither is small, so the
survey did not do it.
[`music-sounds-in-more-than-one-bank`](music-sounds-in-more-than-one-bank.md)
raised the ceiling to the bank in 2026-10 and left the split "for when a
game goes past 64 KB", with how: `note_sound` keeps the voice's register
in Y, so an `lda [dp], y` needs Y saved, or the DBR changed. This is that
game.

**How the survey went past it**: in a retouched copy of the game in its
scratch, the 23 MIDIs with the most distinct notes, none on the first
maps, were replaced with `Inn1.mid`, and that copy was the `GAME_DIR` of
the measured build (18 brought it to 65,724 B, still 188 over). Those songs
are not heard in that build.

**How to reproduce**: the-advocate `5d96b882` on `chaja-uid`, the ports'
`chaja-uid`, `just build` in `unterwegs-in-dusterburg/` with the game as
it comes.

## Log

### 2026-12-19, Chajá: Fixed: cut by columns

Fixed on the-advocate `chaja-uid-stops`, "The music's sounds in three tables, a word each", and not by songs as [`music-sounds-in-more-than-one-bank`](music-sounds-in-more-than-one-bank.md) had it: one index in words reads the three, so a bank each holds 32,768 sounds where one of six-byte records held 10,922, and the interrupt does one addition less instead of changing its data bank. This game as it comes, with no song replaced, asks for 15,259. Seen red in `rm2k-snes-audio`'s tests.
