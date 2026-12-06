#pragma once

#include <cassert>
#include <cstddef>
#include <functional>
#include <string>
#include <string_view>
#include <unordered_map>
#include <vector>

#include "abys/ir/type.h"

namespace abys::ir {

class NameTable {
public:
  NameId intern(std::string_view name) {
    if (name.empty()) {
      return kInvalidNameId;
    }
    const size_t hash = std::hash<std::string_view>{}(name);
    const auto id = find(name, hash);
    return id == kInvalidNameId ? append(name, hash) : id;
  }

  NameId intern(std::string_view name, bool &inserted) {
    if (name.empty()) {
      inserted = false;
      return kInvalidNameId;
    }
    const size_t hash = std::hash<std::string_view>{}(name);
    const auto id = find(name, hash);
    inserted = id == kInvalidNameId;
    return inserted ? append(name, hash) : id;
  }

  const std::string &name(NameId id) const {
    assert(id == kInvalidNameId || id < names_.size());
    static const std::string empty;
    return id == kInvalidNameId ? empty : names_[id];
  }

private:
  NameId find(std::string_view name, size_t hash) const {
    const auto [begin, end] = name_ids_.equal_range(hash);
    for (auto it = begin; it != end; ++it) {
      if (names_[it->second] == name) {
        return it->second;
      }
    }
    return kInvalidNameId;
  }

  NameId append(std::string_view name, size_t hash) {
    assert(names_.size() < kInvalidNameId);
    const auto id = static_cast<NameId>(names_.size());
    names_.emplace_back(name);
    name_ids_.emplace(hash, id);
    return id;
  }

  std::vector<std::string> names_;
  std::unordered_multimap<size_t, NameId> name_ids_;
};

} // namespace abys::ir
