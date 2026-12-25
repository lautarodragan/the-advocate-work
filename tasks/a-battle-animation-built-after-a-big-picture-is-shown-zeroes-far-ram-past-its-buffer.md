---
name: "A battle animation built after a big picture is shown zeroes far RAM past its buffer"
description: "big_load decompresses into LZ2_BUFFER without telling the animation its last row's tile list went; the next row built erases 'the previous one' from the picture's tilemap, and a tile number of 64 to 127 zeroes 32 bytes past ANIMB_BUF; read, not seen"
type: bug
status: done
status-changed: 2026-12-25T11:00:52-03:00
created: 2026-12-24T22:26:05-03:00
author: aguara
assignee: aguara
agents: [Aguará]
---

Read by Aguará on 2026-12-24, at the-advocate `00b9c597`, in
[the review of the engine's new code](a-review-of-the-engine-s-new-code-animations-pictures-sounds-and-movies.md).
**Not seen in any game and not run**: it comes from reading the code. It
is not new in the range reviewed: the row builder and the big picture's
load both come from before it.

## What happens

`anim_row_build` (`runtime/battle_animation_frames.s`, the `erase` loop
at its top) starts by zeroing in `ANIMB_BUF` the tiles of the last row it
built. It finds them by walking again the list it decompressed then,
which `ANIMB_PREV` points to: one of two places in `LZ2_BUFFER`, at its
start and `ANIM_B_FRAME_MAX` bytes on. Each entry is a tile number, 0 to
63, and 32 bytes; a byte with bit 7 set ends the list. For each number
`n` it writes sixteen zero words at `ANIMB_BUF + 32 * n`.

`ANIMB_PREV` is only forgotten by `anim_buf_clear`, and its header says
why: whoever overwrites `LZ2_BUFFER` has to call it, because "erasing
whatever is there now would write past `ANIMB_BUF`, whose tile numbers go
up to 63 and a byte up to 127". `enter_map`, `back_to_map`, the
panorama's change (`pano.s`), `ChangeTileset` (`tileset.s`) and a
`TileSubstitution`'s layer (`sub_bulk` in `map_window.s`, "its last
frame's tiles are about to go") do.

**`big_load` does not** (`runtime/big_picture.s`): `big_ahead`
decompresses the picture's tilemap, 4 KB, into `LZ2_BUFFER` from its
start —over both places—, `big_move_pictures` moves the sprites through
the same 4 KB, and `big_reload_sprites` decompresses the sprite bank
there. Nothing in `big_picture.s`, `big_picture_zoom.s` or `picture*.s`
touches `ANIMB_PREV`. And `anim_drawing_tick` builds rows whether a big
picture is up or not: only the upload asks `BIG_ON` (`anim_drawing_oam`).

So, on one map and with no teleport, menu, shop, save screen or battle
in between:

1. a `ShowBattleAnimation` draws at least one row that is not
   `ANIM_B_PLAIN` (`ANIMB_PREV + 2` is `^LZ2_BUFFER` from then on, also
   after the animation ends);
2. a `ShowPicture` of a picture that goes to the layer runs `big_load`;
3. the same animation, if it still lasts, or any later one, builds its
   next row: the `erase` loop reads the picture's tilemap —or the sprite
   tiles that went through— as a list of tiles, every 33rd byte, until
   one with bit 7 set. Each byte from 64 to 127 on the way zeroes 32
   bytes between `ANIMB_BUF + $800` and `ANIMB_BUF + $1000`.

What is there depends on the cartridge, since the linker places
`FARBSS`. In A Blurred Line's (`build/debug`'s `.dbg`, `ANIMB_BUF` at
`$7E4DF8`): `LZ2_TRAMPOLINE_LIT`, `MENU_EXP_TEXT`, `far_lvl`, `LVL_BOX`,
`CARRY_MAP`, `ROUTE_CARRY`, `EX_FRAMES` (with `MSU_SE_NEXT`),
`BATTLE_ON`, `far_pair_state`, `far_pair_list`. So: levels, the carried
route, the parallel pages' state, or the decompressor's trampoline,
zeroed 32 bytes at a time, on some pictures and not on others.

The row built is wrong too, less visibly: the tiles of the row before
are not erased from `ANIMB_BUF`, and go up with the new one's. Its
objects do not read them.

## Which games reach it

