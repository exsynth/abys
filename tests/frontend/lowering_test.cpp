#include <filesystem>

#include "catch_amalgamated.hpp"

#include "sv_fixture.h"

TEST_CASE("lower SystemVerilog to the expected TIG dump", "[frontend]") {
  const std::filesystem::path fixture_root = ABYS_FRONTEND_FIXTURE_DIR;
  for (const auto &test : abys::test::find_sv_fixtures(fixture_root)) {
    if (test.parent_path() != fixture_root) {
      continue;
    }
    DYNAMIC_SECTION(test.filename().string()) {
      abys::test::check_sv_fixture(test / "expected.sv", [](auto &) {});
    }
  }
}
