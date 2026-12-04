---
name: "A cached build's converter log leaves warnings out"
description: "The same game built from the shared cache and with `CACHE=` empty writes different `converter.log`s: the cached one lacks the per-map warnings of the stages whose answer came from the cache —Vampires Dawn's 693 \"event left out\" lines among them—"
type: bug
status: draft
assignee: taro
agents: [Aguará]
author: aguara
links:
  found-in: [vampires-dawn-asgar-is-not-drawn]
---

Seen by Aguará on 2026-12-03, with the-advocate `cea05da5` installed and
the ports at `48d4bd5a`, Vampires Dawn's release:

* `just cartridges` with the shared cache warm (15 s): `converter.log`
  has no line "WARNING, event N is left out: a page's condition names
  variable …, which has no slot in far RAM".
* the same with `CACHE=` empty, from nothing: 693 of them, and other
  per-map warnings (the raindrops lent a palette, a hero flash shared
  with an NPC).

Same inputs, same tools, same ROM; only the log differs. Comparing two
builds' logs to see what a change costs —which is how the palettes the
new leaders cost were measured in
[the task](vampires-dawn-asgar-is-not-drawn.md)— gives wrong answers
unless both are built with no cache, and `degradations.json`, written
next to the ROM, should be checked for the same gap.

To reproduce: build a game twice, once warm and once with `CACHE=`
empty, and `grep -c "no slot in far RAM" build/release/converter.log`.
