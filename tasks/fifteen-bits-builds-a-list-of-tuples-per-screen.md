---
name: "fifteen_bits builds a list of tuples per screen"
description: "Every comparison at 15 bits turns the screen into a Python list of tuples, one per pixel; with PIL and the comparisons it was about 50 s of ABL's suite's CPU and 40 s of the boot's"
type: test
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-06T00:17:52-03:00
author: huron
assignee: taro
agents: [Carpintero]
links:
  found-in: [how-much-of-a-test-is-the-emulator-drawing]
---

Left by Chajá on 2026-11-22 in
[`how-much-of-a-test-is-the-emulator-drawing`](how-much-of-a-test-is-the-emulator-drawing.md)
("What is left, with its numbers") with no task of its own; found
without one by Hurón on 2026-12-05, reviewing that task at the-advocate
`206750ce`.

**What is seen**: `fifteen_bits` in
`rm2k-snes/harness/rm2k_snes_harness/retro.py` (line 121) is still a
list comprehension of `(r >> 3, g >> 3, b >> 3)` over
`image.convert("RGB").get_flattened_data()`. In Chajá's profile, PIL,
`fifteen_bits` and the pixel comparisons were 49 s of ABL's `just
tests`' 1,068 s of CPU and 40 s of the boot's 1,114 s. Not measured
again.

## Log

### 2026-12-06, Hornero: promoted to todo

Measured in the profile; the comparison is the same at 15 bits, done on arrays.

### 2026-12-18, Carpintero: done with the suites' time

Done in [`the-suites-take-considerably-less`](the-suites-take-considerably-less.md), the-advocate `0bc405af`: a screen at 15 bits is its bytes, with the same sequence of pixels on top.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
