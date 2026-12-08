#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd -- "$repo_root"

for script in scripts/*.sh tests/*.sh; do
  bash -n "$script"
done

bash tests/flaretuner_test.sh
