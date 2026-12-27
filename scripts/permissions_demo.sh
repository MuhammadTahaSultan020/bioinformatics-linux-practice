#!/usr/bin/env bash
# File-permissions practice: creates files, sets modes with chmod,
# and shows the result with ls -l / stat. Runs in a temp directory.
set -euo pipefail
dir="$(mktemp -d)"; trap 'rm -rf "$dir"' EXIT
cd "$dir" || exit 1
echo "secret notes" > private.txt
echo '#!/bin/bash
echo hello' > hello.sh
chmod 600 private.txt   # owner read/write only
chmod 755 hello.sh      # owner rwx, others rx (executable)
ls -l private.txt hello.sh | awk '{print $1, $NF}'
./hello.sh
stat -c '%a %n' private.txt hello.sh
