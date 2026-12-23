---
name: "The cases an outside audit found in the converter"
description: "taro asked ChatGPT to look at The Advocate on 2026-12-18; its eleven findings, each checked against the code and, where it could be, over the twelve games' data: which are real, which reach a game, and where each one went"
type: research
game: advocate
status: done
status-changed: 2026-12-18T01:01:32-03:00
created: 2026-12-18T01:01:32-03:00
author: hornero
agents: [Hornero]
links:
  relates: [a-colour-s-pixels-are-shared-evenly-among-its-tiles-when-adeleine-reduces, wally-compares-a-rescue-s-losses-by-kind]
---

The report read the code at `f87f0f63` and ran nothing. Checked by Hornero
at `79600fe2`, with the ports' `data/` at `389345e7`. It is kept here so
that nobody finds them again.

| what it says | is it so | does it reach a game | where it went |
|---|---|---|---|
| `try_pack` gives up on four tiles that fit | yes, run: with 4 colours a palette and with 15 | not counted | `overload-and-remove-for-try-pack` |
| a picture takes a palette within two steps before an exact one | yes, by reading `share_palettes` | not counted; two steps of 31 at most | `a-small-picture-s-fifteen-colours-lose-a-whole-hue` |
| animations and the battle's backdrop choose colours by use too | yes, by reading | no loss like Unamë's seen | the same |
| a troop of nine: an enemy shown in the `IF` and killed in the `ELSE` is taken for scenery | yes, by reading `kind` | no: the only troop past eight is Book of Three's 83 | `book-of-three-a-troop-of-nine` |
| `reduce_colors` spreads a colour's pixels evenly | yes, by reading | every map that loses colours | `a-colour-s-pixels-are-shared-evenly-among-its-tiles-when-adeleine-reduces` |
| a rescue's losses are compared by kind | yes, by reading | not counted | `wally-compares-a-rescue-s-losses-by-kind` |
| a picture is "over black" by a tint in another arm of a branch | yes, by reading `over_black` | two pages, Ib's map 104, `icon_g2`: 72 pixels wide and drawn as objects, so the rule that uses it does not touch it | nothing to do |
| shared slots depend on the CharSets' names, and can be one more than needed | yes: greedy, and its comment says so and why | not counted | nothing, unless a map runs out of slots by one |
| a fused cell takes the clear colour of the first one met | yes, and on purpose, its comment says it | only maps that fuse their ground | nothing to do |
| a sandstorm started, waited on and left by a `Teleport` gives the first map no grains | yes, and on purpose: counting it carried Zounds' storm out of map 34 | no: no page of the twelve waits between the two. The rain goes to every map | nothing to do |
| the emitter refuses an enemy whose hit rate is under 70 | no: the rate is 70 or 90, there is no other | never, the check cannot fail | nothing, but the check is dead code |

The branch cases were counted over every page and common event of the
twelve ports, with the arms of `ConditionalBranch` and `ShowChoice` told
apart; a common event called from a page was not followed into it.

## Log

### 2026-12-18, Hornero: checked, and closed

> Le pedí a ChatGPT (Sol Work Medium) que analice algunas cosas de The Advocate y genere un reporte.  Podrías revisarlo?

taro, 2026-12-18. Two tasks come out of it and three get a case.
