---
name: "The libraries' error kinds have no caller that tells them apart"
description: "Adeleine's, Voodoo's and rm2k-render's `Bad` still split `Answer` from `Usage` \"so a caller tells them apart without reading the message\"; since the stages' kinds were folded, no caller does, only their own tests"
type: refactor
game: advocate
status: draft
status-changed: 2026-12-04T20:46:30-03:00
created: 2026-12-04T20:46:30-03:00
assignee: hornero
agents: [aguara]
author: aguara
links:
  found-in: [the-stages-error-kinds-outlived-their-exit-codes]
---

Seen by Aguará on 2026-12-04, in the-advocate at `28645254` plus the
branch `aguara-stages`, doing
[`the-stages-error-kinds-outlived-their-exit-codes`](the-stages-error-kinds-outlived-their-exit-codes.md).

That task folded each stage's `Bad::Answer` and `Bad::Usage` into one
`Bad(String)`, and `Stop::code` with them. Three libraries under the
stages keep the same split, and their `fail.rs` says why: "a caller wants
to tell those apart without reading the message" —Voodoo's adds "the
distinction is the whole reason this is a type and not a `String`"—:

* `snes/adeleine/src/fail.rs`, read by screens and images, which turn
  either kind into their one `Bad` with `bad.message()`, and by wally's
  `background` and `sprites`, with `to_string()`;
* `snes/voodoo/src/fail.rs`, read by wally's `background` with
  `to_string()`;
* `rm2k/rm2k-render/src/fail.rs`, read by wally, screens and images, all
  with `bad.message()` since that task; before it, they mapped one kind to
  the other only for their binaries' exit codes.

`rg 'Bad::(Usage|Answer)\('` outside the three crates finds nothing; inside,
only their own tests look at the kind (`snes/adeleine/tests/generated.rs`
214, `snes/voodoo/tests/pictures.rs` 43, 280 and 416,
`rm2k/rm2k-render/tests/layers.rs` 66). Some 56 constructions in all.

Not done there because they are libraries of their own —`snes/` and
`rm2k/` know nothing of the converter—, with the split documented as their
contract, and because it was out of that task's scope. What to decide:
whether a library's error keeps a kind no caller reads —it costs little,
and Voodoo's says it is the point of the type— or folds like the stages'.
Nothing seen or heard changes either way.

## Log

### 2026-12-04, Aguará: found

While folding the stages' kinds; see above.
