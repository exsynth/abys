#include <algorithm>
#include <filesystem>
#include <sstream>
#include <string>
#include <vector>

#include "catch_amalgamated.hpp"

#include "abys/frontend/api.h"
#include "abys/infra/naming.h"
#include "abys/ir/tig_dumper.h"
#include "abys/ir/tig_transformer.h"
#include "utils.h"

TEST_CASE("blast interfaces and fixed accesses", "[transform]") {
  const std::filesystem::path fixture_root = ABYS_BLAST_FIXTURE_DIR;
  std::vector<std::filesystem::path> fixture_dirs;
  for (const auto &entry : std::filesystem::recursive_directory_iterator(fixture_root)) {
    if (entry.is_regular_file() && entry.path().filename() == "input.sv") {
      fixture_dirs.push_back(entry.path().parent_path());
    }
  }
  std::ranges::sort(fixture_dirs);

  for (const auto &fixture_dir : fixture_dirs) {
    DYNAMIC_SECTION(fixture_dir.lexically_relative(fixture_root).string()) {
      const auto input_path = fixture_dir / "input.sv";
      const std::string source = abys::test::read_file(input_path);
      const std::string source_name = input_path.filename().string();

      const auto check_snapshot = [&](const std::filesystem::path &expected_path, bool run_aig) {
        std::ostringstream diagnostic_output;
        abys::Diagnostics diagnostics(diagnostic_output);
        abys::NamingOptions naming;
        auto result = abys::build_tig_from_systemverilog_text(source, source_name, "top",
                                                              diagnostics, naming);
        REQUIRE(result.ok);

        abys::ir::TigTransformer transformer(result.design, diagnostics, naming);
        transformer.blast();
        if (run_aig) {
          transformer.aig();
        }

        std::ostringstream output;
        abys::ir::TigDumper(result.design, diagnostics, naming).dump(output);
        CHECK(output.str() == abys::test::read_file(expected_path));
      };

      check_snapshot(fixture_dir / "expected.sv", false);
      const auto aig_expected_path = fixture_dir / "expected_aig.sv";
      if (std::filesystem::exists(aig_expected_path)) {
        check_snapshot(aig_expected_path, true);
      }
    }
  }
}
