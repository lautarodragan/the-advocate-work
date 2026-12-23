---
name: "ExFont glyphs in messages"
description: "RM2k draws `$` plus a letter as an icon from the System's ExFont; the converter prints it as text. Seen in Vampires Dawn: a sign reads \"$s Graveyard\""
type: bug
status: done
status-changed: 2026-11-02T18:12:27-03:00
created: 2026-10-12T06:44:25-03:00
assignee: taro
author: hornero
agents: [Hornero]
---

Seen by Cardón on 2026-10-12, in the captures of
`changesystemgraphics.md` (the-advocate `8231f7c7`), and not looked into:
a sign in Vampires Dawn, reached with the harness's teleport, reads
**"$s Graveyard"**.

In RM2k, `$` followed by a letter (`$A`-`$Z`, `$a`-`$z`) in a message is
not text: it is one of the 52 icons of the ExFont, the 12x12 symbols the
engine carries —a sword, a heart, a note…—. EasyRPG draws it as a glyph
(`window_message.cpp`, the `$` escape, and `Text::Draw` with
`is_exfont`, in `~/ref/easyrpg-player`). Our text pipeline doesn't know it
and prints the two characters.

Not measured: how many messages use it, in which games, and which glyphs.
`grep` over each game's `data/` is the first step. What doing it asks for
is a glyph per icon used in the font —`rm2k-snes/text/`— and the
converter recognising the escape; if few are used, only those.

## Defined (2026-10-16, Carpintero)

Cosmetic: two characters in a message; nothing stops. **Done**: `$` plus
a letter in a message is drawn as its ExFont icon, for the icons the
games use, with a golden of a message that carries one. **First step**:
the grep over each game's `data/` for `$[A-Za-z]` in messages, which says
how many icons the font needs; if it is many, it becomes `todo`.

## Closed by the ExFont work (2026-11-02, Hornero)

[`rm2k-s-exfont-icons-in-names-and-texts`](rm2k-s-exfont-icons-in-names-and-texts.md)
draws `$` and a letter as its ExFont icon in every message box, and
[`the-exfont-is-an-image-in-the-port-not-the-games-exe`](the-exfont-is-an-image-in-the-port-not-the-games-exe.md)
gives Vampires Dawn its sheet. The golden of a message with one is
Zounds' (`test_zounds_exfont.py` in the ports). Vampires Dawn's sign was
not captured: it goes through the same path. The line in its page's
Known issues is removed.

**2026-11-02, taro**, playing Zounds' build of the-advocate `3656d606` and the ports `4ba709b` on the console, in their words, translated:

> And the ExFonts in Zounds too.
