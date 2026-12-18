---
name: "A jump into a body that is not its block's last leaves the page out"
description: "JumpToLabel from an else into the body above it, or from a choice's option into an earlier one, stops the page, though RM2k's answer is known: the block's other bodies are skipped. Ib's third word panel and its flower on map 33 are out for it"
type: bug
status: doing
author: calandria
agents: [Calandria, Cardón]
game: ib
assignee: cardon
links:
  found-in: [ib-the-word-panels-ask-for-a-name]
---

Found by Calandria on 2026-12-18, at the-advocate `bcf3e762` and the ports
`ddc61b14`, doing
[`ib-the-word-panels-ask-for-a-name`](ib-the-word-panels-ask-for-a-name.md).

**What was seen.** `just culprits` in `ib/` counts three pages that "stop at
the page as a whole", with no command to blame:

* map 139, event 8, the panel that asks for "Fish": the branch on "Fish"
  has `Label 1` in its body, and its `else` asks for "fish" and "FISH" and
  jumps there. With its `EnterHeroName` changed for a `ChangeHeroName`, to
  see what is behind it, the page still stops;
* map 33, event 41, pages 1 and 2, the flower that asks for the rose: from
  the second option of a choice it jumps to a label in the first one's.

**Why it stops**: `label_targets`, in the event compiler, takes a jump into
a block only if the label is in its **last** body. After another body come
the block's others, and whether RM2k runs them depends on the sub-index the
last block at that indentation left; here they are always skipped.

**When it is known.** If the jump comes from **another body of the same
block**, that body was entered, and entering one clears the sub-index —
easyrpg's `CommandOptionGeneric`, "clear the subidx to skip all other
options"—, so the rest is skipped, which is what the ROM does. Both of
Ib's are that. A jump from outside the block is the case the rule is
right to refuse, unless something in between left the sub-index clear.

**In the other ports**, pages that stop as a whole, by each one's
`culprits.json`, not looked at one by one —a page can stop so for other
reasons—: The Way 15, 13 of them of map 47; The Longing Ribbon 14; The
Frozen World map 1 event 25; Vampires Dawn one common event, 51.

## Log

### 2026-12-18, hornero: Promoted, and Cardón takes it

Promoted by Hornero: reproduced with its two pages, and what RM2k does with a
jump between bodies of the same block is known. Only that case; a jump from
outside the block stays refused.
