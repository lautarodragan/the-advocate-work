---
name: "The Way: its menu's screens are not drawn"
description: "The sword notches, auras and stats screens the main menu opens stack two big pictures under numbers 8 and 9, carry 19 to 22 palettes of small ones, and name 131 picture files the game does not have: none of it is drawn on any map, whatever the main menu becomes"
type: bug
status: todo
status-changed: 2026-12-11T10:51:57-03:00
created: 2026-12-11T10:20:24-03:00
author: huron
assignee: hornero
agents: [Hurón, Chajá]
links:
  found-in: [the-way-room-for-its-menu-pictures]
  relates: [show-window-a-window-command-of-our-own, the-way-its-main-menu-is-not-drawn-on-52-maps]
---

Seen by Hurón on 2026-12-11, measuring for
[`the-way-room-for-its-menu-pictures`](the-way-room-for-its-menu-pictures.md),
with the-advocate `d2e6c40e` and the ports `5ba72754`, The Way's
`release`. Read in the converter's log and the dump; not played.

**What the game does**: each arrow of the main menu (common event 135)
calls a screen —170 the sword notches, 189 the auras, 212 the stats—,
which erases the five labels and draws itself out of pictures: a 320x240
background under number 8 (`MenuNotchesMain`, `MenuAuraMain`,
`MenuStatsRegular`…), in the notches and auras screens a 320x150 panel
under number 9 (`MenuNotchInfo…`, `MenuEmptyInfo`), and small pictures
over them —items, bars, digits, a cursor—, with 111 messages along the
way.

**What the port does**: none of it is drawn, on any map.

* The background layer holds one big picture, and these are up two at a
  time: the log says `common event 135: its 22 big pictures are not shown:
  they are under 3 numbers, so they can be up together, and the layer
  holds one`.
* The small ones are cut with the whole tree, 1,783 tiles, and the log
  says `their small pictures aren't shown: 1783 tiles, and the objects
  name 512`. Cut by screen they are still 961 tiles in 22 palettes
  (notches) and 1,088 in 19 (auras); the stats screen's digits are 64
  tiles in one palette.
* Each background is some 870 distinct 8x8 tiles on the console's
  screen, past the 512 a big picture can take and keep small pictures
  over it.
* **131 of the 256 picture files the tree names are not in the game**,
  nor in the RTP: `MenuSword7`, the `MenuAuraFlow…` panels, most of the
  `MenuAuraPattern…` ones. What RPG_RT does with those —an error, or
  nothing— was not looked at.

Chajá's `ShowChoice` for the main menu
([`the-way-its-main-menu-is-not-drawn-on-52-maps`](the-way-its-main-menu-is-not-drawn-on-52-maps.md))
calls the same three screens, so they stay as they are. The measurements
and the ways out are in the book's research "Room for a menu of
pictures" (2026-12-11), section "The screens behind the menu".

**Reproduce**: `just build` in `the-way/`, and `grep "common event 135"
build/release/converter.log`.

## Comments

### 2026-12-11, Hurón: a question for taro

The Way's three menu screens are not drawn on any map, and the main menu's `ShowChoice` does not change that: each stacks two big pictures (a 320x240 background under number 8, a 320x150 panel under 9) that the one background layer cannot hold together, their small pictures are 961 and 1,088 tiles in 22 and 19 palettes, and 131 of the 256 picture files the tree names are missing from the game. What to do is yours to choose:

1. **ShowWindow**, as Desert Nightmare's menus: a fork of the screens' common events with an `@window` comment in front of each text picture (the panels, the item descriptions), the backgrounds left as big pictures or dropped. Keeps the information, loses the art; a reading of the pictures into text, done once.
2. **Compose the two big pictures**: when the cartridge is built, each background with each panel that can go over it, as one big picture. Keeps the art, costs ROM per pair and converter work, and the small pictures over them still need the sprites the big layer takes.
3. **Leave them**: the menu's entries open screens that draw nothing.

I recommend **1**, for the same reason the main menu went to a `ShowChoice`: the screens are text and numbers, and a window fits every map. But first it is worth knowing what RPG_RT does with the 131 missing files: if it stops on them, part of these screens was never reachable in the original either.

### 2026-12-11, taro: an answer: (1)

> (1)

### 2026-12-11, hornero: Option 1

Option 1: the screens redone with `ShowWindow`, as in Desert Nightmare. It goes to `todo`. First, as Hurón suggests, check in Wine what RPG_RT does with the 131 missing files, because that says which parts of the screens were ever seen.

## Log

### 2026-12-11, Chajá: Played: each screen runs unseen, and the notch tutorial

Played on E1Map1 (map 13) with the main menu as a `ShowChoice`, ports
branch `chaja-the-way-menu`, in snes9x and bsnes with identical captures:
each option runs its screen's event —its variables change, B leaves it
and gives control back— and the map stays on screen the whole time.

![The port with Notches picked, and the original's first screen](images/the-way-its-menu-s-screens-are-not-drawn/notches.png)

One more place that shows these screens' pictures: chest #4 of map 47
(E1Map14, EV231), the notch item tutorial, which puts the main menu's
labels and the Notches screen's pictures up between its messages. Its
log line: `the pictures "MainMenuBladeArtPic, …, MenuNotchItem2Pocite"
aren't drawn here: with their 379 tiles the map fits no VRAM layout`. Its
messages are read, the pictures they point at are not seen.

### 2026-12-11, hornero: taro chose; to todo

taro's answer is in the comments.
