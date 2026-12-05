#!/usr/bin/env bash
set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/update_snapshot_helpers.sh"
snapshot_begin flatten-subroutine "$@"

fixture_dir="$snapshot_root_dir/tests/transform/flatten_subroutine/fixtures"
mapfile -t inputs < <(find "$fixture_dir" -type f -name input.sv -print | sort)
for input_file in "${inputs[@]}"; do
  test_dir="$(dirname "$input_file")"
  relative_name="${test_dir#"$fixture_dir"/}"
  snapshot_check "$input_file" "$test_dir/expected.sv" \
    "${test_dir#"$snapshot_root_dir"/}" "$relative_name" \
    'read_slang $env(ABYS_ORIG_SV) -top $env(ABYS_TOP); flatten_subroutine; dump $env(ABYS_LOWERED_SV)'
done

snapshot_finish
