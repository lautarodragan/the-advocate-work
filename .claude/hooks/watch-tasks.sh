#!/usr/bin/env sh
# The inbox watch (taro's, 2026-11-25), run by Hornero with the Bash
# tool's run_in_background under `timeout 24h`: every 15 minutes a fetch,
# and it exits —waking Hornero— only when there is something to look at.
# It is silent otherwise: a quarter hour with no news wakes no one.
#
# Two things wake it:
#
# * origin/main gaining a commit that carries no agent's Co-authored-by
#   trailer: taro's, from the tasks page or by hand, anywhere in the repo
#   —one to the page's code too, so Hornero pulls before its own push is
#   refused—. Merges are skipped: the page never makes one, and an
#   agent's "Merge main into …" carries no trailer.
# * A GitHub Actions run on main that finished in failure, in this repo or
#   in a sibling checkout with workflows (taro's, 2026-12-04: the test
#   game's CI had been red for five days and nobody saw it). The runs it
#   has seen are kept in a file —$XDG_STATE_HOME/advocate/watch-tasks/
#   seen-runs—, not in the process, so a red that finishes between a wake
#   and the relaunch still wakes it, and an old one does not wake it again.
#   Without the file, the runs already finished are taken as seen. GitHub's
#   API is asked without a token —60 requests an hour per address—: one
#   request per repo per round.
#
# Not Claude Code's Monitor: that one lasts 30 minutes at most and wakes
# Hornero each time it expires, with nothing to say. Hornero relaunches it
# after reading what it printed.
cd "$(dirname "$0")/../.." || exit 1

# owner/name of each checkout with workflows: this one and its siblings.
repos=""
for dir in . ../the-advocate ../the-advocate-ports ../the-advocate-docs; do
  ls "$dir"/.github/workflows/*.yml >/dev/null 2>&1 || continue
  slug=$(git -C "$dir" remote get-url origin 2>/dev/null \
    | sed -E 's#^(git@github\.com:|https://github\.com/)##; s#\.git$##')
  [ -n "$slug" ] && repos="$repos $slug"
done

# The finished runs of main, one per line: id, conclusion, workflow, sha.
# The-advocate's "Release macOS" is left out: its builds are optional and
# GitHub often gives them no runner (taro's, 2026-12-14).
finished_runs() {
  curl -fsS "https://api.github.com/repos/$1/actions/runs?branch=main&status=completed&per_page=20" 2>/dev/null \
    | jq -r '.workflow_runs[] | select(.name != "Release macOS") | "\(.id) \(.conclusion) \(.name) \(.head_sha[0:8]) \(.html_url)"' 2>/dev/null
}

# WATCH_STATE names another file and WATCH_INTERVAL shortens the rounds:
# both for trying the script, not for the watch itself.
state=${WATCH_STATE:-${XDG_STATE_HOME:-$HOME/.local/state}/advocate/watch-tasks/seen-runs}
mkdir -p "$(dirname "$state")"
if [ ! -s "$state" ]; then
  for repo in $repos; do finished_runs "$repo" | cut -d' ' -f1; done > "$state"
fi
seen_runs=" $(tr '\n' ' ' < "$state") "

seen=$(git rev-parse origin/main 2>/dev/null)
while :; do
  sleep "${WATCH_INTERVAL:-900}"

  git fetch -q origin main 2>/dev/null
  now=$(git rev-parse origin/main 2>/dev/null)
  if [ -n "$seen" ] && [ "$now" != "$seen" ]; then
    git log --no-merges --format='%h %an: %s%n%(trailers:key=Co-authored-by,valueonly)%x00' "$seen..$now" \
      | tr '\0' '\n' | awk 'BEGIN{RS=""} !/agents\.taro\.codes/ {print "taro on main: " $0; n++} END {exit n ? 0 : 1}' \
      && exit 0
  fi
  seen=$now

  red=""
  for repo in $repos; do
    runs=$(finished_runs "$repo")
    [ -n "$runs" ] || continue
    new=$(printf '%s\n' "$runs" | while read -r id conclusion rest; do
      case " $seen_runs " in *" $id "*) continue ;; esac
      echo "$id $conclusion $rest"
    done)
    [ -n "$new" ] || continue
    ids=$(printf '%s\n' "$new" | cut -d' ' -f1)
    seen_runs="$seen_runs $(printf '%s\n' "$ids" | tr '\n' ' ') "
    # The file keeps the last thousand: each round asks for twenty per repo.
    { cat "$state"; printf '%s\n' "$ids"; } | tail -n 1000 > "$state.new" && mv "$state.new" "$state"
    found=$(printf '%s\n' "$new" | awk -v repo="$repo" \
      '$2 == "failure" || $2 == "timed_out" {print "CI red: " repo ": " $0}')
    [ -n "$found" ] && red="$red$found
"
  done
  if [ -n "$red" ]; then
    printf '%s\n' "$red"
    exit 0
  fi
done
