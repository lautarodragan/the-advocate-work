---
name: "A review of the engine's new code: animations, pictures, sounds and movies"
description: "What entered runtime/ since 2026-12-22 for battle animations, big pictures, movies and kept sound effects, read looking for what one change breaks of another"
type: research
status: coded
status-changed: 2026-12-25T05:41:34-03:00
created: 2026-12-24T22:17:31-03:00
author: hornero
assignee: aguara
agents: [Aguará]
---

taro, in chat, 2026-12-24, with the week's quota about to reset:

> si querés lanzar algo con fable, ahora es cuando

Seven thousand lines of assembly entered in two days, by eight agents, each verified against main. Range: the-advocate `94e742b0..00b9c597`. Read, not run in whole suites: each
finding is a draft of its own, with its file and line and the case that shows it.

## Log

### 2026-12-24, Aguará: what was read, what came of it, and what was not read

Read at the-advocate `00b9c597`, nothing built and nothing run: every
conclusion here is from the code.

#### Found

One draft:
[`a-battle-animation-built-after-a-big-picture-is-shown-zeroes-far-ram-past-its-buffer`](a-battle-animation-built-after-a-big-picture-is-shown-zeroes-far-ram-past-its-buffer.md).
`big_load` overwrites `LZ2_BUFFER` without `anim_buf_clear`, and the next
row `anim_row_build` builds erases "the row before" from the picture's
tilemap: zeros past `ANIMB_BUF`. Older than the range.

And one more caller for a task that is already being done:
`movie_play` (`movie.s`, two `msu_data_seek_l` and one
`msu_data_valid_l`) moves the MSU-1's data port without resetting
`MSU_SE_NEXT` in a cartridge without `MSU_VERSIONS` —Ib's, the one that
plays a movie—, as the backdrops and the save's flush in
[`msu-data-seek-does-not-forget-where-the-effects-left-the-port`](msu-data-seek-does-not-forget-where-the-effects-left-the-port.md).
The fix that task names, in `msu_data_seek` itself, covers it; one put
anywhere else has to cover the movie too. In Ib the page that plays it
comes after several boxes, so the map's effects are up by then.

#### Looked for and not found

* **The movie against the rest** (`movie.s`, whole; `op_movie`): the NMI
  only counts `boot_frames`, so nothing writes the PPU or channel 0 under
  it; channel 7, which it leaves pointing at the port, is set again by
  each of its users before use (`shadow_hdma`, `hole_hdma`, `vram_drain`,
  the menus); its VRAM is inside what a battle takes, and it comes back
  the way a big picture does; `msu_start` always writes the track, so
  the movie's is not resumed by a song; without a `.msu` nothing is
  touched; a track that is not on the card leaves the pictures silent.
  `op_movie` refuses under a big picture.
* **Kept effects** (`kept_effects.s`, whole; `package_load_done`,
  `place_sample`, `upload_one`, `effect_now_l`, `pump`, `sound_play`): a
  kept effect is never played, a place taken by another effect is
  forgotten by `record_effect` before the version is asked, what is kept
  goes before anything is left out or compacted, on both ways into
  `kept_go_l`, and the stack is even on each.
* **The flash an animation owns** (`anim_drawing_tick`): the three places
  that start a screen flash write `FLASH_OF_ANIM`, and a map change zeroes
  `ANIM_N`.
* **`big_again`** after a battle, a shop, the menu or the slots:
  `anim_buf_clear` zeroes `BIG_SET` before it, so the window's tilemap
  and the layer above are put in place again; `picc_reload` leaves
  `BIG_SPRITES` saying the bank is whole after `load_sprite`.
* **The scroll's own ramp** (`big_move_y`, `big_y_step`), the paces past
  255 frames (`big_move_fx`, `pic_pace`, `pic_skips`): the arithmetic.
  The hardware divider is not used by `irq_music`.
* **The battle scene's state in `BATTLETOP`**: only `SCN_ORIGIN` is
  touched outside a battle, and it stayed in the pool.
* **The loose segments** `LOOSE_movie`, `LOOSE_kept_effects`,
  `LOOSE_picture_turns`: far addresses, or the bank `op_movie` sets.

