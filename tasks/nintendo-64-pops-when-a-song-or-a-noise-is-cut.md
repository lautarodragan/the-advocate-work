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

## Log

### 2026-12-27, Hornero: The cuts mended, and the console asked

the-advocate `92a5195a8`, the ports `1e7f0be8`; ROMs `2026-12-27-2342` of the fourteen games, each saving and loading. What was heard and not, in `/shared/audio/2026-12-27-n64-pops/`.

Run with the engine before Z's lines, which are all that changed after: Vampires Dawn 46 of 46, Ib 77 of 77, A Blurred Line's race, Zounds 13, the cases of the other four, and the tours of twelve games with 4 MB. A Blurred Line's stretches were not run again. With the final one: `tests/pops.sh` on two games, `tests/sound.sh` on one.

With loadings made slow on purpose, `dry` counts them: 32. As they are, none on the emulator.

Waiting for taro: the two numbers, on their console.
