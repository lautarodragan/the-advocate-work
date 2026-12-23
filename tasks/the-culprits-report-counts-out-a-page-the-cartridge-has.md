---
name: "just culprits counts out a page of The Frozen World that the cartridge has"
description: "Map 1 event 25 page 1 is \"stopped at the page as a whole\" with 202 culprits that are elses and ends: the report pastes the bodies of the common events it calls, which go past 64 KB, where the cartridge calls them. The page is in the cartridge and runs"
type: bug
status: todo
status-changed: 2026-12-18T12:42:08-03:00
created: 2026-12-18T11:00:53-03:00
author: cardon
agents: [Cardón]
game: frozen-world
links:
  found-in: [a-jump-into-a-body-that-is-not-its-blocks-last]
---

Found by Cardón on 2026-12-18, at the-advocate `2a757517` and the ports
`ddc61b14`, listing the pages that "stop at the page as a whole".

**What was seen.** `just culprits` in `frozen-world/` has one page left out of
3,891: map 1, event 25, page 1, the end of a battle. It is the only one of the
thirteen ports' that stops as a whole and has no `JumpToLabel` to blame. Its
`culprits` are 202, all `ElseBranch` and `EndBranch`, from command 510 on.

**The cartridge has it.** Its compiled page, dumped from the same build, is
919 instructions and 4,766 bytes, and the battles end. So what is wrong is the
report, which says one thing is left to do where nothing is.

**Why.** `judge_game`, in `rm2k-snes/events/src/culprits.rs`, compiles a
map's page with `commons: None`, so each `CallEvent` to a common event is
its body pasted. The page has over a hundred calls. Adding up the bodies it
pastes, by the sizes the cartridge compiled them to, they are 64,350 bytes at
command 510 and 175,615 at the end: there the code goes past the 64 KB a
destination addresses, `usize_word` fails, and each `else` from there on is a
culprit. The cartridge compiles the calls to
`OP_CALL`. The comment over the common events' loop says the same of them, and
there the report gives them the shared bodies; the pages were left pasting so
that `skipped` can say what a callee loses with the page's map.

**To do**: judge the page as the cartridge compiles it, with the shared bodies
the page may call, and keep `skipped` as it is, which is asked apart. Then the
`whole` of that page goes, and the rest of the thirteen `culprits.json` do not
change but for what pasting hid.

## Log

### 2026-12-18, hornero: Promoted

Promoted by Hornero: the report says out of a page the cartridge has, dumped from the same build, and the fix is to judge it as the cartridge compiles it. It changes no ROM.
