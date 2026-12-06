#pragma once

#include <cstddef>
#include <string>
#include <string_view>
#include <utility>

namespace abys {

std::string make_verilog_identifier(std::string_view name);

class NamingOptions {
public:
  struct Config {
    std::string reserved_identifier_prefix = "abys_";
    std::string lowering_scope_prefix = "scope_";
    std::string builder_variant_prefix = "variant_";
    std::string builder_temporary_prefix = "builder_tmp";
    std::string transformer_temporary_prefix = "transformer_tmp";
    std::string dumper_temporary_prefix = "dumper_tmp";
  };

  NamingOptions() = default;
  explicit NamingOptions(Config config) : config_(std::move(config)) {}

  std::string rename_reserved_identifier(std::string_view name) const {
    const auto &prefix = config_.reserved_identifier_prefix;
    if (!prefix.empty() && name.starts_with(prefix)) {
      return prefix + std::string(name);
    }
    return std::string(name);
  }

  const std::string &reserved_identifier_prefix() const {
    return config_.reserved_identifier_prefix;
  }
  std::string lowering_scope_prefix(size_t scope_id) const {
    return config_.reserved_identifier_prefix + config_.lowering_scope_prefix +
           std::to_string(scope_id) + "_";
  }
  std::string builder_variant_name(std::string_view name, size_t variant) const {
    return config_.reserved_identifier_prefix + config_.builder_variant_prefix +
           std::to_string(variant) + "_" + std::string(name);
  }

  std::string builder_temporary_prefix() const {
    return config_.reserved_identifier_prefix + config_.builder_temporary_prefix;
  }

  std::string transformer_temporary_prefix() const {
    return config_.reserved_identifier_prefix + config_.transformer_temporary_prefix;
  }

  std::string dumper_temporary_prefix() const {
    return config_.reserved_identifier_prefix + config_.dumper_temporary_prefix;
  }

private:
  Config config_;
};

} // namespace abys
