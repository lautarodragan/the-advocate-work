---
name: "An MSU-1 video player, tried on Ib's storybook"
description: "PlayMovie streamed from the .msu: frames by DMA from the data port, the sound as its MSU-1 track. taro wants to try what the MSU-1 can do with video; without the MSU-1 a movie stays skipped, or its port's own rebuild"
type: research
status: testing
status-changed: 2026-12-22T04:28:06-03:00
created: 2026-12-22T00:38:58-03:00
assignee: taro
author: hornero
agents: [Hornero, Aguará]
links:
  relates: [ib-the-storybook-s-movie, a-big-dma-from-the-msu-1-data-port-is-unverified-on-the-fx-pak, the-first-box-after-a-battle-shows-three-frames-of-garbage]
  found: [playmovie-plays-the-movie-from-the-msu]
---

taro, in chat, 2026-12-22, on Dooms 2's movie:

> hmm salteémosla sin msu, pero me gustaría experimentar con el msu y su capacidad de reproducir video. es un buen caso para ponerlo a prueba, no?

**What it is tried on**: Ib's `book_1.avi`, 86 seconds, 320x240 at 29.97 frames a second with sound.
It is already in the ports, its rebuild from stills is there to compare with, and it can be looked at
frame by frame by whoever works on it. Dooms 2's, two and a half minutes, waits: whether it plays is
its port's choice, once there is a player.

**What it would take**, counted and not measured:

* A vblank takes some 6 KB by DMA. With the screen black above and below the picture there are more
  lines to send in: a picture of 160 lines leaves some 100, about 16 KB a frame of the console.
* 192x144 at 4 bits, RM2k's 4:3, is 13.8 KB: two buffers fit in VRAM, and each takes one or two of the
  console's frames, so 15 a second is comfortable and 30 may be reached. 86 seconds at 15 are some
  18 MB of `.msu`.
* Colours: seven palettes of fifteen a frame, chosen by Adeleine frame by frame, 210 bytes more; how
  much they flicker from one frame to the next is what has to be looked at.

**What to find out**: the size and the rate it holds, in the emulators with the MSU-1 and, by taro, on
the FX Pak, where a big DMA from the data port has never been tried; how it keeps with its track; how
long the converter takes; what the runtime weighs, and that a game without movies pays nothing.

## Comments

### 2026-12-22, hornero: taro: Ib's hardly moves

taro, 2026-12-22:

> Mi preferencia por convertir la de Dooms es porque es un video, imposible de lograr con ShowPicture, mientras que, sospecho, el video de Ib no va a estar muy lejos del armado casero con ShowPicture. Pero me parece bien el orden que proponés: empezamos por el de Ib, y, si anda bien, luego podemos probar el de Dooms.

True: 76 stills say nothing of how the colours hold from one frame to the next, nor whether the
player keeps up when every frame changes whole. So the measurement has a second clip that moves all
the time: a recording of one of our own ports being played, scrolling and in battle. Ib's says
whether the picture, the sound and the length hold.

### 2026-12-22, Aguará: a question for taro

Our player holds 224x144 at thirty a second in every emulator, and up to 256x144. **First, please play
the three clips on the FX Pak**: `/shared/captures/2026-12-22-msu-1-video/`, its `README.md` says what to look
at. If they hold there, `PlayMovie` can go in the tools, and what is left to decide is who decodes the
movie. Ib's is Cinepak in an `.avi`; Dooms 2's says `.avi` and is
a Windows Media file, WMV2.

1. **ffmpeg**: the program, as the tracks already use it for a game's MP3s and WAVs. Reads both movies
   and any other; nothing new to install or audit. Only a game with a movie to convert needs it. It is one
   more thing done by a process of someone else's.
2. **A decoder of ours**: Cinepak and AVI in Rust, a small and old format. No process, and tests of our own;
   but it reads Ib's and not Dooms 2's, whose format is not one to write.
3. **Not in the tools**: the player stays an experiment, Ib keeps its storybook made of pictures, and
   Dooms 2 its movie skipped.

I recommend **1**: it is already there for the sound, and it is the only one that reads the movie you
wanted this for.

### 2026-12-22, hornero: taro: ffmpeg

taro, 2026-12-22:

> ffmpeg me parece perfecto. Leí muy por arriba, pero si lo necesitamos para convertir video, me parece perfecto usarlo.

