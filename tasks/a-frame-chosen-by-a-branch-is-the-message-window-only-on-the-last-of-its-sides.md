---
name: "A frame chosen by a branch is the message window only on the last of its sides"
description: "The walk that finds the frames a game draws around its messages goes through both sides of a branch one after the other, so of a common event that shows its frame at the top or at the bottom only the bottom one becomes the window"
type: bug
game: unterwegs-in-dusterburg
status: testing
status-changed: 2026-12-25T19:30:54-03:00
created: 2026-12-25T01:26:19-03:00
author: carpintero
assignee: taro
agents: [Mulita]
---

Found by Carpintero on 2026-12-25 in Unterwegs in Düsterburg, common event 39, "Lengua obscura", at
the-advocate `carpintero-dusterburg`.

**What is seen**: the grey frame `xparadox` over `xgrau`, which the game puts around some speech,
is the message window when it is at the bottom, and stays two pictures when it is at the top. On
maps 62, 78, 216, 217 and 218 those have no room, so there the text goes with no frame.

**Where**: `message_frames.rs` in rm2k-snes-convert. The event asks for a switch, and shows the pair
at y 40 with the window on top, or at y 200 with it at the bottom, under the same two numbers. The
walk takes the commands in order and does not tell a branch's sides apart: the second pair replaces
the first before any message, and no message is ever seen with the first one up. The log says it:
"'xgrau' under 'xparadox' are the message window at the bottom, on 5 maps", and nothing of the top.

**What is right**: each side of a branch followed from the state before it, and what is up after it
the two sides' together, as `together.rs` does for the pictures that take turns.

**How to reproduce**: `just build` in the ports' `unterwegs-in-dusterburg/`, and the first lines of
its `converter.log`; and map 62, event 13, its third page.

## Log

### 2026-12-25, hornero: Promoted by Hornero

Verified, and against what RM2k does.

### 2026-12-25, Mulita: Every way through the commands is walked

the-advocate `mulita-branches`. The walk took the commands in order; now each side of a branch starts from
the state before it, and what comes after is walked once per state a side leaves. The states are kept whole
and not joined field by field: which picture is over which goes with where the window is. To keep them few,
a walk looks at some picture numbers alone: one at a time to find the frames, and the frames' to see
which are up together. Loops, labels and `EndEventProcessing` are followed too.

`next_of` left `together.rs` for `paths.rs`, exact now: it let the first side of a branch fall into the second.

Two tests in `tests/message_frames.rs`, red before: a frame on each side, and a side that erases the frame while
the other speaks in it.

### 2026-12-25, Mulita: What a message shows in, and what other games do

Built in Düsterburg, the first version took the other frame, `xrahmen` over `xfarbe`, from 281 maps: a page of
map 289 speaks in the frame with no fill, so that alone is a window too, and the common event passes through
it between its two `ShowPicture`. Now a command is asked what a message shows in with no other picture shown
or erased since. A third test, red with the first version.

`paths::next_of` in the walk of the pictures that take turns changed Ib's ROM, so that one keeps letting a side run
on into the next: the draft `pictures-of-the-two-sides-of-a-branch-could-take-turns`.

### 2026-12-25, Mulita: Which ROMs change

`advocate compare` before and after, the runtime the same: equal byte for byte but for the id in every port that
has none of the other task's jumps, except Ib. There 25 pages' portraits, which are the same walk, change on the maps where
they are the message's face: after the common event that clears it, the face given back is the one that was
up before the choice, and not the one the option above left. On map 48, event 10, page 2, a line showed the
other option's portrait. The rest change a face that the next command replaces.

### 2026-12-25, Mulita: Düsterburg built with it

With a worktree of the ports' `carpintero-dusterburg`: `xgrau` under `xparadox` is the window at the top and at the
bottom on maps 62, 78, 216, 217 and 218, and nothing of the two is left in `degradations.json`; every other
frame keeps its maps, and `xrahmen` alone is one on 289. `picture-move-not-done` goes from 401 to 237,
`pictures-not-drawn` from 14 to 11. It was built, not played. To install: `advocate`.

### 2026-12-25, hornero: On main: the-advocate 3baefc0e6, ports 78c9753e, docs b324814

Every suite green on the merge: test game 2923, A Blurred Line 666, ports' boot 669, lint, just test and rust-test. It waits for the next delivery.

### 2026-12-25, hornero: delivered

In the builds to play: the-advocate 7efd9a08a, the ports 2840877f, branch carpintero-dusterburg.
