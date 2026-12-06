#!/usr/bin/env bash
set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/update_snapshot_helpers.sh"
snapshot_begin decompose-dynamic-access "$@"

fixture_dir="$snapshot_root_dir/tests/transform/decompose_dynamic_access/fixtures"
mapfile -t inputs < <(find "$fixture_dir" -type f -name input.sv -print | sort)
for input_file in "${inputs[@]}"; do
  test_dir="$(dirname "$input_file")"
  relative_name="${test_dir#"$fixture_dir"}"
  relative_name="${relative_name#/}"
  snapshot_check "$input_file" "$test_dir/expected.sv" \
    "${test_dir#"$snapshot_root_dir"/}" "${relative_name:-root}" \
    'read_slang $env(ABYS_ORIG_SV) -top $env(ABYS_TOP); decompose_dynamic_access; dump $env(ABYS_LOWERED_SV)'
done

snapshot_finish
