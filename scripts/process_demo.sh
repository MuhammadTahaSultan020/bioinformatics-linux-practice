#!/usr/bin/env bash
# Process practice: background job, PID capture, jobs/ps, wait.
set -euo pipefail
sleep 1 &
pid=$!
echo "background sleep PID: $pid"
if kill -0 "$pid" 2>/dev/null; then echo "process $pid is running"; fi
wait "$pid"
echo "background job finished with exit code $?"
