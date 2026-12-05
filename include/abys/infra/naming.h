#pragma once

#include <string>
#include <string_view>
#include <utility>

namespace abys {

std::string make_verilog_identifier(std::string_view name);

class NamingOptions {
public:
  struct Config {
    std::string reserved_identifier_prefix = "abys_";
    std::string lowering_scope_marker = "_abys";
    std::string lowering_scope_separator = "_";
    std::string lowering_anonymous_block_name = "block";
    std::string builder_module_variant_prefix = "_abys_variant";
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
  const std::string &lowering_scope_marker() const { return config_.lowering_scope_marker; }
  const std::string &lowering_scope_separator() const { return config_.lowering_scope_separator; }
  const std::string &lowering_anonymous_block_name() const {
    return config_.lowering_anonymous_block_name;
  }
  const std::string &builder_module_variant_prefix() const {
    return config_.builder_module_variant_prefix;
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
