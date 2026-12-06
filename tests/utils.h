#pragma once

#include <filesystem>
#include <fstream>
#include <iterator>
#include <string>

#include "catch_amalgamated.hpp"

namespace abys::test {

inline std::string read_file(const std::filesystem::path &path) {
  CAPTURE(path.string());
  std::ifstream file(path);
  REQUIRE(file.is_open());
  return {std::istreambuf_iterator<char>(file), std::istreambuf_iterator<char>()};
}

inline void check_sv_snapshot(const std::filesystem::path &expected_path, const std::string &output,
                              const std::string &diagnostics) {
  CAPTURE(expected_path.string());
  const auto suffix = expected_path.stem().string().substr(std::string("expected").size());
  const auto diagnostics_path = expected_path.parent_path() / ("diagnostics" + suffix + ".txt");
  const auto expected_diagnostics =
      std::filesystem::exists(diagnostics_path) ? read_file(diagnostics_path) : std::string();
  CHECK(diagnostics == expected_diagnostics);
  CHECK(output == read_file(expected_path));
}

} // namespace abys::test
