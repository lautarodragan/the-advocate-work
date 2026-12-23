---
name: "Common events that never run carry their big pictures"
description: "The small pictures of a common event nothing can start left the cartridge on 2026-12-18; the big ones stay: A Blurred Line carries 6 of its 19 for that, a whole bank of a cartridge with none free"
type: refactor
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-12-18T21:41:47-03:00
author: cardon
agents: [cardon, Hornero]
assignee: taro
links:
  found-in: [common-picture-sets-the-cartridge-carries-for-nothing]
  found: [a-picture-two-calls-deep-from-a-page-is-not-shown]
---

Found by Cardón on 2026-12-18, with the-advocate's branch `cardon-sets`
(from `38928622`) and the ports' `80fca466`.

`common_bigs` in `rm2k-snes/convert/src/convert.rs` takes the big pictures
of every common event that runs without a map, and does not ask whether it
can run. `crate::switches::never_run`, in the same function since that
branch, has the answer, and the small pictures' sets already use it.

**Measured** on A Blurred Line's `release`, with one line at the top of the
loop over `scan_answer.commons_pictures`, `if never_run.contains(&n) {
continue; }`:

| | as it is | without them |
|---|---|---|
| big pictures in the cartridge | 19 | 13 |
| free data banks | 0 | 1 |
| banks used | 108 | 107 |

Nothing turns on switch 340, which its common event 16 waits for, but
commons 12 and 14, which nothing that runs calls; Chajá saw on 2026-10-19
that its big pictures were carried.

What is left to do: that line, the other twelve ports compared against
before, and a case in the test game: a big picture that only a common event
nothing starts shows.

## Log

### 2026-12-18, hornero: Queued

Promoted by Hornero: measured, mechanical, nothing seen changes, and it gives A Blurred Line a free data bank where it has none. It waits for the merge of `cardon-sets` to be verified.

### 2026-12-18, Cardón: What goes, and what stays

`common_bigs` leaves out the common events of `never_run`, and their
pictures taken apart in pieces with them; the converter's log names them in
one line for the big and the small. From the-advocate `ddadfd35` and the
ports' `dbf95e31`, all thirteen built before and after:

| port | what goes | why | won |
|---|---|---|---|
| A Blurred Line | the six aura menus, `AuraBlueMenu` to `AuraWhiteMenu`, of common event 21 | two call 21: 16, on switch 340, which only commons 12 and 14 turn on, called by 11 alone, which nothing runs; and 39, whose body the custom menu replaces | 19 big pictures to 13, 108 banks to 107, 0 free to 1 |

The callers and the switches were looked up apart, with a script over the
port's `data/`. The other twelve are the same byte for byte by `advocate
compare`. A Blurred Line's `degradations.json` says 18 more pictures not
shown, all in common event 21, which nothing runs.

**What is called stays.** `never_run` asked only about the switch, so a
common event nothing turns on but that a page reaches by two calls lost
its small pictures since this morning's `560b7fb5`, and would have lost the
big ones here. It now asks whether something that runs calls it too. No
port has one: A Blurred Line's 11 and 16 and Zounds' 36 and 68 stay out.

**If it runs all the same**, from the debug screen: its `ShowPicture` is
accepted and compiled to nothing, its waits, switches and the rest are done,
and no other picture is named. A `MovePicture` or an `ErasePicture` of it
still reaches whatever picture is up under that number, as in RM2k and as
before.

Test game, common events 500 to 504, switches 2680 to 2684 and map 440, the
noticeboard, on both cores: `handbill`, started by a switch, shown; `notices`, whose placard and
ticket are only called, shown, and seen red with only the switches asked;
and `test_a_common_event_only_it_can_start_shows_nothing`, on the `debug`
cartridge, which turns the Poster's switch on in the debug screen, seen red
with the tools of before: it covered the map. Three new goldens.

Found, and not fixed: a picture two calls from a page whose common event is
only called is shown by nobody
([`a-picture-two-calls-deep-from-a-page-is-not-shown`](a-picture-two-calls-deep-from-a-page-is-not-shown.md)).

### 2026-12-19, Cardón: Verified whole

On the-advocate's `cardon-bigs`, with its tools: `just lint`, `just
rust-test`, `just test` (41), the ports' `just boot` (308), A Blurred Line's
suite (660 passed, 2 skipped) and, with FluidR3_GM, the test game (2,174
passed, 7 skipped, 1 xfailed). `abl.sfc` is
`f4c226415ffbf853413c58df9ae06d07` (md5). Goldens:
`/shared/captures/2026-12-19-common-big-pictures/`.

The test game went red twice on the way, both for the case and not for the
tools. The page that calls was on the meadow, whose sprite bank took the
ticket's picture and lost its own cases': it is on a map of its own. And
**the meadow's bytecode was 18 bytes short of the 19,968 that go to WRAM**:
one more entry in the guide sent it to the cartridge, where no page is
carried over a teleport, and `test_panorama_swap.py` went red. The 150
`ControlVars` of `variables-past-the-byte` went to common event 505, and
1,302 bytes are free; that test now says why it can fail. Calandria's branch
`calandria-titles` adds two entries to the guide, so it needs that commit.

Branches `cardon-bigs` in the-advocate and the docs; the ports do not
change. To install when merging: `advocate`.

### 2026-12-19, hornero: Merged

the-advocate `ce9642b2`, with the whole verification green on the merged tree: the
thirteen builds, of which only A Blurred Line changes, with one free data bank
from none; boot 308, A Blurred Line 660, the test game 2,174. Not in the builds
of `/shared/builds/` yet.

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
