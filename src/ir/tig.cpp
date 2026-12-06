#include "abys/ir/tig.h"

#include <utility>

namespace abys::ir {

NodeId Tig::Module::size() const {
  return static_cast<NodeId>(node_kinds_.size());
}

Tig::Module::NodeKind Tig::Module::node_kind(NodeId id) const {
  assert(id < size());
  return node_kinds_[id];
}

const std::vector<EdgeRef> &Tig::Module::node_inputs(NodeId id) const {
  assert(id < size());
  return node_inputs_[id];
}

std::vector<EdgeRef> &Tig::Module::node_inputs(NodeId id) {
  return const_cast<std::vector<EdgeRef> &>(std::as_const(*this).node_inputs(id));
}

PortIndex Tig::Module::node_output_count(NodeId id) const {
  assert(id < size());
  return static_cast<PortIndex>(node_output_name_ids_[id].size());
}

const std::string &Tig::Module::node_output_name(NodeId id, PortIndex port) const {
  return signal_name(node_output_name_id(id, port));
}

NameId Tig::Module::node_output_name_id(NodeId id, PortIndex port) const {
  assert(port < node_output_count(id));
  return node_output_name_ids_[id][port];
}

SignalWidth Tig::Module::node_output_outer_dim(NodeId id, PortIndex port) const {
  assert(port < node_output_count(id));
  return node_output_outer_dims_[id][port];
}

bool Tig::Module::node_output_outer_sign(NodeId id, PortIndex port) const {
  assert(port < node_output_count(id));
  return node_output_outer_signs_[id][port];
}

const UnpackedShape *Tig::Module::node_output_shape(NodeId id, PortIndex port) const {
  return unpacked_shape_by_id(node_output_shape_id(id, port));
}

bool Tig::Module::has_node_output_shape(NodeId id, PortIndex port) const {
  return node_output_shape_id(id, port) != kInvalidUnpackedShapeId;
}

Tig::Module::UnpackedShapeId Tig::Module::node_output_shape_id(NodeId id, PortIndex port) const {
  assert(port < node_output_count(id));
  return node_output_shape_ids_[id][port];
}

const UnpackedShape *Tig::Module::unpacked_shape_by_id(UnpackedShapeId id) const {
  assert(id == kInvalidUnpackedShapeId || id < node_output_shapes_.size());
  return id == kInvalidUnpackedShapeId ? nullptr : &node_output_shapes_[id];
}

Tig::Module::UnpackedShapeId Tig::Module::append_unpacked_shape(UnpackedShape shape) {
  assert(node_output_shapes_.size() < kInvalidUnpackedShapeId);
  const auto id = static_cast<UnpackedShapeId>(node_output_shapes_.size());
  node_output_shapes_.push_back(std::move(shape));
  return id;
}

void Tig::Module::append_node_output(NodeId id, NameId name_id, SignalWidth outer_dim,
                                     bool outer_sign, bool comb, UnpackedShapeId shape_id) {
  assert(node_output_count(id) < kInvalidPortIndex);
  assert(shape_id == kInvalidUnpackedShapeId || shape_id < node_output_shapes_.size());
  node_output_name_ids_[id].push_back(name_id);
  node_output_outer_dims_[id].push_back(outer_dim);
  node_output_outer_signs_[id].push_back(outer_sign);
  node_output_shape_ids_[id].push_back(shape_id);
  node_output_combs_[id].push_back(comb);
}

void Tig::Module::set_node_output_name_id(NodeId id, PortIndex port, NameId name_id) {
  assert(port < node_output_count(id));
  node_output_name_ids_[id][port] = name_id;
}

void Tig::Module::clear_node_outputs(NodeId id) {
  assert(id < size());
  node_output_name_ids_[id].clear();
  node_output_outer_dims_[id].clear();
  node_output_outer_signs_[id].clear();
  node_output_shape_ids_[id].clear();
  node_output_combs_[id].clear();
}

void Tig::Module::set_node_bit_outputs(NodeId id, std::vector<NameId> name_ids,
                                       std::vector<bool> combs) {
  assert(id < size());
  assert(combs.size() == name_ids.size());
  node_output_outer_dims_[id].assign(name_ids.size(), 1);
  node_output_outer_signs_[id].assign(name_ids.size(), false);
  node_output_shape_ids_[id].assign(name_ids.size(), kInvalidUnpackedShapeId);
  node_output_name_ids_[id] = std::move(name_ids);
  node_output_combs_[id] = std::move(combs);
}

const std::vector<bool> &Tig::Module::node_output_combs(NodeId id) const {
  assert(id < size());
  return node_output_combs_[id];
}

std::vector<bool> &Tig::Module::node_output_combs(NodeId id) {
  return const_cast<std::vector<bool> &>(std::as_const(*this).node_output_combs(id));
}

const std::string &Tig::Module::node_constant_value(NodeId id) const {
  assert(node_kind(id) == NodeKind::kConstant);
  return constant_values_[node_kind_indices_[id]];
}

std::string &Tig::Module::node_constant_value(NodeId id) {
  return const_cast<std::string &>(std::as_const(*this).node_constant_value(id));
}

const std::string &Tig::Module::node_name(NodeId id) const {
  assert(node_kind(id) == NodeKind::kInstance || node_kind(id) == NodeKind::kBoundNetwork);
  return node_kind(id) == NodeKind::kInstance ? instance_names_[node_kind_indices_[id]]
                                              : bound_network_names_[node_kind_indices_[id]];
}

std::string &Tig::Module::node_name(NodeId id) {
  return const_cast<std::string &>(std::as_const(*this).node_name(id));
}

const ModuleId &Tig::Module::node_module_id(NodeId id) const {
  assert(node_kind(id) == NodeKind::kInstance);
  return instance_module_ids_[node_kind_indices_[id]];
}

ModuleId &Tig::Module::node_module_id(NodeId id) {
  return const_cast<ModuleId &>(std::as_const(*this).node_module_id(id));
}

const EdgeKind &Tig::Module::node_clock_kind(NodeId id) const {
  assert(node_kind(id) == NodeKind::kFf || node_kind(id) == NodeKind::kMemory ||
         node_kind(id) == NodeKind::kRam);
  return clock_edges_[node_kind_indices_[id]];
}

EdgeKind &Tig::Module::node_clock_kind(NodeId id) {
  return const_cast<EdgeKind &>(std::as_const(*this).node_clock_kind(id));
}

const EdgeKind &Tig::Module::node_reset_kind(NodeId id) const {
  assert(node_kind(id) == NodeKind::kFf || node_kind(id) == NodeKind::kMemory ||
         node_kind(id) == NodeKind::kRam);
  return reset_edges_[node_kind_indices_[id]];
}

EdgeKind &Tig::Module::node_reset_kind(NodeId id) {
  return const_cast<EdgeKind &>(std::as_const(*this).node_reset_kind(id));
}

const std::vector<ExprId> &Tig::Module::node_input_expr_ids(NodeId id) const {
  assert(node_kind(id) == NodeKind::kOp);
  return op_input_expr_ids_[node_kind_indices_[id]];
}

std::vector<ExprId> &Tig::Module::node_input_expr_ids(NodeId id) {
  return const_cast<std::vector<ExprId> &>(std::as_const(*this).node_input_expr_ids(id));
}

const ExprGraph &Tig::Module::node_expr_graph(NodeId id) const {
  assert(node_kind(id) == NodeKind::kOp);
  return op_graphs_[node_kind_indices_[id]];
}

ExprGraph &Tig::Module::node_expr_graph(NodeId id) {
  return const_cast<ExprGraph &>(std::as_const(*this).node_expr_graph(id));
}

const std::vector<ExprId> &Tig::Module::node_output_expr_ids(NodeId id) const {
  assert(node_kind(id) == NodeKind::kOp);
  return op_output_expr_ids_[node_kind_indices_[id]];
}

std::vector<ExprId> &Tig::Module::node_output_expr_ids(NodeId id) {
  return const_cast<std::vector<ExprId> &>(std::as_const(*this).node_output_expr_ids(id));
}

const std::vector<bool> &Tig::Module::node_memory_range_flags(NodeId id) const {
  assert(node_kind(id) == NodeKind::kMemoryRead || node_kind(id) == NodeKind::kMemoryWrite);
  return node_kind(id) == NodeKind::kMemoryRead ? memory_read_range_flags_[node_kind_indices_[id]]
                                                : memory_write_range_flags_[node_kind_indices_[id]];
}

std::vector<bool> &Tig::Module::node_memory_range_flags(NodeId id) {
  return const_cast<std::vector<bool> &>(std::as_const(*this).node_memory_range_flags(id));
}

const std::shared_ptr<boop::AndNetwork> &Tig::Module::node_and_network(NodeId id) const {
  assert(node_kind(id) == NodeKind::kAndNetwork);
  return and_networks_[node_kind_indices_[id]];
}

std::shared_ptr<boop::AndNetwork> &Tig::Module::node_and_network(NodeId id) {
  return const_cast<std::shared_ptr<boop::AndNetwork> &>(std::as_const(*this).node_and_network(id));
}

const std::shared_ptr<boop::BoundNetwork> &Tig::Module::node_bound_network(NodeId id) const {
  assert(node_kind(id) == NodeKind::kBoundNetwork);
  return bound_networks_[node_kind_indices_[id]];
}

std::shared_ptr<boop::BoundNetwork> &Tig::Module::node_bound_network(NodeId id) {
  return const_cast<std::shared_ptr<boop::BoundNetwork> &>(
      std::as_const(*this).node_bound_network(id));
}

const std::shared_ptr<const boop::CellLibrary> &Tig::Module::node_cell_library(NodeId id) const {
  assert(node_kind(id) == NodeKind::kBoundNetwork);
  return bound_libraries_[node_kind_indices_[id]];
}

std::shared_ptr<const boop::CellLibrary> &Tig::Module::node_cell_library(NodeId id) {
  return const_cast<std::shared_ptr<const boop::CellLibrary> &>(
      std::as_const(*this).node_cell_library(id));
}

NameId Tig::Module::intern_signal_name(std::string_view name) {
  return signal_names_.intern(name);
}

NameId Tig::Module::intern_signal_name(std::string_view name, bool &inserted) {
  return signal_names_.intern(name, inserted);
}

const std::string &Tig::Module::signal_name(NameId name_id) const {
  return signal_names_.name(name_id);
}

NodeId Tig::Module::append_node(NodeKind kind) {
  assert(size() != kInvalidNodeId);
  const NodeId id = size();
  const KindIndex index = allocate_payload(kind);
  node_kinds_.push_back(kind);
  node_kind_indices_.push_back(index);
  node_inputs_.emplace_back();
  node_output_name_ids_.emplace_back();
  node_output_outer_dims_.emplace_back();
  node_output_outer_signs_.emplace_back();
  node_output_shape_ids_.emplace_back();
  node_output_combs_.emplace_back();
  return id;
}

void Tig::Module::set_node_kind(NodeId id, NodeKind kind) {
  assert(id < size());
  const NodeKind old_kind = node_kinds_[id];
  if (kind == old_kind) {
    return;
  }
  if (old_kind == NodeKind::kMemory && (kind == NodeKind::kRam || kind == NodeKind::kFf)) {
    node_kinds_[id] = kind;
    return;
  }
  const auto index = allocate_payload(kind);
  const auto old_index = node_kind_indices_[id];
  switch (old_kind) {
  case NodeKind::kConstant:
    constant_values_[old_index].clear();
    break;
  case NodeKind::kOp:
    op_graphs_[old_index] = {};
    op_input_expr_ids_[old_index].clear();
    op_output_expr_ids_[old_index].clear();
    break;
  case NodeKind::kAndNetwork:
    and_networks_[old_index].reset();
    break;
  case NodeKind::kBoundNetwork:
    bound_networks_[old_index].reset();
    bound_libraries_[old_index].reset();
    bound_network_names_[old_index].clear();
    break;
  default:
    break;
  }
  node_kinds_[id] = kind;
  node_kind_indices_[id] = index;
}

Tig::Module::KindIndex Tig::Module::allocate_payload(NodeKind kind) {
  assert(kind != NodeKind::kCount);
  switch (kind) {
  case NodeKind::kInstance:
    instance_names_.emplace_back();
    instance_module_ids_.push_back(kInvalidModuleId);
    break;
  case NodeKind::kFf:
  case NodeKind::kMemory:
  case NodeKind::kRam:
    clock_edges_.push_back(EdgeKind::kNone);
    reset_edges_.push_back(EdgeKind::kNone);
    return static_cast<KindIndex>(clock_edges_.size() - 1);
  case NodeKind::kOp:
    op_graphs_.emplace_back();
    op_input_expr_ids_.emplace_back();
    op_output_expr_ids_.emplace_back();
    break;
  case NodeKind::kConstant:
    constant_values_.emplace_back();
    break;
  case NodeKind::kMemoryRead:
    memory_read_range_flags_.emplace_back();
    break;
  case NodeKind::kMemoryWrite:
    memory_write_range_flags_.emplace_back();
    break;
  case NodeKind::kAndNetwork:
    and_networks_.emplace_back();
    break;
  case NodeKind::kBoundNetwork:
    bound_network_names_.emplace_back();
    bound_networks_.emplace_back();
    bound_libraries_.emplace_back();
    break;
  default:
    break;
  }
  return next_kind_indices_[static_cast<size_t>(kind)]++;
}

} // namespace abys::ir
