---
name: "The FX Pak reaches the container without recreating it"
description: "Passed with --device, the FX Pak kept the container from starting with the console off, so taro took it out; a way for it to show up inside when plugged in, without recreating the container and without leaving the SNES always on"
type: feature
status: todo
status-changed: 2026-12-05T00:43:58-03:00
created: 2026-12-05T00:43:58-03:00
author: taro
links:
  relates: [the-console-seen-and-driven-from-here, exit-game-could-take-the-fx-pak-back-to-its-menu]
---

taro, on 2026-12-05:

> está desconectado. rompió el contenedor podman por lanzarlo sin conectarlo, así que lo quité para simplificar. tenemos que explorar alguna alternativa. un socket unix quizá. así no hay que recrear el contenedor cada vez (o dejar siempre la snes disponible, cosa que no quiero hacer)

`--device /dev/ttyACM0` needs the node to exist when the container
starts, and it exists only with the console on. What is wanted: the
container starts with the console off, and `fxpak` reaches the FX Pak
once it is plugged in, with nothing recreated.

## Options

* **(a) The device by its number, no process on the host**: `box` starts
  the container with `--device-cgroup-rule='c 166:* rmw'` (the
  `ttyACM`s) and the host's `/dev` (or `/dev/serial`) mounted inside.
  The node appears inside when plugged in, and the host's `uaccess` rule
  still decides who may open it. To check: that rootless podman honours
  the cgroup rule, and that taro's user mapped inside sees the
  `uaccess` permissions.
* **(b) A unix socket**: on the host, `socat` (started by a udev rule or a
  systemd user unit when the FX Pak appears) serves the serial port on a
  socket in a mounted folder, and `fxpak` learns to open a socket besides
  a device. Robust, but something more running on the host.

Hornero's recommendation: try (a) first, which adds no piece; (b) if it
fails. Both need taro on the host, since `box` and the host's units are
theirs: a short list of what to change and how to check it, and they
run it.

## Log

### 2026-12-05, Hornero: opened

At taro's request; AGENTS.md says the FX Pak is not reachable today and
points here.
