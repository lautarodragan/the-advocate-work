---
name: "An icon in an actor's name is dropped from a message"
description: "A ChangeHeroName's name may carry an ExFont icon, `$n`: RPG_RT draws it in the box that writes the name, and the console's name table has it without the icon, so The Longing Ribbon's techniques say `Rage [2x ]`"
type: feature
game: the-longing-ribbon
status: draft
status-changed: 2026-12-23T04:40:31-03:00
created: 2026-12-23T04:40:31-03:00
author: aguara
agents: [Aguará]
links:
  found-in: [a-colour-code-inside-an-actor-s-name-shows-as-it-is-written]
---

Found by Aguará on 2026-12-23, at the-advocate `31d828e3` (branch
`aguara-names`), while reading what the cartridge carries for each name.

**What is seen.** The Longing Ribbon's submenus of techniques, common events 4
and 13, write how much a technique costs with `ChangeHeroName`: `2x $n]`,
`2.5x $n]`, `[3x $n]`, ` [$g]`, ` [$k]`, after `\C[19]Rage [`. In RPG_RT `$n` is
an icon of the ExFont. In the cartridge the names are `2x ]`, `[3x ]`, ` []`:
the icon is not there, and the build does not say so. Read from
`slot_actor_text` in the build's `mapdata.inc`; not captured, since those menus
need a technique learned.

**Why.** The names a message writes at run time come from the text screens'
table, and those carry only the icons of the database's items and skills
(`screen_icons`, `rm2k-snes/screens/src/texts.rs`); the rest are dropped.
`ChangeHeroName`'s names are not among them.

**How many**: no other port renames an actor with an icon.

**To reproduce**: build The Longing Ribbon and look for `Rage [` in
`slot_actor_text`; `$n` in `data/db/commonevents.json`.

What would fix it: `screen_icons` takes the renames' too —the font has to have
room for them—, and `msg_name_letter`, in `runtime/actor_names.s`, moves an
icon's halves to the message window's glyphs, as it does a Latin-1 letter.

## Log

### 2026-12-23, Aguará: Found, and left as a draft
