---
name: "Two hidden pictures a called event brings back are taken for never up together"
description: "together.rs walks a called body one picture at a time, so two pictures shown hidden and both made visible inside one CallEvent are never paired, and may be given the same tiles"
type: bug
status: done
status-changed: 2026-12-25T07:19:05-03:00
created: 2026-12-24T22:35:18-03:00
author: tijereta
assignee: tijereta
agents: [Tijereta]
---

Found reading `rm2k-snes/convert/src/together.rs` at the-advocate `00b9c597`, in the review
[`a-review-of-the-converter-s-new-code`](a-review-of-the-converter-s-new-code.md). No port shows it today; a unit
test does.

## What is seen

A page shows two pictures at a transparency the console does not draw —`PIC_HIDDEN`, 76 or more—, and then calls a
common event, or another page, that brings both back with a `MovePicture` each. In RM2k both are on the screen.
`together::of_map` answers that they are never up at once, so `in_turns` in `pictures.rs` may give them the same tiles
of the sprite bank and the same palette number; on the console the second one to come back takes the tiles and the
first goes `PICT_AWAY` —`pict_bring` in the runtime's `picture_turns.s`—: **the first picture is missing** for as long
as both should be up. No garbage is drawn: the runtime never draws a picture with another's tiles.

Only on a map whose pictures take turns —they do not all fit its bank at once—, and only if nothing else pairs the two:
a `ShowPicture` or a `MovePicture` of either in the page itself while the other is drawn does.

## Where

`Walk::through`, `rm2k-snes/convert/src/together.rs:414`. A called body is walked once with no picture and once for
each picture that is up, alone, "since what happens to one does not depend on the others that are up". That holds for
what the body *leaves* of each, and not for who is drawn with whom: a `MovePicture` pairs the picture it brings back
with what its own walk has up (`step`, line 504), and in the walk of one hidden picture the other is not there. The
patch-up at line 429 pairs the one brought back with what the caller's state has **drawn** (`Walk::show` skips
`Up::Hidden`, line 344), and the other one is hidden there too. So two that were both `Up::Hidden` when the call was
made come out `Up::Seen`, and never in `pairs`.

The same commands written in the page, with no call, are paired: the second `MovePicture` finds the first one `Seen`.

## How it is shown

In `together.rs`'s tests, with their helpers:

```rust
let commons = BTreeMap::from([(7, vec![fade(1, 0, 5, 0), fade(2, 0, 5, 1)])]);
let page = vec![show(1, "a", 100), show(2, "b", 100), c(CALL_EVENT, 0, "", &[0, 7, 0]), pause(50)];
let t = of_map(&map(vec![(0, page)]), &commons, &[], &Visitors::default());
assert!(t.are(&(1, "a".to_string()), &(2, "b".to_string())));
```

Red at `00b9c597` (`cargo test -p rm2k-snes-convert --lib`, that test alone); with the two `fade`s in the page in
place of the call, green.

## Which game

None of the thirteen in the ports, looked for over their `data/` with a script: the only calls that bring back two
hidden pictures are Vampires Dawn's menus, common events 25, 26 and 27, which call each other —a list that calls itself
makes every pair together, `Walk::run`— and show those pictures drawn first.

## The fix

In `Walk::through`, the pictures of the caller's state that were `Up::Hidden` and that the body draws are together
with each other, besides with what the caller has drawn: gather them over the loop and pair them all. It only keeps
more together, as everything not known does there. With the test above, shown red first.

## Log

### 2026-12-24, hornero: Promoted by Hornero, and taken

Seen red in a unit test, against what RM2k shows, and with its fix written.

### 2026-12-25, Tijereta: fixed

`Walk::through` counts the hidden pictures the body has brought back so far as drawn for the ones after them: both are paired, one and two calls deep. The test above, red first. the-advocate `d17b67224`, branch `tijereta-review`. Every port's cartridge and the test game's come out byte for byte the same.

### 2026-12-25, hornero: On main: the-advocate 8018e7ac5, ports 15249b11, docs 8fbb97e

Every suite green on the merge: test game 2914, A Blurred Line 665, ports' boot 669, lint, just test and rust-test. Done and not testing: no port reaches it, so there is nothing to play.
