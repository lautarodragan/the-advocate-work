---
name: "advocate guides its user through what it needs"
description: "Once the current games work well enough, advocate becomes interactive and friendly: it links some dependencies statically, warns and guides about the rest, and may carry a minimal assembler of its own as an optional fallback when ca65 is not found"
type: feature
status: wishlist
status-changed: 2026-12-05T23:48:28-03:00
created: 2026-12-05T23:48:28-03:00
author: taro
agents: [Hornero]
links:
  relates: [a-missing-external-dependency-fails-its-test, advocate-as-one-static-binary-with-its-runtime, a-picture-s-partial-transparency-is-reported-by-the-build]
---

taro, on 2026-12-05, in the chat:

> Podemos mejorar la UX eventualmente. El binario de advocate deberá ser
> interactivo y súper amigable, cuando los juegos actuales anden lo
> suficientemente bien. En ese caso podrá vincular estáticamente algunas
> cosas y advertirte y guiarte sobre otras. Podríamos tener nuestro propio
> port del compilador por ejemplo, pero uno mucho más mínimo, y que sea un
> fallback opcional si no se encuentra el compilador. Etc.

Not before the current games work well enough. Embedding the runtime
(`advocate-as-one-static-binary-with-its-runtime`) is one of its pieces.

## Log

### 2026-12-05, Hornero: opened, from taro's words
