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

} // namespace abys::test
