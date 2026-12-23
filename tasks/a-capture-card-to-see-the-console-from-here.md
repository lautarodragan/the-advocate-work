---
name: "A capture card to see the console from here"
description: "The picture and the sound of the real console, read from the container through a USB capture card, so what a test ROM shows on hardware can be looked at without taro"
type: feature
status: wishlist
status-changed: 2026-12-04T20:54:52-03:00
created: 2026-12-04T20:54:52-03:00
author: taro
links:
  part-of: [the-console-seen-and-driven-from-here]
---

The half of
[`the-console-seen-and-driven-from-here`](the-console-seen-and-driven-from-here.md)
that is not done: the "driven" half exists, `fxpak` over USB; the "seen"
half waits for a capture card taro has somewhere and has not found yet.

**What it would take** (from that task):

* The capture card as a UVC device (`/dev/videoN`), given to taro's
  session alone with a udev `uaccess` rule like the FX Pak's, and to the
  container with `--device`; frames and sound with `ffmpeg`.
* What it is good for: whether something looks or sounds right, timing,
  blinks and torn frames on the real console. Not goldens: the signal is
  analog and the card scales and colours it, so nothing is exact to the
  pixel.
* Buttons: usb2snes cannot press them. A microcontroller on the controller
  port emulating a pad would; until then, test ROMs run on their own.

## Log

### 2026-12-04, Hornero: opened in the wishlist

taro chose (b) on its parent: close that one as done, and this one for
the card alone.
