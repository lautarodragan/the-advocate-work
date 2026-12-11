---
name: "The storm's stall 258 is red on bsnes now and then"
description: "test_storm.py's bsnes-258 case fails intermittently on this machine (the banner wrong on one frame, from 84), with no change that reaches it"
type: test
game: test-game
status: draft
author: calandria
links:
  found-in: [the-way-pictures-that-grow-are-not-drawn]
---

Found by Calandria on 2026-12-11, and seen before it by Tijereta
([`the-way-the-hero-is-not-drawn-on-e1map1`](the-way-the-hero-is-not-drawn-on-e1map1.md))
and in [`the-debug-screen-cannot-be-opened-where-the-menu-is-closed`](the-debug-screen-cannot-be-opened-where-the-menu-is-closed.md):
three branches that do not touch the storm's cartridge.

**What is seen**: `test_storm.py::test_the_band_and_the_box_keep_their_colours_on_every_frame[bsnes-258]`
fails with

    AssertionError: stall 258: wrong on frames the banner: 1 of them, from 84

Run alone three times in a row (`just test-game -k storm`, the-advocate
`calandria-grow`, SOUNDFONT FluidR3_GM), it passed once and failed
twice; snes9x's case passes every time. Tijereta saw it red and then
green the same way, and that every test-game ROM was byte for byte the
one main's tools build.

**What it may be**: the book's rule is that a case that differs between
the two cores depends on uninitialised WRAM, which bsnes fills with
garbage and snes9x with zeros; or a stall of 258 cycles lands the
banner's colour write on a frame's edge and the core's timing decides.
Not looked into: the next step is to run the case a dozen times and see
whether the frame is always 84, and then the vblank probe's numbers on
that frame.
