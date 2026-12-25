---
name: "A blank face takes the box off a bare message over a panorama"
description: "face_decide puts MessageOptions' bare bit back for a blank face, after bare_boxed took it off: the message the build boxed comes out bare; no port has frames and a boxed map yet"
type: bug
status: done
status-changed: 2026-12-25T07:19:05-03:00
created: 2026-12-24T22:37:43-03:00
author: cardon
assignee: cardon
agents: [Cardón]
---

Found reading, in the review
[`a-review-of-the-engine-s-new-code-messages-windows-events-and-the-screen`](a-review-of-the-engine-s-new-code-messages-windows-events-and-the-screen.md),
the-advocate at `00b9c597`. **No port reaches it today**: it takes a
cartridge with a frame drawn by pictures and faces —Ib, Zounds— that also has
a map in `boxed_texts`, and neither has one (the list is in
[`the-letters-of-a-bare-message-go-on-black-over-a-panorama`](the-letters-of-a-bare-message-go-on-black-over-a-panorama.md)).

## What would be seen

A message without its background over a panorama, on a map and at a position
where the build said it goes in a box, comes out bare all the same when the
face set for it is a blank one —all transparent, the way Ib makes room for a
portrait that is a picture—: letters on black where the panorama is, which is
what the box was for.

## Why

`msg_start` decides in two calls, one after the other (`runtime/messages.s:412`):

1. `msg_place`, which ends in `bare_boxed` (`runtime/message_place.s:120`,
   `:144`): the map and the position are in `boxed_texts`, so `MSG_BARE`
   comes off `MSG_PLACE`.
2. `msg_face_begin`, which with frames and faces in the cartridge calls
   `face_decide` (`runtime/message_face.s:260`,
   `runtime/window_system.s:541`). For a blank face it draws nothing and
   undoes the background a face forces: `MSG_PLACE |= FAR_MSG_OPTIONS &
   MSG_BARE` (`window_system.s:564`). That puts back what
   `MessageOptions` asked for, and with it takes off the box `bare_boxed`
   had just given.

`face_decide` is from before `bare_boxed` (2026-12-24), and means to undo
only what `msg_face_begin` did three lines above it.

## What to do

`face_decide` puts back the bit `msg_place` left, not the one of
`FAR_MSG_OPTIONS`: `msg_face_begin` keeps `MSG_PLACE`'s `MSG_BARE` before it
clears it and hands it on, or `bare_boxed` runs after the face is decided. A
case in the test game: a blank face, a bare message, a boxed position.

## Log

### 2026-12-24, hornero: Promoted by Hornero, and taken

Verified in the code, with one right fix; no port shows it today, so nothing seen changes.

### 2026-12-25, Cardón: fixed

the-advocate, `cardon-review`, `6725593c4`: with frames in the cartridge a face
forces the background in `face_decide`, where it is known to be drawn, and a
blank one leaves what `msg_place` decided. The ferryman says one with a blank face
set; `test_letters_over_a_panorama.py` was red before, on `release`.

### 2026-12-25, hornero: On main: the-advocate 8018e7ac5, ports 15249b11, docs 8fbb97e

Every suite green on the merge: test game 2914, A Blurred Line 665, ports' boot 669, lint, just test and rust-test. Done and not testing: no port reaches it, so there is nothing to play.
