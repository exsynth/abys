#pragma once

#include <algorithm>
#include <filesystem>
#include <sstream>
#include <string>
#include <utility>
#include <vector>

#include "catch_amalgamated.hpp"

#include "abys/frontend/api.h"
#include "abys/infra/naming.h"
#include "abys/ir/tig_dumper.h"
#include "abys/ir/tig_transformer.h"
#include "utils.h"

namespace abys::test {

inline std::vector<std::filesystem::path>
find_sv_fixtures(const std::filesystem::path &fixture_root) {
  std::vector<std::filesystem::path> fixtures;
  for (const auto &entry : std::filesystem::recursive_directory_iterator(fixture_root)) {
    if (entry.is_regular_file() && entry.path().filename() == "input.sv") {
      fixtures.push_back(entry.path().parent_path());
    }
  }
  std::ranges::sort(fixtures);
  return fixtures;
}

template <typename PrepareTransform>
void check_sv_fixture_with_setup(const std::filesystem::path &expected_path,
                                 PrepareTransform prepare_transform) {
  const auto input_path = expected_path.parent_path() / "input.sv";
  CAPTURE(expected_path.string());
  std::ostringstream diagnostic_output;
  Diagnostics diagnostics(diagnostic_output);
  auto transform = prepare_transform(diagnostics);
  NamingOptions naming;
  auto result = build_tig_from_systemverilog_text(
      read_file(input_path), input_path.filename().string(), "top", diagnostics, naming);
  INFO(diagnostic_output.str());
  REQUIRE(result.ok);

  ir::TigTransformer transformer(result.design, diagnostics, naming);
  transform(transformer);

  std::ostringstream output;
  ir::TigDumper(result.design, diagnostics, naming).dump(output);
  check_sv_snapshot(expected_path, output.str(), diagnostic_output.str());
}

template <typename Transform>
void check_sv_fixture(const std::filesystem::path &expected_path, Transform transform) {
  check_sv_fixture_with_setup(expected_path, [&](Diagnostics &) { return std::move(transform); });
}

} // namespace abys::test
