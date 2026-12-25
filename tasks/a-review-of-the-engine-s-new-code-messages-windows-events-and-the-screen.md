---
name: "A review of the engine's new code: messages, windows, events and the screen"
description: "What entered runtime/ since 2026-12-22 for messages, the screen's dimming, names, pages, routes and the vblank, read looking for what one change breaks of another"
type: research
status: done
status-changed: 2026-12-25T07:19:05-03:00
created: 2026-12-24T22:17:31-03:00
author: hornero
assignee: cardon
agents: [Cardón]
---

taro, in chat, 2026-12-24, with the week's quota about to reset:

> si querés lanzar algo con fable, ahora es cuando

The other half of the engine's new code. Range: the-advocate `94e742b0..00b9c597`. Read, not run in whole suites: each
finding is a draft of its own, with its file and line and the case that shows it.

## Log

### 2026-12-24, Cardón: what was read, three drafts and six suspicions

Read at the-advocate `00b9c597`, nothing built and nothing run: every
finding is a path followed in the code, caller by caller.

#### Read whole

`screen_dim.s`, `screen_hole.s`, `message_beside.s`, and of the rest of
`runtime/` what each of them calls or is called from: `tint.s`'s
`apply_tint_a`, `event_tint` and `copy_to_shadow`, `tint_fade.s`,
`screen_flash.s`'s tick, `picture.s`'s `pic_blend` and palettes,
`picture_far.s`'s `dim_repaint`, `big_picture.s`'s `big_clear`, `big_show`,
`big_erase`, `big_move`, `pic_covered` and `small_takes`, and `flush_video`
in `vblank.s` from the window's swap to `hdma_on`.

#### Read as the range's diff, with the code around each change

`message_layer.s`, `message_arrow.s` (`choice_skip`, `choice_line_end`, with
`message_tick` and `number_input.s`'s two `choice_opens`), `message_pace.s`
(`msg_not_up`, the inks, `msg_control`), `message_place.s` (`bare_boxed`,
`msg_hdma_build`'s `around_frame`, the masks), `window_system.s`
(`window_at_load`, `frame_place`, `frame_mask`, `face_decide`),
`actor_names.s` (the escapes, state by state), `action_key.s`
(`collision_here`, `collision_queue`, `standing`), `event_pages.s`
(`reclaim_slot`'s `plants`, `release_slot`, `keep_flags`, `kept_flags`,
`event_crossable`, `walker_conflicts`), `far_npcs.s` (`slot_rests`,
`slot_record`, `slot_npc`), `walk_by_type.s` (`walk_yields`, `walk_may_take`),
`message_face.s`, `messages.s`, `show_window.s`, `map_window.s`,
`save_game.s`, `boot.s`, `enter_map.s`, `phasing.s`.

#### Not read

The rest of `message_layer.s`, `action_key.s`, `event_pages.s`,
`far_npcs.s`, `walk_by_type.s` and `vblank.s` outside what the range changed;
`upload_line` and what follows it in `vblank.s`; what the save does past its
table and the weather's lines. No budget of a vblank was measured: where two
of these ask for the same lines of one, it is told below as a suspicion.

#### Proven, each in its draft

None is reached by a port today; each says which game would.

* [`what-is-beside-a-frame-is-composed-in-the-buffer-a-shadow-s-tables-live-in`](what-is-beside-a-frame-is-composed-in-the-buffer-a-shadow-s-tables-live-in.md)
* [`a-bare-message-over-a-screen-a-black-picture-took-to-black-gets-a-box`](a-bare-message-over-a-screen-a-black-picture-took-to-black-gets-a-box.md)
* [`a-blank-face-takes-the-box-off-a-bare-message-over-a-panorama`](a-blank-face-takes-the-box-off-a-bare-message-over-a-panorama.md)

#### Suspicions, not proven

* **A hole's light may go out for a frame.** `vram_drain` uses channel 7 to
  zero a pose's slot on any vblank with a pose queued
  (`load_graphics.s:517`), and `hole_hdma` puts the channel back at the hole's
  table later in the same vblank. With no window up, that is after `bit
  HVBJOY` (`vblank.s:458`): a vblank that ran past its end skips it, HDMAEN
  keeps channel 7 on, and the frame reads its table at `pose_zero`, which
  ends it at once. Window 2 stays where the last line left it and the math
  blacks the screen outside it. It needs a vblank that overruns on Ib's map
  122, which was not measured. A shadow has had the same road since it has
  channel 7.
* **A hole's first frames under a box**: `hole_hdma` sets `HOLE_LIT` before
  `hdma_on` says whether HDMAEN was written; late twice in a row, the second
  frame has the math on and channel 7 off.
* **The vblank a hole goes**, `hole_off` writes CGWSEL after `pic_blend` did:
  a translucent picture, or a shadow, is not mixed on that frame.
* **A darkness does not move in a battle**: `dim_tick` is the map loop's
  alone, where the tint's fade also runs in `ba_tone_tick`. A `MovePicture`
  of a black picture that a battle interrupts goes on after it.
* **A saved game carries no picture**, so neither a darkness nor a hole: a
  game saved under one loads lit. It is so for every picture and older than
  the range; whether Ib can save in its dark room was not looked at.
* **Zounds, a frame and a ShowWindow**: with a box's lines blanked and no
  window up, `beside_room` lets the steps run to line 258, and `sw_vblank`
  comes after them on that road.

### 2026-12-25, Cardón: the drafts fixed, and the first suspicion measured

The three drafts are fixed, each in its log. The first suspicion is true of the
bush and was not seen of the hole nor of the shadow:
[`what-channel-7-draws-goes-out-for-a-frame-when-a-vblank-runs-past`](what-channel-7-draws-goes-out-for-a-frame-when-a-vblank-runs-past.md),
with its numbers. The other five stay as they are told above, read and not
measured.

Learnt on the way: a map with a bush and one with a hole in the `test-vblank`
cartridge took the easel's copy to line 259 on bsnes, one past the margin its
test asks and still in the vblank: those two have a cartridge of their own.

### 2026-12-25, hornero: On main: the-advocate 8018e7ac5, ports 15249b11, docs 8fbb97e

Every suite green on the merge: test game 2914, A Blurred Line 665, ports' boot 669, lint, just test and rust-test. Nothing to play.
