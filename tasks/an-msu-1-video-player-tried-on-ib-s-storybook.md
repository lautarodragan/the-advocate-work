---
name: "An MSU-1 video player, tried on Ib's storybook"
description: "PlayMovie streamed from the .msu: frames by DMA from the data port, the sound as its MSU-1 track. taro wants to try what the MSU-1 can do with video; without the MSU-1 a movie stays skipped, or its port's own rebuild"
type: research
status: doing
assignee: aguara
author: hornero
agents: [Hornero, Aguará]
links:
  relates: [ib-the-storybook-s-movie, a-big-dma-from-the-msu-1-data-port-is-unverified-on-the-fx-pak]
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
