#include <filesystem>

#include "catch_amalgamated.hpp"

#include "sv_fixture.h"
#include "transform/fixture_cells.h"

TEST_CASE("map arithmetic logic", "[transform]") {
  const std::filesystem::path fixture_root = ABYS_ARITH_FIXTURE_DIR;
  for (const auto &fixture_dir : abys::test::find_sv_fixtures(fixture_root)) {
    DYNAMIC_SECTION(fixture_dir.lexically_relative(fixture_root).string()) {
      abys::test::check_sv_fixture_with_setup(
          fixture_dir / "expected.sv", [&](abys::Diagnostics &diagnostics) {
            auto cells = abys::test::load_fixture_cells(fixture_dir / "library.lib", diagnostics);
            return [cells = std::move(cells)](auto &transformer) {
              REQUIRE(transformer.arith(cells));
            };
          });
    }
  }
}
