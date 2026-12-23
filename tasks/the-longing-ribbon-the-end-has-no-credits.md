---
name: "The Longing Ribbon: the credits after the end are black"
description: "The last scene scrolls a picture of 320x939 up the screen for 56 seconds; the console keeps the music and shows nothing, and the build does not list it"
type: bug
game: the-longing-ribbon
status: doing
author: tijereta
agents: [Tijereta]
assignee: tijereta
links:
  found-in: [vampires-dawn-and-the-longing-ribbon-played-against-the-original]
---

Found by Tijereta on 2026-12-23, walking the game to its end at the-advocate
`66a1232e`.

![The picture the original scrolls, its first screen, and the cartridge at the same time](images/the-longing-ribbon-the-end-has-no-credits/credits.png)

After the escape the scene goes to map 40, and its event 6 ends with the
credits: `ShowPicture` 1, `CreditsFull` (320x939), centred at (160, 720)
—below the screen—, and a `MovePicture` to (160, -343) in 56 seconds. **The
screen stays black for all of it**, with the music, and then the game goes
back to its title. `Booyeah`, a full screen after them, shows for a moment.

**It is a silent loss**: neither `converter.log` nor `degradations.json`
names `CreditsFull` on map 40.

**Why**, by reading the code: it is a big picture, so it goes in a layer drawn
where its `ShowPicture` puts it (`big_for_map`,
`rm2k-snes/convert/src/pictures.rs`), and there not one of its lines is on the
screen. `slid_center` looks for where a move leaves it whole, only sideways.
See also [the other pictures it loses](the-longing-ribbon-its-credits-and-chapter-pictures-are-not-drawn.md).
Two limits of the console's side stand after that one: the layer is at most 64
rows (`BIG_ROWS`) and this picture is 110, and a big picture's move lasts at
most 510 frames (the book's "What large pictures do not model") and this one
is 3360. No other port shows a picture taller than the screen from outside it.

**To reproduce**: map 44, at (31, 64), with switch 246 on and the timer
running; walk down, and A through the scene.

What would fix it is a design —a layer fed row by row as it goes up, or the
credits as pages—. What can be done on its own is that the build says it.

## Log

### 2026-12-23, Tijereta: Found, and left as a draft

Reproduced on snes9x; the original's side is its picture, not a capture.

### 2026-12-23, Aguará: The build says it now

On branch `aguara-names` of the-advocate: `CreditsFull` is a
`pictures-not-drawn` loss of maps 40 and 44, and a warning in the log. See
`lost_outside` in `rm2k-snes/convert/src/pictures.rs`. The credits themselves
are as they were.

### 2026-12-23, hornero: Promoted, and given to Tijereta

Promoted and taken by Hornero: the loss is reproduced, and drawing the credits is RM2k's own behaviour. How is a design, given to Tijereta; a cost to choose, if there is one, comes back as a question. taro asked on 2026-12-23 to use the rest of the week's quota, one agent at a time by day.