The first option. Putting the player in the tools is
[`playmovie-plays-the-movie-from-the-msu`](playmovie-plays-the-movie-from-the-msu.md), in `todo`.

## Log

### 2026-12-22, Hornero: opened, queued

Behind what runs now: the machine is full.

### 2026-12-22, hornero: A video that does it, on the FX Pak

taro left a hack of a commercial SNES game with an MSU-1 opening video, from zeldix.net, and has
played it on the FX Pak, where it runs perfectly, in Mesen and in Mednafen's faust module. It is not
ours: nothing of it goes in any repository, and what is taken from it is what its files measure.

* The picture: **224x144**, black around it, some 250 colours on a frame: the whole of an 8-bit
  background's palette.
* The `.msu`: 210,792,197 bytes, and its first word says **6,384 frames**. Its track lasts 212.98
  seconds: **29.97 frames a second**, and some 33 KB a frame, what 504 tiles of 8 bits and 256
  colours weigh (32,768) and little more.
* So the FX Pak reads **967 KB a second** from the data port with a track playing, for three and a
  half minutes.

What was counted when this was opened, 192x144 with 105 colours at 15 a second, is well under that:
the thing to aim at is 224x144, 8 bits, 30 a second. Ib's 86 seconds would be some 85 MB. Each
frame is sent in the black lines of two of the console's; how its player orders it is not known, and
is ours to work out.

### 2026-12-22, hornero: taken for Aguará

Launched with Aguará, who made the MSU-1's DMA test ROM. What is asked is the measured limit and a prototype in a branch, not the final feature: whether the converter may depend on a decoder is taro's.

### 2026-12-22, Aguará: a player that holds the target, in every emulator

In the ports, branch `aguara-video`, `abl/experiments/msu-video/`: the ROM (`video.s`), what builds
it, the colours and the measuring. The tools and the runtime are not touched.

![A Blurred Line played back as a video, 224x144 at thirty a second](images/an-msu-1-video-player-tried-on-ib-s-storybook/abl-on-the-console.png)

#### How a picture goes up

A picture lasts two fields and goes up in two parts, each while there is no picture being drawn: from
the line under it to the line above it. The first part goes to a place that is not on the screen; the
second can go **over the picture that was there**, because the screen is off until the new one is
whole. So VRAM holds a picture and a half and not two: at 224x144 two would leave 1 KB, less than one
tilemap. The palette goes in the same gap as the second part; the tilemaps are two, never change and
cost nothing: a write to `BG1SC` swaps them.

Lines used, of the ones without picture, the most in any field:

| | black lines | first part | second part and palette |
|---|---|---|---|
| 192x160, Ib | 102 | 96 | 99 |
| 224x144, the target | 118 | 100 | 104 |
| 256x144 | 118 | 114 | 117 |

The palette is some three of those lines.

#### What fits, and what breaks first

| pictures a second | largest | what breaks first |
|---|---|---|
| 60 | 224x104, 176x120 | the lines |
| 30 | **256x144**, 224x144, 192x160 | the lines |
| 20 | 224x160, 192x184 | VRAM in the wide ones, the lines in the narrow |

224x104 at 60, 256x144 at 30, 224x160 and 192x184 at 20 were built and played; the others are the same
sum. Slower than 20 gains almost nothing: VRAM is full. All at 8 bits, 255 colours a picture and black.

#### What was measured

Three clips: Ib's movie whole at 192x160 —the console's pixels are wide, and that is nearly its 4:3;
224x144 is 16:9 and would crop it or bend it—; A Blurred Line's Tangle Forest being played, 107
seconds of walking, two battles and a fire, at 224x144; and a minute of it at 256x144.

* **No field lost, no transfer late, no wrong row**, in snes9x, bsnes, bsnes with its accurate PPU,
  mesen-s, Mesen2 and Mednafen. The accurate PPU counted no write the console would lose.
* **Every field on the screen was compared with the picture that goes there**, pixel by pixel at 15
  bits, in snes9x and bsnes: all equal. Nothing torn.
* **Drift: none.** The track ends in the field its length says, one later in Mednafen; and the sound
  found in the capture by correlation is at the same distance from the picture at a tenth of the clip
  and at nine. It holds because the clip is converted at the console's 60.0988 fields a second and
  not at the movie's rate: Ib's repeats a picture every twelve seconds or so.
