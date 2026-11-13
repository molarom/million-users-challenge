#!/usr/bin/env bash

# Foreground server (systemd ExecStart). Env: DATABASE_URL, JWT_SECRET, HOST, PORT, [EXTRA_PORT], [DB_POOL].
# GOMAXPROCS is left to the runtime (CPU affinity / cgroup limit).
set -euo pipefail
exec "$(cd "$(dirname "$0")" && pwd)/bin/feed"
