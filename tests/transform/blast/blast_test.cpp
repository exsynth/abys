#include <filesystem>

#include "catch_amalgamated.hpp"

#include "sv_fixture.h"

TEST_CASE("blast interfaces and fixed accesses", "[transform]") {
  const std::filesystem::path fixture_root = ABYS_BLAST_FIXTURE_DIR;
  for (const auto &fixture_dir : abys::test::find_sv_fixtures(fixture_root)) {
    DYNAMIC_SECTION(fixture_dir.lexically_relative(fixture_root).string()) {
      abys::test::check_sv_fixture(fixture_dir / "expected.sv",
                                   [](auto &transformer) { transformer.blast(); });
      const auto aig_expected = fixture_dir / "expected_aig.sv";
      if (std::filesystem::exists(aig_expected)) {
        abys::test::check_sv_fixture(aig_expected, [](auto &transformer) {
          transformer.blast();
          transformer.aig();
        });
      }
    }
  }
}
