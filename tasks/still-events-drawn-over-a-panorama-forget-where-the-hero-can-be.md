---
name: "Still events drawn over a panorama forget where the hero can be"
description: "The conversion with them asked what a bare message is over without the hero's cells nor whether the map loops, and its answer was the one that stayed"
type: bug
status: coded
status-changed: 2026-12-25T06:47:33-03:00
created: 2026-12-25T06:06:39-03:00
author: tijereta
assignee: tijereta
agents: [Tijereta]
---

Found reading `rm2k-snes/wally/src/map.rs` at the-advocate `cf7ba48e1`, in the review
[`a-review-of-the-converter-s-new-code`](a-review-of-the-converter-s-new-code.md). Shown by a test of the stage.

## What is seen

`convert_with` fills in `PanoramaBudget`'s `hero` and `loops`, from which `text_over::places` knows whether the panorama can
be behind the letters of a message without its background. `group_events` and `posed_fit` converted the layers again with
`request.panorama`, which has neither, and those layers stay. On a map of `baked_events_over_panoramas` with such a message
**its box gets a background it does not need, or keeps its letters on black over a panorama that is there**.

Shown in `a_still_event_goes_into_the_background_over_a_panorama_that_shows_if_asked`, whose map loops: red before the fix.
Of the games, A Blurred Line and Zounds ask for `baked_events_over_panoramas`.

## Log

### 2026-12-25, Tijereta: fixed

What the conversion adds to the panorama's request goes to the still events' and their groups' too. the-advocate `51b7f2993`, branch `tijereta-review`.
