#!/bin/sh
# Check that a kata decision card is complete and its fields fit the Tasks schema.
# Usage: check-decision.sh <ref> [extra kata flags...]
# Extra flags (--project, --as, --teammate "") go to `kata show`.
# Exits 0 only when the check passes; non-zero on failure, a kata error or no ref.
set -u
if [ $# -lt 1 ] || [ -z "$1" ]; then
  echo "usage: check-decision.sh <ref> [extra kata flags...]" >&2
  exit 2
fi
ref=$1
shift
json=$(kata show "$ref" "$@" --json) || exit 1
printf '%s\n' "$json" | jq -e '
  def text($max): type == "string" and length <= $max;
  def thread: test("^thr_[A-Za-z0-9]+$");
  def no_dots: test("(^|/)\\.\\.(/|$)") | not;
  def link_ok: (.label | text(300)) and
    if .kind == "url" then .href | test("^https?://\\S+$"; "i")
    elif .kind == "thread" then .threadId | thread
    elif .kind == "thread-storage" then (.threadId | thread) and (.path | test("^[^/\\\\\\s][^\\\\]*$") and no_dots)
    elif .kind == "file" then .path | startswith("/") and no_dots
    else false end;
  .issue | any(.labels[]; . == "decision") and (.owner | thread) and (.metadata | (."bb.thread" | thread)
    and (."decision.recommendation" as $r | ."decision.options" | fromjson | type == "array" and length <= 26 and any(.key == $r)
      and all((.key | text(40) and test("\\S")) and (.label | text(500))))
    and (."decision.links" // "" | if test("\\S") then fromjson else [] end
      | type == "array" and length <= 50 and all(link_ok)))' >/dev/null
