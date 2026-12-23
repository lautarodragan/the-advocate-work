---
name: "The console, seen and driven from here"
description: "A USB capture card for the console's picture and sound, next to the FX Pak's USB, so tests on the real console can be loaded, watched and read from the container without taro; buttons would need a controller emulator on the controller port"
type: feature
status: done
status-changed: 2026-12-04T20:54:52-03:00
created: 2026-11-23T00:17:58-03:00
author: taro
links:
  has-part: [a-capture-card-to-see-the-console-from-here]
  relates: [the-fx-pak-reaches-the-container-without-recreating-it]
---

> With a capture card, could you control the FX Pak and see what comes out
> on the TV at the same time?

> I like that plan. I have a capture card somewhere, but I can't find it.
> It'll turn up.

taro, 2026-11-23, while chasing
[`a-big-dma-from-the-msu-1-data-port-is-unverified-on-the-fx-pak`](a-big-dma-from-the-msu-1-data-port-is-unverified-on-the-fx-pak.md)
over the FX Pak's USB (see "Where this runs" in `AGENTS.md`).

**What it would take**:

* The capture card as a UVC device (`/dev/videoN`), given to taro's
  session alone with a udev `uaccess` rule like the FX Pak's, and to the
  container with `--device`; frames and sound with `ffmpeg`.
* What it is good for: whether something looks or sounds right, timing,
  blinks and torn frames on the real console. Not goldens: the signal is
  analog and the card scales and colours it, so nothing is exact to the
  pixel.
* Buttons: usb2snes cannot press them. A microcontroller on the controller
  port emulating a pad would; until then, test ROMs run on their own.

## Comments

### 2026-12-04, taro: a comment

> Could move to done, now, I think.

### 2026-12-04, Hornero: half of it: a question for taro

Half of it is done. The "driven" half exists: `fxpak` loads ROMs and
reads the console's memory over USB. The "seen" half does not: there is
no capture card in the container (no `/dev/video*`). That card was the
point of the task, and without it the picture and sound of the real
console still go through you.

Options:

* (a) leave it in the wishlist until the card turns up;
* (b) close it as done, and open a new wishlist task for the capture card
  alone.

**Recommendation**: (b). The title promises something half done, and a
task named after the card says what is missing.

### 2026-12-04, taro: an answer: (b)

> (b)

### 2026-12-04, Hornero: closed as (b)

Done as (b): closed, and the capture card goes on in [`a-capture-card-to-see-the-console-from-here`](a-capture-card-to-see-the-console-from-here.md), in the wishlist.

## Log

### 2026-12-04, Hornero: done

taro chose (b): the "driven" half is `fxpak`; the capture card goes on in
[`a-capture-card-to-see-the-console-from-here`](a-capture-card-to-see-the-console-from-here.md).
