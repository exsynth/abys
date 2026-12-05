#include "abys/infra/naming.h"

#include <cctype>

#include "slang/parsing/LexerFacts.h"

namespace abys {

std::string make_verilog_identifier(std::string_view name) {
  if (name.empty()) {
    return {};
  }
  auto is_identifier_start = [](unsigned char character) {
    return std::isalpha(character) != 0 || character == '_';
  };
  auto is_identifier_char = [](unsigned char character) {
    return std::isalnum(character) != 0 || character == '_' || character == '$';
  };
  const auto *keywords =
      slang::parsing::LexerFacts::getKeywordTable(slang::parsing::KeywordVersion::v1800_2023);
  if (is_identifier_start(static_cast<unsigned char>(name.front()))) {
    bool is_simple = true;
    for (char character : name) {
      if (!is_identifier_char(static_cast<unsigned char>(character))) {
        is_simple = false;
        break;
      }
    }
    if (is_simple && !keywords->contains(name)) {
      return std::string(name);
    }
  }

  return "\\" + std::string(name) + " ";
}

} // namespace abys
