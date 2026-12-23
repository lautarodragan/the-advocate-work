---
name: "Alter Aila: what it takes to port"
description: "taro left Alter Aila (RPG Maker 2003, English) to see what porting it would take: does it import and build, what does it use that the engine lacks —RM2003's battles and its patched RPG_RT—, how much room it needs"
type: research
game: alter-aila
status: testing
status-changed: 2026-12-15T15:47:53-03:00
created: 2026-12-15T13:29:35-03:00
author: hornero
agents: [Hornero, Calandria]
assignee: taro
links:
  relates: [lisa-the-first-what-it-takes-to-port]
  found: [a-system-font-row-with-colours-one-step-apart-stops-the-converter, a-system-whose-font-colours-are-gradients-does-not-fit-the-menu-s-palette, alter-aila-heaven-and-heaven-kingdom-do-not-fit-vram, troop-pages-on-an-actor-s-command-never-run, a-troop-s-experience-past-sixteen-bits-stops-the-converter, an-actor-past-655-hp-stops-the-converter, a-troop-with-eight-battlers-stops-the-converter, alter-aila-a-box-ending-in-waits-and-a-close-stays-open, alter-aila-the-message-frame-is-missing-on-97-maps, a-branch-on-the-decision-key-does-not-compile, alter-aila-the-start-page-does-not-compile, changeclass-and-changebattlecommands-do-not-compile, troop-pages-that-read-an-enemy-s-parameters-do-not-compile]
---

taro uploaded Alter Aila on 2026-12-15, after Ib, Unterwegs in Düsterburg
and LISA: The First, to be looked at the same way. The source is
`~/juegos/alter-aila.rar` (sha256 `450dc0bc…df11a7f36`), downloaded from
the link taro shared.

**What there is**, read by Hornero from the archive:

* An RPG Maker 2003 game (`Battle2/`, `System2/`, `Frame/`), in English,
  in chapters per character.
* 302 maps. Music: 22 MIDIs and 15 WAVs; 97 WAV sounds; 182 pictures, 29
  panoramas, 107 monsters, 107 battle animations, 26 frames. No movies, no
  DLLs. Windows' `Thumbs.db` in several folders.
* **Its `RPG_RT.exe` is patched**: it ships `RPG_RT.exe.bak` beside it,
  512 bytes shorter and some 37,000 bytes different. Which patch, and what
  the game uses it for, is part of what to find out.

**What to find out**: the same as the survey of the seven
(the book's `research/2026-10-05-other-games.md`) and as
[`lisa-the-first-what-it-takes-to-port`](lisa-the-first-what-it-takes-to-port.md),
the other RM2003 game measured today.

## Log

### 2026-12-15, hornero: Taken by Calandria

Given to Calandria to measure, in scratch and on a branch of the ports; nothing of it goes to main until taro decides to port it. Cardón (Ib), Chajá (Düsterburg) and Mulita (LISA) measure at the same time.

### 2026-12-15, calandria: The patched RPG_RT.exe is only a new boot logo

Read from the two executables in `~/scratch/calandria/alter-aila/game/`, unpacked from the `.rar`:

* Both are RPG Maker 2003's runtime, `FileVersion 1.0.6.0` in their version resource. The sections are the same size and **the code, the data, the imports and the relocations are byte for byte equal**: of the 36,901 bytes that differ, 36,895 are in `.rsrc` and 6 in the PE header (the resource directory's size and the checksum).
* In `.rsrc` a single resource differs: `XYZ/LOGO1`, the 320x240 picture RPG_RT shows before the title, 14,946 bytes in the `.bak` and 15,364 in the patched one. Decoded (XYZ, 256 colours), both are a "Warning" disclaimer by the author, Ming Hin Tam: the `.bak`'s says "9TH LIFE is copyrighted 2006", his earlier game; the patched one, "ALTER A.I.L.A. is copyrighted 2007". The rest of the text is the same. Both, side by side, in `~/scratch/calandria/alter-aila/exe/logos.png`.
* So it is **no known patch** —not DynRPG, not the Ineluki key or MP3 patches, not a version update, not a custom battle system—: a resource editor swapped the splash screen. Nothing in the events uses it, and no event command or file of the game depends on the executable. The EXFONT resource is the same in both.

