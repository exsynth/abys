#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 0 && ! ( $# -eq 1 && "$1" == "--check" ) ]]; then
  echo "usage: $0 [--check]" >&2
  exit 2
fi

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
shopt -s nullglob

failures=()
for script in "$script_dir"/update_*_test_snapshots.{sh,py}; do
  if [[ "$script" == "$script_dir/update_all_test_snapshots.sh" ]]; then
    continue
  fi

  echo "Running ${script##*/}"
  runner=bash
  if [[ "$script" == *.py ]]; then
    runner=python3
  fi
  if ! "$runner" "$script" "$@"; then
    failures+=("${script##*/}")
  fi
done

if (( ${#failures[@]} > 0 )); then
  printf 'Failed: %s\n' "${failures[@]}" >&2
  exit 1
fi
