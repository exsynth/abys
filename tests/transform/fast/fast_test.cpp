#include <filesystem>

#include "catch_amalgamated.hpp"

#include "sv_fixture.h"

TEST_CASE("optimize Boolean expressions", "[transform]") {
  const std::filesystem::path fixture_root = ABYS_FAST_FIXTURE_DIR;
  for (const auto &fixture_dir : abys::test::find_sv_fixtures(fixture_root)) {
    DYNAMIC_SECTION(fixture_dir.lexically_relative(fixture_root).string()) {
      const auto check_fixture = [&](const auto &expected_path, bool bus) {
        abys::test::check_sv_fixture(expected_path, [bus](auto &transformer) {
          transformer.aig(bus);
          transformer.fast();
        });
      };

      check_fixture(fixture_dir / "expected.sv", false);
      const auto bus_expected = fixture_dir / "expected_bus.sv";
      if (std::filesystem::exists(bus_expected)) {
        check_fixture(bus_expected, true);
      }
    }
  }
}
