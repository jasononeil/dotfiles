#!/usr/bin/env bash
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "Usage: killport <port>" >&2
  exit 1
fi

lsof -t -i ":$1" | xargs kill -9
