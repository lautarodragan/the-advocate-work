---
name: "Vampires Dawn: Klennar's title shows for 38 frames"
description: "Klennar's title, which in RM2k fades in over two seconds and out over two more, shows for only 38 frames in our build, though the runtime draws a picture from transparency 75 down"
type: bug
game: vampires-dawn
status: doing
assignee: calandria
author: hornero
agents: [Hornero, Calandria]
links:
  found-in: [a-title-the-vram-cannot-hold-is-not-drawn]
---

taro, on 2026-12-09, playing the build of the-advocate 26d8ca1d and the
ports 8ffd8581:

> El título se va demasiado rápido en nuestro build.
>
> Se muestra por 38 cuadros.

The event is map 6's `EV0123` at (2, 32), a parallel process with no
condition (map 239 has a copy): `ShowPicture 20 "klennar"` at (160, 120)
with transparency 100 —invisible—, `MovePicture` to transparency 0 in 20
tenths with wait, `MovePicture` back to 100 in 20 tenths with wait,
`ErasePicture`, and switch 155 on, which turns the event to its empty page
2. That is a fade in over two seconds and a fade out over two more: the
sixth parameter is RM2k's **transparency**, not an opacity.

What our runtime should give for it: `PIC_HIDDEN` is 76
(`runtime/picture_far.s`) —a picture is drawn from 75 down, half mixed from
75 to 25 and opaque under that (`runtime/picture.s`, "the translucency
experiment")—, so on two linear ramps of 120 frames each the title should
be drawn for about 180 frames, not 38. 38 frames is about a transparency
under 16 on each ramp, or the title arriving late and leaving on time.

Suspects, unmeasured: the title borrows 6 of the cache's 17 slots while it
shows (`runtime/band.s`, Calandria's `4cfc1446`), and the borrowed slots
going up one per vblank —or waiting for the cache's handover— may hold the
title back for most of its fade in; or the half step not drawing on this
map because its character palettes reach past 3 (the colour math mixes only
sprite palettes 4 to 7).

To do: measure on map 6 the frame the title is first drawn and the last,
against the transparency each frame, on both cores; say which suspect it
is; and fix it so the title is drawn from 75 down.

## Log

### 2026-12-09, Hornero: opened

From taro's report in the chat; nothing measured yet.

### 2026-12-09, Hornero: RM2k fades it in and out; taken for Calandria

taro checked it in RPG_RT, on 2026-12-09:

> Hmm en RPG_RT hace fade in y fade out la imagen. Tiene sentido.

Promoted by Hornero: a bug against what RM2k does, with the fix not in doubt —the title drawn from transparency 75 down, as `PIC_HIDDEN` says—. Taken for Calandria, who wrote the slots' lending.
