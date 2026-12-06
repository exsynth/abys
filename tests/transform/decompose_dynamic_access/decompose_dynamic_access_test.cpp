#include <filesystem>

#include "catch_amalgamated.hpp"

#include "sv_fixture.h"

TEST_CASE("expand dynamic shifts and indexed accesses", "[transform]") {
  const std::filesystem::path fixture_root = ABYS_DECOMPOSE_DYNAMIC_ACCESS_FIXTURE_DIR;
  for (const auto &fixture_dir : abys::test::find_sv_fixtures(fixture_root)) {
    DYNAMIC_SECTION(fixture_dir.lexically_relative(fixture_root).string()) {
      abys::test::check_sv_fixture(fixture_dir / "expected.sv", [](auto &transformer) {
        transformer.decompose_dynamic_access();
      });
    }
  }
}
