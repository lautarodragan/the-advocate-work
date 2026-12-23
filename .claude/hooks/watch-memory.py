#!/usr/bin/env python3
"""Watches the container's memory, and keeps Claude from being what the kernel kills.

    timeout 24h .claude/hooks/watch-memory.py [GB]

launched by Hornero with the Bash tool's run_in_background when several agents
work at once. Every five seconds it does two things:

* Marks every process started after Claude as the first to go if the container
  runs out of memory (`oom_score_adj`, 800 against Claude's 0): the kernel then
  kills a build or a test and not the session. Raising it needs no privileges,
  and what a process launches inherits it. After Claude and not below it: the
  sccache server, which runs every rustc, lets go of its parent. What was there
  before is the container's own —its init and the `sleep infinity` that keeps it
  up, which must not go first— and the shell Claude runs in.
* Adds up what cannot be given back —`anon` and `shmem`; the files' cache is
  let go by the kernel on its own, and `memory.current` counts it—, and past
  the limit, 36 GB of the container's 48 by default, on two looks in a row, it
  exits, which wakes Hornero, with the biggest processes listed. It kills
  nothing.

The limit itself is the container's, `podman run --memory`. A limit per group
of processes is not possible in here: /sys/fs/cgroup is mounted read-only.
"""
import os
import sys
import time

GROUP = "/sys/fs/cgroup"
FIRST_TO_GO = "800"
GB = 1 << 30


def read(path):
    with open(path) as f:
        return f.read()


def processes():
    """pid -> (parent, name, resident bytes)"""
    found = {}
    for pid in filter(str.isdigit, os.listdir("/proc")):
        try:
            status = dict(line.split(":", 1) for line in
                          read(f"/proc/{pid}/status").splitlines() if ":" in line)
        except OSError:
            continue  # it ended while we looked
        found[int(pid)] = (int(status["PPid"]), status["Name"].strip(),
                           int(status.get("VmRSS", "0 kB").split()[0]) * 1024)
    return found


def claude_above(pid, all_):
    """Claude's process, the nearest one above `pid`."""
    while pid in all_:
        pid = all_[pid][0]
        if pid in all_ and all_[pid][1] == "claude":
            return pid
    return None


def started(pid):
    """When it started, in clock ticks since the boot."""
    return int(read(f"/proc/{pid}/stat").rsplit(")", 1)[1].split()[19])


def mark(all_, claude):
    since = started(claude)
    for pid, (_, name, _) in all_.items():
        try:
            path = f"/proc/{pid}/oom_score_adj"
            if name == "claude" or started(pid) <= since or int(read(path)) >= int(FIRST_TO_GO):
                continue
            with open(path, "w") as f:
                f.write(FIRST_TO_GO)
        except OSError:
            pass


def held():
    stat = dict(line.split() for line in read(f"{GROUP}/memory.stat").splitlines())
    return int(stat["anon"]) + int(stat["shmem"])


def kills():
    events = dict(line.split() for line in read(f"{GROUP}/memory.events").splitlines())
    return int(events["oom_kill"])


def main():
    limit = float(sys.argv[1]) if len(sys.argv) > 1 else 36
    claude = claude_above(os.getpid(), processes())
    if claude is None:
        sys.exit("watch-memory: not launched by Claude: there is nothing to protect")
    killed, over = kills(), 0
    while True:
        all_ = processes()
        mark(all_, claude)
        now = held()
        over = over + 1 if now > limit * GB else 0
        if over == 2 or kills() != killed:
            what = ("the kernel killed a process for lack of memory" if kills() != killed
                    else f"past the limit of {limit:g} GB")
            print(f"{what}: {now / GB:.1f} GB held")
            for pid, (_, name, size) in sorted(all_.items(), key=lambda p: -p[1][2])[:15]:
                try:
                    args = read(f"/proc/{pid}/cmdline").replace("\0", " ")[:110]
                    where = os.readlink(f"/proc/{pid}/cwd")
                except OSError:
                    args, where = name, "?"
                print(f"{size / GB:5.1f} GB  {pid:7}  {where}  {args}")
            return
        time.sleep(5)


main()