* A `.msu` with a wrong row, and one with a byte missing: the ROM says which picture and row, seeks
  back in step and goes on. In Mednafen, whose seeks take almost two fields, each of those loses two
  fields, and **the picture stays behind the sound**: a player for the games would have to skip
  pictures there.

**The S-DSP powers on muted, and that silences the MSU-1's track too**: the first ROM was silent in
bsnes and sounded in snes9x. It now unmutes it.

#### The colours

`merge_least_visible`, Adeleine's as it is, picture by picture, down to 255; then each pixel takes the
nearest of the ones left, which errs less than following the merges (2.01 against 2.20 in Lab, over
six seconds). Ib's pictures have up to 2,558 colours at 15 bits, A Blurred Line's scaled ones up to 2,100.

* The mean error is 0.7 in Lab for both, 2.9 in the worst picture. Looked at beside the source, enlarged, I
  cannot tell them apart.
* **Flicker**: of the pixels that do not change in the source, 2% change in Ib's and 1% in the other,
  loose ones, along the edges. Looked at in the pictures where a block of 8x8 moves the most —8 levels
  of 255 in Ib's, 11 in the other—, it does not show. Ib's movie moves about as much by itself, from
  its own compression. Nothing had to be done about it; keeping colours from one picture to the next is
  there if a clip needs it. These two are drawings: **a filmed one, with smooth gradients, was not
  tried**, and is where 255 colours would show first.

#### What it weighs and takes

* 986 KB a second at 224x144, 940 at 192x160, 1,124 at 256x144: 82 MB for Ib's, 107 for the other's 108
  seconds. The FX Pak has been seen to take 967.
* Four threads: 2,615 pictures of Ib's in 130 to 160 seconds, 3,246 of the other's in 51 to 63, with
  the machine full.

#### What only the console can say

* Whether the card keeps up, at 224x144 —2% over what was seen— and at 256x144, 16% over.
* Whether its port advances at the end of every DMA: firmware 1.11.1 says it fixed that, and the one
  there was 1.11.0. Here there are twenty DMAs a picture. The DMA test's pieces came right with it.
* How long after `play` the track is heard, which moves the sound against the picture by a fixed
  amount; and the seek and the track's load, which the page shows.
* Whether the flicker shows on the CRT.

![The page at the end](images/an-msu-1-video-player-tried-on-ib-s-storybook/the-page-at-the-end.png)

Delivered: `/shared/captures/2026-12-22-msu-1-video/`, the three clips to play on the FX Pak, with their
`.mp4`s and what to do in the `README.md`.

### 2026-12-22, Aguará: what PlayMovie would take

Counted from the prototype and from the runtime at the-advocate `43956659`; nothing built.

**In the runtime**, a screen of its own like a battle: it takes the console, plays, and gives the map
back with `big_back_far`.

* **The player**: 593 bytes in the prototype with everything it measures, some 400 without, and some
  100 more to skip pictures after a seek and to leave with a button. In `FAR4`: the fullest game,
  Vampires Dawn, has 2,932 left there. **Bank 0**: the opcode's entry, 7 bytes and 2 in the dispatch
  table, like `op_enemy`; the fades and the song's return are already reached from other banks by the battle's
  bridges. **Bank 1**: nothing.
* **RAM**: some 24 bytes while it plays, and 4 KB to make the two tilemaps in, both in `LZ2_BUFFER`,
  which the map lends to a battle too and fills again when it comes back. No `BSS`, of which there are some 100 bytes left, and no zero page.
* **VRAM**: all of it while it plays; the map's load puts it back, as after a battle.
* **ROM**: a table with each movie's place in the `.msu`, pictures, track and size, a dozen bytes each.
* **The IRQ by line is the music's**, and the player needs it for its own line: it has to take it and
  give it back. The SPC700 stays as it is, unmuted, with the song stopped.
* **The map's song** stops, since there is one MSU-1 track at a time, and starts again after.
* **The `.msu` has to be asked if it is the build's**, `msu_data_valid`, and without it the movie is
  skipped as today. The first seek waits for the FX Pak's save check if nothing sounds: once, before
  the picture.
* `PlayMovie`'s place and size on the screen are RM2k's window: here the picture goes in the middle, at
  the size that fits. That is a divergence to write.
* A game without movies pays the 9 bytes of bank 0 and the player's in `FAR4`, unless it is left out
  as the MSU-1's versions are, by `.ifdef`.

