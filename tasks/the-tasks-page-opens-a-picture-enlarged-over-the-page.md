---
name: "The tasks page opens a picture enlarged over the page"
description: "A click on a task's picture opens it over the page, as large as fits; Esc or a press outside closes it, and the arrows go through the task's pictures"
type: feature
status: testing
status-changed: 2026-12-24T20:26:42-03:00
created: 2026-12-24T20:26:42-03:00
author: taro
assignee: taro
---

taro, in chat, 2026-12-24:

> Podrías hacer que las imágenes de las tareas se abran en una pantalla modal, que se pueda cerrar con Esc o click fuera de la imagen, y que aparezca con zoom (manteniendo el aspect ratio)? Creo que aplicaría a los `a.shot`. Mantendría el `a href`, así se puede hacer middle-click/ctrl+click en el link que lleva a la imagen, para abrirla en otra pestaña, y capturaría el click común para que abra el modal.
>
> poder pasar a la siguiente/anterior imagen con ←/→ también estaría bueno.

As asked, and besides: two buttons do what ←/→ do, for the phone; under
the picture, its number and what it shows. The ones it goes through are the
task's, without those of a folded log. From twice its size on, a picture grows by
whole pixels of the screen, so that a capture's are all alike.

Checked in Chromium with real clicks and keys, at a desktop's size and a
phone's. Not on a real phone.
