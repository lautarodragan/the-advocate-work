---
name: "Nintendo 64: pops when a song or a noise is cut"
description: "A pop or a crackle now and then, in every game: what sounded was cut half way up its wave whenever a song changed or a noise took its channel. It is turned down first now"
type: bug
status: testing
status-changed: 2026-12-27T23:52:27-03:00
created: 2026-12-27T23:34:34-03:00
author: taro
assignee: taro
agents: [Hornero]
---

taro, 2026-12-27, once the noise that went with the music was gone:

> siguen apareciendo algunos bops y crackles, cada tanto. […] Ahora sí sospecho
> que tenemos clipping en algunos momentos. […] Sospecho que está relacionado a
> los momentos en los que se reproducen SFX además del BGM. Tal vez se juntan
> varios SFX.

**What taro hears is not found yet.** What follows is a real defect, and it is
mended, but it is not that: taro listened to it as it was —Vampires Dawn's songs
cut one for another, and its noises over songs— and heard nothing out of place.
So what they hear is only on the console, or somewhere not recorded here.

**It is not clipping**: in a minute and a half each of A Blurred Line, Vampires
Dawn, Ib and Desert Nightmare, and with every noise piled over songs, nothing got
to the top. It does have to do with the noises:

| what | where it was measured |
|---|---|
| a song was cut at once for the next, whatever its wave was at | each change of song; the loudest pop |
| with the 32 channels taken, a note or a noise cut another short to have its own | A Blurred Line and Vampires Dawn: some 930 and 160 times in a minute and a half, most of them faint |
| the mixer brought the volume of what starts up in steps of eight samples | the start of every noise |
| noises whose files start or end half way up a wave | some in every game |
| mixed at a tenth and brought up ten times, all came out in steps of ten | a grain in what is soft |

And two that were not measured, only possible: the sum of the mixer's channels went
round past the top, from the highest to the lowest; and a map's loading left the
sound alone for up to 102 ms of the 120 to 160 there are ahead.

## What the console is asked

The emulator cannot say whether the sound runs out on the console: its loadings
take another time, and where the sound ends it lets it down in some
milliseconds. So Z shows, of the sound, `dry`, how many times there was none left
to play, and on which map; `wait`, the longest it was not looked after; and
`low`, the hundredths of a second that were turned down.

* `dry` goes up as the noise is heard: that is it, and there has to be more ahead.
* It stays: it is something else, and the emulator's sound and the console's
  have to be put side by side.

## The sound does run out, and on the emulator too

Measured on 2026-12-28, by every run of the suites that play a game: they leave
in `out/sound.txt` when there was no sound left to play and the longest it was not
looked after, and `n64/sound.py` of the ports tells it.

| what | how long | where |
|---|--:|---|
| a picture undone by libdragon in one go; the longest, a panorama that is 6.5 KB in the cartridge | 157 ms | Ib ran out of sound on six maps; Vampires Dawn and A Blurred Line got to 81 ms |
| the ground of a window, with a division for each pixel, painted twice for each line of a fight | 40 ms, 80 and up to 102 when they come together | A Blurred Line's fights; and a hitch of two frames or more at every box |

It is not the cartridge: those 6.5 KB come off it in a little over a thousandth
of a second. Files over 48 KB are undone by `src/unpack.c` now, with the sound
looked after on the way, and a window is painted in 3 ms.

And for taro to tell on the console, a ROM of its own, `-DSOUND_RAM
-DSOUND_AHEAD=12`: half a second of sound ready, and the instruments and each
map's noises in the memory. Z shows what takes the memory too, which they asked for.

## Log

### 2026-12-27, Hornero: The cuts mended, and the console asked

the-advocate `92a5195a8`, the ports `1e7f0be8`; ROMs `2026-12-27-2342` of the fourteen games, each saving and loading. What was heard and not, in `/shared/audio/2026-12-27-n64-pops/`.

Run with the engine before Z's lines, which are all that changed after: Vampires Dawn 46 of 46, Ib 77 of 77, A Blurred Line's race, Zounds 13, the cases of the other four, and the tours of twelve games with 4 MB. A Blurred Line's stretches were not run again. With the final one: `tests/pops.sh` on two games, `tests/sound.sh` on one.

With loadings made slow on purpose, `dry` counts them: 32. As they are, none on the emulator.

Waiting for taro: the two numbers, on their console.

### 2026-12-28, Hornero: The sound is not kept waiting

the-advocate `b9e3239f5`, the ports `69f55635`; ROMs `2026-12-28-0108` of the fourteen games, each saving and loading; and before them `2026-12-28-0012-sound-in-ram`, the test for taro.

Run with that engine: A Blurred Line's stretches and its race, Ib 77 of 77, Vampires Dawn 46 of 46, Zounds 13, the cases of the other four, the tours of twelve games with 4 MB. In 191 minutes of game of the first three no sound was missing; the longest wait, 40 ms, on Vampires Dawn's map 16.

Whether that is the noise taro hears, only their console can say.
