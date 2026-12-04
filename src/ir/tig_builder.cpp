#include "abys/ir/tig_builder.h"

#include <algorithm>
#include <cassert>
#include <cstddef>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>

#include "abys/ir/expr_builder.h"

namespace abys::ir {

TigBuilder::TigBuilder(Tig &design, Diagnostics &diagnostics, const NamingOptions &naming)
    : design_(design), diagnostics_(diagnostics), naming_(naming),
      subroutine_name_counts_(design.modules.size()), signal_maps_(design.modules.size()),
      registered_signal_names_(design.modules.size()), pending_edge_writes_(design.modules.size()),
      input_specs_(design.modules.size()) {}

void TigBuilder::set_top_module(std::string name) {
  design_.top_module_name = std::move(name);
}

std::string TigBuilder::generate_temporary_signal_name() {
  return naming_.builder_temporary_signal_prefix + std::to_string(temporary_name_count_++);
}

NameId TigBuilder::intern_signal_name(ModuleId module_id, std::string_view name) {
  return design_.modules[module_id].intern_signal_name(name);
}

NodeId TigBuilder::create_node(ModuleId module_id, NodeKind kind) {
  Module &module = design_.modules[module_id];
  return module.append_node(kind);
}

EdgeRef TigBuilder::create_zero_signal(ModuleId module_id, const EdgeSpec &spec) {
  const NodeId node_id = create_operation(module_id);
  ExprBuilder expr_builder(get_expr_graph(module_id, node_id), diagnostics_);
  const ExprId expr_id = expr_builder.find_or_create_const(
      format_fill_constant(spec.outer_dim, '0'), spec.outer_dim, spec.outer_sign);
  add_node_output_expr(module_id, node_id, spec.name_id, expr_id, true);
  return {node_id, 0};
}

void TigBuilder::add_signal(ModuleId module_id, NameId name_id, EdgeRef ref) {
  register_signal_name(module_id, name_id);
  [[maybe_unused]] const auto inserted = signal_maps_[module_id].emplace(name_id, ref).second;
  assert(inserted);
}

void TigBuilder::add_input_spec(ModuleId module_id, NodeId node_id, EdgeSpec input_spec) {
  auto &node_specs = input_specs_[module_id];
  if (node_id >= node_specs.size()) {
    node_specs.resize(static_cast<size_t>(node_id) + 1);
  }
  node_specs[node_id].push_back(input_spec);
}

ModuleId TigBuilder::create_module(std::string name) {
  size_t &count = module_name_counts_[name];
  std::string variant_suffix;
  if (count == 0) {
    ++count;
  } else {
    variant_suffix = naming_.builder_module_variant_prefix + std::to_string(count++);
  }
  ModuleId module_id = static_cast<ModuleId>(design_.modules.size());
  design_.modules.emplace_back();
  design_.modules.back().name = std::move(name);
  design_.modules.back().variant_suffix = std::move(variant_suffix);
  signal_maps_.emplace_back();
  registered_signal_names_.emplace_back();
  pending_edge_writes_.emplace_back();
  input_specs_.emplace_back();
  subroutine_name_counts_.emplace_back();
  return module_id;
}

Tig::Module::UnpackedShapeId TigBuilder::append_unpacked_shape(ModuleId module_id,
                                                               UnpackedShape shape) {
  return design_.modules[module_id].append_unpacked_shape(std::move(shape));
}

NodeId TigBuilder::create_module_input(ModuleId module_id, NameId name_id, SignalWidth outer_dim,
                                       bool outer_sign, Tig::Module::UnpackedShapeId shape_id) {
  Module &module = design_.modules[module_id];
  const NodeId node_id = create_node(module_id, NodeKind::kPi);
  add_signal(module_id, name_id, {node_id, 0});
  module.append_node_output(node_id, name_id, outer_dim, outer_sign, false, shape_id);
  module.input_port_name_ids.push_back(name_id);
  module.input_port_outer_dims.push_back(outer_dim);
  module.input_port_outer_signs.push_back(outer_sign);
  module.input_port_shape_ids.push_back(shape_id);
  return node_id;
}

NodeId TigBuilder::create_module_output(ModuleId module_id, NameId name_id, SignalWidth outer_dim,
                                        bool outer_sign, Tig::Module::UnpackedShapeId shape_id) {
  Module &module = design_.modules[module_id];
  const NodeId node_id = create_node(module_id, NodeKind::kPo);
  if (name_id != kInvalidNameId) {
    add_input_spec(module_id, node_id, {name_id, outer_dim, outer_sign});
  }
  module.node_inputs(node_id).emplace_back();
  module.output_port_name_ids.push_back(name_id);
  module.output_port_outer_dims.push_back(outer_dim);
  module.output_port_outer_signs.push_back(outer_sign);
  module.output_port_shape_ids.push_back(shape_id);
  return node_id;
}

void TigBuilder::register_signal_name(ModuleId module_id, NameId name_id) {
  if (name_id == kInvalidNameId) {
    return;
  }
  auto &registered = registered_signal_names_[module_id];
  if (name_id >= registered.size()) {
    registered.resize(static_cast<size_t>(name_id) + 1);
  }
  if (registered[name_id]) {
    diagnostics_.error(DiagnosticId::kDuplicateSignalName,
                       design_.modules[module_id].signal_name(name_id));
  }
  registered[name_id] = true;
}

NodeId TigBuilder::create_instance(ModuleId module_id, std::string name,
                                   ModuleId instance_module_id) {
  Module &module = design_.modules[module_id];
  NodeId node_id = create_node(module_id, NodeKind::kInstance);
  module.node_name(node_id) = std::move(name);
  module.node_module_id(node_id) = instance_module_id;
  return node_id;
}

NodeId TigBuilder::create_operation(ModuleId module_id) {
  NodeId node_id = create_node(module_id, NodeKind::kOp);
  return node_id;
}

NodeId TigBuilder::create_multi_driver(ModuleId module_id) {
  NodeId node_id = create_node(module_id, NodeKind::kMultiDriver);
  return node_id;
}

NodeId TigBuilder::create_edge_multi_driver(ModuleId module_id) {
  NodeId node_id = create_node(module_id, NodeKind::kEdgeMultiDriver);
  return node_id;
}

NodeId TigBuilder::create_join(ModuleId module_id) {
  NodeId node_id = create_node(module_id, NodeKind::kJoin);
  return node_id;
}

void TigBuilder::record_edge_write(ModuleId module_id, NameId name_id, EdgeSpec clock_spec,
                                   EdgeKind clock_kind, EdgeSpec reset_spec, EdgeKind reset_kind,
                                   NodeId node_id, PortIndex port_idx) {
  assert(clock_spec.name_id != kInvalidNameId);
  pending_edge_writes_[module_id].emplace_back(
      PendingEdgeWrite{name_id, clock_spec, clock_kind, reset_spec, reset_kind, node_id, port_idx});
}

void TigBuilder::add_node_input(ModuleId module_id, NodeId node_id, NodeId input_id,
                                PortIndex port_idx, ExprId expr_id) {
  Module &module = design_.modules[module_id];
  module.node_inputs(node_id).push_back({input_id, port_idx});
  if (module.node_kind(node_id) == NodeKind::kOp) {
    assert(expr_id != kInvalidExprId);
    module.node_input_expr_ids(node_id).push_back(expr_id);
  }
  add_input_spec(module_id, node_id, {});
}

void TigBuilder::add_node_input_spec(ModuleId module_id, NodeId node_id, std::string_view name,
                                     SignalWidth outer_dim, bool outer_sign, ExprId expr_id) {
  add_node_input_spec(module_id, node_id,
                      {intern_signal_name(module_id, name), outer_dim, outer_sign}, expr_id);
}

void TigBuilder::add_node_input_spec(ModuleId module_id, NodeId node_id, EdgeSpec spec,
                                     ExprId expr_id) {
  Module &module = design_.modules[module_id];
  module.node_inputs(node_id).emplace_back();
  if (module.node_kind(node_id) == NodeKind::kOp) {
    assert(expr_id != kInvalidExprId);
    module.node_input_expr_ids(node_id).push_back(expr_id);
  }
  add_input_spec(module_id, node_id, spec);
}

void TigBuilder::finalize_node_inputs(ModuleId module_id, NodeId node_id) {
  auto &node_specs = input_specs_[module_id];
  if (node_id >= node_specs.size()) {
    return;
  }
  auto &specs = node_specs[node_id];
  if (std::ranges::none_of(specs,
                           [](const EdgeSpec &spec) { return spec.name_id != kInvalidNameId; })) {
    specs.clear();
  }
}

PortIndex TigBuilder::add_node_output(ModuleId module_id, NodeId node_id, NameId name_id,
                                      SignalWidth outer_dim, bool outer_sign,
                                      Tig::Module::UnpackedShapeId shape_id, ExprId expr_id,
                                      bool comb) {
  Module &module = design_.modules[module_id];
  const PortIndex port_idx = static_cast<PortIndex>(module.node_output_count(node_id));
  auto output_name_id = kInvalidNameId;
  if (name_id != kInvalidNameId) {
    auto &signal_map = signal_maps_[module_id];
    auto it = signal_map.find(name_id);
    if (it != signal_map.end()) {
      const auto current_node_id = it->second.node_id;
      const auto current_port_idx = it->second.port_idx;
      assert(current_node_id != kInvalidNodeId);
      assert(module.node_output_outer_dim(current_node_id, current_port_idx) == outer_dim);
      assert(module.node_output_outer_sign(current_node_id, current_port_idx) == outer_sign);
      if (module.node_kind(current_node_id) != NodeKind::kMultiDriver) {
        if (module.node_kind(current_node_id) == NodeKind::kOp) {
          // TODO: handle multiple drivers
          module.set_node_output_name_id(current_node_id, current_port_idx, kInvalidNameId);
        }
        NodeId multi_driver_id = create_multi_driver(module_id);
        module.append_node_output(multi_driver_id, name_id, outer_dim, outer_sign, false, shape_id);
        add_node_input(module_id, multi_driver_id, current_node_id, current_port_idx);
        it->second = EdgeRef{multi_driver_id, 0};
      }
      add_node_input(module_id, it->second.node_id, node_id, port_idx);
    } else {
      add_signal(module_id, name_id, {node_id, port_idx});
      output_name_id = name_id;
    }
  }
  module.append_node_output(node_id, output_name_id, outer_dim, outer_sign, comb, shape_id);
  if (module.node_kind(node_id) == NodeKind::kOp) {
    module.node_output_expr_ids(node_id).push_back(expr_id);
  } else {
    assert(expr_id == kInvalidExprId);
  }
  return port_idx;
}

PortIndex TigBuilder::add_node_output_expr(ModuleId module_id, NodeId node_id, NameId name_id,
                                           ExprId expr_id, bool comb) {
  const auto &graph = design_.modules[module_id].node_expr_graph(node_id);
  const auto *shape = graph.unpacked_shape(expr_id);
  const auto shape_id =
      shape ? append_unpacked_shape(module_id, *shape) : Tig::Module::kInvalidUnpackedShapeId;
  return add_node_output(module_id, node_id, name_id, graph.outer_dim(expr_id),
                         graph.outer_sign(expr_id), shape_id, expr_id, comb);
}

ExprGraph &TigBuilder::get_expr_graph(ModuleId module_id, NodeId node_id) {
  Module &module = design_.modules[module_id];
  return module.node_expr_graph(node_id);
}

void TigBuilder::resolve_edge_writes(ModuleId module_id) {
  // TODO: detect overlapping sequential drivers.
  auto same_event_control = [](const PendingEdgeWrite &a, const PendingEdgeWrite &b) {
    if (a.clock_spec != b.clock_spec || a.clock_kind != b.clock_kind) {
      return false;
    }
    const bool a_has_reset = a.reset_spec.name_id != kInvalidNameId;
    const bool b_has_reset = b.reset_spec.name_id != kInvalidNameId;
    if (a_has_reset != b_has_reset) {
      return false;
    }
    return !a_has_reset || (a.reset_spec == b.reset_spec && a.reset_kind == b.reset_kind);
  };

  auto &module = design_.modules[module_id];

  auto create_edge_state = [&](NodeKind kind, const PendingEdgeWrite &pending_edge_write,
                               const EdgeRef &data_ref, SignalWidth outer_dim, bool outer_sign,
                               Tig::Module::UnpackedShapeId shape_id) -> EdgeRef {
    assert(kind == NodeKind::kFf || kind == NodeKind::kMemory);
    NodeId state_id = create_node(module_id, kind);
    add_node_input(module_id, state_id, data_ref.node_id, data_ref.port_idx);
    add_node_input_spec(module_id, state_id, pending_edge_write.clock_spec, kInvalidExprId);
    module.node_clock_kind(state_id) = pending_edge_write.clock_kind;
    if (pending_edge_write.reset_spec.name_id != kInvalidNameId) {
      add_node_input_spec(module_id, state_id, pending_edge_write.reset_spec, kInvalidExprId);
      module.node_reset_kind(state_id) = pending_edge_write.reset_kind;
    }
    module.append_node_output(state_id, kInvalidNameId, outer_dim, outer_sign, false, shape_id);
    return EdgeRef{state_id, 0};
  };

  auto &pending_edge_writes = pending_edge_writes_[module_id];
  auto &signal_map = signal_maps_[module_id];
  std::sort(pending_edge_writes.begin(), pending_edge_writes.end(),
            [&module](const PendingEdgeWrite &a, const PendingEdgeWrite &b) {
              return module.signal_name(a.name_id) < module.signal_name(b.name_id);
            });
  for (size_t begin = 0; begin < pending_edge_writes.size();) {
    const auto signal_name_id = pending_edge_writes[begin].name_id;
    size_t end = begin + 1;
    while (end < pending_edge_writes.size() && pending_edge_writes[end].name_id == signal_name_id) {
      ++end;
    }
    auto it = signal_map.find(signal_name_id);
    if (it == signal_map.end()) {
      diagnostics_.error(DiagnosticId::kLoweringInvalidFfTreatedAsCombinational,
                         module.signal_name(signal_name_id) + " (signal not found)");
      begin = end;
      continue;
    }
    const EdgeRef old_head_ref = it->second;
    const auto outer_dim =
        module.node_output_outer_dim(old_head_ref.node_id, old_head_ref.port_idx);
    const auto outer_sign =
        module.node_output_outer_sign(old_head_ref.node_id, old_head_ref.port_idx);
    const auto shape_id = module.node_output_shape_id(old_head_ref.node_id, old_head_ref.port_idx);
    const NodeKind state_kind =
        shape_id == Tig::Module::kInvalidUnpackedShapeId ? NodeKind::kFf : NodeKind::kMemory;
    const NodeKind old_head_kind = module.node_kind(old_head_ref.node_id);
    assert(old_head_kind == NodeKind::kOp || old_head_kind == NodeKind::kMultiDriver);

    auto is_edge_driver = [&](EdgeRef driver_ref) {
      return std::ranges::any_of(
          pending_edge_writes.begin() + begin, pending_edge_writes.begin() + end,
          [&](const PendingEdgeWrite &write) {
            return write.node_id == driver_ref.node_id && write.port_idx == driver_ref.port_idx;
          });
    };
    std::vector<EdgeRef> non_edge_driver_refs;
    size_t edge_driver_count = 0;
    if (old_head_kind == NodeKind::kMultiDriver) {
      for (const EdgeRef driver_ref : module.node_inputs(old_head_ref.node_id)) {
        if (is_edge_driver(driver_ref)) {
          ++edge_driver_count;
        } else {
          non_edge_driver_refs.push_back(driver_ref);
        }
      }
    } else {
      assert(is_edge_driver(old_head_ref));
      edge_driver_count = 1;
    }
    assert(edge_driver_count == end - begin);

    std::vector<std::vector<size_t>> clusters;
    for (size_t i = begin; i < end; ++i) {
      bool f = false;
      for (auto &cluster : clusters) {
        if (same_event_control(pending_edge_writes[i], pending_edge_writes[cluster.front()])) {
          cluster.push_back(i);
          f = true;
          break;
        }
      }
      if (!f) {
        clusters.push_back({i});
      }
    }
    std::vector<EdgeRef> state_refs;
    for (const auto &cluster : clusters) {
      EdgeRef data_ref;
      if (cluster.size() == 1) {
        data_ref = {pending_edge_writes[cluster.front()].node_id,
                    pending_edge_writes[cluster.front()].port_idx};
      } else {
        NodeId multi_driver_id = create_edge_multi_driver(module_id);
        for (size_t i : cluster) {
          const auto &pending_edge_write = pending_edge_writes[i];
          add_node_input(module_id, multi_driver_id, pending_edge_write.node_id,
                         pending_edge_write.port_idx);
        }
        module.append_node_output(multi_driver_id, kInvalidNameId, outer_dim, outer_sign, false,
                                  shape_id);
        data_ref = EdgeRef{multi_driver_id, 0};
      }
      state_refs.push_back(create_edge_state(state_kind, pending_edge_writes[cluster.front()],
                                             data_ref, outer_dim, outer_sign, shape_id));
    }

    EdgeRef state_ref;
    if (state_refs.size() == 1) {
      state_ref = state_refs.front();
    } else {
      NodeId join_id = create_join(module_id);
      for (const auto &input_ref : state_refs) {
        add_node_input(module_id, join_id, input_ref.node_id, input_ref.port_idx);
      }
      module.append_node_output(join_id, kInvalidNameId, outer_dim, outer_sign, false, shape_id);
      state_ref = EdgeRef{join_id, 0};
    }

    if (non_edge_driver_refs.empty()) {
      module.set_node_output_name_id(old_head_ref.node_id, old_head_ref.port_idx, kInvalidNameId);
      module.set_node_output_name_id(state_ref.node_id, state_ref.port_idx, signal_name_id);
      it->second = state_ref;
    } else {
      const auto outer_multi_driver_node_id = old_head_ref.node_id;
      assert(module.node_kind(outer_multi_driver_node_id) == NodeKind::kMultiDriver);
      const auto name = generate_temporary_signal_name();
      const auto name_id = intern_signal_name(module_id, name);
      register_signal_name(module_id, name_id);
      module.set_node_output_name_id(state_ref.node_id, state_ref.port_idx, name_id);
      module.node_inputs(outer_multi_driver_node_id).clear();
      input_specs_[module_id][outer_multi_driver_node_id].clear();
      add_node_input(module_id, outer_multi_driver_node_id, state_ref.node_id, state_ref.port_idx);
      for (const auto &driver_ref : non_edge_driver_refs) {
        add_node_input(module_id, outer_multi_driver_node_id, driver_ref.node_id,
                       driver_ref.port_idx);
      }
    }
    begin = end;
  }
  pending_edge_writes.clear();
}

void TigBuilder::wire_connections(ModuleId module_id) {
  Module &module = design_.modules[module_id];
  const auto &signal_map = signal_maps_[module_id];
  const auto resolve_source = [&](const EdgeSpec &spec) -> EdgeRef {
    const auto it = signal_map.find(spec.name_id);
    if (it == signal_map.end()) {
      diagnostics_.warning(DiagnosticId::kLoweringUnresolvedSignalInput,
                           module.name + module.variant_suffix + "." +
                               module.signal_name(spec.name_id));
      return create_zero_signal(module_id, spec);
    }
    const auto source = it->second;
    assert(source.node_id != kInvalidNodeId);
    assert(spec.outer_dim == module.node_output_outer_dim(source.node_id, source.port_idx));
    assert(spec.outer_sign == module.node_output_outer_sign(source.node_id, source.port_idx));
    return source;
  };
  for (size_t node_id = 0; node_id < input_specs_[module_id].size(); ++node_id) {
    const auto &specs = input_specs_[module_id][node_id];
    assert(specs.empty() || specs.size() == module.node_inputs(node_id).size());
    for (size_t i = 0; i < specs.size(); ++i) {
      const auto &spec = specs[i];
      if (spec.name_id == kInvalidNameId) {
        continue;
      }
      set_node_input(module_id, static_cast<NodeId>(node_id), static_cast<PortIndex>(i),
                     resolve_source(spec));
    }
  }
  for (SubrId subr_id = 0; subr_id < design_.subroutines.size(); ++subr_id) {
    Tig::Subroutine &subroutine = design_.subroutines[subr_id];
    if (subroutine.module_id != module_id) {
      continue;
    }
    auto &specs = subroutine_capture_specs_[subr_id];
    assert(specs.size() == subroutine.captures.size());
    for (size_t i = 0; i < specs.size(); ++i) {
      subroutine.captures[i] = resolve_source(specs[i]);
    }
    specs.clear();
  }
}

ExprGraph *TigBuilder::create_subroutine(SubrId id, ModuleId module_id, std::string name) {
  if (id >= design_.subroutines.size()) {
    design_.subroutines.resize(static_cast<size_t>(id) + 1);
  }
  if (id >= subroutine_capture_specs_.size()) {
    subroutine_capture_specs_.resize(static_cast<size_t>(id) + 1);
  }
  Tig::Subroutine &subr = design_.subroutines[id];
  if (subr.output_expr_id != kInvalidExprId) {
    diagnostics_.error(DiagnosticId::kLoweringDuplicateSubroutineIgnored, name);
    return nullptr;
  }
  size_t &count = module_id == kInvalidModuleId ? global_subroutine_name_counts_[name]
                                                : subroutine_name_counts_.at(module_id)[name];
  if (count == 0) {
    ++count;
  } else {
    subr.variant_suffix = naming_.builder_module_variant_prefix + std::to_string(count++);
  }
  subr.module_id = module_id;
  subr.name = std::move(name);
  return &subr.expr_graph;
}

void TigBuilder::add_subroutine_input(SubrId id, std::string name, ExprId expr_id) {
  assert(id < design_.subroutines.size());
  Tig::Subroutine &subroutine = design_.subroutines[id];
  subroutine.input_names.push_back(std::move(name));
  subroutine.input_expr_ids.push_back(expr_id);
}

bool TigBuilder::add_subroutine_capture_spec(SubrId id, std::string_view name,
                                             SignalWidth outer_dim, bool outer_sign,
                                             ExprId expr_id) {
  assert(id < design_.subroutines.size());
  Tig::Subroutine &subroutine = design_.subroutines[id];
  if (subroutine.module_id == kInvalidModuleId) {
    return false;
  }
  subroutine.captures.emplace_back();
  subroutine.capture_expr_ids.push_back(expr_id);
  subroutine_capture_specs_[id].push_back(
      {intern_signal_name(subroutine.module_id, name), outer_dim, outer_sign});
  return true;
}

void TigBuilder::set_subroutine_output_expr_id(SubrId id, ExprId output_expr_id) {
  assert(id < design_.subroutines.size());
  design_.subroutines[id].output_expr_id = output_expr_id;
}

void TigBuilder::set_node_input(ModuleId module_id, NodeId node_id, PortIndex port_idx,
                                EdgeRef input_ref) {
  Module &module = design_.modules[module_id];
  module.node_inputs(node_id)[port_idx] = input_ref;
}

EdgeRef TigBuilder::get_node_input(ModuleId module_id, NodeId node_id, PortIndex port_idx) const {
  const Module &module = design_.modules[module_id];
  return module.node_inputs(node_id)[port_idx];
}

} // namespace abys::ir
