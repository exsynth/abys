#include <filesystem>

#include "catch_amalgamated.hpp"

#include "sv_fixture.h"
#include "transform/fixture_cells.h"

TEST_CASE("map and-inverter graphs", "[transform]") {
  const std::filesystem::path fixture_root = ABYS_MAP_FIXTURE_DIR;
  for (const auto &fixture_dir : abys::test::find_sv_fixtures(fixture_root)) {
    DYNAMIC_SECTION(fixture_dir.lexically_relative(fixture_root).string()) {
      const auto check_fixture = [&](const std::filesystem::path &expected_path, bool bus) {
        abys::test::check_sv_fixture_with_setup(expected_path, [&](abys::Diagnostics &diagnostics) {
          auto cells = abys::test::load_fixture_cells(fixture_dir / "library.lib", diagnostics);
          return [bus, cells = std::move(cells)](auto &transformer) {
            transformer.aig(bus);
            REQUIRE(transformer.map(cells));
          };
        });
      };

      check_fixture(fixture_dir / "expected.sv", false);
      const auto bus_expected_path = fixture_dir / "expected_bus.sv";
      if (std::filesystem::exists(bus_expected_path)) {
        check_fixture(bus_expected_path, true);
      }
    }
  }
}
