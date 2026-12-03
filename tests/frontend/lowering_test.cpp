#include <algorithm>
#include <filesystem>
#include <string>
#include <vector>

#include "catch_amalgamated.hpp"

#include "frontend/lower_sv.h"
#include "utils.h"

TEST_CASE("lower SystemVerilog to the expected TIG dump", "[frontend]") {
  std::vector<std::filesystem::path> tests;
  for (const auto &entry : std::filesystem::directory_iterator(ABYS_FRONTEND_FIXTURE_DIR)) {
    if (entry.is_directory() && std::filesystem::exists(entry.path() / "input.sv") &&
        std::filesystem::exists(entry.path() / "expected.sv")) {
      tests.push_back(entry.path());
    }
  }
  std::ranges::sort(tests);

  for (const auto &test : tests) {
    DYNAMIC_SECTION(test.filename().string()) {
      const auto input_path = test / "input.sv";
      const auto diagnostics_path = test / "diagnostics.txt";
      const auto expected_diagnostics = std::filesystem::exists(diagnostics_path)
                                            ? abys::test::read_file(diagnostics_path)
                                            : std::string();
      const auto output = abys::test::lower_and_dump(abys::test::read_file(input_path),
                                                     input_path.string(), expected_diagnostics);
      CHECK(output == abys::test::read_file(test / "expected.sv"));
    }
  }
}
