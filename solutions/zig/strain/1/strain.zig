const std = @import("std");
const mem = std.mem;

/// Returns the items of `list` for which `predicate` is true, in order.
/// Caller owns the returned memory.
pub fn keep(
    comptime T: type,
    allocator: mem.Allocator,
    list: []const T,
    comptime predicate: fn (T) bool,
) mem.Allocator.Error![]T {
    var result = try allocator.alloc(T, 0);
    errdefer allocator.free(result);
    for (list) |x| {
        if (predicate(x)) {
            result = try allocator.realloc(result, result.len + 1);
            result[result.len - 1] = x;
        }
    }
    return result;
}

/// Returns the items of `list` for which `predicate` is false, in order.
/// Caller owns the returned memory.
pub fn discard(
    comptime T: type,
    allocator: mem.Allocator,
    list: []const T,
    comptime predicate: fn (T) bool,
) mem.Allocator.Error![]T {
    var result = try allocator.alloc(T, 0);
    errdefer allocator.free(result);
    for (list) |x| {
        if (!predicate(x)) {
            result = try allocator.realloc(result, result.len + 1);
            result[result.len - 1] = x;
        }
    }
    return result;
}
