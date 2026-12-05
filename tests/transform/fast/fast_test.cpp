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

TEST_CASE("optimize Boolean expressions", "[transform]") {
  const std::filesystem::path fixture_root = ABYS_FAST_FIXTURE_DIR;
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

      std::ostringstream diagnostic_output;
      abys::Diagnostics diagnostics(diagnostic_output);
      abys::NamingOptions naming;
      auto result =
          abys::build_tig_from_systemverilog_text(source, source_name, "top", diagnostics, naming);
      REQUIRE(result.ok);

      abys::ir::TigTransformer transformer(result.design, diagnostics, naming);
      transformer.aig();
      transformer.fast();

      std::ostringstream output;
      abys::ir::TigDumper(result.design, diagnostics, naming).dump(output);
      const std::string expected = abys::test::read_file(fixture_dir / "expected.sv");
      CHECK(output.str() == expected);

      const auto bus_expected_path = fixture_dir / "expected_bus.sv";
      if (std::filesystem::exists(bus_expected_path)) {
        auto bus_result = abys::build_tig_from_systemverilog_text(source, source_name, "top",
                                                                  diagnostics, naming);
        REQUIRE(bus_result.ok);
        abys::ir::TigTransformer bus_transformer(bus_result.design, diagnostics, naming);
        bus_transformer.aig(true);
        bus_transformer.fast();
        std::ostringstream bus_output;
        abys::ir::TigDumper(bus_result.design, diagnostics, naming).dump(bus_output);
        const std::string bus_expected = abys::test::read_file(bus_expected_path);
        CHECK(bus_output.str() == bus_expected);
      }
    }
  }
}