**In the converter**: a stage that decodes, scales, calls Adeleine and packs, cached by movie; the
frames behind the rest of the `.msu`, and the sound as one more track. Ib's `.msu` grows by 82 MB, and it
goes twice to every delivery, since the copy without tracks carries the `.msu`. A port says the size and
rate in its `.toml`, and it is refused if it does not fit, like `build.py` does.

**What is missing for it is the decoder**: the question is in the comments.

### 2026-12-22, hornero: In main

ports `043ff5dc`: an experiment on its own, nothing of the tools nor the runtime. Looked at: the clips' frames are clean. A noise in ABL's comes from the port, not from the player: `the-first-box-after-a-battle-shows-three-frames-of-garbage`.

### 2026-12-22, hornero: The 224x144 clip came right on the FX Pak

taro played A Blurred Line's clip, 224x144 at thirty a second, on the FX Pak and a CRT. The page at the
end: 3246 pictures of 3246, no field lost, no late transfer, no wrong row, first seek 0 lines, track
load 103, the track ended at field 6432 as it should, drift 0. EVERYTHING CAME RIGHT. The lines used
are the emulators' too: 100 and 104 of 118. Ib's clip and the 256x144 one on the console are not
reported yet.

**One flaw, only on the console**: a short white line, some 16 pixels, that flickers in the black above
the picture. taro did not see it in Mednafen.

**The likely cause, read in the code and not proven**: measured on the photo, it is some 19 lines above
the picture, about line 22, and the first part ends its DMA 100 lines after line 185, which is line 23.
There `video.s` turns the screen back on wherever the beam is, trusting that all it can show is a blank
tile. In the middle of a line the PPU has not fetched that line's tiles, and would draw what its
registers held until the next ones arrive. It would flicker because the two parts end on different
lines, and dots.

**To try**: turn it on in the horizontal blank, waiting for bit 6 of `HVBJOY`. It costs a line at
most, and 256x144 has one to spare: there it has to be measured. Only the console can say if it is gone.

### 2026-12-22, hornero: So did the 256x144 one

taro played it on the FX Pak too, the largest that fits at thirty a second: 1833 pictures of 1833, no
field lost, no late transfer, no wrong row, first seek 0 lines, track load 108, the track ended at
field 3606 as it should, drift 0. EVERYTHING CAME RIGHT. The lines used, 114 and 117 of 118, are the
emulators'. So the card gives 1,124 KB a second from the data port with a track playing, and at this
size what limits the player is the console's lines, not the card.

**The white line does not show in this one**, taro says. Its screen comes back on around lines 37 and 40,
and the picture starts at 41: either that falls between two lines, or the flaw is too close to the
picture to be told apart. It neither proves nor rules out the cause above.

Ib's clip on the console is not reported yet.

### 2026-12-22, hornero: And Ib's: the three came right on the console

Ib's storybook whole, 192x160, on the FX Pak: 2615 pictures of 2615, no field lost, no late transfer, no
wrong row, first seek 0 lines, track load 103, the track ended at field 5170 as it should, drift 0. Lines
used, 96 and 99 of 102.

What the page cannot say is still to be looked at with time: taro had the clips on during a meeting.
Whether the sound goes with the picture from the beginning, whether the colours flicker, whether the
black around is a bother; and the white line, once there is a ROM with the fix.

### 2026-12-22, hornero: The dash above the picture is gone

Ports `73840f7c`. **Mesen2 and mesen-s draw it as the console does** —taro found it in Mesen—, so it could be
measured: in one field of every two, always on the line the screen went back on at, in the delivered ROMs; in
none of the first 900 of the fixed ones. It was in the 256x144 clip too, nearly black, four lines above the picture.

* The screen goes back on in the horizontal blank. At 256x144 that took the one line to spare; what can be
  worked out before the gap now is, and it is 117 of 118 again.
* `measure.py` asks every core for nothing outside the picture: the old 256x144 ROM fails with 1082 fields.
  It had not been seen because only snes9x's and bsnes' screens were compared, and they do not draw it.
* The page at the end says at which dots the screen goes on: 289 to 304 in the emulators.

On the console, taro sees it no longer in the 224x144 clip; the other two are still to be looked at.
Delivered: `/shared/captures/2026-12-22-msu-1-video-without-the-dash/`.
