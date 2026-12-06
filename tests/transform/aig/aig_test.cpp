#include <filesystem>

#include "catch_amalgamated.hpp"

#include "sv_fixture.h"

TEST_CASE("extract and-inverter graphs", "[transform]") {
  const std::filesystem::path fixture_root = ABYS_AIG_FIXTURE_DIR;
  for (const auto &fixture_dir : abys::test::find_sv_fixtures(fixture_root)) {
    DYNAMIC_SECTION(fixture_dir.lexically_relative(fixture_root).string()) {
      abys::test::check_sv_fixture(fixture_dir / "expected.sv",
                                   [](auto &transformer) { transformer.aig(); });
      const auto bus_expected = fixture_dir / "expected_bus.sv";
      if (std::filesystem::exists(bus_expected)) {
        abys::test::check_sv_fixture(bus_expected,
                                     [](auto &transformer) { transformer.aig(true); });
      }
    }
  }
}
