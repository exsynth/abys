#!/usr/bin/env bash
set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/update_snapshot_helpers.sh"
snapshot_begin blast "$@"

fixture_dir="$snapshot_root_dir/tests/transform/blast/fixtures"
mapfile -t inputs < <(find "$fixture_dir" -type f -name input.sv -print | sort)
for input_file in "${inputs[@]}"; do
  test_dir="$(dirname "$input_file")"
  relative_name="${test_dir#"$fixture_dir"/}"
  snapshot_check "$input_file" "$test_dir/expected.sv" \
    "${test_dir#"$snapshot_root_dir"/}" "$relative_name" \
    'read_slang $env(ABYS_ORIG_SV) -top $env(ABYS_TOP); blast; dump $env(ABYS_LOWERED_SV)'
  if [[ -f "$test_dir/expected_aig.sv" ]]; then
    snapshot_check "$input_file" "$test_dir/expected_aig.sv" \
      "${test_dir#"$snapshot_root_dir"/} (aig)" "$relative_name.aig" \
      'read_slang $env(ABYS_ORIG_SV) -top $env(ABYS_TOP); blast; aig; dump $env(ABYS_LOWERED_SV)'
  fi
done

snapshot_finish