Not looked for exhaustively. A page that plays an animation, shows a
picture and plays another one before erasing it exists in A Blurred
Line (map 311, EV0004), Desert Nightmare (map 47, EV0025) and all over
Vampires Dawn; in the first two the picture is a small one or a black
over the screen, so they do not get here, and Vampires Dawn's were not
checked one by one. The picture does not have to be in the same page:
any big picture shown on a map where an animation was drawn since the
map was entered, followed by an animation while it is up.

## The fix

`big_load` calls `anim_buf_clear` when `ANIMB_PREV + 2` is not zero, as
`sub_bulk` does, before `big_ahead`; an animation being drawn sends its
drawing again at its next frame (`anim_rows_forget`, which
`anim_buf_clear` calls). `anim_buf_clear` also zeroes `BIG_SET`, which
`big_load` reads further down to know whether another big picture had
already put the window's tilemap in place: so it goes before that read
and `BIG_SET` is kept across it, or only the buffer and `ANIMB_PREV`
are cleared there. A case for the test game: an animation, a big
picture, an animation, and the bytes after `ANIMB_BUF` compared.

The veil's and the shade's loads (`veil.s`, `shade.s`) decompress into
`LZ2_BUFFER`'s start too and were not read: the same question for them.

## Log

### 2026-12-24, hornero: Promoted, and taken

Read again by Hornero in the code, and it holds: `big_ahead` writes `LZ2_BUFFER` and nothing says so to `ANIMB_PREV`. A bug with one right fix; first seen red in the test game.

### 2026-12-25, Aguará: Fixed on aguara-bigprev: big_ahead erases the row and forgets its list

Branch `aguara-bigprev` of the-advocate, worktree `~/scratch/aguara/bigprev`, head `cf7ba48e1`, with main `a1f647ad` merged in.

**The case**, `animation-under-a-big-picture` in the test game (workshop map 24, the Director's page 21, variable 2210 at 21; hub group "Under a picture") and `tests/test_animation_under_a_big_picture.py`: the Blow started without waiting, the Curtain shown a tenth of a second later, the Blow again under it. After every row built it compares `ANIMB_BUF` with that row's list, and the far RAM after the buffer across the tick.

**Seen red on snes9x and bsnes** before the fix: on the tick the Curtain comes up a row is built after `big_load`, and it kept nine tiles of the row before (2, 3, 5, 17, 18, 33, 34, 37, 53), erased by the picture's tilemap instead of by its list. So the bug is reached on the very tick of the load when an animation is running, not only by a later animation. **What the case does not execute**: the write past `ANIMB_BUF`. The Curtain's tilemap has no byte from 64 to 127 where the walk looks; another picture's would.

**The fix**, in `big_ahead` (FAR4, no byte in bank 1): with a row built, `ANIMB_BUF` is zeroed and `ANIMB_PREV`'s bank cleared, before the tilemap or the sprites go through the buffer, for a fed layer too. Not `anim_buf_clear`: it zeroes `BIG_SET`, which `big_load` reads further down, and forgets the rows in VRAM. The zeroed buffer is never uploaded: `anim_drawing_oam` gives no row its vblank while `BIG_ON`, and the picture's going passes through `back_to_map`.

**The other writers of `LZ2_BUFFER` on a live map**, read again on this main: the veil's and the shade's loads run only from `load_above`, under `enter_map` and `back_to_map`; a panorama's change, live or not, a tileset's and a substitution's layer call `anim_buf_clear`; menus, the custom menu's portrait, the debug screen's stage and the movie come back through `back_to_map`; `big_move_pictures` and `big_reload_sprites` run inside `big_load`, after `big_ahead`; a face from the `.msu` is held in the text layer's RAM.

**Run on the branch, with its tools**: `just test-game`, 2908 passed, 8 skipped, 1 xfailed; A Blurred Line's `just tests`, 665 passed, 2 skipped; the ports' `just build` and `just boot`, 669 passed; `just lint` and `just test` (41 passed), green. No golden changed.

### 2026-12-25, hornero: On main

the-advocate `cf7ba48e`, which had main whole: what Aguará ran is what is on main.

### 2026-12-25, hornero: Done: the-advocate 3baefc0e6, the ports 78c9753e

Nothing one can look for while playing: its tests hold it. In the builds of 2026-12-25 too.
