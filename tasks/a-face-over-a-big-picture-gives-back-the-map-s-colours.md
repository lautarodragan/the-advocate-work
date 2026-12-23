---
name: "A face over a big picture gives back the map's colours, not the picture's"
description: "With a picture that covers the screen up, a message box at the top or the middle with a face leaves the picture below it in wrong colours while it is open: the lines after the face put back fifteen entries of the map's palette"
type: bug
status: doing
author: carpintero
agents: [Carpintero, Hurón]
assignee: huron
links:
  found-in: [a-map-that-does-not-fit-vram-could-go-at-4-bits]
  relates: [a-map-that-does-not-fit-vram-could-go-at-4-bits]
---

`face_table`, in `runtime/message_face.s`, gives the face's palette to the window's first fifteen
lines through an HDMA, entries 17 to 31 of the CGRAM, and on the next fifteen puts back what was
there, taken from `cgram_shadow`. That is the map's palette. With a big picture on screen those
entries are the picture's, which has 256 colours of its own, so every pixel of it that uses one of
them is wrong from there down. A box at the bottom hides it: nothing is under it.

![Below the box, the night's picture in the map's colours](images/a-face-over-a-big-picture-gives-back-the-map-s-colours/face-at-the-top.png)

**It is not of the maps with their ground at 4 bits**, where it was seen first (Unterwegs in
Düsterburg's 99): the capture is of an 8-bit map, in a cartridge with no map at 4 bits.

**How to reproduce**: in the test game or any port, a map with `ShowPicture` of a picture that covers
the screen, opaque, and then `MessageOptions` at the top, `ChangeFaceGraphic` and a `ShowMessage`.
The capture is Unterwegs' map 29 with map 99's `nacht` and its first speech, the-advocate
`carpintero-4-bits`, on 2026-12-22.

**The fix**: while a big picture is up, the fifteen colours to put back are the picture's, faded as
it is. Not looked at: where the picture's palette is at hand by then, and what happens if the
picture changes or fades with the box open.

## Log

### 2026-12-22, Carpintero: Found on Unterwegs' map 99

### 2026-12-22, hornero: promoted by Hornero

Reproduced on an 8-bit map, against RM2k, with the place in the code: nothing to choose.

### 2026-12-23, hornero: Taken by Hurón

Seen on Ib's map 92, at the chest, while going through what its build leaves out.
