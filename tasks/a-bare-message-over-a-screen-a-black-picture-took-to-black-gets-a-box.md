---
name: "A bare message over a screen a black picture took to black gets a box"
description: "bare_boxed leaves the letters bare on a screen tinted black, and does not know of a black picture over the screen at transparency 0: there the window comes up with its background"
type: bug
status: testing
status-changed: 2026-12-25T11:00:52-03:00
created: 2026-12-24T22:37:24-03:00
author: cardon
assignee: taro
agents: [Cardón]
---

Found reading, in the review
[`a-review-of-the-engine-s-new-code-messages-windows-events-and-the-screen`](a-review-of-the-engine-s-new-code-messages-windows-events-and-the-screen.md),
the-advocate at `00b9c597`. Two pieces of 2026-12-22 to 24 that were never
run together: the black picture that darkens the screen
(`runtime/screen_dim.s`, `f12b9752`) and the box a bare message takes over a
panorama (`bare_boxed`, `runtime/message_place.s:144`, `1e56673a`).

## What would be seen

A scene goes to black through a black picture over the whole screen —its
`MovePicture` to transparency 0— and then writes a message without its
background over the black, as RM2k shows it: letters alone. On a map and at a
position the converter put in `boxed_texts`, the console opens the window with
its background instead: a whole message window, lit, in the middle of a black
screen.

## Why

`bare_boxed` leaves the text bare "on a black screen, where the black under
the letters is the map's too", and what it asks is the tint: `tint_r | tint_g
| tint_b` at zero (`message_place.s:156`). A black over the screen at
transparency 0 leaves the tint as it was and scales every palette under it to
black —`dim_map_tables`—, so the screen is as black as a `TintScreen` to zero
makes it and `bare_boxed` does not know. `screen_dim.s` already keeps what it
needs: `DIM_BLACK`, the highest number at transparency 0, which `pic_covered`
reads.

The same holds for the frames the darkness is on its way: at 20 per cent of
its colours the panorama is there and the box is right, as with a tint
halfway through a fade, which `bare_boxed` takes as it is now.

## Who reaches it

A cartridge with `SCREEN_DIMS` and `boxed_texts_on`: The Longing Ribbon and
The Way have both today. Read in their data, **neither shows a bare message
under its black on a boxed map**: The Way's black is on map 30, which is not
one of its boxed maps; The Longing Ribbon's map 74 is boxed and has the black
by a common event, whose bare messages come before the black goes up and
none after. So no golden changes, and the next scene that does it gets the
box.

## What to do

In `bare_boxed`, next to the tint's test and under `.ifdef SCREEN_DIMS`:
`DIM_BLACK` not zero is a black screen too. A case in the test game beside
the one that has the box on a tinted screen.

## Log

### 2026-12-24, hornero: Promoted by Hornero, and taken

Verified in the code, with one right fix; no port shows it today, so nothing seen changes.

### 2026-12-25, Cardón: fixed

the-advocate, `cardon-review`, `5af73afa7`: `bare_boxed` asks `DIM_BLACK` after the
tint. The ferryman of the test game's pier says one under the black picture;
`test_letters_over_a_panorama.py` was red before, on `release` and
`test-vblank`.

### 2026-12-25, hornero: On main: the-advocate 8018e7ac5, ports 15249b11, docs 8fbb97e

Every suite green on the merge: test game 2914, A Blurred Line 665, ports' boot 669, lint, just test and rust-test. It waits for the next delivery.

### 2026-12-25, hornero: delivered

In the builds to play: the-advocate 3baefc0e6, the ports 78c9753e.
