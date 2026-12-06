#include <algorithm>
#include <filesystem>
#include <string>
#include <vector>

#include "catch_amalgamated.hpp"

#include "sv_fixture.h"

TEST_CASE("lower SystemVerilog to the expected TIG dump", "[frontend]") {
  std::vector<std::filesystem::path> tests;
  for (const auto &entry : std::filesystem::directory_iterator(ABYS_FRONTEND_FIXTURE_DIR)) {
    if (entry.is_directory() && std::filesystem::exists(entry.path() / "input.sv") &&
        std::filesystem::exists(entry.path() / "expected.sv")) {
      tests.push_back(entry.path());
    }
  }
  std::ranges::sort(tests);

  for (const auto &test : tests) {
    DYNAMIC_SECTION(test.filename().string()) {
      abys::test::check_sv_fixture(test / "expected.sv", [](auto &) {});
    }
  }
}
