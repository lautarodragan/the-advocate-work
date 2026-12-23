---
name: "Two messages in a row close the box between them"
description: "In RM2k two ShowMessage in a row keep the box open and only change the text; ours hides it and shows it again"
type: bug
status: done
status-changed: 2026-12-10T22:53:31-03:00
created: 2026-12-09T21:38:48-03:00
assignee: taro
author: hornero
agents: [Hornero, Carpintero]
links:
  found: [a-box-with-another-face-closes-the-window-between]
---

taro, on 2026-12-09, playing Vampires Dawn in the build of the-advocate
83a9a55b and the ports b6b5ee71:

> en RPG Maker, por lo que vi, si hacés dos ShowMessage seguidos, no se oculta la caja de mensaje entre uno y otro — simplemente se mantiene abierta. Nosotros la escondemos y mostramos nuevamente.

What to do: find RPG_RT's rule —EasyRPG's `Window_Message` and
`Game_Interpreter` in `~/ref/easyrpg-player`: when the window closes and
when it stays for the next message, and what a face, a change of
`MessageOptions` or a command in between does to that—, `git blame` where
ours closes it, and keep it open where RM2k does, with a case in the test
game. It changes what is seen towards RM2k with nothing to choose.

## Log

### 2026-12-09, Hornero: taken for Carpintero

taro asked for it on 2026-12-09; taken for Carpintero.

### 2026-12-09, Hornero: opened

taro reported it on 2026-12-09, playing Vampires Dawn.

### 2026-12-09, Carpintero: RPG_RT's rule, from EasyRPG

Read in `~/ref/easyrpg-player` (`window_message.cpp`/`.h`,
`game_message.cpp`, `game_interpreter.cpp`, `game_map.cpp`):

* The A on a box's last page calls `FinishMessageProcessing`, which starts
  the close animation (7 frames on the map, 0 in battle) and sets
  `close_started_this_frame`. The window is still visible.
* `Game_Map::Update` runs the message's update **before** the foreground
  interpreter, on the same frame. The foreground's `CanShowMessage(true)` is
  `!is_active || close_started_this_frame`, so on that frame —and only
  that one— `ShowMessage`, `ShowChoice`, `InputNumber`,
  `MessageOptions` and `ChangeFaceGraphic` run.
* `StartMessageProcessing` opens with `SetOpenAnimation(!IsVisible() ? 7 : 0)`:
  a window still closing is visible, so it opens with 0 frames, which
  cancels the close. `InsertNewPage` clears the contents, puts the window
  at the position `MessageOptions` says now, and draws the face.
* So **anything the page reaches before ending the frame keeps the window
  up**: switches, variables, a face change, `MessageOptions` —the window
  jumps to its new place, no close—, and the next page waiting, which the
  `while (!interp.IsRunning())` starts on the same frame. A command that
  ends the frame —a `Wait`, a route that waits, a page that ends with
  nothing waiting— lets the close go through; the next frame
  `CanShowMessage(true)` is false while it closes, and the box after opens
  a window again (7 frames).
* A choice picked and a number entered end in `FinishMessageProcessing`
  too: the same rule.
* Parallel interpreters: `CanShowMessage(false)` is `!is_active` only, so
  they never take a closing window; besides, they run before the message's
  update.

### 2026-12-09, Carpintero: The window stays up for a box opened on the tick the one before closed

Blame of the close: `stz msg_open` on the A in `events_tick` is from the
first message window (2026-09, `paginas_de_eventos.s`), with no reason
tied to the box after it; what it does protect is `msg_face_vblank`'s
note (18f04b89, 2026-12-08): no window is up while a box's lines go up,
so `msg_face_fill` can write channel 5's table out of the vblank.

the-advocate, branch `carpintero-msgrow`:

