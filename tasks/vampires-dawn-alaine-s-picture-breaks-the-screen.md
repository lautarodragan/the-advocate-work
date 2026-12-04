---
name: "Vampires Dawn: Alaine's picture breaks the screen"
description: "On Asgarvorstellung (map 17), after the flash and the first message, the screen turns into a field of garbage that looks like broken VRAM; the messages after it are seen right. Likely the `ShowPicture 1, alaine, (0,80)` that comes next"
type: bug
game: vampires-dawn
status: doing
assignee: cardon
author: hornero
agents: [Hornero, Cardón]
---

Seen by taro on 2026-12-03, playing the build delivered that day (ports
`48d4bd5a`, the-advocate `cea05da5`):

> en Irrenhaus, `EV0017` (autostart) hace un Teleport a
> `0017:Asgarvorstellung (010,006)`. En Asgarvorstellung, incialmente se
> ven el panorama y Alaine. Se ve el Flash y el primer ShowMessage
> correctamente, y luego se "rompe" la pantalla. Asumo que el problema es
> el `Show Picture: 1, alaine, (0,80)`. Los ShowMessage siguientes se ven
> bien.

taro's capture: `/shared/bug-reports-etc/vampires-dawn/Asgarvorstellung.png`
—a black column on the left, the rest a regular pattern of short white
dashes, which looks like tiles read from the wrong place—.

Map 17, `EV0002` (autostart, at 5,9): a move route on the hero, a
`Wait`, a flash, the message "Alaine Frynia", then `ShowPicture 1
"alaine"` at (0,80) and a `MovePicture` to (160,80) over 60 frames
—with transparency—, then the text; later it erases it and shows
`alaine3` and `alaine2` the same way. The map has the panorama `Space`
and chipset 6.

Not reproduced yet.

## Log

### 2026-12-03, Hornero: opened in `todo`

At taro's request.

### 2026-12-04, Hornero: queued

Taken as soon as Aguará's `the-maps-pictures-are-converted-one-after-another` is merged: both touch the images stage's calls from the converter (taro's: "apenas creas que puede ir sin conflictuar").

### 2026-12-04, Hornero: taken for Cardón

What it waited for, Aguará's maps prepared in parallel, is merged.
