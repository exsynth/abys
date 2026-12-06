#pragma once

#include <filesystem>
#include <memory>
#include <utility>

#include "catch_amalgamated.hpp"

#include "abys/liberty/library.h"
#include "abys/liberty/parser.h"
#include "abys/mapping/library.h"
#include "utils.h"

namespace abys::test {

inline std::shared_ptr<const boop::CellLibrary>
load_fixture_cells(const std::filesystem::path &path, Diagnostics &diagnostics) {
  CAPTURE(path.string());
  const auto source_name = path.filename().string();
  auto ast = liberty::parse(read_file(path), diagnostics, source_name);
  REQUIRE(ast.has_value());
  auto cell_library = liberty::build_cell_library(std::move(*ast), diagnostics, source_name);
  REQUIRE(cell_library.has_value());
  auto mapping_library = std::make_shared<mapping::Library>(*cell_library, diagnostics);
  return {mapping_library, &mapping_library->cells()};
}

} // namespace abys::test
