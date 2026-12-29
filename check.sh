#!/bin/sh
# Check every role of this repository with the `cwk` on the PATH: that the program can
# use it, that its file is named after it, and that the README.txt beside it describes it.
# Works in a temporary folder and starts no agent.
set -eu

top=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# Neither the settings of this machine nor the board of a project may count here.
unset CWK_BOARD CWK_ROLE CWK_TASK_ID CWK_ROOM 2>/dev/null || true
export CWK_MACHINE="$work/machine" XDG_DATA_HOME="$work/data"

mkdir "$work/project"
cd "$work/project"
git init -q -b main
git -c user.name=check -c user.email=check@example.com commit -q --allow-empty -m "Begin"
cwk init >/dev/null
mkdir -p .agent-clockwork/roles

find "$top" -mindepth 2 -name '*.md' -not -path '*/.git/*' | sort >"$work/files"
[ -s "$work/files" ] || { echo "✗ there is no role in $top"; exit 1; }

failed=0
while read -r file; do
    cp "$file" .agent-clockwork/roles/
    role=$(basename "$file" .md)
    cwk role check --id "$role" || failed=1
    if ! grep -qx "$role" "$(dirname "$file")/README.txt"; then
        echo "✗ $role is not described in the README.txt beside it"
        failed=1
    fi
done <"$work/files"
exit $failed
