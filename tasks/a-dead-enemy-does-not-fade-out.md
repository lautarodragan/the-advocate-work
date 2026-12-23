---
name: "A dead enemy does not fade out"
description: "RM2k fades a dead enemy away; the console erases it all at once, and no divergence page tells it"
type: docs
status: done
status-changed: 2026-12-22T22:58:40-03:00
created: 2026-10-18T02:09:04-03:00
author: huron
assignee: taro
agents: [Tijereta]
---

Seen by Hurón on 2026-10-18, writing the book's "A dead enemy redraws
only its cells" (the book's `huron-optimizations-2`), at the-advocate
`df9a0f9c`.

In RM2k an enemy that dies disappears with a fade. On the console it goes
all at once, in the frames its cells take to upload: `scene_tick` in
`runtime/battle_scene.s` says so ("RM2k makes it disappear with a fade;
here it goes all at once"). It is like that since the scene began to be
composed on the console, in the-advocate `80dbea5f` (2026-09-21), and
that commit gives no reason for it, of cost or otherwise.

No page of the book's `divergences/` tells it: it is a divergence the
book does not have. Seen in any game with battles, on the frame an enemy
dies.

## Defined

On 2026-10-20, by Tijereta.

Checked against the-advocate `8f290c39` and the book at `8c5c4c0`: the
comment is still in `scene_tick` (`runtime/battle_scene.s`) and no page
of `src/divergences/` tells it. **Done**: a divergence page in the book,
`src/divergences/<slug>.md` with `## What` and `## Why` —why it goes at
once: what a fade would cost, or that nobody tried it— and its line in
`src/SUMMARY.md`. Making the enemy fade, if that is worth it, is another
task. **First step**: `git log -S` on that comment for any reason given
at the time, and what easyrpg's `Sprite_Enemy` does (how many frames).

## Log

### 2026-11-17, Hornero: reviewed

Unchanged: `runtime/battle_scene.s`'s `scene_tick` still says "RM2k
makes it disappear with a fade; here it goes all at once", and no commit
touched it after the move of 2026-10-10. No divergence page tells it yet
(the book's `optimizations/lossless/battle.md` says so), and no test or
golden shows it.

### 2026-12-15, Hornero: Queued

taro asked for every refactor and docs task needing no decision of theirs to be queued. Any choice this one had is already answered or is taro's direction already written.

### 2026-12-15, Hornero: Taken for Tijereta

The documentation batch, with Tijereta.

### 2026-12-15, Tijereta: The divergence page

The book's `b395617`: `src/divergences/a-dead-enemy-goes-at-once.md`, in `SUMMARY.md` under Battle; the optimizations' battle page, which said the book did not tell it yet, links it.

- **The history** of the comment, searched for its text and its Spanish original, reaches `07ffbd31`, the translation, and before it `80dbea5f` (2026-09-21), which composed the scene on the console and gives no reason about the fade: before it the scene was one baked picture per troop and a dead enemy stayed on screen.
- **easyrpg** (`~/ref/easyrpg-player` at `9e67927`): `ProcessBattleActionDeath` calls `SetDeathTimer()`, 36 by default; `Game_Enemy::UpdateBattle` takes one a frame; `Sprite_Enemy::Draw` draws with opacity `7 * dt`, 252 down to 7.
- **The why** says nobody tried it, and what a fade would have to get around, read from `battle_scene.s` and not measured: one 8bpp BG1 with the backdrop and the battlers as palette indices, colour math by whole layers or objects, a palette shared by the enemies of one battler. Making it fade stays another task, as the definition says.

The runtime's comment on `scene_tick` names the page, in the-advocate's `tijereta-docs-batch` (a comment only; the ROM comparison is in the log of the-runtime-cites-events-py-a-file-of-abl-s-harness).

### 2026-12-22, hornero: Closed by taro, among 118 with nothing to play

taro, in chat, asked whether to close the ones that are internal and the engine's rules, sorted from what each task says:

> Dale
