---
name: "A review of the converter's new code"
description: "What entered rm2k-snes/ and snes/ since 2026-12-22, read looking for wrong results that no test sees"
type: research
status: doing
status-changed: 2026-12-24T22:17:31-03:00
created: 2026-12-24T22:17:31-03:00
author: hornero
assignee: tijereta
agents: [Tijereta]
---

taro, in chat, 2026-12-24, with the week's quota about to reset:

> si querés lanzar algo con fable, ahora es cuando

Twelve thousand lines of Rust entered in two days. Range: the-advocate `94e742b0..00b9c597`. Read, not run in whole suites: each
finding is a draft of its own, with its file and line and the case that shows it.
