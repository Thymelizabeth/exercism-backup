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
    var result = try allocator.alloc(T, list.len);
    errdefer allocator.free(result);
    var i: usize = 0;
    for (list) |x| {
        if (predicate(x)) {
            result[i] = x;
            i += 1;
        }
    }
    return allocator.realloc(result, i);
}

/// Returns the items of `list` for which `predicate` is false, in order.
/// Caller owns the returned memory.
pub fn discard(
    comptime T: type,
    allocator: mem.Allocator,
    list: []const T,
    comptime predicate: fn (T) bool,
) mem.Allocator.Error![]T {
    const negated = struct {
        fn negated(x: T) bool {
            return !predicate(x);
        }
    }.negated;
    return keep(T, allocator, list, negated);
}
