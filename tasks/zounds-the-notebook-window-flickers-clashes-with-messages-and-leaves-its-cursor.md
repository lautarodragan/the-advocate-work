---
name: "Zounds: the notebook window flickers, clashes with messages and leaves its cursor"
description: "The notebook as ShowWindow: blue System frames on opening and closing, a ShowMessage over it drawn without its box or half-transparent, the selection rectangle and sometimes the text left on the map after closing, and the whole menu feels laggy"
type: bug
status: testing
status-changed: 2026-12-15T05:37:19-03:00
created: 2026-12-15T00:03:57-03:00
author: taro
assignee: taro
agents: [Aguará]
links:
  found-in: [zounds-the-notebook-is-a-window-of-our-own]
  found: [zounds-a-notes-description-box-hides-its-text-on-some-maps, a-composed-window-line-waits-two-to-four-vblanks-to-go-up]
---

Reported by taro on 2026-12-15, playing the delivery of
[`zounds-the-notebook-is-a-window-of-our-own`](zounds-the-notebook-is-a-window-of-our-own.md)
(the-advocate ad2cd3c4, ports 8aaadae6). Their captures, deduplicated, with
`runs.txt` in each folder for how many frames each one lasted:
`/shared/bug-reports-etc/zounds/`.

> Tiene varios temas que revisar.

**1. The System switches late on opening and closing.** For several frames
the notebook's windows are drawn with Zounds' blue System, not
`Zounds_Notas`: 33239–33246, for example.

![33239](images/zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor/frame-33239.png)

**2. A ShowMessage clashes with the ShowWindow** (reading the first note):

> En 33247-33257 se empieza a renderizar el texto del ShowMessage pero sin la ventana. de 33259 a 33282 tiene ventana, pero semitransparente. en 33283 se vuelve opaca, y deja de verse el texto. en 33431 vuelve a ser semitransparente. 33514: vuelve a verse el cuaderno.

![33247](images/zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor/frame-33247.png)
![33259](images/zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor/frame-33259.png)
![33283](images/zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor/frame-33283.png)

**3. The selection rectangle stays on the map after closing**, fixed on the
screen while Unamë walks: opened at 54873, closed at 55093, and from 55094
on the map with the rectangle. Sometimes the text stays too; taro found no
pattern.

![55094](images/zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor/frame-55094.png)
![text stays](images/zounds-the-notebook-window-flickers-clashes-with-messages-and-leaves-its-cursor/text-stays-too-sometimes.png)

**4. It feels laggy.**

> También vale la pena ver las mediciones de cuadros idénticos. El menú custom en general se siente super laggy.

The runs of identical frames in `runs.txt` measure it: e.g. 33055–33066,
12 frames; 33091–33148, 58.

## Comments

### 2026-12-15, Hornero: Back to Aguará

taro, in the chat, playing the delivery:

> la del cuaderno de zounds mejoró mucho pero sigue teniendo algún comportamiento extraño (la ventana del ShowMessage es translúcida, y el que el selector se vea duplicado por unos cuadros sí molesta)

Back to Aguará: the doubled cursor goes, and the message box over the notebook must be opaque. That box is the draft zounds-a-notes-description-box-hides-its-text-on-some-maps, which is folded into this.

### 2026-12-15, Aguará: A question for taro

A note's description is now an opaque message window with a System cut from the game's box picture. It looks the same on every map, while the picture itself fits beside only 108 of the 189 maps, not by the crack. Compared with RPG_RT, it changes two things:
- The box no longer fades in. The window opens like any other message, and the faded picture under it is hidden on the window's lines.
- The box's gradient is reduced to five bands. The captures are in /shared/captures/2026-12-15-zounds-notebook-window-2/description/.

1. **Keep the window**: as it is now. Recommended: it is opaque and the same wherever the note is read.
2. **More tones**: the same window, with the gradient in more bands. It costs some of the System's colours, which are shared with the text.
3. **Picture where it fits**: the game's box picture with its fade on the 108 maps where it fits, and the window only on the others. The same note would look different depending on the map.

### 2026-12-16, taro: an answer: (1)

> (1)

### 2026-12-16, Hornero: (1), the window stays

The description's window stays as it is. The task remains in testing for the other half of what you reported, the cursor that showed twice for some frames: it is done when you see it gone.

## Log

### 2026-12-15, Hornero: Opened

From taro's report and captures in /shared/bug-reports-etc/zounds/. Taken for Aguará, who wrote the notebook window.

### 2026-12-15, Aguará: reproduced; what each of the four is

Worktrees from the-advocate 057ef0c1, the ports 8aaadae6 and the book 10b19a7, branches `aguara-notebook-window`. Reproduced in snes9x with a scratch script that plays the notebook frame by frame from the debug room —five notes, open, down, up, read the first note, close— and keeps each distinct frame and the windows' state. Everything taro reported shows up there.

#### What each issue is