* `6d25033f` the test game's case `boxes-in-a-row` (tester, "Boxes") and
  `tests/test_boxes_in_a_row.py`: the window looked at on every tick from
  each A to the next box. Red on the old runtime on both cores ("the
  window went off between two boxes in a row").
* `812965ea` the runtime. `msg_held` (BSS, `low_ram.s`): `events_tick`
  clears it on entering and sets it where the A or the `\^` closes a box;
  `choice_pick` (`gold_window.s`) and the number's A (`number_input.s`)
  set it too. `msg_keep` (`message_place.s`), at the end of
  `msg_face_begin`, turns `msg_open` back on for a foreground box with
  `msg_held`, if it draws in the same place and background
  (`MSG_PLACE_WAS`, noted by `msg_place`) with the same face and side
  (`MSG_FACE_WAS`, `MSG_FACE_RIGHT_WAS`, noted on every box). Comments in
  `message_face.s` and `message_pace.s` follow.
* `38f3b47e` `test_event_experience.py`'s `window_ready` took
  `msg_state` 2 with the window on as "ready": with the window kept it is
  "blanked, about to be typed". Now `box_up()`.

**Measured, and why the face is a condition**: kept up across a face
change, the test game's `faces` showed three or four frames of the old
face in the new face's colours and the other way round (the image in the
draft). So a box with another face, side, place or background still closes
and opens: draft
[`a-box-with-another-face-closes-the-window-between`](a-box-with-another-face-closes-the-window-between.md),
with a question for taro. Same face or none: the old text is blanked a
line a frame in the window up, then typed.

The band's hooks: `band_off` and `msg_hdma_build` still run in the vblank
where the box is done blanking (`msg_state` 2), kept or not;
`band_with_window` every frame with `msg_open`. The band's own check reads
`msg_state | msg_open`, which was already non-zero from the A's tick on
(`msg_start` sets `msg_state` in the same tick), so it sees no gap either
way.

Book (docs branch `carpintero-msgrow`, c106ffa): a bullet in "What message
escapes do not model", "The pace", and the row of `internals/events.md`.

### 2026-12-09, Carpintero: Verified on the merged trees; to testing

Desert Nightmare's release did not link with `msg_keep` beside
`msg_place`: FAR2, bank $C0, 11 bytes over. `msg_keep` moved to FAR3
(`5b4f26d3`); `msg_place` keeps 8 bytes there.

Three boot tests in the ports took the window going off for "the box is
over" (ports `afe3424a`, no golden changed): Zounds' ship
(`test_zounds_ship_messages.py`) and Desert Nightmare's corridor
(`test_desert_nightmare_after_the_bar.py`) now see a box open once its
lines are blanked —`msg_open` and `MSG_TYPE` past `TYPE_BLANK`—; the Book
of Three's Gurgi photo moved from tick 311, which now has the window kept
up between two boxes, to 400, inside 382–474 where the picture is the old
golden pixel for pixel on snes9x.

Merged `main` into the three branches (the-advocate `ab217e9f`, ports,
docs) —the hub's Map0001.json conflicted and was regenerated with
`python3 tests/hub.py`— and ran, with `just install-local .local-tools
advocate` of the merged tree:

* the test game, `just test -n 4`: 1655 passed, 52 skipped, 1 xfailed, both
  cores; `just lint`: clean;
* ABL's `just tests`: 665 passed, 2 skipped; `abl.sfc` sha256 `2c54a652…`;
* the ports' `just boot` (builds every game): 254 passed.

Captures: `/shared/captures/2026-12-09-boxes-in-a-row/` —the six new
goldens, each tick from every A to the next box, and `faces` kept up across
face changes (not shipped)—.

**Not covered**: an `InputNumber` after a box (its close sets `msg_held`,
nothing runs it); a box from the next page waiting, which the same tick
starts; `MessageOptions` between two boxes (closes, as a place change);
the console's timing, only the emulators'. Desert Nightmare's "Known
issues" line about its box closing between two messages "with something
else in between —a wait, a sound—" was not touched: a sound between them
should now keep it up, unverified.

To merge: reinstall `advocate`.

### 2026-12-10, Hornero: merged and delivered

Merged on the-advocate 59ff4aba, ports 5e855b09, docs ce45f01, after Mulita's counter and Calandria's palettes. Verified on the merged tree: just test 31, just lint, test game 1655 passed 52 skipped 1 xfailed, ports build and boot 254, ABL 665 passed 2 skipped. Every game and ABL delivered to /shared/builds/.

### 2026-12-10, Hornero: done, by taro

taro closed it on 2026-12-10.
