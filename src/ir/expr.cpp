#include "abys/ir/expr.h"

#include <cassert>
#include <utility>

namespace abys::ir {

ExprGraph::ExprGraph()
    : next_op_indices_{}, operators_(builtin_constant_count, Op::kConst),
      op_indices_{constant_0, constant_1, constant_x, constant_z},
      outer_dims_(builtin_constant_count, 1), outer_signs_(builtin_constant_count, false),
      operands_(builtin_constant_count),
      unpacked_shape_ids_(builtin_constant_count, kInvalidUnpackedShapeId),
      constant_values_{"1'b0", "1'b1", "1'bx", "1'bz"} {
  next_op_indices_[static_cast<size_t>(Op::kConst)] = builtin_constant_count;
}

ExprId ExprGraph::size() const {
  return static_cast<ExprId>(operators_.size());
}

ExprGraph::Op ExprGraph::op(ExprId id) const {
  return operators_[id];
}

SignalWidth ExprGraph::outer_dim(ExprId id) const {
  return outer_dims_[id];
}

bool ExprGraph::outer_sign(ExprId id) const {
  return outer_signs_[id];
}

const std::vector<ExprId> &ExprGraph::operands(ExprId id) const {
  return operands_[id];
}

ExprId ExprGraph::append(ExprGraph::Op op, SignalWidth outer_dim, bool outer_sign,
                         std::vector<ExprId> operands, UnpackedShapeId shape_id) {
  assert(shape_id == kInvalidUnpackedShapeId || shape_id < unpacked_shapes_.size());
  assert(operators_.size() < kInvalidExprId);
  const ExprId id = static_cast<ExprId>(operators_.size());
  operators_.push_back(ExprGraph::Op::kCount);
  op_indices_.push_back(0);
  outer_dims_.push_back(outer_dim);
  outer_signs_.push_back(outer_sign);
  operands_.push_back(std::move(operands));
  unpacked_shape_ids_.push_back(shape_id);
  set_op(id, op);
  return id;
}

ExprId ExprGraph::append_copy(const ExprGraph &source, ExprId old_id,
                              std::vector<ExprId> operands) {
  auto shape_id = source.unpacked_shape_id(old_id);
  if (this != &source && shape_id != kInvalidUnpackedShapeId) {
    shape_id = append_unpacked_shape(*source.unpacked_shape_by_id(shape_id));
  }
  const auto id = append(source.operators_[old_id], source.outer_dims_[old_id],
                         source.outer_signs_[old_id], std::move(operands), shape_id);
  copy_operator_payload(id, source, old_id);
  return id;
}

void ExprGraph::replace_with(ExprId id, ExprId source) {
  [[maybe_unused]] const auto *destination_shape = unpacked_shape(id);
  [[maybe_unused]] const auto *source_shape = unpacked_shape(source);
  assert(destination_shape == source_shape ||
         (destination_shape && source_shape && *destination_shape == *source_shape));
  set_op(id, operators_[source]);
  outer_dims_[id] = outer_dims_[source];
  outer_signs_[id] = outer_signs_[source];
  operands_[id] = operands_[source];
  copy_operator_payload(id, *this, source);
}

void ExprGraph::set_op(ExprId id, ExprGraph::Op op) {
  assert(id >= builtin_constant_count && op != ExprGraph::Op::kCount);
  if (operators_[id] == op) {
    return;
  }
  operators_[id] = op;
  op_indices_[id] = next_op_indices_[static_cast<size_t>(op)]++;
  switch (op) {
  case ExprGraph::Op::kConst:
    constant_values_.emplace_back();
    break;
  case ExprGraph::Op::kCall:
    call_targets_.push_back(kInvalidSubrId);
    call_names_.emplace_back();
    break;
  case ExprGraph::Op::kRange:
    range_offsets_.push_back(0);
    range_strides_.emplace_back();
    break;
  case ExprGraph::Op::kMaskedAssign:
    masked_assign_offsets_.push_back(0);
    masked_assign_strides_.emplace_back();
    masked_assign_slice_widths_.push_back(0);
    break;
  case ExprGraph::Op::kUnpackedRangeAssign:
    unpacked_range_assign_slice_widths_.push_back(0);
    unpacked_range_assign_bases_.emplace_back();
    break;
  default:
    break;
  }
}

std::span<ExprId> ExprGraph::mutable_operands(ExprId id) {
  return operands_[id];
}

void ExprGraph::set_operands(ExprId id, std::vector<ExprId> operands) {
  operands_[id] = std::move(operands);
}

const UnpackedShape *ExprGraph::unpacked_shape(ExprId id) const {
  return unpacked_shape_by_id(unpacked_shape_id(id));
}

bool ExprGraph::has_unpacked_shape(ExprId id) const {
  return unpacked_shape_id(id) != kInvalidUnpackedShapeId;
}

ExprGraph::UnpackedShapeId ExprGraph::unpacked_shape_id(ExprId id) const {
  return id == kInvalidExprId ? kInvalidUnpackedShapeId : unpacked_shape_ids_[id];
}

const UnpackedShape *ExprGraph::unpacked_shape_by_id(UnpackedShapeId id) const {
  assert(id == kInvalidUnpackedShapeId || id < unpacked_shapes_.size());
  return id == kInvalidUnpackedShapeId ? nullptr : &unpacked_shapes_[id];
}

ExprGraph::UnpackedShapeId ExprGraph::append_unpacked_shape(UnpackedShape shape) {
  assert(unpacked_shapes_.size() < kInvalidUnpackedShapeId);
  const auto id = static_cast<UnpackedShapeId>(unpacked_shapes_.size());
  unpacked_shapes_.push_back(std::move(shape));
  return id;
}

const std::string &ExprGraph::constant_value(ExprId id) const {
  assert(op(id) == Op::kConst);
  return constant_values_[op_indices_[id]];
}

void ExprGraph::set_constant_value(ExprId id, std::string value) {
  assert(id >= builtin_constant_count && op(id) == Op::kConst);
  constant_values_[op_indices_[id]] = std::move(value);
}

SubrId ExprGraph::call_target(ExprId id) const {
  assert(op(id) == Op::kCall);
  return call_targets_[op_indices_[id]];
}

const std::string &ExprGraph::call_name(ExprId id) const {
  assert(op(id) == Op::kCall);
  return call_names_[op_indices_[id]];
}

void ExprGraph::set_call(ExprId id, SubrId target, std::string name) {
  assert(op(id) == Op::kCall);
  const auto index = op_indices_[id];
  call_targets_[index] = target;
  call_names_[index] = std::move(name);
}

BitIndex ExprGraph::affine_offset(ExprId id) const {
  assert(operators_[id] == ExprGraph::Op::kRange || operators_[id] == ExprGraph::Op::kMaskedAssign);
  return (operators_[id] == ExprGraph::Op::kRange ? range_offsets_
                                                  : masked_assign_offsets_)[op_indices_[id]];
}

const std::vector<BitIndex> &ExprGraph::affine_strides(ExprId id) const {
  assert(operators_[id] == ExprGraph::Op::kRange || operators_[id] == ExprGraph::Op::kMaskedAssign);
  return (operators_[id] == ExprGraph::Op::kRange ? range_strides_
                                                  : masked_assign_strides_)[op_indices_[id]];
}

void ExprGraph::set_affine_index(ExprId id, BitIndex offset, std::vector<BitIndex> strides) {
  const auto index = op_indices_[id];
  if (operators_[id] == ExprGraph::Op::kRange) {
    range_offsets_[index] = offset;
    range_strides_[index] = std::move(strides);
  } else {
    assert(operators_[id] == ExprGraph::Op::kMaskedAssign);
    masked_assign_offsets_[index] = offset;
    masked_assign_strides_[index] = std::move(strides);
  }
}

SignalWidth ExprGraph::slice_width(ExprId id) const {
  assert(operators_[id] == ExprGraph::Op::kMaskedAssign ||
         operators_[id] == ExprGraph::Op::kUnpackedRangeAssign);
  return (operators_[id] == ExprGraph::Op::kMaskedAssign
              ? masked_assign_slice_widths_
              : unpacked_range_assign_slice_widths_)[op_indices_[id]];
}

void ExprGraph::set_slice_width(ExprId id, SignalWidth width) {
  assert(width > 0 && width <= static_cast<SignalWidth>(std::numeric_limits<BitIndex>::max()));
  assert(operators_[id] == ExprGraph::Op::kMaskedAssign ||
         operators_[id] == ExprGraph::Op::kUnpackedRangeAssign);
  (operators_[id] == ExprGraph::Op::kMaskedAssign
       ? masked_assign_slice_widths_
       : unpacked_range_assign_slice_widths_)[op_indices_[id]] = width;
}

std::optional<BitIndex> ExprGraph::unpacked_range_assign_base(ExprId id) const {
  assert(op(id) == Op::kUnpackedRangeAssign);
  return unpacked_range_assign_bases_[op_indices_[id]];
}

void ExprGraph::set_unpacked_range_assign_base(ExprId id, BitIndex base) {
  assert(op(id) == Op::kUnpackedRangeAssign && base >= 0 && operands(id).size() == 1);
  unpacked_range_assign_bases_[op_indices_[id]] = base;
}

void ExprGraph::copy_operator_payload(ExprId id, const ExprGraph &source, ExprId old_id) {
  const OpIndex index = op_indices_[id];
  const OpIndex source_index = source.op_indices_[old_id];
  switch (source.op(old_id)) {
  case ExprGraph::Op::kConst:
    constant_values_[index] = source.constant_values_[source_index];
    break;
  case ExprGraph::Op::kCall:
    call_targets_[index] = source.call_targets_[source_index];
    call_names_[index] = source.call_names_[source_index];
    break;
  case ExprGraph::Op::kRange:
    set_affine_index(id, source.affine_offset(old_id), source.affine_strides(old_id));
    break;
  case ExprGraph::Op::kMaskedAssign:
    set_affine_index(id, source.affine_offset(old_id), source.affine_strides(old_id));
    set_slice_width(id, source.slice_width(old_id));
    break;
  case ExprGraph::Op::kUnpackedRangeAssign:
    set_slice_width(id, source.slice_width(old_id));
    unpacked_range_assign_bases_[index] = source.unpacked_range_assign_bases_[source_index];
    break;
  default:
    break;
  }
}

} // namespace abys::ir
