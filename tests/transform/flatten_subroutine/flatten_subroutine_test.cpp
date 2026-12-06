#include <filesystem>

#include "catch_amalgamated.hpp"

#include "sv_fixture.h"

TEST_CASE("flatten subroutines removes calls and definitions", "[transform]") {
  const std::filesystem::path fixture_root = ABYS_FLATTEN_SUBROUTINE_FIXTURE_DIR;
  for (const auto &fixture_dir : abys::test::find_sv_fixtures(fixture_root)) {
    DYNAMIC_SECTION(fixture_dir.lexically_relative(fixture_root).string()) {
      abys::test::check_sv_fixture(fixture_dir / "expected.sv",
                                   [](auto &transformer) { transformer.flatten_subroutine(); });
    }
  }
}