#### Suspicions, not proven

* A picture that takes turns, shown while a big picture that keeps the
  sprites is up, never gets its tiles until the layer goes: `pict_drain`
  runs from `vram_drain`, which `flush_video` skips with `BIG_ON`, and
  `pict_waits` keeps it undrawn meanwhile. The common events' sets say so
  of themselves (`big_reload_sprites`' header). The Longing Ribbon, the
  only cartridge with such pictures, shows its cards with no big picture
  up as far as its page reads.
* `big_fed_row` uses the direct page's `source` inside the vblank; whether
  any main-loop code holds `source` across a frame under a fed layer was
  not followed.
* The scroll of a move past 255 frames snaps to its end when the byte
  ramp arrives, up to its pace in frames early (`big_arrive` calls
  `big_y_arrive`): a few lines at most.

#### Not read

`battle_animation.s`: only the diff, not the whole file, and the row
builder's unrolled copy not at all. `big_picture.s`: the diff, `big_load`,
`big_keep`, `big_erase` and the sprites' way back; not the zoom
(`big_picture_zoom.s`), the wave, the slide nor `big_vblank`.
`picture_far.s`: the diff only. `audio_package.s`: `package_load_done`
and the pump; not `sorted_interval`, `wanted_fits`, the songs' marking nor
`battle_audio_load`. `msu_effects.s`: the two uploads and the directory;
not `se_msu_choose` nor the voices. `msu1.s`: the seek, the save's flush
and the signature. `battle_scene.s` and `battle_tone.s`: the diff only.
`msu_versions.s`, `screen_dim.s`, `screen_hole.s`, `message_*.s`: not
mine, and not read beyond what `vblank.s` calls.

### 2026-12-25, Aguará: The second pass: what entered since, the rest of the reading, the suspicions

Read on the-advocate `a1f647ad`.

**What entered since the first pass, no finding**: `msu_data_seek` marking the port moved always; `face_from_msu` and the `mvn` in `face_row_dma` (message_face.s) —a swapped face is first read from the main loop, in `msg_face_fill`, never in the vblank; `face_row_dma` now clobbers Y on such cartridges, which no caller keeps—; `on_entry_l` and `package_settle`'s untimed pump (audio_package.s) —the `.msu`'s effects go up too when the pump is not timed—; picture_common.s whole, with the pictures one at a time; bush_window.s whole and its three calls in vblank.s —channel 7 is set after `vram_drain`, which uses it for DMA in the same vblank—.

**The rest of the reading, no finding**: battle_animation.s whole; big_picture_zoom.s whole (the matrix, the division, the pieces, `big_m7_vblank`); in msu_effects.s the extra voices, `se_msu_choose`, `ex_take`, `se_extras_before`, `se_extras_after`, `ex_start`.

**Not read**: audio_package.s's older routines (`aram_*`, `sample_block`, `write_directory`, `song_now`, `song_list`, `place_song`, `song_per_msu`, the middle of `package_load_done`, `exit_extra` and the lists); msu_effects.s's `msu_pitch`, `se_msu_row`, `se_msu_length`, `msu_a_aram`, `place_effect`, `msu_point`, `msu_byte`, `msu_token`.

**The suspicions.**

1. `source` in `big_fed_row` against the main loop: **refuted**. The scratch is used only by spc700.s's upload, set and consumed inside one synchronous call, and by big_picture.s; `flush_video` runs only from the main loop's top and three other places, none inside an upload.
2. A turn picture shown under a layer that keeps the sprites gets no tiles until the layer goes: **true by reading, not run**. `pict_drain` is only `vram_drain`'s, skipped with `BIG_ON`. The same limit the common events' sets document; no cartridge found that reaches it. Open, no draft.
3. The scroll's snap when a ramp arrives: at most DY/256 lines, zero for the two games that scroll a big picture. Cosmetic, closed.

The one finding stays `a-battle-animation-built-after-a-big-picture-is-shown-zeroes-far-ram-past-its-buffer`, fixed on `aguara-bigprev`.
