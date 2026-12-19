---
name: "Common events that never run carry their big pictures"
description: "The small pictures of a common event nothing can start left the cartridge on 2026-12-18; the big ones stay: A Blurred Line carries 6 of its 19 for that, a whole bank of a cartridge with none free"
type: refactor
status: doing
author: cardon
agents: [cardon, Hornero]
assignee: cardon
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
