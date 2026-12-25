---
name: "The tasks page opens a picture enlarged over the page"
description: "A click on a task's picture opens it over the page, as large as fits; Esc or a press outside closes it, and the arrows go through the task's pictures"
type: feature
status: done
status-changed: 2026-12-24T21:53:15-03:00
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

## Log

### 2026-12-24, hornero: On a phone, a picture wider than the screen was cut

taro's, with a screenshot of their phone:

> no lo probé en la pc aún, pero creo que no quedó muy mobile friendly x.x

A picture wider than the screen widened the box it was fitted to, so it
was never made smaller; the check had only tried a capture of 160x128. The picture
is out of the flow now, the window's height is the one Safari's bar leaves, and a
finger to a side passes to the next picture. Checked in Chromium with the twelve
widest and tallest pictures of the tasks and one small, at 390x664, 320x568, 844x390 and 1400x900. Not
on a real phone.

### 2026-12-24, hornero: Closing is animated too

taro's, on their phone, where the rest works:

> nitpick: la apertura tiene animación, pero el cierre no, al menos en mobile

It goes back to its thumbnail, or fades when that one is out of sight.
Pinching enlarges the whole page and not only the picture; taro thought of a
picture that scrolls under the finger, and expects it to be fragile: not done.

### 2026-12-24, hornero: The thumbnails of wide pictures keep their shape

taro's, on [`ib-a-character-is-drawn-in-five-colours-to-make-room-for-the-timer`](ib-a-character-is-drawn-in-five-colours-to-make-room-for-the-timer.md):

> acabo de notar que cambia el aspect ratio, no?

The thumbnail was the wrong one: its height was fixed, so a picture wider
than the page was squashed to its width, 58 of the 522 on a phone. Checked in
Chromium with 18 pictures, the widest among them, at a phone's width and a desktop's.

### 2026-12-24, hornero: Quick presses of the buttons do not zoom

taro's:

> tocar muy rápidamente el botón de siguiente imagen hace que el navegador haga zoom. es evitable eso?

`touch-action: manipulation`, which leaves the pinch. And at an end the
button stays, dimmed: it went away, and the next quick press fell outside the
picture and closed it. Eight quick taps checked in Chromium; Safari's double
tap only taro can see.

### 2026-12-24, hornero: Done: taro saw it working

On their phone, in chat:

> funciona! gracias ☺️