1. **The blue frames are my events' order**, not the windows' engine. Common event 40 switches to `Zounds_System` before the note's description and back to `Zounds_Notas` after it, around a `MovePicture` that waits. A System change makes the windows draw themselves again (`sw_lost`), so for those waits the notebook is up in the System in use: 8 frames before the message and 28 after it, in my run.
2. **A message over the notebook.** The windows go off while a box is up, as every `ShowWindow` in stage one. The description is a transparent message (`MessageOptions [1, …]`) over `Zounds_Dialogue_4`, picture 10, faded in over 0.8 s without a wait. The text without a box is RPG_RT's own first frames: the box is that picture, and it shows late because its common set's tiles go up only when it is shown. **The picture over the text** is a known divergence, "They go above the message window" in the book's `what-pictures-as-sprites-do-not-model.md`: an opaque window masks the objects under it, a transparent one does not, so a picture at priority 3 covers the letters once its fade makes it opaque.
3. **The leftovers are the game's pictures, not the window's cursor.** The selector rectangle is `Zounds_Notes_Selector`, picture 15, and the text is the notes, 31-35, and the count's digits, 20-21. Since 2026-12-14 the notebook's common sets fit beside many maps: the converter now says that 30 and 41 fit on 56 of 189 maps, and 40 and 42 on 108. So these pictures are drawn under the windows, which mask them. Common event 39 erases them and 28 erases the digits. **Both bodies show nothing, so they are in no set, and the event compiler compiled their erases to nothing.** That is a compiler bug, against RM2k, and it would hit any game. **The pattern taro could not find:** the selector stays after you move the cursor, because 42 shows it again in 40's set. The notes and digits stay when you close without moving, on a map where 41's set fits. Moving the cursor shows a picture of the other set, which takes the first set's pictures down.
4. **Lag**, measured in snes9x on the debug room, frames from the press to the screen:
   * open: 24 to the first windows, 100 to the list (RPG_RT: 48, the game's own wait);
   * a cursor move: 13 frames, and for 6 of them no line has the cursor: the list's text has no free run of tiles to be composed into off the screen, so it is composed over itself one line at a time;
   * A on a note to the box: 50 (RPG_RT: 30, the game's 0.5 s wait);
   * the last box's A to the notebook back in its System: 124 (RPG_RT: 48);
   * B to the map: 48, the game's own wait.

### 2026-12-15, Aguará: Leftovers and the blue System fixed

The leftovers: the-advocate's efb8bff7. An ErasePicture in a common event's body now also erases that number in every other set that shows it, with OP_PICTURE_ERASE_SET (0x60): 39 and 28 show nothing, so they had no set and their erases compiled to nothing. Its test is the ports' 9fa0adaf, red before (slot 14 up after B).

The blue System: the ports' f0b14564, in the data. Common event 40 now switches right around its messages. From the last box's A to the notebook back took 112 frames before, 28 of them blue, and takes 47 now; RPG_RT waits 48 there. Its test is the ports' 8eaaf114, red before (frame 18, System 0).

### 2026-12-15, Aguará: The cursor's lag, and issue 2 to a draft

The lag: the-advocate's a0e4df2f. A list's cursor move used to compose the whole text again, then read and put the screen. Now, when the screen already shows the list's text, `sw_cursor_fast` composes only the line the cursor goes to, then the one it left, straight into their tiles. Down from the first note: 13 frames to the new cursor before (6 of them with no cursor), 8 now (4 with both lines lit). Still after 12 frames instead of 24. Up: 5 frames, as before; still after 10 instead of 21. In the test game's study, from a one-frame press: 15 frames before, 2 now. test_show_window_list asserts it, and is red without the change.

What is left of the lag is not ShowWindow's. After the press, a composed line waits 2 to 4 vblanks before it goes up: `sw_vblank` comes after `SW_LINE_LATEST`. Erasing every picture does not change that. Its cause was not found.

Issue 2, the box over the text: not reproduced in the debug room, in snes9x or in bsnes. The letters stay above picture 10 there. In taro's report, on map 47, they do not. It is now the draft zounds-a-notes-description-box-hides-its-text-on-some-maps, with what was tried, and a line in Zounds' known issues in the book (docs eabb545). The 8 frames of no box at the start are the set's tiles going up when shown, the same as before. RPG_RT also types while the box fades in.

Captures: /shared/captures/2026-12-15-zounds-notebook-window/.

### 2026-12-15, Aguará: Verified, to testing

Run on the branches (main has not moved in the three repos since 057ef0c1, 8aaadae6 and 10b19a7), with the branch's tools from `just install-local .local-tools advocate`:

* the-advocate: `just test` 31 passed; `just lint` green; `just test-game` on both cores, 1729 passed, 55 skipped, 1 xfailed.
* `cargo test --workspace --no-fail-fast`, with the Microsoft GS SoundFont: everything green except fxpak's pty tests in parallel. That is the known flake fxpak-s-pty-tests-can-find-their-port-taken; they pass serially, 13 of 13, and fxpak is not touched here.
* the ports: `just build`; `just boot`, 267 passed; ABL's `just tests`, 659 passed and 2 skipped. abl.sfc's advocate fingerprint is 51f1e28831fa0fbc (sha256 8112c7c5d2d95d01…).
* Zounds' test_zounds_notebook, 2 passed.

What no test covers: a cursor move while its two lines are being composed (holding the pad), checked by hand in the study; a list whose text is not in the screen's tiles; a MovePicture of another set's number; and the description box on map 47, now the draft zounds-a-notes-description-box-hides-its-text-on-some-maps.

For taro to look at: for the few frames the old line takes, both lines show the cursor. Before, moving down showed no cursor at all for 6 frames.

### 2026-12-15, Hornero: Merged

Fast-forwarded main to Aguará's branches: the-advocate a0e4df2f, ports 8eaaf114, docs eabb545. Main had not moved, so her runs on that tree stand. Installed advocate and pushed. The remaining 2–4 vblank wait is now the draft a-composed-window-line-waits-two-to-four-vblanks-to-go-up.

### 2026-12-15, Hornero: Back to doing

taro, playing the delivery: much better, but the ShowMessage's window over the notebook is translucent, and the doubled cursor for a few frames does bother. Back to Aguará, with zounds-a-notes-description-box-hides-its-text-on-some-maps folded in.

### 2026-12-15, Aguará: Second round: the plan for the cursor

Worktrees from the-advocate a0e4df2f, the ports 3169a69c and the book eabb545, branches `aguara-notebook-window-2`. The plan for the doubled cursor: the two lines of a move go up in the same vblank. The first one composed waits in a far-RAM copy of `text_buf` until the second is composed, and the vblank DMAs both. Each lone line already takes "under seven" lines of vblank. test_show_window_list now asserts that no frame shows the cursor on both lines or on neither.

### 2026-12-15, Aguará: The cursor: two lines in one vblank

the-advocate 54353938. The first of the cursor's two lines waits, copied into the text layer's RAM past its tilemap (`SW_HOLD`), and both go up in the vblank where the second is ready. If they don't fit together for four vblanks, the held line goes up alone.

Measured in snes9x in Zounds' notebook, five notes, from a one-frame press:
- Down from the first note: the cursor moves on frame 9. Before, it was on both lines from frame 8 to frame 12.
- Up: it moves on frame 10.

Red before the change: test_show_window_list's new assertion, on both cores ("both lines lit", frame 0).

### 2026-12-15, Aguará: The description's window: why translucent, and the fix

Reproduced on map 47, by the crack, where the notes are found. Common event 40's small pictures —the box `Zounds_Dialogue_4` and the selector's six— fit beside 108 of the 189 maps, and map 47 is not one of them. There the description was the transparent message's letters straight over the map, with no box: the "translucent" window. Without the selector, the box alone fits on 140 maps, still not map 47.

Where the box fits, it covered the letters once opaque. Fixed in the runtime, the-advocate 6b2c6175: under a message without its window, the pictures' objects on its lines go under its letters. Test: the test game's case `message-over-a-picture`, red before the change on both cores.

On every map, the ports' 8b363bc7 (golden in 831d27ce): each description is an opaque window (`MessageOptions [0, 2, 0, 0]`) of `Zounds_Notas_Nota`, a System cut from the box, with the box picture kept under it as the game shows it. Test: `test_a_notes_description_is_an_opaque_box_on_any_map` compares the window's lines on maps 1000 and 47. It was red with the game's data. The book's known issue is gone (docs 1e0e4dc).

Captures: /shared/captures/2026-12-15-zounds-notebook-window-2/.

### 2026-12-15, Aguará: Verified on the merged tree, to testing

Branches `aguara-notebook-window-2`, with main merged in: the-advocate 080b38a1, ports 96d8a542, docs 57ac6e8. Run with `just install-local .local-tools advocate`:

- `just test`: 31 passed.
- `just rust-test --no-fail-fast`, with SOUNDFONT set to the Microsoft GS one: green.
- `just lint`: green.
- `just test-game`, both cores: 1735 passed, 55 skipped, 1 xfailed.
- The ports' `just build`: all nine games built. `just boot`: 269 passed.
- `test_zounds_notebook.py`: 3 passed.
- ABL's `just tests`: 659 passed, 2 skipped. abl.sfc sha256 d1601c87….

No test covers:
- the held line going up alone after four vblanks;
- moving the cursor again before its pair goes up (holding the pad);
- a picture half over a bare window's lines, on a mode 1 map or under a big picture.

### 2026-12-15, Hornero: Merged and verified

Merged with Carpintero's refactor batch in between: the-advocate cdd69a50, ports 96d8a542, docs 57ac6e8. The full chain on the merged tree was green (CHAIN-OK): just test, the crate tests, lint, the test game on both cores, the ports' build and boot, and ABL's suite. Pushed.