What the port would do with it: nothing, or show the disclaimer as an image before the title; the tools do not read executables.

### 2026-12-15, calandria: What there is: a census of the data

Imported with `advocate import` (the-advocate `dc2d6352` installed globally) into `alter-aila/data/` of the ports worktree `~/scratch/calandria/alter-aila/ports` (branch `calandria-alter-aila`, from `814eebb4`): 1,245 files, without an error. The images are all PNG —no XYZ—, so nothing had to be converted to read it. `ldb_id` 2003; `FullPackageFlag=1`: it ships everything and asks for no RTP. The script that counts is `~/scratch/calandria/alter-aila/scripts/census.py`; its output, `census.txt` beside it.

* **302 maps**, all in the tree; the start is map 1 "Start", an autostart page that sets up the twelve colour-named actors and the chapter state, then teleports to the prologue. 45 actors (12 playable, the rest save-file "chapter" slots and monsters' names), 90 classes, 210 enemies (127 used), 180 troops (109 with members), 92 common events with code.
* **220,606 commands** in 6,375 pages with code: 4,515 map pages, 92 common events, **1,768 troop pages**. The troops are most of the game's code: 51,099 of its 55,150 `ControlVars`, all 21,267 `ConditionalBranch_B`, 9,084 `ChangeCondition`, 6,744 `ChangeSP`, 6,092 `ChangeMonsterHP`, 7,377 `ShowBattleAnimation_B`, 2,114 `CallCommonEvent`.
* **RPG Maker 2003-only commands**: `CallCommonEvent` 2,114 (all in troops; 1,637 to common 14 "After Command Check"), `ChangeClass` 283 (common events 80–87 "<colour> Weapon Check": a class is a weapon), `ChangeBattleCommands` 108 (the same common events). No `ForceFlee`, `EnableCombo`, `ToggleAtbMode`, `OpenLoadMenu` or `ExitGame`.
* **Messages**: 17,016 lines, 10,112 with an escape: `\c` 15,703, `\v` 4,929, `\.` 4,170, `\s` 3,688, `\<`/`\>` 3,651 each, `\n` 3,154, `\|` 1,396, `\^` 139. `ChangeFaceGraphic` 1,693.
* **Map battles are events**: 1,276 `EnemyEncounter`, with `VictoryHandler` 1,135, `EscapeHandler` 1,118, `DefeatHandler` 23; 1,230 `EraseEvent`; `EraseScreen` 1,558 and `ShowScreen` 1,193; 1,170 `ShowPicture`; 662 `ChangeSystemGraphics` between `System01` and `System01(2)`.

### 2026-12-15, calandria: The battle is a battle system of its own, written in troop pages

Read from `db/battlecommands.json`, `actors.json`, `classes.json` and `troops.json` (scripts `actors.py`, `battle.py` and `troop.py` in `~/scratch/calandria/alter-aila/scripts/`), and seen in RPG_RT 1.06 under Wine with `RPG_RT.exe BattleTest ShowTitle Window 3 0 0 1` (troop 3, three Drones): captures `bt-*.png` and `sheet-bt*.png` in `~/scratch/calandria/alter-aila/caps/`.

* **The layout**: ATB with gauges (`battle_type: gauge`), side view, small command window, automatic placement. Each of the twelve actors has a battler animation set of its own (the side-view sprites in `Battle2/` and the battler sets) and its face in the status window, beside two gauges per actor.
* **Each actor has one command of its own**: Attack, *<its ability>*, Inventory, Guard, Escape —Blue "Analyze", Green "First Aid", Indigo "SiphonShot", Yellow "Sharpshot", Violet "Trick Shot", Red "Exploder", Orange "Hijack", White "Disablize", Black "P.Kinesis", Gray "HealFactor", Silver "P.K Synth.", Gold "Charge Up"—. Seven of them are of type `attack`, five `special`, one `subskill` (P.Kinesis, with 4 skills per Black class). 19 named commands in all.
* **What each ability does is not in the database: it is a troop page.** 1,418 of the 1,839 troop pages (77%) are conditioned on `command_actor` —an actor used a command—, and every one of the 109 troops with members carries the same 13 of them, one per actor and ability (`(actor, command)` = (1,5) Analyze, (2,6) First Aid, … (12,17) and (12,18)), copied 109 times. Each page reads the target's numbers into variables, branches on them, shows the analysis or the heal, `ChangeMonsterHP` and `ChangeCondition` by formula, and calls common event 14 "After Command Check". 225 more pages are on turns —an MP regeneration on every turn, a "dodge" flash—, 69 on an enemy's HP, 42 on a switch, 71 without a condition.
* **Every troop has a placeholder enemy** first: enemy 1, nameless, `Monst-Blank`, 10 HP, no actions; the real enemies come in hidden and are shown by `ShowHiddenMonster` (744).
* **Classes are weapons**: 90 classes named after weapons per colour ("Rifle", "EX Shotgun"…), and the "<colour> Weapon Check" common events swap class and battle commands (`ChangeClass` 283, `ChangeBattleCommands` 108) by what is equipped.
* **Numbers**: 30 enemies over 9,999 HP or 16-bit experience, up to 99,999 HP and 300,000 experience; levels 1–99 (`final_level` 99), starting at 10–40.

**What the engine's battle does with it** (the-advocate `dc2d6352`, `trigger` in `rm2k-snes/events/src/troops.rs`): a page conditioned on `command_actor` "never runs here, and is left out" —the 2000 battle has no actor commands—, so **the 1,418 ability pages are all lost, and with them every actor's ability**; the command window is the 2000 battle's five with the 2003 names by type, so the attack-type abilities fall back to a plain attack and the special ones are not offered. The engine fights in turns, front view, so the side-view battlers and the ATB go. The rest of the troop pages (turn, HP, switch) are 2000 conditions the engine looks at, and their commands are the next question: how many compile is the build's `culprits.json`.

### 2026-12-15, calandria: What stops the build, in order

`just build` in `alter-aila/` of the ports worktree, with the-advocate `dc2d6352` installed globally; each stop left out or crutched in a copy and built again (`scripts/exclude_loop.py`, the stops in `stops.txt`, both in `~/scratch/calandria/alter-aila/`). About 6 to 9 minutes a build. Every crutch is in the scratch copy of the game and in the worktree's `data/`, never in the `.rar`:

1. **Map 226 "Heaven"** (280x200 cells, a panorama): "this map can't carry a message window: it spends 859 background tiles, 795 sprite tiles and 222 upper tiles". Left out.
2. **Map 228**: "there is no layout for a panorama in mode 1 that holds 245 background tiles, 252 sprite tiles, 272 upper tiles and 750 panorama tiles". Left out. Every other map converts alone.
3. **The System's ink**: "row 6 of System colour 0 has 3 distinct colours; the cartridge paints a row with a single one". `System01` and `System01(2)` (the game switches between them 662 times) have font rows with colours one 15-bit step apart —(159,159,158) beside (160,158,160)—, invisible, in colours 0, 8 and 11. Crutch: each row takes its most common index (`scripts/flatten_ink.py`, 62 pixels a System).
4. **The menu's text**: "the text of the slots and the menu uses 19 colours and 4bpp fits 15". The font colours are 12-row gradients with up to 9 distinct colours each —white has 9, the system blue 8—. Crutch: each odd row takes the colour of the row above (`scripts/pair_ink.py`).
5. **`[battle] fallback_backdrop`**: Book of Three's `plains4` is not the game's; set to `BG-AvalonLeftPath`, the battle test's.
6. **The pictures' table**: "rm2k-snes-mapdata: map 173: the pictures' table passes 64 KB". Not a map's fault: every message of the game is a transparent window over two pictures, `MsgBoxFrame` and `MsgBoxBack` (plus `Pic-Msg<colour>` portraits), on almost every map, and `picture_tables` writes each map's objects and colours again. Being looked at in the tools: see the next entry.

### 2026-12-15, calandria: The pictures' table, fixed in the tools; then the 16-bit troops

**The pictures' table** (stop 6 above) is fixed on the-advocate branch `calandria-alter-aila`, `8b76e509` "The pictures' table writes the same objects and colours once": `picture_entry` in `rm2k-snes/mapdata/src/emit.rs` looks the bytes of a picture's objects and of its sixteen colours up in the whole table before writing them, and points the entry at the earlier copy. The console reads them only through the entry's two offsets. The new test, `the_same_picture_on_two_maps_is_in_the_table_once` in `rm2k-snes/mapdata/tests/pictures.rs`, was seen red before the fix (the second map's objects at 83, the first's at 20); `cargo test -p rm2k-snes-mapdata` green. Installed with `just install-local .local-tools advocate` in `~/scratch/calandria/alter-aila/the-advocate`; with it the build gets past every map's pictures.

7. **Troop 176**: "troop 176 gives 125000 experience and the ROM adds it in sixteen bits". 14 enemies give more experience than a troop can add (up to 300,000, "Shadow Ultima") and 2 have 99,999 HP ("Ultima Weapon", "Kugar (Angel)"). Crutch, in the worktree's `data/db/enemies.json` only: each enemy's experience and gold cut to 65,535 over the most members of any troop it is in, and HP to 65,535 (`scripts/cap_numbers.py`).

### 2026-12-15, calandria: It builds, with crutches; what compiles, the room, the first minutes

8. **Troops 154, 170, 171** (the Aila fights): "troop 170 shows 8 distinct battlers and the battle has palettes for 7" —one of the eight is the blank placeholder—. Crutch: enemy 1 without a battler. Draft `a-troop-with-eight-battlers-stops-the-converter`.
9. **Actor 1**: "actor 1 has 736 HP and the ROM's healing computation is sized for 655". The twelve start at 458–3,377 HP and reach 9,639. Crutch: every `maxhp` entry cut to 655 (1,847 entries). Draft `an-actor-past-655-hp-stops-the-converter`.
10. **Item prices**: `mapdata.inc:76516: Error: Range error (400000 not in [0..65535])`, `item_price`, unchecked: six items cost 75,000–400,000. It is the todo [`an-enemy-with-32-bit-numbers-breaks-the-assembler`](an-enemy-with-32-bit-numbers-breaks-the-assembler.md), whose "Done" already names prices. Crutch: prices cut to 65,535.

Then **it builds**: `release`, 8 MB, with the local `advocate` of `8b76e509`, maps 226 and 228 out.

**Room** (`just space`): **107 of 126 data banks used** (45 in the slow 4 MB), **1 whole bank free** (0 fast) and 18 halves, 31,392 B of gaps; **the tightest is bank 1 with 641 B**, the runtime's code as in every port; bank 0 2,355 B, `$C0` 1,936, `$C1` 5,585, `$FF` 14,796; far RAM 1,339 B; texts 127,283 of 524,288. Where it goes, from the converter: the maps' material 2,697 KB in LZ2 (map tiles 1,690 KB, sprite tiles 394 KB), shared blocks 424 KB; the troop code is small because 1,489 troop pages do not compile.

**What compiles** (`culprits.json`, the families by `scripts/culprit_families.py`): maps 8,911 of 9,342 pages; commons 73 of 106; **troops 150 of 1,839**, with 1,489 on a trigger the ROM cannot look at (the 1,418 on a command and 71 with none).

* Maps: `ConditionalBranch` type 8, "this event was started by the decision key" (always `[8, 0, 0, 0, 0, 1]`, with an else), **382 pages, each kept out by it alone**; message boxes, 44 boxes in 23 pages, always with others; `ChangeClass` 34 uses in 12 pages; `EnterHeroName` 21 in 9; ranges of `ControlVars` (variables 1–100) in 8 pages and of `ControlSwitches` (1–216, past the compiler's `MAX_RANGE` of 64) in 1; `ChangeEquipment` 9 uses in 5; `ChangeSystemSFX` 8 in 4; `EndEventProcessing` 11 in 3 (Cardón's `cardon-ib` compiles it); `ChangeLevel` 4 in 2.
* **Map 1's start page does not compile** —ranges of switches and variables, `ChangeClass` ×12, `ChangeEquipment`—, and with it the whole game's set-up: party, levels, classes, the hero's graphic. A New Game stops on a black map 1 with an invisible hero.
* Commons: `EndEventProcessing` 12 pages, `ChangeEquipment` 12, `ChangeBattleCommands` 11, `ChangeClass` 9 (the "Weapon Check" events), `OpenMainMenu` 2.
* Troops, besides the trigger: `ControlVars` on an enemy's parameter (operand 8) in some 760 pages, `ConditionalBranch_B` type 4 "monster is the current target" 673 and type 5 "hero uses the command" 109; `ChangeFaceGraphic` 64, `ChangeMonsterCondition` 52, `ChangeBattleBG` 24.

**Degradations** (`degradations.json`): `MsgBoxFrame`/`MsgBoxBack` not drawn on 97 maps (draft `alter-aila-the-message-frame-is-missing-on-97-maps`), 630 `ShowPicture` not shown, 401 battle animations not played, 960 `ChangeSystemGraphics` that change only the window, 257 events left out (254 of them on map 41, over 120 events), 123 escapes dropped.

**The first minutes** against RPG_RT 1.06 under Wine (captures in `~/scratch/calandria/alter-aila/caps/`, `sheet*.png` the original, `rom/` the cartridge, with `scripts/boot_caps.py` and the ports' `tests/games.py`):

* The title is the same, logo and menu.
* RPG_RT: New Data goes through map 1's set-up into the arena (map 14 → 258): Kugar's speech in the game's own picture frame with his portrait, the team's chat, each actor's ability card, then control and the tutorial corridor (map 259 → 260) and the city. The cartridge: **a black map 1**, control at tick 29, nothing else.
* With a second cartridge, `prologue` (map 14, party 1–3), the arena plays: Kugar's and Green's boxes in the picture frame, faces, the `\c` colours of the names, like RPG_RT; the leader is invisible (its graphic comes from the set-up page) and the TV picture is missing. On map 259 a box ending in `\|\|\|\|\^` stops typing and never closes, in snes9x and bsnes (draft `alter-aila-a-box-ending-in-waits-and-a-close-stays-open`).
* RPG_RT's battle (`BattleTest`, troop 3): side view, the twelve battlers, faces and gauges in the status row, each actor's own command (Indigo: Attack, SiphonShot, Inventory). Not reached on the cartridge.

### 2026-12-15, calandria: Done: the book's page, the branches, what was run

The research page is `src/research/2026-12-15-alter-aila.md` in the book, on the branch `calandria-alter-aila` (`bdd5fbd`), with its line in `SUMMARY.md` after LISA's. Its relative links and the task links were checked.

**Branches** (none pushed; `main` merged in each):

* the-advocate `calandria-alter-aila`: `8b76e509`, "The pictures' table writes the same objects and colours once". It is a general fix: `picture_entry` writes each run of objects and colours once for the whole table. To merge it, reinstall `advocate`.
* ports `calandria-alter-aila`: `6a46c293`, `alter-aila/` with its `advocate.toml`, `justfile` and a case. It has two cartridges, `release` and `prologue`. `data/` is left out by its `.gitignore` because it carries the crutches.
* docs `calandria-alter-aila`: `bdd5fbd`.

**What was run with the branch's tools** (`just install-local .local-tools advocate`):

* `cargo test -p rm2k-snes-mapdata`, with the new test seen red before the fix.
* `SOUNDFONT=…/FluidR3_GM.sf2 just test-game`: 1742 passed, 55 skipped, 1 xfailed, while Cardón's suite was running too.
* The build, `just space` and the boot of both cartridges in snes9x, and of `prologue` in bsnes.

**Not run**: ABL's suite and an `advocate compare` of ABL's ROM with and without the change. ABL's `picture_data` may change where two maps share a picture, so that compare is owed when merging.

The captures are in `~/scratch/calandria/alter-aila/caps/`, and the box that does not close has its own in its draft. Nothing is left running.

### 2026-12-15, hornero: Merged the survey

Merged Calandria's survey: the tasks and its research page in the book. The picture table fix in the-advocate's calandria-alter-aila waits to be merged with the other surveys' fixes, under one verification with ABL's compare; the ports branch stays unmerged, as a measurement.

### 2026-12-19, hornero: taro wants it, soon

taro, 2026-12-19, on the task of ChangeClass:

> I do want to port Alter Aila, too (not right now, but soon).

When it starts, the survey is made again first, as Düsterburg's: it is of
2026-12-15, and since then a message's frame is the window, a map without room is
left out without stopping the build, and four limits were raised.
